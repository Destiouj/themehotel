package HotelCommon.Tutorial
{
   import Hotel.Objects.Tutorial_01;
   import HotelCommon.GUI.BuildWindow;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.Modes.BuildMode;
   
   public class BuildReceptionTutorialItem extends TutorialItem
   {
      
      public function BuildReceptionTutorialItem(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(this)))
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
         return Tutorial_01;
      }
      
      private function IsReceptionChoosen() : Boolean
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:BuildMode = m_gameLogic.GetCurrentMode() as BuildMode;
         while(true)
         {
            if(_loc2_)
            {
               if(_loc1_ != null)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     addr0043:
                     §§push(_loc1_.GetEntity().GetTemplate().GetFriendlyName() == "Reception");
                     if(_loc2_ || Boolean(this))
                     {
                        return §§pop();
                     }
                     break;
                  }
               }
               §§push(false);
               break;
            }
            §§goto(addr0043);
         }
         return §§pop();
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc2_:BuildWindow = m_gameLogic.GetGUI().GetDialog() as BuildWindow;
         §§push(this.IsReceptionChoosen());
         if(_loc5_ || Boolean(_loc3_))
         {
            §§push(Boolean(§§pop()));
         }
         var _loc3_:* = §§pop();
         §§push(_loc3_);
         if(_loc5_)
         {
            while(true)
            {
               if(§§pop())
               {
                  if(_loc5_ || Boolean(_loc2_))
                  {
                     m_gui.tutorial_text.gotoAndStop(3);
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        m_gui.field_01.visible = _loc2_ == null && !_loc3_;
                        addr00a8:
                     }
                     m_gui.field_02.visible = _loc2_ != null && _loc2_.GetActiveSubWindow() != "sub_service";
                     if(_loc4_)
                     {
                        break;
                     }
                  }
               }
               else
               {
                  m_gui.tutorial_text.gotoAndStop(_loc2_ == null ? 1 : 2);
                  if(_loc5_ || Boolean(param1))
                  {
                     §§goto(addr00a8);
                  }
               }
               m_gui.field_03.visible = _loc2_ != null && _loc2_.GetActiveSubWindow() == "sub_service";
               break;
            }
         }
         return §§pop();
      }
   }
}

