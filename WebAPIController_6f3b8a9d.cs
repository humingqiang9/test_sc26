using Microsoft.AspNetCore.Mvc;

namespace WebApplication1.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleController : ControllerBase
    {
        private readonly ILogger<SampleController> _logger;

        public SampleController(ILogger<SampleController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var sampleData = new
            {
                Message = "Hello from ASP.NET Core Web API Controller",
                Timestamp = DateTime.UtcNow,
                Status = "Active"
            };
            
            return Ok(sampleData);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }

            var sampleData = new
            {
                Id = id,
                Name = $"Sample Item {id}",
                Description = $"This is sample item with ID {id}"
            };

            return Ok(sampleData);
        }

        [HttpPost]
        public IActionResult Post([FromBody] SampleModel model)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            // In a real application, you would save the model to a database
            var response = new
            {
                Success = true,
                Message = "Item created successfully",
                Data = model
            };

            return CreatedAtAction(nameof(GetById), new { id = 1 }, response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] SampleModel model)
        {
            if (id <= 0 || !ModelState.IsValid)
            {
                return BadRequest();
            }

            // In a real application, you would update the item in the database
            var response = new
            {
                Success = true,
                Message = $"Item {id} updated successfully",
                Data = model
            };

            return Ok(response);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }

            // In a real application, you would delete the item from the database
            var response = new
            {
                Success = true,
                Message = $"Item {id} deleted successfully"
            };

            return Ok(response);
        }
    }

    public class SampleModel
    {
        public string? Name { get; set; }
        public string? Description { get; set; }
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    }
}