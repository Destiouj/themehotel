package FGKit.Properties
{
   import FGKit.Utils;
   import flash.geom.Point;
   
   public class PointArrayProperty extends ArrayProperty
   {
      
      public function PointArrayProperty()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
      
      public static function Create(param1:String, param2:Array) : PointArrayProperty
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:PointArrayProperty = new PointArrayProperty();
         while(true)
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               _loc3_.SetName(param1);
               if(!(_loc5_ || Boolean(param1)))
               {
                  break;
               }
            }
            _loc3_.SetValue(param2);
            break;
         }
         return _loc3_;
      }
      
      override public function CanSetStringValue(param1:String) : Boolean
      {
         return true;
      }
      
      override protected function ConvertToString(param1:Object) : String
      {
         return Utils.PointToString(param1 as Point);
      }
      
      override protected function ConvertFromString(param1:String) : Object
      {
         return Utils.StringToPoint(param1);
      }
      
      override protected function Equals(param1:Object, param2:Object) : Boolean
      {
         return (param1 as Point).equals(param2 as Point);
      }
      
      public function AddShift(param1:Point) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:Point = null;
         for each(_loc2_ in GetValue())
         {
            if(!_loc6_)
            {
               _loc2_.x += param1.x;
               if(!(_loc6_ && Boolean(param1)))
               {
                  _loc2_.y += param1.y;
               }
            }
         }
         if(!_loc6_)
         {
            OnValueChanged();
         }
      }
   }
}

