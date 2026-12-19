package HotelCommon.GUI
{
   import FGKit.World.Behaviour;
   import FGKit.World.Entity;
   import Hotel.Objects.Properties_Elevator_Window;
   import HotelCommon.Config;
   import HotelCommon.CorridorManager;
   import HotelCommon.ElevatorBehaviour;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.Modes.BuildElevatorMode;
   import HotelCommon.Sounds;
   import flash.events.MouseEvent;
   
   public class ElevatorPropsWindow extends Window
   {
      
      private var m_gui:Properties_Elevator_Window;
      
      private var m_room:Entity;
      
      private var m_gameLogic:HotelGameLogic;
      
      public function ElevatorPropsWindow(param1:Entity, param2:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(_loc4_)
            {
               super();
               if(_loc4_)
               {
                  this.m_room = param1;
                  if(_loc3_)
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
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            this.m_gui = new Properties_Elevator_Window();
         }
         while(true)
         {
            §§push(this.m_gui);
            if(_loc1_)
            {
               §§pop().exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
               m_container.addChild(this.m_gui);
               §§push(this.m_gui);
               if(_loc1_ || _loc1_)
               {
                  §§pop().title.text = Config.entityNames[this.m_room.GetTemplate().GetFriendlyName()];
                  if(_loc2_ && Boolean(_loc2_))
                  {
                     break;
                  }
                  §§push(this.m_gui);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§pop().delete_btn.addEventListener(MouseEvent.CLICK,this.OnDeleteClick,false,0,true);
                     §§push(this.m_gui);
                  }
               }
            }
            §§pop().expand_btn.addEventListener(MouseEvent.CLICK,this.OnExpandClick,false,0,true);
            break;
         }
      }
      
      private function Refresh() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:Behaviour = this.m_room.GetBehaviourByClass(ElevatorBehaviour);
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc2_ || Boolean(_loc3_))
               {
                  §§push(this.m_gui);
                  if(_loc3_ && Boolean(_loc3_))
                  {
                     break;
                  }
                  §§pop().description.text = Config.roomDescriptions[this.m_room.GetTemplate().GetFriendlyName()];
                  if(!_loc3_)
                  {
                     §§push(this.m_gui);
                     if(!(_loc2_ || Boolean(_loc3_)))
                     {
                        break;
                     }
                     §§pop().served.text = "Persons served: " + _loc1_.GetIntPropertyValue("guestsServed");
                     if(_loc3_ && Boolean(_loc3_))
                     {
                        break loop0;
                     }
                  }
               }
               §§push(this.m_gui);
               if(_loc2_)
               {
                  §§pop().capacity.text = "Max load: " + _loc1_.GetIntPropertyValue("maxLoad");
                  if(_loc2_)
                  {
                     §§push(this.m_gui);
                     break;
                  }
                  break loop0;
               }
               break;
            }
            §§pop().keeping.text = "Keep expense: $ " + Config.keepCosts[this.m_room.GetTemplate().GetFriendlyName()];
            break;
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc3_)
         {
            this.Refresh();
         }
      }
      
      private function OnDeleteClick(param1:MouseEvent) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && _loc2_))
         {
            CorridorManager.DestroyEntity(this.m_gameLogic,this.m_room);
            if(!_loc2_)
            {
               Sounds.PlayDestroy();
            }
         }
      }
      
      private function OnExpandClick(param1:MouseEvent) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:Entity = new Entity(this.m_room.GetTemplate());
         if(_loc3_ || _loc3_)
         {
            this.m_gameLogic.SetMode(new BuildElevatorMode(_loc2_));
         }
      }
      
      override protected function DestroyControls() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!_loc2_)
            {
               this.m_gui.parent.removeChild(this.m_gui);
               if(!_loc1_)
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

