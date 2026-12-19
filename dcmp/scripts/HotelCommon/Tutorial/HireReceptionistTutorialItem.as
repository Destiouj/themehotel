package HotelCommon.Tutorial
{
   import Hotel.Objects.Tutorial_02;
   import HotelCommon.GUI.HireWindow;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.Modes.HireMode;
   
   public class HireReceptionistTutorialItem extends TutorialItem
   {
      
      public function HireReceptionistTutorialItem(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            super(param1);
         }
      }
      
      override public function WantsActivation() : Boolean
      {
         return true;
      }
      
      override protected function GetGUIClass() : Class
      {
         return Tutorial_02;
      }
      
      private function IsReceptionistChoosen() : Boolean
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:HireMode = m_gameLogic.GetCurrentMode() as HireMode;
         while(true)
         {
            if(_loc2_)
            {
               if(_loc1_ != null)
               {
                  if(_loc2_)
                  {
                     §§push(_loc1_.GetEntity().GetTemplate().GetFriendlyName() == "Receptionist");
                     if(!_loc3_)
                     {
                        return §§pop();
                     }
                     break;
                  }
               }
            }
            return false;
         }
         return §§pop();
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         §§push(this.IsReceptionistChoosen());
         if(!_loc4_)
         {
            §§push(Boolean(§§pop()));
         }
         var _loc2_:* = §§pop();
         var _loc3_:HireWindow = m_gameLogic.GetGUI().GetDialog() as HireWindow;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc5_)
               {
                  §§push(_loc2_);
                  if(_loc4_)
                  {
                     break;
                  }
                  if(§§pop())
                  {
                     if(_loc4_)
                     {
                        break loop0;
                     }
                     m_gui.tutorial_text.gotoAndStop(3);
                     if(_loc5_)
                     {
                     }
                     m_gui.field_01.visible = _loc3_ == null && !_loc2_;
                     addr0098:
                     if(_loc4_)
                     {
                        break loop0;
                     }
                  }
                  else
                  {
                     m_gui.tutorial_text.gotoAndStop(_loc3_ == null ? 1 : 2);
                     if(_loc5_ || Boolean(_loc3_))
                     {
                        §§goto(addr0098);
                     }
                  }
               }
               m_gui.field_02.visible = _loc3_ != null;
               break loop0;
            }
            return §§pop();
         }
         §§push(m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Receptionist").length > 0);
         break loop1;
      }
   }
}

