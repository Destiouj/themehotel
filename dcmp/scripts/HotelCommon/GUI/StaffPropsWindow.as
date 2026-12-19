package HotelCommon.GUI
{
   import FGKit.Tracker.Tracker;
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   import FGKit.World.Entity;
   import Hotel.Objects.Properties_Staff_Window;
   import HotelCommon.Config;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.MechanicBehaviour;
   import HotelCommon.Modes.SelectMode;
   import HotelCommon.WorkerBeaviour;
   import flash.events.MouseEvent;
   
   public class StaffPropsWindow extends Window
   {
      
      private var m_gui:Properties_Staff_Window;
      
      private var m_entity:Entity;
      
      private var m_gameLogic:HotelGameLogic;
      
      public function StaffPropsWindow(param1:Entity, param2:HotelGameLogic)
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         while(true)
         {
            if(_loc3_)
            {
               super();
               if(_loc4_ && Boolean(param1))
               {
                  break;
               }
            }
            this.m_entity = param1;
            if(_loc3_)
            {
               break;
            }
            §§goto(addr0051);
         }
         this.m_gameLogic = param2;
         addr0051:
      }
      
      override protected function CreateControls() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(!_loc3_)
                  {
                     this.m_gui = new Properties_Staff_Window();
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§push(this.m_gui);
                        if(_loc3_)
                        {
                           break;
                        }
                        §§pop().exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
                        if(!_loc4_)
                        {
                           break loop1;
                        }
                        m_container.addChild(this.m_gui);
                        if(_loc3_ && Boolean(_loc1_))
                        {
                           break loop0;
                        }
                     }
                  }
                  §§push(this.m_gui);
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     §§pop().title.text = Config.entityNames[this.m_entity.GetTemplate().GetFriendlyName()];
                     if(_loc4_)
                     {
                        break loop0;
                     }
                     break loop1;
                  }
                  break;
               }
               §§goto(addr009d);
            }
            var _loc1_:Behaviour = this.m_entity.GetBehaviourByClass(WorkerBeaviour);
            var _loc2_:Date = new Date();
            while(true)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc2_.setTime(_loc1_.GetNumberPropertyValue("hireDate"));
                  §§push(this.m_gui);
                  if(!_loc4_)
                  {
                     break;
                  }
                  §§pop().delete_btn.visible = !_loc1_.GetBoolPropertyValue("fired");
               }
               §§push(this.m_gui);
               if(!(_loc3_ && _loc3_))
               {
                  §§pop().hired.text = "Hired: " + Utils.FormatDate(_loc2_);
                  if(_loc4_)
                  {
                     §§push(this.m_gui);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§pop().salary.text = "Salary: $ " + Config.keepCosts[this.m_entity.GetTemplate().GetFriendlyName()];
                        §§push(this.m_gui);
                     }
                     break;
                  }
                  §§goto(addr0184);
               }
               break;
            }
            §§pop().description.text = Config.staffDescriptions[this.m_entity.GetTemplate().GetFriendlyName()];
            this.Refresh();
            addr0184:
            return;
         }
         addr009d:
         this.m_gui.delete_btn.addEventListener(MouseEvent.CLICK,this.OnDeleteClick,false,0,true);
         break loop1;
      }
      
      private function Refresh() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:MechanicBehaviour = this.m_entity.GetBehaviourByClass(MechanicBehaviour) as MechanicBehaviour;
         if(_loc2_ || Boolean(_loc1_))
         {
            if(_loc1_ != null)
            {
               if(!_loc3_)
               {
                  this.m_gui.hired.text = "Busy: " + int(100 * _loc1_.GetLoad()) + "%";
               }
            }
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && _loc3_))
         {
            this.Refresh();
         }
      }
      
      private function OnDeleteClick(param1:MouseEvent) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               this.m_entity.GetBehaviourByClass(WorkerBeaviour).SetBoolPropertyValue("fired",true);
               if(_loc2_)
               {
                  break;
               }
            }
            Tracker.Message("Fired " + this.m_entity.GetTemplate().GetFriendlyName());
            if(_loc3_)
            {
               (this.m_gameLogic.GetCurrentMode() as SelectMode).SelectNothing();
            }
            break;
         }
      }
      
      override protected function DestroyControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || _loc1_)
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

