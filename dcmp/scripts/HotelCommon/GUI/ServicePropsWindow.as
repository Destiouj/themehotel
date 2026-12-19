package HotelCommon.GUI
{
   import FGKit.World.Entity;
   import Hotel.Objects.Properties_Service_Window;
   import HotelCommon.Config;
   import HotelCommon.CorridorManager;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.ServiceBehaviour;
   import HotelCommon.Sounds;
   import flash.events.MouseEvent;
   
   public class ServicePropsWindow extends Window
   {
      
      private var m_gui:Properties_Service_Window;
      
      private var m_room:Entity;
      
      private var m_gameLogic:HotelGameLogic;
      
      public function ServicePropsWindow(param1:Entity, param2:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_ || Boolean(param1))
         {
            super();
            if(_loc4_ || Boolean(this))
            {
               this.m_room = param1;
               if(!(_loc3_ && Boolean(param2)))
               {
                  this.m_gameLogic = param2;
               }
            }
         }
      }
      
      override protected function CreateControls() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            this.m_gui = new Properties_Service_Window();
            §§push(this.m_gui);
            if(_loc1_)
            {
               §§pop().exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
               m_container.addChild(this.m_gui);
               §§push(this.m_gui);
               if(!(_loc2_ && Boolean(_loc2_)))
               {
                  §§pop().title.text = Config.entityNames[this.m_room.GetTemplate().GetFriendlyName()];
                  §§push(this.m_gui);
               }
            }
            §§pop().delete_btn.addEventListener(MouseEvent.CLICK,this.OnDeleteClick,false,0,true);
            if(_loc1_)
            {
               this.Refresh();
            }
         }
      }
      
      private function Refresh() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:ServiceBehaviour = this.m_room.GetBehaviourByClass(ServiceBehaviour) as ServiceBehaviour;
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
                     §§push(this.m_gui);
                     if(!(_loc3_ && Boolean(_loc3_)))
                     {
                        §§pop().description.text = Config.roomDescriptions[this.m_room.GetTemplate().GetFriendlyName()];
                        §§push(this.m_gui);
                        if(!_loc2_)
                        {
                           break;
                        }
                        §§pop().keeping.text = "Keep expense: $ " + Config.keepCosts[this.m_room.GetTemplate().GetFriendlyName()];
                        if(!_loc2_)
                        {
                           break loop2;
                        }
                        §§push(this.m_gui);
                        if(_loc2_)
                        {
                           §§pop().income_by_guest.text = "Service price: $ " + Config.GetServicePrice(this.m_room.GetTemplate().GetFriendlyName());
                           if(_loc3_ && Boolean(_loc3_))
                           {
                              break loop1;
                           }
                           §§push(this.m_gui);
                           if(!(_loc2_ || Boolean(_loc1_)))
                           {
                              break loop0;
                           }
                        }
                     }
                     §§pop().served.text = "Guests served: " + _loc1_.GetIntPropertyValue("guestsServed");
                     if(_loc2_ || _loc2_)
                     {
                        break loop1;
                     }
                     §§goto(addr00fd);
                  }
                  §§goto(addr00ed);
               }
               §§goto(addr012c);
            }
            §§push(this.m_gui);
            if(_loc2_ || _loc2_)
            {
               addr00ed:
               §§pop().income_last_month.text = "Prev month income: $ " + _loc1_.GetIntPropertyValue("prevMonthIncome");
               addr00fd:
               §§push(this.m_gui);
            }
            break;
         }
         §§pop().occupancy_last_month.text = "Prev month load: " + int(100 * _loc1_.GetNumberPropertyValue("prevMonthLoad")) + "%";
         addr012c:
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.Refresh();
         }
      }
      
      private function OnDeleteClick(param1:MouseEvent) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(param1)))
         {
            CorridorManager.DestroyEntity(this.m_gameLogic,this.m_room);
            if(_loc2_)
            {
               Sounds.PlayDestroy();
            }
         }
      }
      
      override protected function DestroyControls() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            this.m_gui.parent.removeChild(this.m_gui);
            if(_loc1_)
            {
               this.m_gui = null;
            }
         }
      }
   }
}

