package HotelCommon.GUI
{
   import FGKit.World.Entity;
   import Hotel.Objects.Properties_Reception_Window;
   import HotelCommon.Config;
   import HotelCommon.CorridorManager;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.ReceptionBehaviour;
   import HotelCommon.Sounds;
   import flash.events.MouseEvent;
   
   public class ReceptionPropsWindow extends Window
   {
      
      private var m_gui:Properties_Reception_Window;
      
      private var m_room:Entity;
      
      private var m_gameLogic:HotelGameLogic;
      
      public function ReceptionPropsWindow(param1:Entity, param2:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!(_loc3_ && Boolean(param2)))
         {
            super();
            if(_loc4_)
            {
               this.m_room = param1;
               if(_loc4_ || Boolean(param1))
               {
                  this.m_gameLogic = param2;
               }
            }
         }
      }
      
      override protected function CreateControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         this.m_gui = new Properties_Reception_Window();
         loop0:
         while(true)
         {
            while(true)
            {
               §§push(this.m_gui);
               if(!_loc1_)
               {
                  §§pop().exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
                  if(_loc1_)
                  {
                     break;
                  }
                  m_container.addChild(this.m_gui);
                  if(!(_loc2_ || _loc2_))
                  {
                     break;
                  }
                  §§push(this.m_gui);
                  if(!_loc2_)
                  {
                     break loop0;
                  }
               }
               §§pop().title.text = Config.entityNames[this.m_room.GetTemplate().GetFriendlyName()];
               §§goto(addr00a6);
            }
            this.Refresh();
            addr00a6:
            if(!_loc1_)
            {
               §§push(this.m_gui);
               break;
            }
            return;
         }
         §§pop().delete_btn.addEventListener(MouseEvent.CLICK,this.OnDeleteClick,false,0,true);
         break loop1;
      }
      
      private function Refresh() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc1_)
               {
                  §§push(this.m_gui);
                  if(_loc1_)
                  {
                     break;
                  }
                  §§pop().description.text = Config.roomDescriptions[this.m_room.GetTemplate().GetFriendlyName()];
                  if(_loc1_ && _loc2_)
                  {
                     break loop0;
                  }
                  §§push(this.m_gui);
                  if(_loc1_ && Boolean(this))
                  {
                     break;
                  }
                  §§pop().keeping.text = "Keep expense: $ " + Config.keepCosts[this.m_room.GetTemplate().GetFriendlyName()];
                  if(!(_loc2_ || _loc2_))
                  {
                     break loop0;
                  }
               }
               §§push(this.m_gui);
               break;
            }
            §§pop().served.text = "Guests served: " + this.m_room.GetBehaviourByClass(ReceptionBehaviour).GetIntPropertyValue("guestsServed");
            break;
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(param1))
         {
            this.Refresh();
         }
      }
      
      private function OnDeleteClick(param1:MouseEvent) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(this))
         {
            CorridorManager.DestroyEntity(this.m_gameLogic,this.m_room);
            if(_loc3_)
            {
               Sounds.PlayDestroy();
            }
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
            if(_loc2_)
            {
               this.m_gui = null;
            }
         }
      }
   }
}

