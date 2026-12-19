package HotelCommon.Strategies.Receptionist
{
   import HotelCommon.ReceptionBehaviour;
   import HotelCommon.Strategies.PersonStrategy;
   import HotelCommon.Strategies.StrategyResult;
   import HotelCommon.WorkerBeaviour;
   
   public class DoWorkAtReceptionStrategy extends PersonStrategy
   {
      
      private var m_reception:ReceptionBehaviour;
      
      public function DoWorkAtReceptionStrategy(param1:ReceptionBehaviour)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               super();
               if(_loc3_)
               {
                  break;
               }
            }
            this.m_reception = param1;
            break;
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(_loc2_)
            {
               super.Init();
               while(true)
               {
                  if(_loc2_)
                  {
                     this.m_reception.StartWorking();
                     if(_loc1_ && Boolean(this))
                     {
                        break;
                     }
                  }
                  m_person.SetAnimation("PersonStay");
                  if(_loc2_)
                  {
                     break;
                  }
                  break loop0;
               }
            }
            m_person.LookLeft();
            break;
         }
      }
      
      override public function Update(param1:Number) : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_ || Boolean(param1))
            {
               loop1:
               while(true)
               {
                  while(true)
                  {
                     §§push(this.m_reception.GetEntity().GetWorld() == m_person.GetEntity().GetWorld());
                     if(!(_loc3_ && _loc2_))
                     {
                        §§push(!§§pop());
                        if(!_loc2_)
                        {
                           break loop1;
                        }
                        var _temp_4:* = §§pop();
                        §§push(_temp_4);
                        if(_temp_4)
                        {
                           break loop1;
                        }
                        if(_loc2_)
                        {
                           §§pop();
                           if(_loc3_ && Boolean(this))
                           {
                              break;
                           }
                           §§push((m_person as WorkerBeaviour).IsFired());
                           if(!_loc2_)
                           {
                              break loop1;
                           }
                        }
                     }
                     §§push(Boolean(§§pop()));
                     break loop1;
                  }
               }
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§push(StrategyResult.FAILED);
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        return §§pop();
                     }
                     break;
                  }
               }
               break loop2;
            }
            return StrategyResult.ACTIVE;
         }
         return §§pop();
      }
   }
}

