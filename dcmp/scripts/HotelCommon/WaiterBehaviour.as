package HotelCommon
{
   import FGKit.World.Entity;
   import HotelCommon.Strategies.IdleStrategy;
   import HotelCommon.Strategies.LeaveStrategy;
   import HotelCommon.Strategies.PersonStrategy;
   import HotelCommon.Strategies.Waiter.ServeStrategy;
   
   public class WaiterBehaviour extends WorkerBeaviour
   {
      
      private var m_cafe:CafeBehaviour;
      
      public function WaiterBehaviour()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || Boolean(this))
         {
            super();
         }
      }
      
      override protected function ChooseStrategy() : PersonStrategy
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && _loc2_))
         {
            if(IsFired())
            {
               loop0:
               while(true)
               {
                  while(true)
                  {
                     if(_loc2_)
                     {
                        §§push(this.m_cafe);
                        if(_loc3_)
                        {
                           break;
                        }
                        if(§§pop() == null)
                        {
                           break loop0;
                        }
                        if(_loc3_)
                        {
                           break loop0;
                        }
                     }
                     §§push(this.m_cafe);
                     break;
                  }
                  §§pop().RemoveWaiter(this);
                  if(!_loc3_)
                  {
                     break;
                  }
               }
               return new LeaveStrategy();
            }
         }
         var _loc1_:Entity = this.GetMostSuitableCafe();
         if(!(_loc3_ && _loc2_))
         {
            if(_loc1_ != null)
            {
               if(!_loc3_)
               {
                  this.m_cafe = _loc1_.GetBehaviourByClass(CafeBehaviour) as CafeBehaviour;
                  if(_loc3_ && Boolean(this))
                  {
                     §§goto(addr00b8);
                  }
               }
               §§goto(addr00ac);
            }
            addr00b8:
            return new IdleStrategy(1);
         }
         addr00ac:
         return new ServeStrategy(this.m_cafe);
      }
      
      public function GetMostSuitableCafe() : Entity
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc3_:Entity = null;
         var _loc4_:* = NaN;
         var _loc1_:Entity = null;
         var _loc2_:* = Number.MAX_VALUE;
         loop0:
         for each(_loc3_ in GetEntity().GetWorld().GetEntities())
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     if(!_loc8_)
                     {
                        while(true)
                        {
                           §§push(_loc3_.GetBehaviourByClass(CafeBehaviour) == null);
                           if(_loc7_)
                           {
                              §§push(!§§pop());
                              if(!_loc8_)
                              {
                                 var _temp_1:* = §§pop();
                                 §§push(_temp_1);
                                 if(!_temp_1)
                                 {
                                    break;
                                 }
                                 if(!(_loc7_ || Boolean(_loc1_)))
                                 {
                                    break;
                                 }
                              }
                           }
                           §§pop();
                           if(!_loc8_)
                           {
                              §§push(GetWorldQuery().IsReachable(GetEntity(),_loc3_));
                              break;
                           }
                           break loop1;
                        }
                        if(!§§pop())
                        {
                           continue loop0;
                        }
                        if(_loc7_)
                        {
                           §§push(GetWorldQuery().GetHeurDistance(_loc3_,GetEntity()));
                           if(_loc8_)
                           {
                              break;
                           }
                           var _temp_3:* = §§pop();
                           §§push(_temp_3);
                           §§push(_temp_3);
                           if(!_loc8_)
                           {
                              _loc4_ = §§pop();
                              if(!_loc7_)
                              {
                                 break loop2;
                              }
                              §§push(_loc2_);
                           }
                           if(§§pop() >= §§pop())
                           {
                              continue loop0;
                           }
                           if(_loc8_)
                           {
                              break loop1;
                           }
                        }
                     }
                     §§push(_loc4_);
                     if(_loc7_)
                     {
                        break;
                     }
                     break loop2;
                  }
                  §§push(Number(§§pop()));
                  break;
               }
               _loc2_ = §§pop();
               break;
            }
            _loc1_ = _loc3_;
         }
         return _loc1_;
      }
   }
}

