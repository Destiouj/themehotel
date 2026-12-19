package FGKit.Properties
{
   public class ObjectProperty extends Property
   {
      
      private var m_value:Object;
      
      public function ObjectProperty()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || Boolean(this))
            {
               super();
               if(!_loc2_)
               {
                  break;
               }
            }
            this.m_value = null;
            break;
         }
      }
      
      public static function Create(param1:String, param2:Object) : ObjectProperty
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:ObjectProperty = new ObjectProperty();
         while(true)
         {
            if(_loc5_)
            {
               _loc3_.SetName(param1);
               if(_loc4_)
               {
                  break;
               }
            }
            _loc3_.SetValue(param2);
            break;
         }
         return _loc3_;
      }
      
      override public function GetStringValue() : String
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_)
            {
               if(this.m_value == null)
               {
                  §§push("null");
                  break;
               }
            }
            return this.m_value.toString();
         }
         return §§pop();
      }
      
      override public function CanSetStringValue(param1:String) : Boolean
      {
         return true;
      }
      
      override public function SetStringValue(param1:String) : Boolean
      {
         return false;
      }
      
      public function GetValue() : Object
      {
         return this.m_value;
      }
      
      public function SetValue(param1:Object) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || _loc2_)
            {
               if(this.m_value == param1)
               {
                  break;
               }
               if(!_loc3_)
               {
                  break;
               }
               this.m_value = param1;
               if(!_loc3_)
               {
                  break;
               }
            }
            OnValueChanged();
            break;
         }
      }
   }
}

