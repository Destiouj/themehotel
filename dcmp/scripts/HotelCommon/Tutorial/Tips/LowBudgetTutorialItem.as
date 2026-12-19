package HotelCommon.Tutorial.Tips
{
   import Hotel.Objects.Tip_07;
   import HotelCommon.HotelGameLogic;
   import flash.utils.Dictionary;
   
   public class LowBudgetTutorialItem extends ProblemTutorialItem
   {
      
      public function LowBudgetTutorialItem(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(param1))
         {
            super(param1);
         }
      }
      
      override protected function GetGUIClass() : Class
      {
         return Tip_07;
      }
      
      override protected function GetTimeout() : Number
      {
         return 190;
      }
      
      override protected function HasProblem() : Boolean
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc1_:Dictionary = null;
         var _loc2_:Dictionary = null;
         var _loc3_:* = NaN;
         var _loc4_:* = NaN;
         var _loc5_:* = NaN;
         loop2:
         while(true)
         {
            if(!(_loc9_ && Boolean(_loc1_)))
            {
               if(!m_gameLogic.GetTutorial().IsTutorialComplete())
               {
                  break;
               }
            }
            _loc1_ = m_gameLogic.GetGameStatus().prevMonthCosts;
            _loc2_ = m_gameLogic.GetGameStatus().prevMonthIncomes;
            if(!(_loc9_ && Boolean(_loc2_)))
            {
               while(true)
               {
                  §§push(_loc1_ == null);
                  if(!_loc9_)
                  {
                     §§push(!§§pop());
                     if(_loc8_)
                     {
                        var _temp_3:* = §§pop();
                        §§push(_temp_3);
                        if(_temp_3)
                        {
                           if(!_loc9_)
                           {
                              §§pop();
                              if(_loc9_)
                              {
                                 break;
                              }
                              §§push(_loc2_ == null);
                              if(!_loc9_)
                              {
                                 §§push(!§§pop());
                              }
                           }
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc8_)
                     {
                        §§push(-m_gameLogic.GetGameStatus().prevMonthLoanPayment);
                        if(_loc8_ || Boolean(_loc1_))
                        {
                           §§push(Number(§§pop()));
                        }
                        _loc3_ = §§pop();
                     }
                     break;
                  }
                  break loop2;
               }
            }
            var _loc6_:int = 0;
            var _loc7_:* = _loc2_;
            loop0:
            while(true)
            {
               §§push(§§hasnext(_loc7_,_loc6_));
               if(!(_loc8_ || Boolean(_loc1_)))
               {
                  break;
               }
               if(!§§pop())
               {
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     loop4:
                     while(true)
                     {
                        while(true)
                        {
                           if(_loc8_ || Boolean(_loc1_))
                           {
                              if(!(_loc8_ || Boolean(_loc2_)))
                              {
                                 break;
                              }
                              _loc6_ = 0;
                              if(!_loc8_)
                              {
                                 break loop4;
                              }
                           }
                           _loc7_ = _loc1_;
                           if(_loc8_ || Boolean(_loc2_))
                           {
                           }
                           while(true)
                           {
                              §§push(§§hasnext(_loc7_,_loc6_));
                              break loop0;
                           }
                           addr01a8:
                        }
                        return true;
                     }
                     if(_loc8_)
                     {
                        if(_loc3_ < 0)
                        {
                           if(_loc8_)
                           {
                              break loop5;
                           }
                        }
                     }
                     break loop2;
                  }
                  addr01af:
                  break loop4;
               }
               while(true)
               {
                  §§push(Number(§§nextvalue(_loc6_,_loc7_)));
                  if(!(_loc9_ && Boolean(this)))
                  {
                     _loc4_ = §§pop();
                     if(_loc9_ && Boolean(this))
                     {
                        continue loop0;
                     }
                     §§push(_loc3_);
                     if(_loc9_ && Boolean(_loc1_))
                     {
                        break;
                     }
                     §§push(§§pop() + _loc4_);
                     if(!_loc8_)
                     {
                        break;
                     }
                  }
                  §§push(Number(§§pop()));
                  break;
               }
               _loc3_ = §§pop();
            }
            if(§§pop())
            {
               §§push(Number(§§nextvalue(_loc6_,_loc7_)));
               if(!_loc9_)
               {
                  _loc5_ = §§pop();
                  if(_loc8_)
                  {
                     while(true)
                     {
                        §§push(_loc3_);
                        if(_loc8_ || Boolean(_loc3_))
                        {
                           addr0195:
                           §§push(§§pop() - _loc5_);
                           if(!(_loc9_ && Boolean(_loc3_)))
                           {
                              addr01a6:
                              §§push(Number(§§pop()));
                           }
                           _loc3_ = §§pop();
                           §§goto(addr01a8);
                        }
                        §§goto(addr01a6);
                     }
                     §§goto(addr01af);
                  }
                  §§goto(addr01a8);
               }
               §§goto(addr0195);
            }
            §§goto(addr01af);
         }
         return false;
      }
   }
}

