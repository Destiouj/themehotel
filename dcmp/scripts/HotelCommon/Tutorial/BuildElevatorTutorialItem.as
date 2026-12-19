package HotelCommon.Tutorial
{
   import FGKit.World.Entity;
   import Hotel.Objects.Tutorial_04;
   import HotelCommon.GUI.BuildWindow;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.Modes.BuildMode;
   
   public class BuildElevatorTutorialItem extends TutorialItem
   {
      
      public function BuildElevatorTutorialItem(param1:HotelGameLogic)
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
         return Tutorial_04;
      }
      
      private function IsElevatorChoosen() : Boolean
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         var _loc1_:BuildMode = m_gameLogic.GetCurrentMode() as BuildMode;
         while(true)
         {
            if(_loc3_)
            {
               if(_loc1_ != null)
               {
                  if(!_loc2_)
                  {
                     §§push(_loc1_.GetEntity().GetTemplate().GetFriendlyName() == "Elevator");
                     if(!_loc2_)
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
      
      private function GetHighestElevator() : int
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc3_:Entity = null;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         var _loc1_:* = 0;
         var _loc2_:Vector.<Entity> = m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Elevator");
         loop0:
         for each(_loc3_ in _loc2_)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop3:
                  while(true)
                  {
                     loop4:
                     while(true)
                     {
                        loop5:
                        while(true)
                        {
                           while(true)
                           {
                              if(!_loc9_)
                              {
                                 §§push(m_gameLogic.GetWorldQuery().GetRoomBottomFloor(_loc3_));
                                 if(!(_loc8_ || Boolean(_loc1_)))
                                 {
                                    break;
                                 }
                                 _loc4_ = §§pop();
                                 if(!_loc9_)
                                 {
                                    §§push(m_gameLogic.GetWorldQuery().GetRoomTopFloor(_loc3_));
                                    if(_loc9_ && Boolean(_loc2_))
                                    {
                                       break loop5;
                                    }
                                    _loc5_ = §§pop();
                                    if(_loc8_ || Boolean(_loc1_))
                                    {
                                       §§push(_loc4_);
                                       if(_loc9_)
                                       {
                                          break loop4;
                                       }
                                       §§push(1);
                                       if(!_loc8_)
                                       {
                                          break loop3;
                                       }
                                       §§push(§§pop() == §§pop());
                                       if(_loc8_ || Boolean(_loc1_))
                                       {
                                          var _temp_5:* = §§pop();
                                          §§push(_temp_5);
                                          if(!_temp_5)
                                          {
                                             break loop2;
                                          }
                                          if(!_loc8_)
                                          {
                                             break loop2;
                                          }
                                       }
                                       §§pop();
                                       if(_loc9_ && Boolean(_loc2_))
                                       {
                                          break loop1;
                                       }
                                    }
                                 }
                              }
                              §§push(_loc5_);
                              if(!(_loc9_ && Boolean(_loc3_)))
                              {
                                 break loop4;
                              }
                              break loop5;
                           }
                           §§goto(addr0113);
                        }
                        §§goto(addr0112);
                     }
                     §§push(_loc1_);
                     break;
                  }
                  §§push(§§pop() > §§pop());
                  break;
               }
               if(§§pop())
               {
                  if(!_loc9_)
                  {
                     break;
                  }
               }
               continue loop0;
            }
            addr0113:
            §§push(_loc5_);
            if(_loc8_)
            {
               addr0112:
               §§push(int(§§pop()));
            }
            _loc1_ = §§pop();
         }
         return _loc1_;
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         §§push(this.GetHighestElevator());
         if(!_loc6_)
         {
            §§push(int(§§pop()));
         }
         var _loc2_:* = §§pop();
         §§push(this.IsElevatorChoosen());
         if(!_loc6_)
         {
            §§push(Boolean(§§pop()));
         }
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc5_ || Boolean(this))
            {
               if(!_loc3_)
               {
                  m_gui.tutorial_text.gotoAndStop(1);
                  break;
               }
               if(!(_loc6_ && Boolean(param1)))
               {
                  m_gui.tutorial_text.gotoAndStop(_loc2_ > 0 ? 3 : 2);
                  if(_loc6_)
                  {
                     break;
                  }
               }
            }
            break;
         }
         var _loc4_:BuildWindow = m_gameLogic.GetGUI().GetDialog() as BuildWindow;
         while(true)
         {
            if(!_loc6_)
            {
               m_gui.field_01.visible = _loc4_ == null && !_loc3_;
               if(_loc5_)
               {
                  m_gui.field_02.visible = _loc4_ != null && _loc4_.GetActiveSubWindow() != "sub_elevator";
                  if(_loc6_ && Boolean(param1))
                  {
                     break;
                  }
               }
            }
            m_gui.field_03.visible = _loc4_ != null && _loc4_.GetActiveSubWindow() == "sub_elevator";
            break;
         }
         return _loc2_ > 1;
      }
   }
}

