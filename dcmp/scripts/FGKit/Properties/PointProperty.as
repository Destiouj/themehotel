package FGKit.Properties
{
   import FGKit.Utils;
   import flash.geom.Point;
   
   public class PointProperty extends Property
   {
      
      private var m_value:Point;
      
      public function PointProperty()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!_loc2_)
            {
               super();
               if(!(_loc1_ || Boolean(this)))
               {
                  break;
               }
            }
            this.m_value = new Point();
            break;
         }
      }
      
      public static function Create(param1:String, param2:Number, param3:Number) : PointProperty
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc4_:PointProperty = new PointProperty();
         _loc4_.SetName(param1);
         if(!(_loc6_ && Boolean(param1)))
         {
            _loc4_.SetValueXY(param2,param3);
         }
         return _loc4_;
      }
      
      override public function GetStringValue() : String
      {
         return Utils.PointToString(this.m_value);
      }
      
      override public function CanSetStringValue(param1:String) : Boolean
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         §§push(Utils.StringToPoint(param1) == null);
         if(!(_loc3_ && Boolean(this)))
         {
            return !§§pop();
         }
      }
      
      override public function SetStringValue(param1:String) : Boolean
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:Point = Utils.StringToPoint(param1);
         if(_loc2_ != null)
         {
            while(true)
            {
               §§push(this.m_value.x == _loc2_.x);
               if(_loc4_ || _loc3_)
               {
                  var _temp_3:* = !§§pop();
                  §§push(_temp_3);
                  if(!_temp_3)
                  {
                     §§pop();
                     §§push(this.m_value.y != _loc2_.y);
                     if(!_loc4_)
                     {
                        break;
                     }
                  }
               }
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     this.m_value.x = _loc2_.x;
                     this.m_value.y = _loc2_.y;
                  }
                  OnValueChanged();
               }
               return true;
            }
            return §§pop();
         }
         return false;
      }
      
      public function GetValue() : Point
      {
         return this.m_value;
      }
      
      public function SetValueXY(param1:Number, param2:Number) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc3_ && Boolean(param2)))
               {
                  while(true)
                  {
                     §§push(this.m_value.x == param1);
                     if(_loc4_ || Boolean(param1))
                     {
                        §§push(!§§pop());
                        if(_loc4_)
                        {
                           var _temp_4:* = §§pop();
                           §§push(_temp_4);
                           if(_temp_4)
                           {
                              break;
                           }
                           if(!(_loc4_ || Boolean(this)))
                           {
                              break;
                           }
                        }
                        §§pop();
                        if(!_loc4_)
                        {
                           break loop0;
                        }
                        §§push(this.m_value.y == param2);
                        if(_loc3_ && Boolean(param1))
                        {
                           break;
                        }
                     }
                     §§push(!§§pop());
                     break;
                  }
                  if(!§§pop())
                  {
                     break;
                  }
                  if(_loc3_)
                  {
                     break loop0;
                  }
                  this.m_value.x = param1;
                  if(_loc3_ && _loc3_)
                  {
                     break loop0;
                  }
               }
               this.m_value.y = param2;
               if(_loc4_)
               {
                  break loop0;
               }
               break;
            }
            return;
         }
         OnValueChanged();
         break loop1;
      }
      
      public function SetValue(param1:Point) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.SetValueXY(param1.x,param1.y);
         }
      }
      
      public function AddShift(param1:Point) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!_loc3_)
            {
               this.m_value.x += param1.x;
               if(_loc2_ || Boolean(this))
               {
                  this.m_value.y += param1.y;
                  if(!_loc2_)
                  {
                     break;
                  }
               }
            }
            OnValueChanged();
            break;
         }
      }
   }
}

