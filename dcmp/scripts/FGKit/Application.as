package FGKit
{
   public class Application
   {
      
      private static var m_instance:Application;
      
      private var m_mainWindow:MainWindow;
      
      public function Application(param1:MainWindow)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(param1))
         {
            super();
            while(true)
            {
               if(_loc3_ || Boolean(param1))
               {
                  m_instance = this;
                  if(_loc2_)
                  {
                     break;
                  }
               }
               this.m_mainWindow = param1;
               break;
            }
         }
      }
      
      public static function Instance() : Application
      {
         return m_instance;
      }
      
      public function Initialize() : void
      {
      }
      
      public function GetAppName() : String
      {
         return "";
      }
      
      public function GetAppVersion() : String
      {
         return "";
      }
      
      public function GetMainWindow() : MainWindow
      {
         return this.m_mainWindow;
      }
   }
}

