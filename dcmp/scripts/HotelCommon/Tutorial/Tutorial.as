package HotelCommon.Tutorial
{
   import HotelCommon.HotelGameLogic;
   import HotelCommon.Tutorial.Tips.CheckProgressTutorialItem;
   import HotelCommon.Tutorial.Tips.EmptyCafeTutorialItem;
   import HotelCommon.Tutorial.Tips.EmptyReceptionTutorialItem;
   import HotelCommon.Tutorial.Tips.GetLoanTutorialItem;
   import HotelCommon.Tutorial.Tips.HireFirstMaidTutorialItem;
   import HotelCommon.Tutorial.Tips.HireFirstMechanicTutorialItem;
   import HotelCommon.Tutorial.Tips.LowBudgetTutorialItem;
   import HotelCommon.Tutorial.Tips.LowReputationTutorialItem;
   import HotelCommon.Tutorial.Tips.RedundantReceptionistTutorialItem;
   
   public class Tutorial
   {
      
      public static var m_firstStepsCount:int = 10;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(!(_loc2_ && Boolean(Tutorial)))
      {
         m_firstStepsCount = 10;
      }
      
      private var m_items:Vector.<TutorialItem>;
      
      private var m_currentItem:TutorialItem;
      
      private var m_gameLogic:HotelGameLogic;
      
      public function Tutorial(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         this.m_items = new Vector.<TutorialItem>();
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
                     if(!(_loc2_ && Boolean(param1)))
                     {
                        super();
                        this.m_gameLogic = param1;
                        loop4:
                        while(true)
                        {
                           while(true)
                           {
                              if(!_loc2_)
                              {
                                 this.m_items.push(new WelcomeTutorialItem(param1));
                                 if(!(_loc3_ || Boolean(this)))
                                 {
                                    break loop2;
                                 }
                                 this.m_items.push(new BuildReceptionTutorialItem(param1));
                                 this.m_items.push(new HireReceptionistTutorialItem(param1));
                                 if(_loc2_ && _loc3_)
                                 {
                                    break;
                                 }
                                 this.m_items.push(new BuildRoomsTutorialItem(param1));
                                 if(_loc3_ || Boolean(this))
                                 {
                                    this.m_items.push(new BuildElevatorTutorialItem(param1));
                                    this.m_items.push(new BuildCafeLaundryTutorialItem(param1));
                                    this.m_items.push(new HireWaiterTutorialItem(param1));
                                    this.m_items.push(new BuildMoreRoomsTutorialItem(param1));
                                    this.m_items.push(new ShowCommentsTutorialItem(param1));
                                    if(!(_loc3_ || _loc2_))
                                    {
                                       break loop1;
                                    }
                                    this.m_items.push(new ShowProgressTutorialItem(param1));
                                    if(_loc2_ && Boolean(param1))
                                    {
                                       break loop4;
                                    }
                                 }
                              }
                              this.m_items.push(new HireFirstMaidTutorialItem(param1));
                              if(_loc3_)
                              {
                                 break;
                              }
                              break loop3;
                           }
                           this.m_items.push(new HireFirstMechanicTutorialItem(param1));
                           break;
                        }
                        this.m_items.push(new GetLoanTutorialItem(param1));
                        if(!_loc3_)
                        {
                           break loop1;
                        }
                        this.m_items.push(new LowReputationTutorialItem(param1));
                        if(_loc2_ && _loc3_)
                        {
                           break loop0;
                        }
                        this.m_items.push(new RedundantReceptionistTutorialItem(param1));
                     }
                     this.m_items.push(new LowBudgetTutorialItem(param1));
                     if(!(_loc2_ && Boolean(param1)))
                     {
                        break;
                     }
                     break loop2;
                  }
                  this.m_items.push(new EmptyReceptionTutorialItem(param1));
                  if(_loc3_)
                  {
                     break;
                  }
                  break loop0;
               }
               this.m_items.push(new EmptyCafeTutorialItem(param1));
               if(_loc3_)
               {
                  break;
               }
               break loop0;
            }
            this.m_items.push(new CheckProgressTutorialItem(param1));
            break;
         }
      }
      
      public function IsTutorialComplete() : Boolean
      {
         return this.m_gameLogic.GetGameStatus().shownTutorials[m_firstStepsCount - 1] == true;
      }
      
      public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc2_:TutorialItem = null;
         var _loc3_:* = false;
         var _loc4_:* = 0;
         var _loc5_:TutorialItem = null;
         for each(_loc2_ in this.m_items)
         {
            if(_loc8_)
            {
               if(_loc2_ == this.m_currentItem)
               {
                  continue;
               }
               if(!(_loc8_ || Boolean(param1)))
               {
                  continue;
               }
            }
            _loc2_.UpdateHidden(param1);
         }
         loop4:
         while(true)
         {
            §§push(true);
            if(_loc8_)
            {
               _loc3_ = §§pop();
               if(_loc8_ || Boolean(param1))
               {
                  while(true)
                  {
                     §§push(_loc3_);
                     loop2:
                     while(true)
                     {
                        if(!§§pop())
                        {
                           break loop4;
                        }
                        loop5:
                        while(true)
                        {
                           loop6:
                           while(true)
                           {
                              loop7:
                              while(true)
                              {
                                 §§push(false);
                                 if(_loc8_)
                                 {
                                    _loc3_ = §§pop();
                                    loop8:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(this.m_currentItem);
                                          if(!_loc9_)
                                          {
                                             §§push(null);
                                             if(_loc9_)
                                             {
                                                break;
                                             }
                                             if(§§pop() == §§pop())
                                             {
                                                if(_loc9_ && Boolean(param1))
                                                {
                                                   break loop6;
                                                }
                                                §§push(0);
                                                if(_loc8_ || Boolean(param1))
                                                {
                                                   _loc4_ = §§pop();
                                                   if(_loc9_)
                                                   {
                                                      break loop6;
                                                   }
                                                   while(true)
                                                   {
                                                      _loc4_++;
                                                   }
                                                   break loop4;
                                                   addr0192:
                                                }
                                                if(§§pop() < this.m_items.length)
                                                {
                                                   _loc5_ = this.m_items[_loc4_];
                                                   loop10:
                                                   while(true)
                                                   {
                                                      loop11:
                                                      while(true)
                                                      {
                                                         loop12:
                                                         while(true)
                                                         {
                                                            while(true)
                                                            {
                                                               §§push(this.m_gameLogic);
                                                               if(!(_loc9_ && Boolean(_loc2_)))
                                                               {
                                                                  §§push(§§pop().GetGameStatus());
                                                                  if(!_loc8_)
                                                                  {
                                                                     break;
                                                                  }
                                                                  §§push(§§pop().shownTutorials);
                                                                  if(!_loc8_)
                                                                  {
                                                                     break loop12;
                                                                  }
                                                                  §§push(_loc4_);
                                                                  if(_loc9_ && Boolean(_loc2_))
                                                                  {
                                                                     break loop11;
                                                                  }
                                                                  while(true)
                                                                  {
                                                                     §§push(§§pop()[§§pop()] == true);
                                                                     if(_loc8_ || Boolean(this))
                                                                     {
                                                                        §§push(!§§pop());
                                                                        if(_loc9_)
                                                                        {
                                                                           break;
                                                                        }
                                                                     }
                                                                     var _temp_8:* = §§pop();
                                                                     §§push(_temp_8);
                                                                     if(_temp_8)
                                                                     {
                                                                        if(_loc8_)
                                                                        {
                                                                           §§pop();
                                                                           §§push(_loc5_.WantsActivation());
                                                                           if(_loc9_)
                                                                           {
                                                                              break;
                                                                           }
                                                                           §§push(Boolean(§§pop()));
                                                                           if(!(_loc8_ || Boolean(param1)))
                                                                           {
                                                                              break;
                                                                           }
                                                                        }
                                                                     }
                                                                     if(§§pop())
                                                                     {
                                                                        §§push(_loc5_.ShowOnce());
                                                                        break;
                                                                     }
                                                                     _loc4_++;
                                                                     §§goto(addr0192);
                                                                  }
                                                                  if(!§§pop())
                                                                  {
                                                                     break loop10;
                                                                  }
                                                                  if(!_loc8_)
                                                                  {
                                                                     break loop10;
                                                                  }
                                                                  §§push(this.m_gameLogic);
                                                               }
                                                               §§push(§§pop().GetGameStatus());
                                                               break;
                                                            }
                                                            §§push(§§pop().shownTutorials);
                                                            break;
                                                         }
                                                         §§push(_loc4_);
                                                         break;
                                                      }
                                                      §§pop()[§§pop()] = true;
                                                      break;
                                                   }
                                                   this.m_currentItem = _loc5_;
                                                   this.m_currentItem.OnActivate();
                                                }
                                             }
                                             §§push(this.m_currentItem);
                                             if(_loc9_ && Boolean(_loc3_))
                                             {
                                                break loop8;
                                             }
                                          }
                                          §§push(null);
                                          break;
                                       }
                                       if(§§pop() != §§pop())
                                       {
                                          if(_loc8_)
                                          {
                                             addr01bb:
                                             §§push(this.m_currentItem);
                                             if(_loc8_ || Boolean(_loc3_))
                                             {
                                                break;
                                             }
                                             break loop5;
                                          }
                                          break loop7;
                                       }
                                       break loop2;
                                    }
                                    §§push(§§pop().SUpdate(param1));
                                    if(_loc9_)
                                    {
                                       continue loop2;
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    break loop6;
                                 }
                                 break loop2;
                              }
                              §§goto(addr01f1);
                           }
                           §§push(this.m_currentItem);
                           break;
                        }
                        §§pop().OnDeactivate();
                        addr01f1:
                        this.m_currentItem = null;
                        §§push(true);
                        if(!_loc9_)
                        {
                           addr01fd:
                           _loc3_ = §§pop();
                           break;
                        }
                     }
                  }
                  break;
               }
               §§goto(addr01bb);
            }
            §§goto(addr01fd);
         }
      }
      
      public function GetCurrentItem() : TutorialItem
      {
         return this.m_currentItem;
      }
   }
}

