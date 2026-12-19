package HotelCommon.GUI
{
   import FGKit.MainTimer;
   import FGKit.Utils;
   import Hotel.Objects.Yes_No_Window;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class YesNoWindow extends Window
   {
      
      private var m_gui:Yes_No_Window;
      
      private var m_ok:Function;
      
      private var m_cancel:Function;
      
      private var m_text:String;
      
      private var clicked:String = null;
      
      public function YesNoWindow(param1:String, param2:Function, param3:Function)
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc4_)
            {
               super();
               if(!(_loc4_ && Boolean(param2)))
               {
                  this.m_text = param1;
                  if(!(_loc5_ || Boolean(param3)))
                  {
                     break;
                  }
               }
            }
            this.m_ok = param2;
            if(_loc5_ || Boolean(param2))
            {
               break;
            }
            §§goto(addr006e);
         }
         this.m_cancel = param3;
         addr006e:
      }
      
      override protected function CreateControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         this.m_gui = new Yes_No_Window();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc2_)
               {
                  §§push(this.m_gui);
                  if(!(_loc2_ || _loc2_))
                  {
                     break;
                  }
                  §§pop().text.text = this.m_text;
                  if(_loc2_ || _loc1_)
                  {
                     §§push(this.m_gui);
                     if(_loc1_ && _loc2_)
                     {
                        break;
                     }
                     §§pop().exit.addEventListener(MouseEvent.CLICK,this.OnCancel,false,0,true);
                     §§push(this.m_gui);
                     if(_loc1_ && _loc2_)
                     {
                        break;
                     }
                     §§pop().yes.addEventListener(MouseEvent.CLICK,this.OnOk,false,0,true);
                     if(!(_loc2_ || _loc1_))
                     {
                        break loop0;
                     }
                  }
               }
               §§push(this.m_gui);
               if(!(_loc1_ && Boolean(this)))
               {
                  §§pop().no.addEventListener(MouseEvent.CLICK,this.OnCancel,false,0,true);
                  m_container.addChild(this.m_gui);
                  §§push(this.m_gui);
               }
               break;
            }
            §§pop().alpha = 0;
            break;
         }
         MainTimer.Instance().AddHandler(this);
      }
      
      protected function OnOk(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            this.clicked = "ok";
            while(true)
            {
               if(!_loc2_)
               {
                  if(this.m_ok == null)
                  {
                     break;
                  }
                  if(!(_loc3_ || Boolean(param1)))
                  {
                     break;
                  }
               }
               this.m_ok();
               break;
            }
         }
      }
      
      protected function OnCancel(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || Boolean(this))
            {
               this.clicked = "cancel";
               if(!_loc2_)
               {
                  if(this.m_cancel == null)
                  {
                     break;
                  }
                  if(_loc2_)
                  {
                     break;
                  }
               }
            }
            this.m_cancel();
            break;
         }
      }
      
      public function OnMainTimer(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     if(_loc3_)
                     {
                        if(this.clicked == null)
                        {
                           §§push(this.m_gui);
                           break;
                        }
                        if(_loc3_ || _loc2_)
                        {
                           §§push(this.m_gui);
                           if(_loc2_)
                           {
                              break loop2;
                           }
                           §§push(this.m_gui.alpha - param1 * 5);
                           if(!_loc3_)
                           {
                              break loop1;
                           }
                           §§pop().alpha = §§pop();
                           if(!(_loc3_ || _loc2_))
                           {
                              break loop0;
                           }
                        }
                     }
                     §§push(this.m_gui);
                     if(!_loc2_)
                     {
                        break loop2;
                     }
                     break;
                  }
                  §§push(Utils.AdvanceNumber(this.m_gui.alpha,1,param1 * 5));
                  break loop1;
               }
               if(§§pop().alpha > 0)
               {
                  break loop0;
               }
               if(!_loc3_)
               {
                  break loop0;
               }
               m_parent.PopDialog(this);
               if(!_loc2_)
               {
                  break loop0;
               }
               §§goto(addr00b3);
            }
            §§pop().alpha = §§pop();
            §§goto(addr00b3);
         }
         addr00b3:
      }
      
      override protected function DestroyControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc1_)
            {
               MainTimer.Instance().RemoveHandler(this);
               if(_loc2_)
               {
                  this.m_gui.parent.removeChild(this.m_gui);
                  if(_loc1_ && Boolean(this))
                  {
                     break;
                  }
               }
            }
            this.m_gui = null;
            break;
         }
      }
   }
}

