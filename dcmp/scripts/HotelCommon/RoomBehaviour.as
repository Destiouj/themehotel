package HotelCommon
{
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.NumberProperty;
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   import flash.errors.IllegalOperationError;
   
   public class RoomBehaviour extends Behaviour
   {
      
      private var m_guest:GuestBehaviour;
      
      private var m_cleannessPropery:NumberProperty;
      
      private var m_cleaners:Vector.<PersonBehaviour>;
      
      public function RoomBehaviour()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            if(!_loc2_)
            {
               this.m_cleaners = new Vector.<PersonBehaviour>();
               while(true)
               {
                  if(_loc1_)
                  {
                     super();
                     if(_loc2_ && Boolean(this))
                     {
                        break loop0;
                     }
                     this.m_cleannessPropery = NumberProperty.Create("cleanness",100);
                     if(_loc2_ && _loc1_)
                     {
                        break;
                     }
                  }
                  AddProperty(this.m_cleannessPropery);
                  if(!(_loc2_ && _loc1_))
                  {
                     break;
                  }
                  break loop0;
               }
            }
            AddProperty(IntProperty.Create("guestsStayed",0));
            break;
         }
      }
      
      public function GetGuest() : GuestBehaviour
      {
         return this.m_guest;
      }
      
      public function RemoveGuest(param1:PersonBehaviour) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc2_)
            {
               if(this.m_guest != param1)
               {
                  if(!_loc2_)
                  {
                     throw new IllegalOperationError();
                  }
                  break;
               }
            }
            this.m_guest = null;
            break;
         }
      }
      
      public function SetGuest(param1:GuestBehaviour) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            if(this.m_guest != null)
            {
               if(!_loc2_)
               {
                  §§goto(addr0028);
               }
            }
            SetIntPropertyValue("guestsStayed",GetIntPropertyValue("guestsStayed") + 1);
            if(!(_loc2_ && _loc2_))
            {
               this.m_guest = param1;
            }
            return;
         }
         addr0028:
         throw new IllegalOperationError();
      }
      
      public function RestoreGuestAfterLoad(param1:GuestBehaviour) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            if(this.m_guest != null)
            {
               if(_loc3_)
               {
                  throw new IllegalOperationError();
               }
            }
            this.m_guest = param1;
         }
      }
      
      public function HasCleaner() : Boolean
      {
         return this.m_cleaners.length > 0;
      }
      
      public function RemoveCleaner(param1:PersonBehaviour) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:int = this.m_cleaners.indexOf(param1);
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ == -1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  throw new IllegalOperationError();
               }
            }
            this.m_cleaners.splice(_loc2_,1);
         }
      }
      
      public function AddCleaner(param1:PersonBehaviour) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            if(this.m_cleaners.indexOf(param1) != -1)
            {
               if(!_loc3_)
               {
                  throw new IllegalOperationError();
               }
            }
            else
            {
               this.m_cleaners.push(param1);
            }
         }
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               if(this.m_guest == null)
               {
                  §§push(this);
                  §§push(param1);
                  if(_loc2_ || _loc2_)
                  {
                     §§push(-§§pop());
                     if(_loc2_)
                     {
                        §§push(§§pop() * 0.1);
                     }
                  }
                  §§pop().AddCleanness(§§pop());
                  break;
               }
               if(_loc3_ && Boolean(this))
               {
                  break;
               }
            }
            while(true)
            {
               §§push(this);
               §§push(param1);
               if(_loc2_ || Boolean(param1))
               {
                  §§push(-§§pop());
                  if(!_loc2_)
                  {
                     break;
                  }
               }
               §§push(§§pop() * 0.5);
               break;
            }
            §§pop().AddCleanness(§§pop());
            if(_loc3_)
            {
            }
            break;
         }
      }
      
      public function AddCleanness(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         §§push(Utils);
         §§push(this.m_cleannessPropery.GetValue());
         if(_loc4_)
         {
            §§push(§§pop() + param1);
         }
         §§push(§§pop().Clamp(§§pop(),0,100));
         if(_loc4_ || Boolean(param1))
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         if(_loc4_ || _loc3_)
         {
            this.m_cleannessPropery.SetValue(_loc2_);
         }
      }
      
      public function GetCleanness() : Number
      {
         return this.m_cleannessPropery.GetValue();
      }
   }
}

