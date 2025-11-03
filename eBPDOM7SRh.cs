using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomlyNamedController : ControllerBase
    {
        private readonly ILogger<RandomlyNamedController> _logger;

        public RandomlyNamedController(ILogger<RandomlyNamedController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = Guid.NewGuid(), 
                Message = "Hello from a randomly named controller!",
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(string id)
        {
            var randomValue = new { 
                Id = id, 
                Message = $"Hello with ID {id}!",
                RandomValue = Guid.NewGuid().ToString()
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic value)
        {
            var response = new { 
                Success = true, 
                Received = value,
                ProcessedAt = DateTime.UtcNow,
                NewId = Guid.NewGuid()
            };
            return Ok(response);
        }
    }
}