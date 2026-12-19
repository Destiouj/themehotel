package HotelCommon.Tutorial
{
   import Hotel.Objects.Tutorial_03;
   import HotelCommon.GUI.BuildWindow;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.Modes.BuildMode;
   
   public class BuildRoomsTutorialItem extends TutorialItem
   {
      
      public function BuildRoomsTutorialItem(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            super(param1);
         }
      }
      
      override public function WantsActivation() : Boolean
      {
         var _loc1_:int = int(m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Room").length);
         return _loc1_ < 2;
      }
      
      override protected function GetGUIClass() : Class
      {
         return Tutorial_03;
      }
      
      override public function OnDeactivate() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            m_gameLogic.HideTutorial();
         }
      }
      
      private function IsRoomChoosen() : Boolean
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:BuildMode = m_gameLogic.GetCurrentMode() as BuildMode;
         while(true)
         {
            if(_loc2_ || _loc2_)
            {
               if(_loc1_ != null)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr004b:
                     §§push(_loc1_.GetEntity().GetTemplate().GetFriendlyName() == "Room");
                     if(!_loc3_)
                     {
                        return §§pop();
                     }
                     break;
                  }
               }
               §§push(false);
               break;
            }
            §§goto(addr004b);
         }
         return §§pop();
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:int = int(m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Room").length);
         §§push(this.IsRoomChoosen());
         if(!_loc5_)
         {
            §§push(Boolean(§§pop()));
         }
         var _loc3_:* = §§pop();
         if(_loc6_)
         {
            m_gui.tutorial_text.gotoAndStop(_loc2_ >= 2 ? 2 : 1);
         }
         var _loc4_:BuildWindow = m_gameLogic.GetGUI().GetDialog() as BuildWindow;
         loop0:
         while(true)
         {
            if(!(_loc5_ && Boolean(this)))
            {
               m_gui.field_01.visible = _loc4_ == null && !_loc3_;
               if(!(_loc6_ || Boolean(param1)))
               {
                  break;
               }
            }
            m_gui.field_02.visible = _loc4_ != null && _loc4_.GetActiveSubWindow() != "sub_rooms";
            if(_loc6_)
            {
               m_gui.field_03.visible = _loc4_ != null && _loc4_.GetActiveSubWindow() == "sub_rooms";
               if(_loc6_)
               {
                  while(true)
                  {
                     §§push(_loc2_ >= 2);
                     if(_loc6_ || Boolean(param1))
                     {
                        var _temp_8:* = §§pop();
                        §§push(_temp_8);
                        if(!_temp_8)
                        {
                           break;
                        }
                        if(!_loc5_)
                        {
                           §§pop();
                           break loop0;
                        }
                     }
                     addr0130:
                     §§push(!§§pop());
                     break;
                  }
                  §§goto(addr0131);
               }
            }
            break;
         }
         §§push(m_gameLogic.GetCurrentMode() is BuildMode);
         if(!_loc5_)
         {
            §§goto(addr0130);
         }
         addr0131:
         return §§pop();
      }
   }
}

