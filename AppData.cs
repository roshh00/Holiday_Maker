namespace Holiday_Maker
{
    public static class AppData
    {
        public static string ConnectionString = "Server=localhost;Database=Holiday_Maker;Uid=holiday_user;Pwd=mittlosenord123;";
        public static int SelectedRoomId = -1;
        public static int CurrentCustomerId = -1;
        public static string CurrentCustomerName = "";
        public static int SearchCustomerId = -1;
        public static int SearchRoomId = -1;
        public static System.DateTime? SearchCheckIn = null;
        public static System.DateTime? SearchCheckOut = null;
        public static int SearchGuests = 0;
    }
}