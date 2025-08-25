import 'package:flutter/material.dart';


class MenuItem {
  final String title;
  final String subTitle;
  final String link;
  final IconData icon;

  const MenuItem({
    required this.title,
    required this.subTitle,
    required this.link,
    required this.icon
  });
}


const appMenuItems = <MenuItem>[
  MenuItem(
    title: 'Counter screen', 
    subTitle: 'Un contador', 
    link: '/counter-screen', 
    icon: Icons.safety_check_outlined
  ),
  MenuItem(
    title: 'Botones', 
    subTitle: 'Varios botones en Flutter', 
    link: '/buttons', 
    icon: Icons.smart_button_outlined
  ),

  MenuItem(
    title: 'Tarjetas', 
    subTitle: 'Un contenedor estilizado', 
    link: '/cards', 
    icon: Icons.credit_card
  ),

  MenuItem(
    title: 'Progress Indicators', 
    subTitle: 'Generales y controlados', 
    link: '/progress', 
    icon: Icons.refresh_rounded
  ),
  MenuItem(
    title: 'Snackbars y dialog', 
    subTitle: 'Indicadores en pantalla', 
    link: '/snackbars', 
    icon: Icons.info_outline
  ),
  MenuItem(
    title: 'Animated container', 
    subTitle: 'Stateful widget animado', 
    link: '/animated', 
    icon: Icons.check_box_outline_blank_rounded
  ),
   MenuItem(
    title: 'UI Controls', 
    subTitle: 'Una serie de controles en flutter', 
    link: '/ui-controls', 
    icon: Icons.car_rental_outlined
  ),
  MenuItem(
    title: 'Tutorial', 
    subTitle: 'Tutorial de aplicacion', 
    link: '/tutorial', 
    icon: Icons.accessible_rounded
  ),
   MenuItem(
    title: 'Infinite scroll', 
    subTitle: 'Un scroll infinito', 
    link: '/infinite-scroll', 
    icon: Icons.safety_check_outlined
  ),
  MenuItem(
    title: 'Theme changer screen', 
    subTitle: 'Cambio de tema', 
    link: '/theme-changer', 
    icon: Icons.safety_check_outlined
  ),
  


];


