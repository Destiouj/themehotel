package FGKit.Properties
{
   import FGKit.Utils;
   import flash.errors.IllegalOperationError;
   
   public class Property
   {
      
      private var m_name:String;
      
      private var m_object:ObjectWithProperties;
      
      public function Property()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
      
      public function GetStringValue() : String
      {
         throw "Abstract function called";
      }
      
      public function CanSetStringValue(param1:String) : Boolean
      {
         throw "Abstract function called";
      }
      
      public function SetStringValue(param1:String) : Boolean
      {
         throw "Abstract function called";
      }
      
      public function GetName() : String
      {
         return this.m_name;
      }
      
      public function SetName(param1:String) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(param1))
         {
            this.m_name = param1;
         }
      }
      
      public function Clone() : Property
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         var _loc1_:Property = new (Utils.GetClass(this))() as Property;
         if(!_loc2_)
         {
            _loc1_.SetName(this.GetName());
            if(_loc3_ || _loc3_)
            {
               _loc1_.SetStringValue(this.GetStringValue());
            }
         }
         return _loc1_;
      }
      
      protected function OnValueChanged() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || Boolean(this))
         {
            while(true)
            {
               §§push(this.m_object);
               if(_loc1_)
               {
                  if(§§pop() == null)
                  {
                     break;
                  }
                  if(!(_loc1_ || _loc1_))
                  {
                     break;
                  }
                  §§push(this.m_object);
               }
               §§pop().OnPropertyChanged(this.m_name);
               break;
            }
         }
      }
      
      internal function OnAddedToObject(param1:ObjectWithProperties) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(this)))
         {
            if(this.m_object != null)
            {
               if(!_loc2_)
               {
                  throw new IllegalOperationError("Property is already attached to object");
               }
            }
            else
            {
               this.m_object = param1;
            }
         }
      }
      
      internal function OnRemovedFromObject(param1:ObjectWithProperties) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            if(this.m_object != param1)
            {
               if(_loc3_ || _loc2_)
               {
                  throw new IllegalOperationError("Property is not attached to this object");
               }
            }
         }
         this.m_object = null;
      }
   }
}

