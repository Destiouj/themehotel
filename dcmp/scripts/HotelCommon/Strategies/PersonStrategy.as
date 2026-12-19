package HotelCommon.Strategies
{
   import HotelCommon.PersonBehaviour;
   import flash.errors.IllegalOperationError;
   
   public class PersonStrategy
   {
      
      protected var m_person:PersonBehaviour;
      
      public function PersonStrategy()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            super();
         }
      }
      
      public function SetPerson(param1:PersonBehaviour) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(this)))
         {
            this.m_person = param1;
         }
      }
      
      public function GetPerson() : PersonBehaviour
      {
         return this.m_person;
      }
      
      public function Init() : void
      {
      }
      
      public function IsInitialized() : Boolean
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         §§push(this.m_person == null);
         if(!_loc1_)
         {
            return !§§pop();
         }
      }
      
      public function Update(param1:Number) : int
      {
         throw new IllegalOperationError("Abstract");
      }
      
      public function GetCurrentSubStrategy() : PersonStrategy
      {
         return null;
      }
   }
}

