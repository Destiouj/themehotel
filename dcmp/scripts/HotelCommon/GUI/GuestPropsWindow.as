package HotelCommon.GUI
{
   import FGKit.Utils;
   import FGKit.World.Entity;
   import Hotel.Objects.Properties_Guest_Window;
   import HotelCommon.Config;
   import HotelCommon.GuestBehaviour;
   import flash.events.MouseEvent;
   
   public class GuestPropsWindow extends Window
   {
      
      private var m_gui:Properties_Guest_Window;
      
      private var m_entity:Entity;
      
      public function GuestPropsWindow(param1:Entity)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            super();
            if(!_loc3_)
            {
               this.m_entity = param1;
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
            this.m_gui = new Properties_Guest_Window();
            loop0:
            while(true)
            {
               while(true)
               {
                  if(_loc1_)
                  {
                     §§push(this.m_gui);
                     if(!_loc1_)
                     {
                        break;
                     }
                     §§pop().exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
                     if(!_loc1_)
                     {
                        break loop0;
                     }
                  }
                  m_container.addChild(this.m_gui);
                  if(!_loc2_)
                  {
                     §§push(this.m_gui);
                     break;
                  }
               }
               §§pop().title.text = Config.entityNames[this.m_entity.GetTemplate().GetFriendlyName()];
               if(_loc1_)
               {
                  break;
               }
            }
            this.Refresh();
         }
      }
      
      private function Refresh() : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc1_:GuestBehaviour = this.m_entity.GetBehaviourByClass(GuestBehaviour) as GuestBehaviour;
         var _loc2_:Date = new Date();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(!_loc4_)
               {
                  _loc2_.setTime(_loc1_.GetNumberPropertyValue("checkinDate"));
                  while(true)
                  {
                     if(_loc3_)
                     {
                        §§push(this.m_gui);
                        if(!(_loc3_ || _loc3_))
                        {
                           break;
                        }
                        §§pop().check_in.text = "Checkin date: " + (_loc2_.fullYear > 1999 ? Utils.FormatDate(_loc2_) : "n/a");
                        if(_loc4_ && Boolean(this))
                        {
                           break loop0;
                        }
                     }
                     §§push(this.m_gui);
                     if(_loc3_)
                     {
                        §§pop().money.text = "Money spent: $ " + _loc1_.GetIntPropertyValue("moneySpent");
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           §§push(this.m_gui);
                           if(!_loc4_)
                           {
                              break;
                           }
                           break loop1;
                        }
                        break loop0;
                     }
                     break loop1;
                  }
                  §§pop().services.text = "Services used: " + _loc1_.GetIntPropertyValue("servicesUsed");
                  if(!_loc3_)
                  {
                     break loop0;
                  }
               }
               §§push(this.m_gui);
               break;
            }
            §§pop().lift_rides.text = "Lifts used: " + _loc1_.GetIntPropertyValue("liftsUsed");
            break;
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc2_)
         {
            this.Refresh();
         }
      }
      
      override protected function DestroyControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || _loc1_)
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

