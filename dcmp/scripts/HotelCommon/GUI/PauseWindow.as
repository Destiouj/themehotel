package HotelCommon.GUI
{
   import FGKit.AppStates.StateManager;
   import FGKit.Application;
   import Hotel.LoadWindow;
   import Hotel.Objects.Pause_Window;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.SponsorLink;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class PauseWindow extends Window
   {
      
      private var m_gui:Pause_Window;
      
      private var m_gameLogic:HotelGameLogic;
      
      public function PauseWindow(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(param1))
         {
            super();
            if(_loc2_)
            {
               this.m_gameLogic = param1;
            }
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
            if(!(_loc2_ && Boolean(this)))
            {
               this.m_gui = new Pause_Window();
               if(_loc1_ || Boolean(this))
               {
                  while(true)
                  {
                     §§push(this.m_gui);
                     if(_loc1_)
                     {
                        §§pop().exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
                        if(_loc2_ && Boolean(_loc2_))
                        {
                           break;
                        }
                        while(true)
                        {
                           §§push(this.m_gui);
                           if(_loc1_)
                           {
                              §§pop().continue_btn.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
                              §§push(this.m_gui);
                              if(!_loc1_)
                              {
                                 break;
                              }
                           }
                           §§pop().main_menu_btn.addEventListener(MouseEvent.CLICK,this.OnMainMenuClick,false,0,true);
                           if(!_loc2_)
                           {
                              §§push(this.m_gui);
                              break;
                           }
                           break loop0;
                        }
                     }
                     §§pop().load_game_btn.addEventListener(MouseEvent.CLICK,this.OnLoadClick,false,0,true);
                     if(_loc1_)
                     {
                        break;
                     }
                     break loop0;
                  }
               }
               SponsorLink.Attach(this.m_gui.more_games);
               if(_loc2_)
               {
                  break;
               }
            }
            m_container.addChild(this.m_gui);
            break;
         }
      }
      
      private function OnMainMenuClick(param1:Event) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(_loc3_)
         {
            (Application.Instance()["GetStateManager"]() as StateManager).SetCurrentState("mainmenu",null);
         }
      }
      
      private function OnLoadClick(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || _loc2_)
         {
            this.m_gameLogic.GetGUI().SetDialog(new LoadWindow());
         }
      }
      
      override protected function DestroyControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc1_))
         {
            this.m_gui.parent.removeChild(this.m_gui);
            if(_loc2_ || _loc1_)
            {
               this.m_gui = null;
            }
         }
      }
   }
}

