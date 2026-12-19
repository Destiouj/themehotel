package HotelCommon.GUI
{
   import FGKit.KeyCodes;
   import FGKit.Tracker.Tracker;
   import Hotel.Application;
   import Hotel.Objects.Enter_Name_Window;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   
   public class NewHotelNameWindow extends Window
   {
      
      private var m_gui:Enter_Name_Window;
      
      public function NewHotelNameWindow()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            super();
         }
      }
      
      override protected function CreateControls() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            if(_loc1_)
            {
               this.m_gui = new Enter_Name_Window();
               if(!_loc1_)
               {
                  break;
               }
            }
            while(true)
            {
               §§push(this.m_gui);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§pop().ok.addEventListener(MouseEvent.CLICK,this.OnOkClick,false,0,true);
                  §§push(this.m_gui);
                  if(_loc1_ || _loc1_)
                  {
                     §§pop().cancel.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
                     m_container.addChild(this.m_gui);
                     break loop0;
                  }
                  break;
               }
               addr009f:
               §§pop().text_name.text = "";
               §§push(this.m_gui);
               if(_loc1_ || _loc1_)
               {
                  break;
               }
               §§goto(addr00cd);
            }
            §§goto(addr00b7);
         }
         m_container.stage.focus = this.m_gui.text_name;
         while(true)
         {
            §§push(this.m_gui);
            if(_loc1_ || Boolean(_loc2_))
            {
               §§goto(addr009f);
            }
            addr00b7:
            §§pop().text_name.maxChars = 22;
            §§goto(addr00cd);
         }
         addr00cd:
         §§pop().stage.addEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown,false,0,true);
      }
      
      override protected function DestroyControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            while(true)
            {
               §§push(this.m_gui);
               if(_loc2_ || Boolean(this))
               {
                  §§pop().stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown);
                  if(_loc1_)
                  {
                     break;
                  }
                  §§push(this.m_gui);
               }
               §§pop().parent.removeChild(this.m_gui);
               if(_loc2_ || _loc1_)
               {
                  this.m_gui = null;
               }
               break;
            }
         }
      }
      
      private function OnKeyDown(param1:KeyboardEvent) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_)
            {
               while(true)
               {
                  §§push(param1.keyCode == KeyCodes.VK_ENTER);
                  if(_loc3_ || Boolean(param1))
                  {
                     var _temp_3:* = §§pop();
                     §§push(_temp_3);
                     if(!_temp_3)
                     {
                        break;
                     }
                     if(!_loc3_)
                     {
                        break;
                     }
                  }
                  §§pop();
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(this.m_gui.text_name.text.length > 0);
                     break;
                  }
               }
               if(!§§pop())
               {
                  break;
               }
               if(!(_loc3_ || _loc2_))
               {
                  break;
               }
            }
            this.OnOkClick(null);
            break;
         }
      }
      
      private function OnOkClick(param1:Event) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(!_loc4_)
         {
            Tracker.Message("New game started");
         }
         var _loc2_:String = this.m_gui.text_name.text;
         if(!_loc4_)
         {
            while(true)
            {
               §§push(Application.Instance().GetStateManager());
               §§push("level");
               §§push("hotelName");
               if(_loc3_ || Boolean(_loc2_))
               {
                  var _temp_2:* = _loc2_;
                  §§push(_temp_2);
               }
               §§push("My hotel");
               break;
            }
            §§pop().SetCurrentState(§§pop(),null);
         }
      }
   }
}

