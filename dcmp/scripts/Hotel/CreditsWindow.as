package Hotel
{
   import FGKit.BuildNumberMC;
   import Hotel.Objects.Credits_Window;
   import HotelCommon.GUI.Window;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class CreditsWindow extends Window
   {
      
      private var m_gui:Credits_Window;
      
      public function CreditsWindow()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
      
      override protected function CreateControls() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_gui = new Credits_Window();
            if(_loc2_)
            {
               m_container.addChild(this.m_gui);
            }
         }
         var _loc1_:MovieClip = new BuildNumberMC();
         while(true)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.y = m_container.height - 20;
               if(!_loc2_)
               {
                  break;
               }
            }
            §§push(this.m_gui);
            if(_loc2_ || Boolean(_loc1_))
            {
               §§pop().addChild(_loc1_);
               if(_loc3_)
               {
                  break;
               }
               §§push(this.m_gui);
            }
            §§pop().exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
            break;
         }
      }
      
      override protected function DestroyControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            this.m_gui.parent.removeChild(this.m_gui);
         }
      }
   }
}

