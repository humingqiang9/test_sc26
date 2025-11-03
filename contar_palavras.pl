#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Texto de exemplo - você pode modificar este texto conforme necessário
my $texto = "Este é um exemplo de texto para contar palavras. Este texto contém várias palavras repetidas e outras diferentes. A contagem de palavras é feita usando um hash em Perl.";

# Cria um hash para armazenar a contagem de cada palavra
my %contagem_palavras;

# Remove pontuação e converte para minúsculas
$texto =~ s/[[:punct:]]//g;
$texto = lc($texto);

# Divide o texto em palavras e conta cada uma
my @palavras = split(/\s+/, $texto);
foreach my $palavra (@palavras) {
    if ($palavra) {  # Verifica se a palavra não está vazia
        $contagem_palavras{$palavra}++;
    }
}

# Cria um arquivo temporário com nome aleatório
my ($fh, $nome_arquivo) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);
print "Arquivo salvo como: $nome_arquivo\n";

# Escreve a contagem de palavras no arquivo
foreach my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close($fh);

print "Contagem de palavras concluída e salva no arquivo.\n";