package FGKit.Properties
{
   import FGKit.Utils;
   import flash.utils.Dictionary;
   
   public class DictionaryProperty extends Property
   {
      
      private var m_value:Dictionary;
      
      public function DictionaryProperty()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               this.m_value = new Dictionary();
               if(!_loc1_)
               {
                  break;
               }
            }
            super();
            break;
         }
      }
      
      public static function Create(param1:String, param2:Dictionary) : DictionaryProperty
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:DictionaryProperty = new DictionaryProperty();
         while(true)
         {
            if(_loc5_ || Boolean(DictionaryProperty))
            {
               _loc3_.SetName(param1);
               if(_loc4_ && Boolean(param2))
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
         return Utils.DictionaryToString(this.m_value);
      }
      
      override public function SetStringValue(param1:String) : Boolean
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            this.m_value = Utils.StringToDictionary(param1);
         }
         return true;
      }
      
      override public function CanSetStringValue(param1:String) : Boolean
      {
         return true;
      }
      
      public function GetValue() : Dictionary
      {
         return this.m_value;
      }
      
      public function SetValue(param1:Dictionary) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_ || Boolean(_loc3_))
            {
               this.m_value = param1;
               if(_loc3_ && Boolean(_loc3_))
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

