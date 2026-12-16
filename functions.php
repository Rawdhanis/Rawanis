<?php
if (!defined('ABSPATH')) exit;
function rawanis_setup(){ add_theme_support('title-tag'); add_theme_support('post-thumbnails'); add_theme_support('html5', array('search-form','comment-form','gallery','caption','style','script')); register_nav_menus(array('primary'=>__('Navigation principale','rawanis'))); }
add_action('after_setup_theme','rawanis_setup');
function rawanis_assets(){ wp_enqueue_style('rawanis-style',get_stylesheet_uri(),array(), '1.0.0'); }
add_action('wp_enqueue_scripts','rawanis_assets');
function rawanis_destinations_cpt(){ register_post_type('destination',array('labels'=>array('name'=>'Destinations','singular_name'=>'Destination','add_new_item'=>'Ajouter une destination','edit_item'=>'Modifier la destination'),'public'=>true,'has_archive'=>true,'rewrite'=>array('slug'=>'destinations'),'menu_icon'=>'dashicons-location-alt','supports'=>array('title','editor','thumbnail','excerpt','custom-fields'),'show_in_rest'=>true)); }
add_action('init','rawanis_destinations_cpt');
function rawanis_excerpt_length($length){return 26;} add_filter('excerpt_length','rawanis_excerpt_length');
?>