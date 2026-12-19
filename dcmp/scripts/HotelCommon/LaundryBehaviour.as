package HotelCommon
{
   import HotelCommon.Strategies.Guest.DoUseTableBasedServiceStrategy;
   
   public class LaundryBehaviour extends TableBasedServiceBehaviour
   {
      
      public function LaundryBehaviour()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
         }
      }
      
      override public function GetServiceSpeed() : Number
      {
         return 8;
      }
      
      public function IsTableBusy(param1:int) : Boolean
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:DoUseTableBasedServiceStrategy = null;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§push(param1 < m_users.length);
                  if(_loc4_ && Boolean(this))
                  {
                     break;
                  }
                  var _temp_3:* = §§pop();
                  while(true)
                  {
                     §§push(_temp_3);
                     if(_temp_3)
                     {
                        if(_loc3_)
                        {
                           §§pop();
                           if(_loc4_ && Boolean(_loc2_))
                           {
                              break;
                           }
                           §§push(m_users[param1] == null);
                           if(!_loc3_)
                           {
                              break loop1;
                           }
                           §§push(!§§pop());
                           if(_loc4_)
                           {
                              break loop1;
                           }
                        }
                     }
                     if(§§pop())
                     {
                        break;
                     }
                     break loop0;
                  }
               }
               _loc2_ = m_users[param1] as DoUseTableBasedServiceStrategy;
               if(!(_loc4_ && Boolean(param1)))
               {
                  return _loc2_.GetState() == "use";
               }
               break loop0;
            }
            return §§pop();
         }
         §§push(false);
         break loop1;
      }
   }
}

