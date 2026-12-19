package HotelCommon
{
   import FGKit.Messages.Message;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.PointProperty;
   import flash.errors.IllegalOperationError;
   
   public class BowlingBehaviour extends ServiceBehaviour
   {
      
      private var m_users:Vector.<IBowlingUser>;
      
      private var m_queue:Vector.<IBowlingUser>;
      
      private var m_currentBowler:IBowlingUser;
      
      private var m_lastBowlerIndex:int = 0;
      
      private var m_bowlTimer:Number = 0;
      
      public function BowlingBehaviour()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         this.m_users = new Vector.<IBowlingUser>();
         if(!_loc1_)
         {
            this.m_queue = new Vector.<IBowlingUser>();
            if(!_loc1_)
            {
               super();
               AddProperty(PointProperty.Create("queueRange",0,50));
               if(_loc2_)
               {
                  AddProperty(PointProperty.Create("stageRange",150,450));
               }
            }
            AddProperty(NumberProperty.Create("startBowlPosition",218));
         }
         AddProperty(NumberProperty.Create("endBowlPosition",285));
         if(_loc2_ || Boolean(this))
         {
            AddProperty(IntProperty.Create("maxUsers",20));
         }
      }
      
      private function ProcessQueue() : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         var _loc1_:IBowlingUser = null;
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
                        §§push(this.m_queue.length > 0);
                        if(_loc3_)
                        {
                           var _temp_4:* = §§pop();
                           §§push(_temp_4);
                           §§push(_temp_4);
                           if(_loc2_ && _loc3_)
                           {
                              break;
                           }
                           if(§§pop())
                           {
                              if(_loc2_ && Boolean(_loc1_))
                              {
                                 break loop3;
                              }
                              §§pop();
                              if(!_loc3_)
                              {
                                 break loop2;
                              }
                              §§push(this.m_users.length < GetIntPropertyValue("maxUsers"));
                              if(_loc2_)
                              {
                                 break loop1;
                              }
                           }
                        }
                        var _temp_7:* = §§pop();
                        §§push(_temp_7);
                        §§push(_temp_7);
                        break;
                     }
                     if(§§pop())
                     {
                        if(!(_loc2_ && Boolean(this)))
                        {
                           break loop1;
                        }
                     }
                     §§goto(addr00d4);
                  }
                  §§goto(addr00d4);
               }
               §§push(this.IsBroken());
               if(!(_loc2_ && Boolean(this)))
               {
                  break loop3;
               }
               addr00d4:
               if(!§§pop())
               {
                  break loop0;
               }
               _loc1_ = this.m_queue.shift();
               if(_loc3_)
               {
                  _loc1_.StartUsing();
                  if(_loc2_)
                  {
                     continue loop3;
                  }
               }
               this.m_users.push(_loc1_);
               continue loop3;
            }
            §§pop();
            if(_loc3_ || _loc2_)
            {
               break loop2;
            }
            break;
         }
      }
      
      override public function AcceptMessage(param1:Message) : Boolean
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_)
            {
               §§push(param1 is RepairedMessage);
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        this.ProcessQueue();
                        if(_loc2_ || _loc2_)
                        {
                           addr005b:
                           §§push(true);
                           break;
                        }
                     }
                  }
                  return super.AcceptMessage(param1);
               }
               break;
            }
            §§goto(addr005b);
         }
         return §§pop();
      }
      
      public function AddRequest(param1:IBowlingUser) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_queue.push(param1);
            if(!(_loc2_ && Boolean(this)))
            {
               this.ProcessQueue();
            }
         }
      }
      
      public function GetQueueLength() : int
      {
         return this.m_queue.length;
      }
      
      public function FinishedUsing(param1:IBowlingUser) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_)
         {
            if(param1 == this.m_currentBowler)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§goto(addr0031);
               }
            }
            else
            {
               this.OnTableUsed();
            }
            var _loc2_:int = 0;
            loop0:
            while(_loc2_ < this.m_users.length)
            {
               if(this.m_users[_loc2_] == param1)
               {
                  while(true)
                  {
                     if(_loc4_ || _loc3_)
                     {
                        this.m_users.splice(_loc2_,1);
                        if(!_loc4_)
                        {
                           break;
                        }
                     }
                     this.ProcessQueue();
                     if(_loc4_ || Boolean(this))
                     {
                        break;
                     }
                     continue loop0;
                  }
                  return;
               }
               _loc2_++;
               if(!(_loc4_ || Boolean(this)))
               {
                  break;
               }
            }
            return;
         }
         addr0031:
         throw new IllegalOperationError();
      }
      
      private function OnTableUsed() : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         var _loc1_:BreakableBehaviour = GetEntity().GetBehaviourByClass(BreakableBehaviour) as BreakableBehaviour;
         while(true)
         {
            if(_loc3_)
            {
               if(_loc1_ == null)
               {
                  break;
               }
               if(!_loc3_)
               {
                  break;
               }
            }
            _loc1_.AddBreakFactor(0,5);
            break;
         }
      }
      
      private function IsBroken() : Boolean
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:BreakableBehaviour = GetEntity().GetBehaviourByClass(BreakableBehaviour) as BreakableBehaviour;
         while(true)
         {
            if(!(_loc3_ && Boolean(_loc3_)))
            {
               if(_loc1_ != null)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     addr0053:
                     §§push(_loc1_.IsBroken(0));
                     if(!(_loc3_ && Boolean(this)))
                     {
                        return §§pop();
                     }
                     break;
                  }
               }
               §§push(false);
               break;
            }
            §§goto(addr0053);
         }
         return §§pop();
      }
      
      public function FinishedBowling(param1:IBowlingUser) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || _loc3_)
            {
               if(this.m_currentBowler != param1)
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     throw new IllegalOperationError();
                  }
                  break;
               }
            }
            this.m_currentBowler = null;
            if(_loc3_ || Boolean(this))
            {
               this.m_bowlTimer = 0;
            }
            break;
         }
      }
      
      private function Bowl() : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         var _loc1_:* = 0;
         if(this.m_users.length == 0)
         {
            if(!_loc2_)
            {
               return;
            }
         }
         else
         {
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  loop3:
                  while(true)
                  {
                     loop4:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(this.m_lastBowlerIndex);
                           if(!(_loc2_ && _loc2_))
                           {
                              §§push(1);
                              if(!(_loc3_ || _loc3_))
                              {
                                 break;
                              }
                              §§push(§§pop() + §§pop());
                              if(!_loc3_)
                              {
                                 break loop4;
                              }
                              §§push(int(§§pop()));
                              if(!(_loc3_ || _loc3_))
                              {
                                 break loop3;
                              }
                              _loc1_ = §§pop();
                              if(_loc2_ && _loc2_)
                              {
                                 break loop1;
                              }
                              §§push(this.m_lastBowlerIndex);
                              if(!_loc3_)
                              {
                                 break loop0;
                              }
                           }
                           §§push(1);
                           break;
                        }
                        §§push(§§pop() + §§pop());
                        break;
                     }
                     §§push(int(§§pop()));
                     if(_loc3_ || Boolean(this))
                     {
                        break loop0;
                     }
                     §§goto(addr00a2);
                  }
                  _loc1_ = §§pop();
                  §§goto(addr00bc);
               }
               §§push(_loc1_);
               if(!_loc3_)
               {
                  break loop3;
               }
               addr00a2:
               if(§§pop() >= this.m_users.length)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§push(0);
                     break loop3;
                  }
                  §§goto(addr00d5);
               }
               §§goto(addr00bc);
            }
            _loc1_ = §§pop();
            while(true)
            {
               if(!_loc2_)
               {
                  break loop1;
               }
               this.m_currentBowler = this.m_users[_loc1_];
               addr00bc:
               break;
            }
            addr00d5:
            this.m_currentBowler.StartBowling();
            if(!_loc2_)
            {
               this.m_lastBowlerIndex = _loc1_;
            }
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(_loc3_ || _loc3_)
            {
               if(this.m_currentBowler != null)
               {
                  break;
               }
               while(true)
               {
                  if(_loc3_)
                  {
                     §§push(this);
                     §§push(this.m_bowlTimer);
                     if(!(_loc2_ && Boolean(param1)))
                     {
                        §§push(§§pop() + param1);
                     }
                     §§pop().m_bowlTimer = §§pop();
                     if(_loc2_)
                     {
                        break;
                     }
                  }
                  if(this.m_bowlTimer > 4)
                  {
                     if(_loc3_ || _loc2_)
                     {
                        break;
                     }
                  }
                  break loop0;
               }
            }
            this.Bowl();
            break;
         }
      }
      
      public function GetServiceSpeed() : Number
      {
         return 4;
      }
      
      override protected function GetLoad() : Number
      {
         return Number(this.m_users.length + this.m_queue.length) / GetIntPropertyValue("maxUsers");
      }
   }
}

