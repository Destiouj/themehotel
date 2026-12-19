package HotelCommon.Strategies
{
   public class SequenceStrategy extends PersonStrategy
   {
      
      protected var m_strategies:Vector.<PersonStrategy>;
      
      protected var m_currentStrategy:int = 0;
      
      public function SequenceStrategy()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!_loc2_)
            {
               this.m_strategies = new Vector.<PersonStrategy>();
               if(!(_loc1_ || Boolean(this)))
               {
                  break;
               }
            }
            super();
            break;
         }
      }
      
      override public function Update(param1:Number) : int
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         while(true)
         {
            if(!(_loc6_ && Boolean(param1)))
            {
               §§push(this.m_currentStrategy);
               if(_loc6_)
               {
                  break;
               }
               if(§§pop() >= this.m_strategies.length)
               {
                  if(!_loc6_)
                  {
                     §§push(StrategyResult.FINISHED);
                     if(!_loc6_)
                     {
                        return §§pop();
                     }
                     break;
                  }
               }
            }
            if(!this.m_strategies[this.m_currentStrategy].IsInitialized())
            {
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  m_person.InitStrategy(this.m_strategies[this.m_currentStrategy]);
               }
            }
            §§push(this.m_strategies[this.m_currentStrategy].Update(param1));
            break;
         }
         var _loc2_:* = §§pop();
         §§push(_loc2_);
         if(_loc5_ || Boolean(this))
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     §§push(StrategyResult.FINISHED);
                     if(!(_loc6_ && Boolean(_loc2_)))
                     {
                        if(§§pop() == §§pop())
                        {
                           var _loc3_:SequenceStrategy = this;
                           §§push(_loc3_.m_currentStrategy);
                           if(_loc5_ || Boolean(this))
                           {
                              §§push(§§pop() + 1);
                           }
                           var _loc4_:* = §§pop();
                           if(_loc5_ || Boolean(_loc2_))
                           {
                              _loc3_.m_currentStrategy = _loc4_;
                           }
                           §§push(this.m_currentStrategy);
                           if(_loc5_ || Boolean(_loc2_))
                           {
                              if(§§pop() >= this.m_strategies.length)
                              {
                                 this.OnComplete();
                                 §§push(StrategyResult.FINISHED);
                                 if(_loc5_ || Boolean(_loc3_))
                                 {
                                    return §§pop();
                                 }
                                 break;
                              }
                              break loop2;
                           }
                           break;
                        }
                        §§push(_loc2_);
                        if(_loc6_ && Boolean(_loc3_))
                        {
                           break loop1;
                        }
                        §§push(StrategyResult.FAILED);
                     }
                     if(§§pop() == §§pop())
                     {
                        this.OnFail();
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           §§push(StrategyResult.FAILED);
                           if(!(_loc6_ && Boolean(param1)))
                           {
                              break loop1;
                           }
                           break;
                        }
                     }
                     break loop2;
                  }
                  return §§pop();
               }
               §§push(StrategyResult.ACTIVE);
               break loop3;
            }
         }
         break loop1;
      }
      
      protected function OnComplete() : void
      {
      }
      
      protected function OnFail() : void
      {
      }
      
      override public function GetCurrentSubStrategy() : PersonStrategy
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc1_ || Boolean(this))
            {
               if(this.m_currentStrategy >= this.m_strategies.length)
               {
                  §§push(null);
                  break;
               }
            }
            return this.m_strategies[this.m_currentStrategy];
         }
         return §§pop();
      }
   }
}

