package FGKit.Properties
{
   public class NumberArrayProperty extends ArrayProperty
   {
      
      public function NumberArrayProperty()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || _loc1_)
         {
            super();
         }
      }
      
      public static function Create(param1:String, param2:Array) : NumberArrayProperty
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc3_:NumberArrayProperty = new NumberArrayProperty();
         while(true)
         {
            if(!_loc5_)
            {
               _loc3_.SetName(param1);
               if(!_loc4_)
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
         return (param1 as Number).toString();
      }
      
      override protected function ConvertFromString(param1:String) : Object
      {
         return new Number(param1);
      }
      
      override protected function Equals(param1:Object, param2:Object) : Boolean
      {
         return param1 as Number == param2 as Number;
      }
   }
}

