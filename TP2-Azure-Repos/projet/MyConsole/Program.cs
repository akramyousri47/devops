using System;
namespace MyConsole;
internal static class Program
{
    static void Main(string[] args)
    {
        Console.WriteLine("Hello world!");
        Console.WriteLine("Usage: app_name [options] required");
        Console.WriteLine("Options:");
        Console.WriteLine("  -a, --argument    Argument optionnel");
        Console.WriteLine("  -b               Argument requis");
    }
}
