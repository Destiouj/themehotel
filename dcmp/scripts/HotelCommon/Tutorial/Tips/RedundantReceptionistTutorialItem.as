package HotelCommon.Tutorial.Tips
{
   import Hotel.Objects.Tip_08;
   import HotelCommon.HotelGameLogic;
   
   public class RedundantReceptionistTutorialItem extends ProblemTutorialItem
   {
      
      public function RedundantReceptionistTutorialItem(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc3_)
         {
            super(param1);
         }
      }
      
      override protected function GetGUIClass() : Class
      {
         return Tip_08;
      }
      
      override protected function GetTimeout() : Number
      {
         return 50;
      }
      
      override protected function HasProblem() : Boolean
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            if(_loc1_ || Boolean(this))
            {
               loop1:
               while(true)
               {
                  while(true)
                  {
                     §§push(m_gameLogic.GetTutorial().IsTutorialComplete());
                     if(!(_loc2_ && Boolean(_loc2_)))
                     {
                        var _temp_3:* = §§pop();
                        §§push(_temp_3);
                        if(_temp_3)
                        {
                           if(_loc2_)
                           {
                              break;
                           }
                           §§pop();
                           if(!(_loc1_ || Boolean(this)))
                           {
                              break loop1;
                           }
                           §§push(m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Receptionist").length > m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Reception").length);
                           if(_loc2_)
                           {
                              break loop0;
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(!(_loc2_ && Boolean(_loc2_)))
                        {
                           §§push(true);
                           if(_loc1_)
                           {
                              break;
                           }
                           break loop0;
                        }
                     }
                     break loop1;
                  }
                  return §§pop();
               }
            }
            break loop1;
         }
         return §§pop();
      }
   }
}

