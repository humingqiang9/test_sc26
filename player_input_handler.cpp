// PlayerInputHandler.h
#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "PlayerInputHandler.generated.h"

UCLASS(ClassGroup = (Custom), meta = (BlueprintSpawnableComponent))
class YOURGAME_API APlayerInputHandler : public AActor
{
GENERATED_BODY()

public:
// Sets default values for this actor's properties
APlayerInputHandler();

protected:
// Called when the game starts or when spawned
virtual void BeginPlay() override;

public:
// Called every frame
virtual void Tick(float DeltaTime) override;

// Input handling functions
UFUNCTION(BlueprintCallable, Category = "Input")
void MoveForward(float Value);

UFUNCTION(BlueprintCallable, Category = "Input")
void MoveRight(float Value);

UFUNCTION(BlueprintCallable, Category = "Input")
void LookUp(float Value);

UFUNCTION(BlueprintCallable, Category = "Input")
void LookRight(float Value);

UFUNCTION(BlueprintCallable, Category = "Input")
void JumpStart();

UFUNCTION(BlueprintCallable, Category = "Input")
void JumpEnd();

private:
// Component references (if needed)
class UCameraComponent* PlayerCamera;
class USpringArmComponent* SpringArm;

// Movement variables
float ForwardValue;
float RightValue;
float PitchValue;
float YawValue;
};

// PlayerInputHandler.cpp
#include "PlayerInputHandler.h"

APlayerInputHandler::APlayerInputHandler()
{
PrimaryActorTick.bCanEverTick = true;

PlayerCamera = CreateDefaultSubobject<UCameraComponent>(TEXT("PlayerCamera"));
SpringArm = CreateDefaultSubobject<USpringArmComponent>(TEXT("SpringArm"));

if (SpringArm)
{
SpringArm->TargetArmLength = 300.0f;
SpringArm->RelativeRotation = FRotator(-45.f, 0.f, 0.f);
SpringArm->bDoCollisionTest = false;
SpringArm->AttachToComponent(RootComponent, FAttachmentTransformRules::KeepRelativeTransform);
}

if (PlayerCamera)
{
PlayerCamera->AttachToComponent(SpringArm, FAttachmentTransformRules::KeepRelativeTransform);
}
}

void APlayerInputHandler::BeginPlay()
{
Super::BeginPlay();

// Get reference to controller
APlayerController* Controller = GetWorld()->GetFirstPlayerController();
if (Controller)
{
// Bind input axes
Controller->InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
Controller->InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
Controller->InputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
Controller->InputComponent->BindAxis("LookRight", this, &APlayerInputHandler::LookRight);

// Bind jump actions
Controller->InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::JumpStart);
Controller->InputComponent->BindAction("Jump", IE_Released, this, &APlayerInputHandler::JumpEnd);
}
}

void APlayerInputHandler::Tick(float DeltaTime)
{
Super::Tick(DeltaTime);
}

void APlayerInputHandler::MoveForward(float Value)
{
ForwardValue = Value;
FVector Direction = GetActorForwardVector();
AddMovementInput(Direction, Value);
}

void APlayerInputHandler::MoveRight(float Value)
{
RightValue = Value;
FVector Direction = GetActorRightVector();
AddMovementInput(Direction, Value);
}

void APlayerInputHandler::LookUp(float Value)
{
PitchValue = Value;
AddControllerPitchInput(Value);
}

void APlayerInputHandler::LookRight(float Value)
{
YawValue = Value;
AddControllerYawInput(Value);
}

void APlayerInputHandler::JumpStart()
{
ACharacter* Character = Cast<ACharacter>(this);
if (Character && Character->CanJump())
{
Character->Jump();
}
}

void APlayerInputHandler::JumpEnd()
{
// Handle jump release if needed
}
