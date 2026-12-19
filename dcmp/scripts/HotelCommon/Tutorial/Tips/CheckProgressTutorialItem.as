package HotelCommon.Tutorial.Tips
{
   import Hotel.Objects.Tip_09;
   import HotelCommon.GUI.BorrowWindow;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.StarChecker;
   import HotelCommon.Tutorial.TutorialItem;
   
   public class CheckProgressTutorialItem extends TutorialItem
   {
      
      public function CheckProgressTutorialItem(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && _loc2_))
         {
            super(param1);
         }
      }
      
      override public function WantsActivation() : Boolean
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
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
                     while(true)
                     {
                        if(_loc1_ || _loc1_)
                        {
                           §§push(m_gameLogic.GetGameStatus().stars == 0);
                           if(!_loc1_)
                           {
                              break;
                           }
                           var _temp_3:* = §§pop();
                           §§push(_temp_3);
                           §§push(_temp_3);
                           if(_loc2_)
                           {
                              break loop3;
                           }
                           if(!§§pop())
                           {
                              break loop2;
                           }
                           if(!_loc1_)
                           {
                              break loop1;
                           }
                           §§pop();
                           if(_loc2_)
                           {
                              break loop0;
                           }
                        }
                        §§push(m_gameLogic.GetGameStatus().date.fullYear > 2001);
                        if(!(_loc2_ && Boolean(_loc2_)))
                        {
                           break loop2;
                        }
                        break;
                     }
                     §§goto(addr008b);
                  }
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        break loop1;
                     }
                     break loop4;
                  }
                  §§goto(addr008c);
               }
               var _temp_2:* = §§pop();
               §§push(_temp_2);
               §§push(_temp_2);
               break loop3;
            }
            §§pop();
            break;
         }
         addr008c:
         §§push(StarChecker.IsStarCriteriaMet(m_gameLogic));
         if(!_loc2_)
         {
            addr008b:
            return !§§pop();
         }
      }
      
      override protected function GetGUIClass() : Class
      {
         return Tip_09;
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         return m_gameLogic.GetGUI().GetDialog() is BorrowWindow;
      }
   }
}

