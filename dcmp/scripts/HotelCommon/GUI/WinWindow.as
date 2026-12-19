package HotelCommon.GUI
{
   import FGKit.AppStates.StateManager;
   import FGKit.Application;
   import FGKit.MainTimer;
   import FGKit.Utils;
   import Hotel.Objects.Win_Window;
   import HotelCommon.HotelGameLogic;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class WinWindow extends Window
   {
      
      private var m_gui:Win_Window;
      
      private var m_gameLogic:HotelGameLogic;
      
      public function WinWindow(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_ || Boolean(_loc3_))
            {
               super();
               if(!(_loc2_ || _loc2_))
               {
                  break;
               }
            }
            this.m_gameLogic = param1;
            break;
         }
      }
      
      override protected function CreateControls() : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_)
            {
               this.m_gui = new Win_Window();
               if(_loc2_)
               {
                  break;
               }
            }
            m_container.addChild(this.m_gui);
            break;
         }
         §§push(this.m_gameLogic.GetGameStatus().stars);
         if(!_loc2_)
         {
            §§push(int(§§pop()));
         }
         var _loc1_:* = §§pop();
         loop1:
         while(true)
         {
            if(!_loc2_)
            {
               §§push(this.m_gui);
               if(_loc2_)
               {
                  break;
               }
               §§pop().stars.gotoAndStop(_loc1_ + 1);
            }
            while(true)
            {
               §§push(this.m_gui);
               if(_loc3_)
               {
                  §§pop().name_htl.text = this.m_gameLogic.GetGameStatus().hotelName;
                  if(_loc2_)
                  {
                     break;
                  }
                  §§push(this.m_gui);
                  if(!(_loc3_ || Boolean(_loc1_)))
                  {
                     break loop1;
                  }
               }
               §§pop().date.text = "Since " + this.m_gameLogic.GetGameStatus().winDate.fullYear.toString();
               break;
            }
            §§push(this.m_gui);
            if(_loc3_)
            {
               break;
            }
            §§pop().no_btn.addEventListener(MouseEvent.CLICK,this.OnNoClicked,false,0,true);
            addr00f4:
            this.m_gui.alpha = 0;
            MainTimer.Instance().AddHandler(this);
            return;
            addr00d3:
         }
         §§pop().continue_btn.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
         §§push(this.m_gui);
         if(!_loc2_)
         {
            §§goto(addr00d3);
         }
         §§goto(addr00f4);
      }
      
      public function OnMainTimer(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(param1))
         {
            this.m_gui.alpha = Utils.AdvanceNumber(this.m_gui.alpha,1,param1 * 2);
         }
      }
      
      private function OnNoClicked(param1:Event) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(!_loc4_)
         {
            (Application.Instance()["GetStateManager"]() as StateManager).SetCurrentState("mainmenu",null);
         }
      }
      
      override protected function DestroyControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            MainTimer.Instance().RemoveHandler(this);
            while(true)
            {
               if(_loc2_)
               {
                  this.m_gui.parent.removeChild(this.m_gui);
                  if(!_loc2_)
                  {
                     break;
                  }
               }
               this.m_gui = null;
               break;
            }
         }
      }
   }
}

