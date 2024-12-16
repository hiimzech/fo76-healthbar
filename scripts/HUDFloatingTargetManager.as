package
{
   import Shared.AS3.Data.BSUIDataManager;
   import Shared.AS3.Data.FromClientDataEvent;
   import Shared.HUDModes;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="HUDFloatingTargetManager")]
   public class HUDFloatingTargetManager extends MovieClip
   {
      
      private static const AimInnerDistanceThreshold:Number = 20;
       
      
      private var m_Targets:Array;
      
      private var m_HudModes:Array;
      
      private var m_AimOuterDistanceThreshold:Number = 100;
      
      public function HUDFloatingTargetManager()
      {
         super();
         this.m_Targets = new Array();
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
      }
      
      private function onAddedToStage(param1:Event) : *
      {
         this.m_HudModes = new Array(HUDModes.ALL,HUDModes.ACTIVATE_TYPE,HUDModes.SIT_WAIT_MODE,HUDModes.VERTIBIRD_MODE,HUDModes.POWER_ARMOR,HUDModes.IRON_SIGHTS,HUDModes.SCOPE_MENU,HUDModes.INSIDE_MEMORY,HUDModes.WORKSHOP_MODE,HUDModes.CAMP_PLACEMENT,HUDModes.CROSSHAIR_AND_ACTIVATE_ONLY);
         BSUIDataManager.Subscribe("MapMenuDataChanges",this.onFloatingTargetChange);
         BSUIDataManager.Subscribe("HotMapMarkerData",this.onHotMapMenuData);
         BSUIDataManager.Subscribe("HUDModeData",this.onHudModeDataChange);
         BSUIDataManager.Subscribe("ReconMarkerData",this.onReconMarkerData);
      }
      
      private function onHudModeDataChange(param1:FromClientDataEvent) : *
      {
         this.visible = param1.data.showFloatingMarkers == true && this.m_HudModes.indexOf(param1.data.hudMode) != -1;
      }
      
      private function onHotMapMenuData(param1:FromClientDataEvent) : *
      {
         var _loc2_:uint = 0;
         var _loc3_:Array = BSUIDataManager.GetDataFromClient("MapMenuData").data.MarkerData;
         var _loc4_:Array = param1.data.updates;
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc2_ = this.getTargetByID(this.m_Targets,_loc4_[_loc5_].markerID);
            if(_loc2_ != uint.MAX_VALUE)
            {
               this.updateTargetHot(this.m_Targets[_loc2_],_loc4_[_loc5_]);
            }
            _loc5_++;
         }
      }
      
      private function onFloatingTargetChange(param1:FromClientDataEvent) : *
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:uint = 0;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:uint = 0;
         var _loc9_:Array = BSUIDataManager.GetDataFromClient("MapMenuData").data.MarkerData;
         var _loc10_:Array = param1.data.MarkerChanges;
         var _loc11_:uint = 0;
         for(; _loc11_ < _loc10_.length; _loc11_++)
         {
            _loc2_ = _loc10_[_loc11_].index;
            _loc3_ = _loc10_[_loc11_].type;
            _loc4_ = _loc10_[_loc11_].markerID;
            if(_loc3_ == "RemoveMarker")
            {
               if((_loc5_ = this.getTargetByID(this.m_Targets,_loc4_)) != uint.MAX_VALUE)
               {
                  removeChild(this.m_Targets[_loc5_]);
                  this.m_Targets.splice(_loc5_,1);
               }
               continue;
            }
            if(_loc2_ >= _loc9_.length)
            {
               continue;
            }
            if((_loc6_ = _loc9_[_loc2_]).markerType != "ActiveQuest" && _loc6_.markerType != "InactiveQuest" && _loc6_.markerType != "SharedQuest" && _loc6_.markerType != "MainActiveQuest")
            {
               continue;
            }
            _loc7_ = _loc6_.markerID;
            _loc8_ = this.getTargetByID(this.m_Targets,_loc7_);
            switch(_loc3_)
            {
               case "AddMarker":
                  if(_loc8_ != uint.MAX_VALUE)
                  {
                     this.updateTarget(this.m_Targets[_loc8_],_loc6_);
                  }
                  else
                  {
                     this.addTarget(_loc6_);
                  }
                  break;
               case "UpdateMarker":
               case "UpdateScreenCoords":
                  if(_loc8_ != uint.MAX_VALUE)
                  {
                     this.updateTarget(this.m_Targets[_loc8_],_loc6_);
                  }
                  else
                  {
                     this.addTarget(_loc6_);
                  }
                  break;
            }
         }
      }
      
      private function IsReconMarker(param1:HUDFloatingTarget) : Boolean
      {
         return param1.markerType == "Recon" || param1.markerType == "EnemyTargeted";
      }
      
      private function onReconMarkerData(param1:FromClientDataEvent) : *
      {
         var _loc2_:Boolean = false;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:Array = param1.data.reconMarkers;
         var _loc6_:Array = new Array();
         var _loc7_:uint = 0;
         while(_loc7_ < this.m_Targets.length)
         {
            _loc2_ = false;
            if(this.IsReconMarker(this.m_Targets[_loc7_]))
            {
               _loc3_ = this.getTargetByID(_loc5_,this.m_Targets[_loc7_].markerID);
               if(_loc3_ == uint.MAX_VALUE)
               {
                  removeChild(this.m_Targets[_loc7_]);
                  this.m_Targets.splice(_loc7_,1);
                  _loc2_ = true;
               }
            }
            if(!_loc2_)
            {
               _loc7_++;
            }
         }
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            if((_loc4_ = this.getTargetByID(this.m_Targets,_loc5_[_loc7_].markerID)) != uint.MAX_VALUE)
            {
               if(this.IsReconMarker(this.m_Targets[_loc4_]))
               {
                  this.updateTarget(this.m_Targets[_loc4_],_loc5_[_loc7_]);
               }
            }
            else
            {
               this.addTarget(_loc5_[_loc7_]);
            }
            _loc7_++;
         }
      }
      
      private function getTargetByID(param1:Array, param2:uint) : uint
      {
         var _loc3_:Boolean = false;
         var _loc4_:uint = uint.MAX_VALUE;
         var _loc5_:uint = 0;
         while(!_loc3_ && _loc5_ < param1.length)
         {
            if(param1[_loc5_].markerID == param2)
            {
               _loc4_ = _loc5_;
               _loc3_ = true;
            }
            _loc5_++;
         }
         return _loc4_;
      }
      
      private function updateTargetHot(param1:HUDFloatingTarget, param2:Object) : *
      {
         param1.distanceFromPlayer = param2.distanceFromPlayer;
         param1.visible = true;
         param1.markerID = param2.markerID;
         param1.x = param2.screenX;
         param1.y = param2.screenY;
         param1.showLabel = param2.showLabel;
         param1.midDistance = param2.midDistance;
         param1.forceShow = param2.midDistance;
      }
      
      private function updateTarget(param1:HUDFloatingTarget, param2:Object) : *
      {
         param1.distanceFromPlayer = param2.distanceFromPlayer;
         param1.isOnScreen = param2.onScreen;
         param1.visible = param2.onScreen;
         param1.markerID = param2.markerID;
         param1.markerType = param2.markerType;
         param1.isAI = param2.isAI;
         param1.label = param2.text;
         param1.showMeter = param2.showMeter;
         param1.meterValue = param2.meterValue;
         param1.alertState = param2.announceState;
         param1.alertMessage = param2.announce;
         param1.questDisplayType = param2.questDisplayType;
      }
      
      private function addTarget(param1:Object) : HUDFloatingTarget
      {
         var _loc2_:HUDFloatingTarget = new HUDFloatingTarget();
         addChild(_loc2_);
         this.m_Targets.push(_loc2_);
         this.updateTarget(_loc2_,param1);
         return _loc2_;
      }
   }
}
