package HotelCommon.Tutorial
{
   import Hotel.Objects.Tutorial_07;
   import HotelCommon.HotelGameLogic;
   
   public class BuildMoreRoomsTutorialItem extends TutorialItem
   {
      
      public function BuildMoreRoomsTutorialItem(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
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
         return Tutorial_07;
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(!(_loc2_ && _loc2_))
            {
               if(m_gameLogic.GetWorldQuery().GetGuestRooms().length < 15)
               {
                  loop1:
                  while(true)
                  {
                     loop2:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(m_gameLogic.GetWorldQuery().GetTotalGuestsCount() >= 3);
                           if(_loc3_ || _loc2_)
                           {
                              var _temp_4:* = §§pop();
                              §§push(_temp_4);
                              §§push(_temp_4);
                              if(_loc2_)
                              {
                                 break;
                              }
                              if(!§§pop())
                              {
                                 if(_loc2_ && _loc3_)
                                 {
                                    break loop0;
                                 }
                                 §§pop();
                                 if(_loc2_)
                                 {
                                    break loop2;
                                 }
                                 §§push(m_gameLogic.GetWorldQuery().GetGuestRooms().length >= 10);
                                 if(_loc2_)
                                 {
                                    break loop1;
                                 }
                              }
                           }
                           var _temp_6:* = §§pop();
                           §§push(_temp_6);
                           §§push(_temp_6);
                           break;
                        }
                        if(§§pop())
                        {
                           if(!(_loc2_ && Boolean(this)))
                           {
                              break loop1;
                           }
                        }
                        break loop0;
                     }
                  }
                  §§pop();
                  break loop2;
               }
               if(!_loc2_)
               {
                  §§push(true);
                  if(!_loc2_)
                  {
                     return §§pop();
                  }
                  break;
               }
            }
            break loop2;
         }
         return §§pop();
      }
   }
}

