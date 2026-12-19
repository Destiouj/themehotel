package HotelCommon
{
   import FGKit.Messages.Message;
   import FGKit.Properties.BoolProperty;
   import FGKit.Properties.NumberArrayProperty;
   import FGKit.Properties.PointProperty;
   import FGKit.Utils;
   import FGKit.World.World;
   import flash.errors.IllegalOperationError;
   
   public class TableBasedServiceBehaviour extends ServiceBehaviour implements ITableBasedService
   {
      
      private var m_queue:Vector.<ITableBasedServiceUser>;
      
      protected var m_users:Vector.<ITableBasedServiceUser>;
      
      public function TableBasedServiceBehaviour()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         this.m_queue = new Vector.<ITableBasedServiceUser>();
         this.m_users = new Vector.<ITableBasedServiceUser>();
         super();
         AddProperty(PointProperty.Create("queueRange",0,20));
         AddProperty(NumberArrayProperty.Create("guestPositions",[10,20,30]));
         if(_loc1_ || Boolean(this))
         {
            AddProperty(NumberArrayProperty.Create("guestFlips",[0,0,0]));
         }
         AddProperty(BoolProperty.Create("sharedBreakable",false));
      }
      
      override public function OnAddedToWorld(param1:World) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc2_ && Boolean(param1)))
            {
               if(this.m_users.length != 0)
               {
                  break;
               }
               if(!_loc3_)
               {
                  break;
               }
            }
            this.m_users.length = GetArrayPropertyValue("guestPositions").length;
            break;
         }
      }
      
      override public function AcceptMessage(param1:Message) : Boolean
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(!_loc3_)
                  {
                     §§push(param1 is RepairedMessage);
                     if(_loc3_)
                     {
                        break;
                     }
                     if(!§§pop())
                     {
                        break loop1;
                     }
                     if(!(_loc2_ || Boolean(param1)))
                     {
                        break loop0;
                     }
                  }
                  this.ProcessQueue();
                  if(!_loc3_)
                  {
                     break loop0;
                  }
                  break loop1;
               }
               §§goto(addr0056);
            }
            return super.AcceptMessage(param1);
         }
         addr0056:
         return true;
      }
      
      private function IsTableBroken(param1:int) : Boolean
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc3_:* = 0;
         var _loc2_:BreakableBehaviour = GetEntity().GetBehaviourByClass(BreakableBehaviour) as BreakableBehaviour;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(_loc4_)
                  {
                     if(_loc2_ != null)
                     {
                        if(!_loc5_)
                        {
                           loop3:
                           while(true)
                           {
                              while(true)
                              {
                                 if(GetBoolPropertyValue("sharedBreakable"))
                                 {
                                    if(_loc5_)
                                    {
                                       break;
                                    }
                                    §§push(0);
                                    if(_loc4_ || Boolean(this))
                                    {
                                    }
                                 }
                                 else
                                 {
                                    §§push(param1);
                                    if(_loc4_)
                                    {
                                       §§push(int(§§pop()));
                                       if(!(_loc4_ || Boolean(param1)))
                                       {
                                          break loop3;
                                       }
                                    }
                                 }
                                 §§push(int(§§pop()));
                                 if(!_loc5_)
                                 {
                                    break loop3;
                                 }
                                 break loop1;
                              }
                           }
                           _loc3_ = §§pop();
                           if(_loc4_)
                           {
                              break loop4;
                           }
                           break loop0;
                        }
                     }
                     break;
                  }
                  §§push(_loc3_);
                  break loop1;
               }
               §§goto(addr00c2);
            }
            if(§§pop() < _loc2_.GetBreakPositions().length)
            {
               if(_loc4_)
               {
                  break;
               }
            }
            break loop2;
         }
         §§push(_loc2_.GetBreakFactor(_loc3_) == 0);
         if(!_loc5_)
         {
            return §§pop();
         }
         addr00c2:
         return §§pop();
      }
      
      private function OnTableUsed(param1:int) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc3_:* = 0;
         var _loc2_:BreakableBehaviour = GetEntity().GetBehaviourByClass(BreakableBehaviour) as BreakableBehaviour;
         if(_loc4_)
         {
            if(_loc2_ != null)
            {
               loop0:
               while(true)
               {
                  if(!(_loc5_ && Boolean(this)))
                  {
                     while(true)
                     {
                        if(GetBoolPropertyValue("sharedBreakable"))
                        {
                           if(_loc5_ && Boolean(param1))
                           {
                              break;
                           }
                           §§push(0);
                           if(!_loc5_)
                           {
                              addr0094:
                              §§push(int(§§pop()));
                           }
                           else
                           {
                              addr0080:
                              §§push(int(§§pop()));
                              if(_loc4_)
                              {
                                 §§goto(addr0094);
                              }
                           }
                        }
                        else
                        {
                           §§push(param1);
                           if(!_loc5_)
                           {
                              §§goto(addr0080);
                           }
                        }
                        _loc3_ = §§pop();
                        if(!_loc5_)
                        {
                           break;
                        }
                        break loop0;
                     }
                  }
                  _loc2_.AddBreakFactor(_loc3_,this.GetBreakPerUser());
                  break;
               }
            }
         }
      }
      
      protected function GetBreakPerUser() : Number
      {
         return Utils.Random(15,25);
      }
      
      protected function ProcessQueue() : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         while(true)
         {
            if(_loc5_)
            {
               if(!this.IsEnterAllowed())
               {
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     break;
                  }
               }
               var _loc1_:Vector.<int> = new Vector.<int>();
               var _loc2_:int = 0;
               loop0:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc2_);
                     if(!_loc6_)
                     {
                        if(§§pop() < this.m_users.length)
                        {
                           var _temp_5:* = this.m_users[_loc2_] == null;
                           §§push(_temp_5);
                           §§push(_temp_5);
                           if(!_loc6_)
                           {
                              while(true)
                              {
                                 if(§§pop())
                                 {
                                    if(!(_loc5_ || Boolean(this)))
                                    {
                                       break;
                                    }
                                    §§pop();
                                    §§push(this.IsTableBroken(_loc2_));
                                    if(!_loc5_)
                                    {
                                       break;
                                    }
                                    §§push(!§§pop());
                                    if(!(_loc5_ || Boolean(_loc1_)))
                                    {
                                       break loop0;
                                    }
                                 }
                                 if(!§§pop())
                                 {
                                    continue loop0;
                                 }
                                 _loc1_.push(_loc2_);
                                 if(_loc5_)
                                 {
                                    continue loop0;
                                 }
                                 §§goto(addr00fc);
                              }
                              §§goto(addr014e);
                           }
                           §§goto(addr013d);
                        }
                        §§goto(addr0128);
                     }
                     §§goto(addr00dc);
                  }
                  _loc2_++;
                  return;
               }
               addr0131:
               var _temp_2:* = §§pop();
               addr014e:
               addr013d:
               §§push(_temp_2);
               if(_temp_2)
               {
                  if(_loc5_)
                  {
                     §§pop();
                     §§push(_loc1_.length > 0);
                  }
               }
               if(!§§pop())
               {
                  break loop3;
               }
               §§push(Utils.RandomInt(0,_loc1_.length - 1));
               if(_loc5_ || Boolean(_loc3_))
               {
                  addr00dc:
                  §§push(int(§§pop()));
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     _loc3_ = §§pop();
                     §§push(int(_loc1_.splice(_loc3_,1)[0]));
                  }
               }
               _loc4_ = §§pop();
               this.m_users[_loc4_] = this.m_queue.shift();
               this.m_users[_loc4_].StartUsing(this.GetTablePosition(_loc4_),this.IsTableInverted(_loc4_));
               while(true)
               {
                  §§goto(addr0131);
                  this.m_users[_loc4_] = this.m_queue.shift();
                  this.m_users[_loc4_].StartUsing(this.GetTablePosition(_loc4_),this.IsTableInverted(_loc4_));
               }
               break;
               addr0128:
            }
            break;
         }
      }
      
      public function IsEnterAllowed() : Boolean
      {
         return true;
      }
      
      public function GetTableCount() : int
      {
         return this.m_users.length;
      }
      
      public function GetTablePosition(param1:int) : Number
      {
         return GetArrayPropertyValue("guestPositions")[param1];
      }
      
      public function IsTableInverted(param1:int) : Boolean
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         §§push(GetArrayPropertyValue("guestFlips")[param1] == 0);
         if(!(_loc3_ && Boolean(_loc3_)))
         {
            return !§§pop();
         }
      }
      
      public function AddRequest(param1:ITableBasedServiceUser) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            this.m_queue.push(param1);
            if(_loc3_)
            {
               this.ProcessQueue();
            }
         }
      }
      
      public function GetQueueLength() : int
      {
         return this.m_queue.length;
      }
      
      public function CancelRequest(param1:ITableBasedServiceUser) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:int = 0;
         while(true)
         {
            if(_loc2_ < this.m_queue.length)
            {
               if(this.m_queue[_loc2_] == param1)
               {
                  if(_loc4_ && _loc3_)
                  {
                     continue;
                  }
                  this.m_queue.splice(_loc2_,1);
                  if(!_loc3_)
                  {
                     break;
                  }
                  this.ProcessQueue();
                  if(_loc3_)
                  {
                     break;
                  }
               }
               _loc2_++;
               if(_loc3_)
               {
                  continue;
               }
            }
            throw new IllegalOperationError();
         }
      }
      
      public function FinishedUse(param1:ITableBasedServiceUser) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:int = 0;
         while(_loc2_ < this.m_users.length)
         {
            if(this.m_users[_loc2_] == param1)
            {
               this.m_users[_loc2_] = null;
               this.OnTableUsed(_loc2_);
               this.ProcessQueue();
               return;
            }
            _loc2_++;
         }
      }
      
      public function GetServiceSpeed() : Number
      {
         return 7;
      }
      
      override protected function GetLoad() : Number
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:ITableBasedServiceUser = null;
         var _loc1_:int = 0;
         for each(_loc2_ in this.m_users)
         {
            if(_loc6_ || Boolean(this))
            {
               if(_loc2_ == null)
               {
                  continue;
               }
               if(_loc5_)
               {
                  continue;
               }
            }
            _loc1_++;
         }
         return Number(_loc1_ + this.m_queue.length) / this.m_users.length;
      }
   }
}

