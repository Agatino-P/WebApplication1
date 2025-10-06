using System.Text;
using Microsoft.AspNetCore.Mvc;

namespace WebApplication1.Controllers;

[ApiController]
[Route("[controller]")]
public class TestController : ControllerBase
{

    private readonly ILogger<TestController> _logger;

    public TestController(ILogger<TestController> logger)
    {
        _logger = logger;
    }

    [HttpGet(Name = "GetWeatherForecast")]
    public IActionResult Get()
    {
        NumberProducer npo = new();
        var npos = npo.GetNumbers();

        var npos2 = npos.Select(npo => new NumberProducerOutput(npo.Number, ToBase64(npo.Text)));
            
        return Ok(npos2);
    }

    private string ToBase64(string input)
    {
        return Convert.ToBase64String(Encoding.UTF8.GetBytes(input));
    }
}