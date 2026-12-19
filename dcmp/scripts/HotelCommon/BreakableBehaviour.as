package HotelCommon
{
   import FGKit.Properties.NumberArrayProperty;
   import FGKit.Properties.PointArrayProperty;
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   import FGKit.World.World;
   import flash.errors.IllegalOperationError;
   
   public class BreakableBehaviour extends Behaviour
   {
      
      private var m_timer:Number = 0;
      
      private var m_breakPoints:PointArrayProperty;
      
      private var m_breakFactors:NumberArrayProperty;
      
      private var m_breakTimers:NumberArrayProperty;
      
      private var m_mechanics:Array;
      
      public function BreakableBehaviour()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         this.m_mechanics = [];
         super();
         this.m_breakFactors = NumberArrayProperty.Create("breakFactors",[]);
         this.m_breakPoints = PointArrayProperty.Create("breakPoints",[]);
         while(true)
         {
            if(_loc1_)
            {
               this.m_breakTimers = NumberArrayProperty.Create("breakTimers",[]);
               if(!_loc1_)
               {
                  break;
               }
               AddProperty(this.m_breakFactors);
            }
            AddProperty(this.m_breakTimers);
            AddProperty(this.m_breakPoints);
            break;
         }
      }
      
      override public function OnAddedToWorld(param1:World) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc2_)
               {
                  if(this.m_breakFactors.GetValue().length != 0)
                  {
                     break;
                  }
                  if(_loc2_ && Boolean(param1))
                  {
                     break loop0;
                  }
               }
               this.RandomizeBreakFactors();
               if(_loc3_ || Boolean(param1))
               {
                  break;
               }
               break loop0;
            }
            this.m_mechanics.length = this.m_breakPoints.GetValue().length;
            break;
         }
      }
      
      public function RandomizeBreakFactors() : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc1_:int = int(this.m_breakPoints.GetValue().length);
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(true)
         {
            if(_loc4_ >= _loc1_)
            {
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  this.m_breakFactors.SetValue(_loc2_);
                  if(!(_loc6_ && Boolean(_loc1_)))
                  {
                     break;
                  }
                  §§goto(addr00b4);
               }
               break;
            }
            _loc2_.push(Utils.Random(150,200));
            if(_loc5_)
            {
               _loc3_.push(0);
               if(_loc5_)
               {
                  _loc4_++;
                  if(_loc6_ && Boolean(this))
                  {
                     break;
                  }
               }
            }
         }
         this.m_breakTimers.SetValue(_loc3_);
         addr00b4:
      }
      
      public function GetBreakPositions() : Array
      {
         return this.m_breakPoints.GetValue();
      }
      
      public function IsBroken(param1:int) : Boolean
      {
         return this.m_breakFactors.GetValueAt(param1) == 0;
      }
      
      public function GetBrokenTimer(param1:int) : Number
      {
         return this.m_breakTimers.GetValueAt(param1) as Number;
      }
      
      public function Repair(param1:MechanicBehaviour, param2:int) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_)
         {
            while(true)
            {
               if(param1 != this.m_mechanics[param2])
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     throw new IllegalOperationError();
                  }
                  addr006c:
                  this.m_breakTimers.SetValueAt(param2,0);
                  if(_loc3_)
                  {
                     break;
                  }
               }
               else
               {
                  this.m_breakFactors.SetValueAt(param2,100);
                  if(!(_loc3_ && Boolean(param2)))
                  {
                     §§goto(addr006c);
                  }
               }
               GetEntity().AcceptMessage(new RepairedMessage(GetEntity()));
               break;
            }
         }
      }
      
      public function SetMechanic(param1:int, param2:MechanicBehaviour) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc3_)
               {
                  §§push(this.m_mechanics);
                  if(_loc3_)
                  {
                     break;
                  }
                  §§push(param1);
                  if(_loc3_ && Boolean(param2))
                  {
                     break loop0;
                  }
                  if(§§pop()[§§pop()] != null)
                  {
                     if(_loc4_ || Boolean(param2))
                     {
                        throw new IllegalOperationError();
                     }
                  }
               }
               §§push(this.m_mechanics);
               break;
            }
            §§push(param1);
            break;
         }
         §§pop()[§§pop()] = param2;
      }
      
      public function RemoveMechanic(param1:int, param2:MechanicBehaviour) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc3_)
               {
                  §§push(this.m_mechanics);
                  if(!_loc3_)
                  {
                     break;
                  }
                  §§push(param1);
                  if(_loc4_)
                  {
                     break loop0;
                  }
                  if(§§pop()[§§pop()] != param2)
                  {
                     if(_loc3_ || _loc3_)
                     {
                        throw new IllegalOperationError();
                     }
                  }
               }
               §§push(this.m_mechanics);
               break;
            }
            §§push(param1);
            break;
         }
         §§pop()[§§pop()] = null;
      }
      
      public function HasMechanic(param1:int) : Boolean
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         §§push(this.m_mechanics[param1] == null);
         if(_loc3_ || Boolean(param1))
         {
            return !§§pop();
         }
      }
      
      public function GetBreakFactor(param1:int) : Number
      {
         return this.m_breakFactors.GetValueAt(param1) as Number;
      }
      
      public function AddBreakFactor(param1:int, param2:Number) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:Number = Math.max((this.m_breakFactors.GetValueAt(param1) as Number) - param2,0);
         if(!_loc4_)
         {
            this.m_breakFactors.SetValueAt(param1,_loc3_);
         }
      }
      
      public function GetGameLogic() : HotelGameLogic
      {
         return GetEntity().GetWorld().GetObjectPropertyValue("gameLogic") as HotelGameLogic;
      }
      
      public function GetWorldQuery() : WorldQuery
      {
         return this.GetGameLogic().GetWorldQuery();
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:int = 0;
         while(_loc2_ < this.m_breakFactors.GetValue().length)
         {
            if(this.m_breakFactors.GetValue()[_loc2_] == 0)
            {
               if(!_loc3_)
               {
                  continue;
               }
               this.m_breakTimers.SetValueAt(_loc2_,this.m_breakTimers.GetValueAt(_loc2_) + param1);
               if(!_loc3_)
               {
                  continue;
               }
            }
            _loc2_++;
            if(!_loc3_)
            {
               break;
            }
         }
      }
   }
}

