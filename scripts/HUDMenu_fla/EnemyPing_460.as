package HUDMenu_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="HUDMenu_fla.EnemyPing_460")]
   public dynamic class EnemyPing_460 extends MovieClip
   {
       
      
      public function EnemyPing_460()
      {
         super();
         addFrameScript(94,this.frame95);
      }
      
      internal function frame95() : *
      {
         stop();
      }
   }
}
