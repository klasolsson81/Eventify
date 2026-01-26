using Eventify.Data;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;

namespace Eventify
{
    internal class Program
    {
        static async Task Main(string[] args)
        {

			// Build configuration
			var config = new ConfigurationBuilder()
			.SetBasePath(Directory.GetCurrentDirectory())
			.AddJsonFile("appsettings.json", optional: false)
			.AddJsonFile("appsettings.Development.json", optional: true)
			.Build();


			// Get connection string
			var connectionString = config.GetConnectionString("EventifyDb");


			if (string.IsNullOrWhiteSpace(connectionString))
			{
				Console.WriteLine("ERROR: Connection string 'EventifyDb' is missing.");
				return;
			}

			var options = new DbContextOptionsBuilder<AppDbContext>()
				.UseSqlServer(connectionString)
				.Options;

			using var context = new AppDbContext(options);

			// Quick test: can we connect?
			var canConnect = await context.Database.CanConnectAsync();
			Console.WriteLine($"Can connect: {canConnect}");

		}
	}
}
