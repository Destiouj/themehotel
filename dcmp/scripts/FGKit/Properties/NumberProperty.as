package FGKit.Properties
{
   public class NumberProperty extends Property
   {
      
      private var m_value:Number;
      
      public function NumberProperty()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || _loc1_)
         {
            super();
            if(!(_loc1_ && Boolean(this)))
            {
               this.m_value = 0;
            }
         }
      }
      
      public static function Create(param1:String, param2:Number) : NumberProperty
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:NumberProperty = new NumberProperty();
         while(true)
         {
            if(!(_loc4_ && Boolean(NumberProperty)))
            {
               _loc3_.SetName(param1);
               if(!_loc5_)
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
         return this.m_value.toString();
      }
      
      override public function CanSetStringValue(param1:String) : Boolean
      {
         return !isNaN(new Number(param1));
      }
      
      override public function SetStringValue(param1:String) : Boolean
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:Number = new Number(param1);
         if(!isNaN(_loc2_))
         {
            if(this.m_value != _loc2_)
            {
               if(!_loc3_)
               {
                  this.m_value = _loc2_;
               }
               OnValueChanged();
            }
            §§push(true);
            if(_loc4_)
            {
               return §§pop();
            }
         }
         else
         {
            return false;
         }
         return §§pop();
      }
      
      public function GetValue() : Number
      {
         return this.m_value;
      }
      
      public function SetValue(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_)
            {
               if(this.m_value == param1)
               {
                  break;
               }
               if(!_loc3_)
               {
                  this.m_value = param1;
                  if(!(_loc2_ || Boolean(param1)))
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

