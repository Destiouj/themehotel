package Hotel
{
   import FGKit.Application;
   import FGKit.MainWindow;
   
   public class MainWindow extends FGKit.MainWindow
   {
      
      public function MainWindow()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override protected function CreateApplication() : FGKit.Application
      {
         return new Hotel.Application(this);
      }
   }
}

