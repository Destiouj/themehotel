package HotelCommon.GUI
{
   import FGKit.Tracker.Tracker;
   import FGKit.World.Entity;
   import Hotel.Objects.Properties_Room_Window;
   import HotelCommon.Config;
   import HotelCommon.CorridorManager;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.RoomBehaviour;
   import HotelCommon.Sounds;
   import flash.events.MouseEvent;
   
   public class RoomPropsWindow extends Window
   {
      
      private var m_gui:Properties_Room_Window;
      
      private var m_room:Entity;
      
      private var m_gameLogic:HotelGameLogic;
      
      public function RoomPropsWindow(param1:Entity, param2:HotelGameLogic)
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         while(true)
         {
            if(_loc3_)
            {
               super();
               if(_loc3_ || Boolean(this))
               {
                  this.m_room = param1;
                  if(!(_loc3_ || Boolean(param1)))
                  {
                     break;
                  }
               }
            }
            this.m_gameLogic = param2;
            break;
         }
      }
      
      override protected function CreateControls() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         this.m_gui = new Properties_Room_Window();
         while(true)
         {
            if(_loc1_ || Boolean(_loc2_))
            {
               while(true)
               {
                  §§push(this.m_gui);
                  if(!_loc2_)
                  {
                     §§pop().exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
                     m_container.addChild(this.m_gui);
                     §§push(this.m_gui);
                     if(_loc2_ && Boolean(this))
                     {
                        break;
                     }
                  }
                  §§pop().title.text = Config.entityNames[this.m_room.GetTemplate().GetFriendlyName()];
                  §§push(this.m_gui);
                  break;
               }
               §§pop().delete_btn.addEventListener(MouseEvent.CLICK,this.OnDeleteClick,false,0,true);
               if(!_loc1_)
               {
                  break;
               }
            }
            this.Refresh();
            break;
         }
      }
      
      private function Refresh() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(_loc1_)
               {
                  §§push(this.m_gui);
                  if(_loc2_ && Boolean(_loc2_))
                  {
                     break;
                  }
                  §§pop().description.text = Config.roomDescriptions[this.m_room.GetTemplate().GetFriendlyName()];
                  if(!(_loc1_ || _loc1_))
                  {
                     break loop0;
                  }
               }
               while(true)
               {
                  §§push(this.m_gui);
                  if(!_loc2_)
                  {
                     break loop1;
                  }
                  addr0086:
                  §§pop().per_night.text = "Stay price: $ " + Config.GetRoomPrice(this.m_room.GetTemplate().GetFriendlyName(),this.m_gameLogic);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(this.m_gui);
                     break;
                  }
                  break loop0;
               }
               §§pop().served.text = "Guests stayed: " + this.m_room.GetBehaviourByClass(RoomBehaviour).GetIntPropertyValue("guestsStayed");
               addr00b4:
               break loop0;
            }
            §§pop().keeping.text = "Keep expense: $ " + Config.keepCosts[this.m_room.GetTemplate().GetFriendlyName()];
            if(_loc2_)
            {
               break;
            }
            §§push(this.m_gui);
            if(!_loc2_)
            {
               §§goto(addr0086);
            }
            §§goto(addr00b4);
         }
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(param1))
         {
            this.Refresh();
         }
      }
      
      private function OnDeleteClick(param1:MouseEvent) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || _loc2_)
         {
            Tracker.Message("Destroyed from props " + this.m_room.GetTemplate().GetFriendlyName());
            while(true)
            {
               if(_loc2_ || _loc2_)
               {
                  CorridorManager.DestroyEntity(this.m_gameLogic,this.m_room);
                  if(_loc3_)
                  {
                     break;
                  }
               }
               Sounds.PlayDestroy();
               break;
            }
         }
      }
      
      override protected function DestroyControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || Boolean(this))
         {
            this.m_gui.parent.removeChild(this.m_gui);
            if(!_loc1_)
            {
               this.m_gui = null;
            }
         }
      }
   }
}

