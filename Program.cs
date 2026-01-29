using Eventify.Data;
using Eventify.Services;
using Eventify.Services.Interfaces;
using Microsoft.EntityFrameworkCore;
using Eventify.Models;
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

			Console.WriteLine("Create new customer");

			Console.Write("First name: ");
			string firstName = Console.ReadLine();

			Console.Write("Last name: ");
			string lastName = Console.ReadLine();

			Console.Write("Email: ");
			string email = Console.ReadLine();

			Console.Write("Phone (optional): ");
			string phone = Console.ReadLine();

			
			// Create service
			ICustomerService customerService = new CustomerService(context);
			var customer = new Customer
			{
				FirstName = firstName,
				LastName = lastName,
				Email = email,
				Phone = string.IsNullOrWhiteSpace(phone) ? null : phone
			};

			// Save to database
			customerService.Create(customer);
			Console.WriteLine("Customer created!");

			var customers = customerService.GetAll();

			Console.WriteLine("Customers:");
			foreach (var c in customers)
			{
				Console.WriteLine($"{c.CustomerId} - {c.FirstName} {c.LastName} ({c.Email})");

			}


			// Quick test: can we connect?
			var canConnect = await context.Database.CanConnectAsync();
			Console.WriteLine($"Can connect: {canConnect}");

		}
	}
}
