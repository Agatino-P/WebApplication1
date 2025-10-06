using Humanizer;

namespace WebApplication1;

public class NumberProducer
{
    public IEnumerable<NumberProducerOutput> GetNumbers()
    {
        List<NumberProducerOutput> outputs = new();
        
        Random rand = new Random();
        
        for (int i = 0; i < 5; i++)
        {
            int number = rand.Next(1, 101); // generates a random number between 1 and 100
            NumberProducerOutput npo = new(number, number.ToWords());
            outputs.Add(npo);
        }
        return outputs;
    }
}

public record NumberProducerOutput(int Number, string Text);