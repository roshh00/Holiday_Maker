# Holiday Maker — Hotell- och Bokningssystem


Ett konsolbaserat bokningssystem i C# kopplat till en MySQL-databas. 
Applikationen låter användaren söka och filtrera lediga hotell/rum baserat på datum, ort och bekvämligheter, samt hantera kunder och bokningar.

För att sätta upp databasen och lägga in testdata, anslut till din MySQL-server i ditt databasverktyg och kör filen `Testdata.sql`. Skriptet skapar databasen och tabellerna samt lägger till hotell, rum, kunder och bokningar. Kör det mot en tom databas.

Sedan ska du konfigurera det i C# med visual studio code, så se till att din anslutningssträng i Appdata.cs pekar på din lokala MYSQL-databas med rätt användarnamn och lösenord: 

namespace Holiday_Maker
{
    public static class AppData
    {
        // Ändra server, user och password så att det matchar din lokala MySQL-uppsättning
        public static string ConnectionString = "server=localhost;database=holiday_maker;user=root;password=DITT_LÖSENORD;";
        
        public static int CurrentCustomerId { get; set; } = -1;
        public static int SelectedRoomId { get; set; } = -1;
    }
}


Nu kan du börja köra applikationen med att öppna terminalen i projektets rotmapp och sedan återställ beroenden och ladda ner nuget-paket (MySql.data) med ''dotnet restore''. Sedan startar du applikationen med ''dotnet run''. 



När programmet har startats möts du av huvudmenyn som består av följade: 

1. Välj eller registrera kund – Visa och välj en befintlig kund via kundens ID eller registrera en ny kund.

2. Sök lediga rum & välj rum – Sök tillgängliga hotell utifrån datum, ort, antal gäster samt bekvämligheter (pool, restaurang, avstånd). Välj sedan ett hotell och ett specifikt rum.

3. Skapa bokning – Slutför bokningen för den valda kunden och det valda rummet.

4. Ändra antal personer i en bokning – Uppdatera gästantal på en befintlig bokning.

5. Avboka bokning – Radera en sparad bokning från databasen.

6. Avsluta – Stänger applikationen.

Nu har du en komplett guide på hur du startar upp Holiday Maker. 
Lycka till! 


