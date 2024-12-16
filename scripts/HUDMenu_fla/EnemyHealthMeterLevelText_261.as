package HUDMenu_fla
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="HUDMenu_fla.EnemyHealthMeterLevelText_261")]
   public dynamic class EnemyHealthMeterLevelText_261 extends MovieClip
   {
       
      
      public var LevelText_tf:TextField;
      
      public function EnemyHealthMeterLevelText_261()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}
