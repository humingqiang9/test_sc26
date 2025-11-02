using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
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

        // GET: api/sample
        [HttpGet]
        public IActionResult Get()
        {
            var sampleData = new
            {
                Message = "Hello from Web API Controller",
                Timestamp = DateTime.UtcNow,
                Status = "Success"
            };
            
            return Ok(sampleData);
        }

        // GET: api/sample/5
        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var sampleData = new
            {
                Id = id,
                Name = $"Sample Item {id}",
                Description = $"This is sample item number {id}"
            };

            return Ok(sampleData);
        }

        // POST: api/sample
        [HttpPost]
        public IActionResult Post([FromBody] dynamic requestData)
        {
            if (requestData == null)
            {
                return BadRequest("Request data is required");
            }

            var response = new
            {
                Message = "Data received successfully",
                ReceivedData = requestData,
                Id = new Random().Next(1, 1000)
            };

            return Ok(response);
        }

        // PUT: api/sample/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic requestData)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            if (requestData == null)
            {
                return BadRequest("Request data is required");
            }

            var response = new
            {
                Message = $"Item {id} updated successfully",
                UpdatedData = requestData
            };

            return Ok(response);
        }

        // DELETE: api/sample/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var response = new
            {
                Message = $"Item {id} deleted successfully"
            };

            return Ok(response);
        }
    }
}