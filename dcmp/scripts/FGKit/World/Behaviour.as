package FGKit.World
{
   import FGKit.Messages.BehaviourFinishedMessage;
   import FGKit.Messages.Message;
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Utils;
   import flash.errors.IllegalOperationError;
   
   public class Behaviour extends ObjectWithProperties
   {
      
      private var m_entity:Entity = null;
      
      internal var m_active:Boolean = true;
      
      private var m_name:String = null;
      
      public function Behaviour()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            super();
         }
      }
      
      public function IsActive() : Boolean
      {
         return this.m_active;
      }
      
      public function SetActive(param1:Boolean) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(this))
         {
            this.m_active = param1;
         }
      }
      
      protected function Finish() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && _loc1_))
         {
            this.SetActive(false);
            if(_loc1_)
            {
               this.GetEntity().AcceptMessage(new BehaviourFinishedMessage(this.GetEntity(),this));
            }
         }
      }
      
      public function GetName() : String
      {
         return this.m_name;
      }
      
      public function SetName(param1:String) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(_loc3_)))
         {
            this.m_name = param1;
         }
      }
      
      public function Update(param1:Number) : void
      {
      }
      
      public function OnPhysicsStep(param1:Number) : void
      {
      }
      
      public function OnAddedToEntity(param1:Entity) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc2_)
         {
            if(this.m_entity != null)
            {
               if(!_loc2_)
               {
                  throw new IllegalOperationError("Behaviour is already added to entity");
               }
            }
         }
         this.m_entity = param1;
      }
      
      public function OnRemovedFromEntity(param1:Entity) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            if(this.m_entity != param1)
            {
               if(_loc2_)
               {
                  §§goto(addr002f);
               }
            }
            this.m_entity = null;
            return;
         }
         addr002f:
         throw new IllegalOperationError("Behaviour is not added to this entity");
      }
      
      public function OnAddedToWorld(param1:World) : void
      {
      }
      
      public function OnRemovedFromWorld(param1:World) : void
      {
      }
      
      public function GetEntity() : Entity
      {
         return this.m_entity;
      }
      
      public function AcceptMessage(param1:Message) : Boolean
      {
         return false;
      }
      
      public function Clone() : Behaviour
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:Behaviour = new (Utils.GetClass(this))();
         if(!_loc3_)
         {
            _loc1_.m_active = this.m_active;
            while(true)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.m_name = this.m_name;
                  if(!(_loc2_ || _loc2_))
                  {
                     break;
                  }
               }
               CopyProperties(_loc1_);
               break;
            }
         }
         return _loc1_;
      }
   }
}

