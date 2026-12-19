package FGKit.World
{
   import FGKit.Serializers.WorldXmlDeserializer;
   import FGKit.Serializers.WorldXmlSerializer;
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.xml.XMLDocument;
   
   public class EntityTemplatesManager extends EventDispatcher
   {
      
      public static var TEMPLATE_CHANED:String = "templateChanged";
      
      private static var m_instance:EntityTemplatesManager;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(!_loc1_)
      {
         TEMPLATE_CHANED = "templateChanged";
      }
      
      private var m_templates:Array;
      
      public function EntityTemplatesManager()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || _loc2_)
         {
            super();
            if(!(_loc1_ && _loc1_))
            {
               this.m_templates = [];
            }
         }
      }
      
      public static function Instance() : EntityTemplatesManager
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc2_)
               {
                  §§push(m_instance);
                  if(_loc1_ && _loc2_)
                  {
                     break;
                  }
                  if(§§pop() != null)
                  {
                     break loop0;
                  }
                  if(!(_loc2_ || _loc1_))
                  {
                     break loop0;
                  }
               }
               m_instance = new EntityTemplatesManager();
               break loop0;
            }
            return §§pop();
         }
         §§push(m_instance);
         break loop1;
      }
      
      public function Load(param1:XMLDocument) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:WorldXmlDeserializer = new WorldXmlDeserializer(this);
         if(!_loc4_)
         {
            this.m_templates = _loc2_.DeserializeEntityTemplates(param1);
         }
      }
      
      public function Save() : XMLDocument
      {
         var _loc1_:WorldXmlSerializer = new WorldXmlSerializer();
         return _loc1_.SerializeEntityTemplates(this.m_templates);
      }
      
      public function AddTemplate(param1:EntityTemplate) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               this.m_templates.push(param1);
               if(!(_loc2_ || _loc2_))
               {
                  break;
               }
            }
            this.OnTemplateChanged();
            break;
         }
      }
      
      public function ReplaceTemplate(param1:EntityTemplate, param2:EntityTemplate) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:int = 0;
         while(true)
         {
            if(_loc3_ < this.m_templates.length)
            {
               §§push(this.m_templates);
               if(_loc4_ && Boolean(_loc3_))
               {
                  break;
               }
               §§push(_loc3_);
               if(_loc5_)
               {
                  if(§§pop()[§§pop()] == param1)
                  {
                     if(!_loc4_)
                     {
                        §§push(this.m_templates);
                        break;
                     }
                  }
                  _loc3_++;
                  if(_loc4_)
                  {
                     §§goto(addr009b);
                  }
                  continue;
               }
               §§pop()[§§pop()] = param2;
               if(!(_loc4_ && Boolean(this)))
               {
                  this.OnTemplateChanged();
                  if(!_loc4_)
                  {
                     return;
                  }
               }
            }
            addr009b:
            throw new IllegalOperationError();
         }
         §§goto(addr0059);
         §§push(_loc3_);
      }
      
      private function OnTemplateChanged() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || Boolean(this))
         {
            dispatchEvent(new Event(TEMPLATE_CHANED));
         }
      }
      
      public function GetTemplateByName(param1:String) : EntityTemplate
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:int = 0;
         loop0:
         do
         {
            if(_loc2_ >= this.m_templates.length)
            {
               break;
            }
            while(true)
            {
               §§push(this.m_templates);
               if(!_loc3_)
               {
                  §§push(_loc2_);
                  if(_loc3_)
                  {
                     break;
                  }
                  if(§§pop()[§§pop()].GetName() != param1)
                  {
                     continue loop0;
                  }
                  if(!(_loc4_ || Boolean(this)))
                  {
                     continue loop0;
                  }
                  §§push(this.m_templates);
               }
               §§push(_loc2_);
               break;
            }
            return §§pop()[§§pop()];
         }
         while(_loc2_++, _loc4_);
         return null;
      }
      
      public function GetTemplateByFriendlyName(param1:String) : EntityTemplate
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:int = 0;
         while(true)
         {
            if(_loc2_ >= this.m_templates.length)
            {
               addr0083:
               return null;
            }
            §§push(this.m_templates);
            if(!_loc3_)
            {
               break;
            }
            §§push(_loc2_);
            if(_loc4_)
            {
               return §§pop()[§§pop()];
            }
            if(§§pop()[§§pop()].GetFriendlyName() == param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  §§push(this.m_templates);
                  break;
               }
            }
            _loc2_++;
            if(!(_loc3_ || _loc3_))
            {
               §§goto(addr0083);
            }
         }
         §§goto(addr0055);
         §§push(_loc2_);
      }
      
      public function GetTemplatesCount() : int
      {
         return this.m_templates.length;
      }
      
      public function GetTemplateAt(param1:int) : EntityTemplate
      {
         return this.m_templates[param1];
      }
      
      public function GetTemplates() : Array
      {
         return this.m_templates;
      }
   }
}

