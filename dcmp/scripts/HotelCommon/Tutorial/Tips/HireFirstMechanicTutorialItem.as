package HotelCommon.Tutorial.Tips
{
   import Hotel.Objects.Tip_02;
   import HotelCommon.BreakableBehaviour;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.Tutorial.TutorialItem;
   
   public class HireFirstMechanicTutorialItem extends TutorialItem
   {
      
      public function HireFirstMechanicTutorialItem(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            super(param1);
         }
      }
      
      override public function WantsActivation() : Boolean
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc1_:BreakableBehaviour = null;
         var _loc2_:* = 0;
         loop2:
         while(true)
         {
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               loop3:
               while(true)
               {
                  if(m_gameLogic.GetGUI().HasDialog())
                  {
                     if(_loc5_)
                     {
                        addr003e:
                        §§push(false);
                        if(!(_loc6_ && Boolean(_loc2_)))
                        {
                           return §§pop();
                        }
                        break loop2;
                     }
                     break;
                  }
                  if(m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Mechanic").length != 0)
                  {
                     if(!_loc6_)
                     {
                        break;
                     }
                  }
                  var _loc3_:int = 0;
                  var _loc4_:* = m_gameLogic.GetWorldQuery().GetBreakableRooms();
                  while(true)
                  {
                     loop0:
                     for each(_loc1_ in _loc4_)
                     {
                        if(!_loc6_)
                        {
                           §§push(0);
                           if(!_loc6_)
                           {
                              _loc2_ = §§pop();
                              if(!_loc5_)
                              {
                                 continue;
                              }
                              while(true)
                              {
                              }
                              break loop3;
                              addr00f9:
                           }
                           if(§§pop() < _loc1_.GetBreakPositions().length)
                           {
                              §§push(_loc1_.IsBroken(_loc2_));
                              if(!_loc6_)
                              {
                                 while(true)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc5_ || Boolean(this))
                                       {
                                          break;
                                       }
                                    }
                                    _loc2_++;
                                    if(!(_loc5_ || Boolean(_loc2_)))
                                    {
                                       continue loop0;
                                    }
                                    §§goto(addr00f9);
                                 }
                                 §§push(true);
                              }
                              break;
                           }
                        }
                     }
                     return false;
                  }
                  return §§pop();
                  break;
               }
               §§push(false);
               break;
            }
            §§goto(addr003e);
         }
         return §§pop();
      }
      
      override protected function GetGUIClass() : Class
      {
         return Tip_02;
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         return m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Mechanic").length > 0;
      }
   }
}

