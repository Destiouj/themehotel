package Hotel.AppStates
{
   import FGKit.AppStates.AppState;
   import FGKit.MainWindow;
   import Hotel.Application;
   import Hotel.Objects.Preloader;
   import Hotel.Objects.Sound_Window;
   import HotelCommon.Music;
   import HotelCommon.Sounds;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class StartupState extends AppState
   {
      
      private var m_gui:Sound_Window;
      
      private var m_back:Preloader;
      
      public function StartupState()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function OnEnter(param1:Object) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:MainWindow = Application.Instance().GetMainWindow();
         this.m_back = new Preloader();
         _loc2_.addChild(this.m_back);
         this.m_back.loading_bar.visible = false;
         this.m_gui = new Sound_Window();
         _loc2_.addChild(this.m_gui);
         §§push(this.m_gui);
         if(!_loc4_)
         {
            §§pop().y = 70;
            §§push(this.m_gui);
            if(!(_loc4_ && Boolean(this)))
            {
               §§pop().sound_yes.addEventListener(MouseEvent.CLICK,this.OnYesClick,false,0,true);
               §§push(this.m_gui);
            }
         }
         §§pop().sound_no.addEventListener(MouseEvent.CLICK,this.OnNoClick,false,0,true);
      }
      
      private function Start() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || Boolean(_loc2_))
         {
            Application.Instance().GetStateManager().SetCurrentState("splash",null);
         }
      }
      
      private function OnYesClick(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(_loc3_)))
         {
            this.Start();
         }
      }
      
      private function OnNoClick(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc2_)
            {
               Sounds.SetEnabled(false);
               if(!_loc3_)
               {
                  break;
               }
            }
            Music.Instance().SetEnabled(false);
            if(!(_loc2_ && Boolean(param1)))
            {
               break;
            }
            §§goto(addr0059);
         }
         this.Start();
         addr0059:
      }
      
      override public function OnLeave() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || _loc2_)
            {
               this.m_gui.parent.removeChild(this.m_gui);
               if(_loc1_ && _loc1_)
               {
                  break;
               }
            }
            this.m_gui = null;
            if(!(_loc1_ && Boolean(this)))
            {
               this.m_back.parent.removeChild(this.m_back);
               if(_loc2_)
               {
                  break;
               }
            }
            §§goto(addr0079);
         }
         this.m_back = null;
         addr0079:
      }
   }
}

