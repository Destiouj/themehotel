package HotelCommon
{
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.PointProperty;
   import FGKit.World.Behaviour;
   import flash.errors.IllegalOperationError;
   
   public class ReceptionBehaviour extends Behaviour
   {
      
      private var m_receptionist:ReceptionistBehaviour;
      
      private var m_working:Boolean = false;
      
      private var m_requests:Vector.<IReceptionUser>;
      
      private var m_currentUser:IReceptionUser;
      
      private var m_currentUserTimer:Number = 0;
      
      public function ReceptionBehaviour()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         this.m_requests = new Vector.<IReceptionUser>();
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            super();
            AddProperty(PointProperty.Create("queueRange",0,20));
            if(_loc1_ || _loc1_)
            {
               AddProperty(NumberProperty.Create("workerPosition",40));
            }
            AddProperty(NumberProperty.Create("guestPosition",30));
            AddProperty(IntProperty.Create("guestsServed",0));
         }
      }
      
      public function AddRequest(param1:IReceptionUser) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_requests.push(param1);
         }
      }
      
      public function CancelRequest(param1:IReceptionUser) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:int = this.m_requests.indexOf(param1);
         while(true)
         {
            if(!_loc3_)
            {
               if(_loc2_ == -1)
               {
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     throw new IllegalOperationError();
                  }
                  break;
               }
            }
            this.m_requests.splice(_loc2_,1);
            break;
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
            §§push(this.m_currentUser);
            if(!_loc2_)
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
                        loop4:
                        while(true)
                        {
                           §§push(null);
                           if(!_loc2_)
                           {
                              §§push(§§pop() == §§pop());
                              if(_loc2_)
                              {
                                 break loop3;
                              }
                              while(true)
                              {
                                 §§push(!§§pop());
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    var _temp_3:* = §§pop();
                                    §§push(_temp_3);
                                    §§push(_temp_3);
                                    if(!_loc3_)
                                    {
                                       break loop4;
                                    }
                                    if(!§§pop())
                                    {
                                       break;
                                    }
                                 }
                                 §§pop();
                                 §§push(this.m_working);
                                 if(_loc3_ || Boolean(this))
                                 {
                                    break;
                                 }
                                 break loop3;
                              }
                              if(§§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    break loop2;
                                 }
                                 §§push(this);
                                 §§push(this.m_currentUserTimer);
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§push(§§pop() - param1);
                                 }
                                 §§pop().m_currentUserTimer = §§pop();
                                 if(this.m_currentUserTimer <= 0)
                                 {
                                    AddIntPropertyValue("guestsServed",1);
                                    §§push(this.m_currentUser);
                                    if(!(_loc3_ || _loc2_))
                                    {
                                       break loop1;
                                    }
                                    §§pop().FinishProcess();
                                    this.m_currentUser = null;
                                 }
                              }
                              §§push(this.m_currentUser);
                              if(_loc2_)
                              {
                                 break loop1;
                              }
                              §§push(null);
                           }
                           var _temp_7:* = §§pop() == §§pop();
                           §§push(_temp_7);
                           §§push(_temp_7);
                           break;
                        }
                        if(§§pop())
                        {
                           if(!_loc2_)
                           {
                              §§pop();
                              §§push(this.m_requests.length > 0);
                           }
                        }
                        break;
                     }
                     if(§§pop())
                     {
                        this.m_currentUser = this.m_requests.shift();
                        break;
                     }
                     break loop0;
                  }
                  §§push(this.m_currentUser);
                  break;
               }
            }
            break loop1;
         }
      }
      
      public function SetReceptionist(param1:ReceptionistBehaviour) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            if(this.m_receptionist != null)
            {
               if(_loc3_)
               {
                  §§goto(addr0030);
               }
            }
            else
            {
               this.m_receptionist = param1;
            }
            return;
         }
         addr0030:
         throw new IllegalOperationError();
      }
      
      public function RemoveReceptionist(param1:ReceptionistBehaviour) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  if(this.m_receptionist != param1)
                  {
                     if(!_loc3_)
                     {
                        throw new IllegalOperationError();
                     }
                     break;
                  }
               }
               this.m_working = false;
               if(!_loc3_)
               {
                  break;
               }
               break loop0;
            }
            this.m_receptionist = null;
            break;
         }
      }
      
      public function GetReceptionist() : ReceptionistBehaviour
      {
         return this.m_receptionist;
      }
      
      public function StartWorking() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && Boolean(this)))
         {
            if(this.m_receptionist == null)
            {
               if(!_loc1_)
               {
                  throw new IllegalOperationError();
               }
            }
            else
            {
               this.m_working = true;
            }
         }
      }
      
      public function GetActualQueueLength() : int
      {
         return this.m_requests.length;
      }
      
      public function GetQueueLength() : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:* = int(this.m_requests.length);
         loop0:
         while(true)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(this.m_working)
               {
                  break;
               }
               if(_loc3_)
               {
                  break;
               }
            }
            while(true)
            {
               §§push(_loc1_);
               if(!_loc3_)
               {
                  §§push(int(§§pop() + 200));
                  if(_loc3_)
                  {
                     break;
                  }
               }
               _loc1_ = §§pop();
               break loop0;
            }
            §§goto(addr0060);
         }
         addr0060:
         return §§pop();
      }
   }
}

