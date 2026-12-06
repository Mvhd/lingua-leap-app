import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

IconData mapIcon(String iconName) {
  switch (iconName) {
    case 'house':
    case 'home':
      return LucideIcons.house;
    case 'plane':
    case 'flight':
      return LucideIcons.plane;
    case 'users':
    case 'people':
      return LucideIcons.users;
    case 'banknote':
    case 'money':
      return LucideIcons.banknote;
    case 'heartPulse':
    case 'health':
      return LucideIcons.heartPulse;
    case 'pencilLine':
      return LucideIcons.pencilLine;
    case 'restaurant':
    case 'utensils':
      return LucideIcons.utensils;
    case 'handshake':
      return LucideIcons.handshake;
    case 'graduationCap':
    case 'school':
      return LucideIcons.graduationCap;
    case 'mapPin':
    case 'map':
      return LucideIcons.mapPin;
    case 'heart':
      return LucideIcons.heart;
    case 'shoppingCart':
      return LucideIcons.shoppingCart;
    case 'car':
      return LucideIcons.car;
    case 'partyPopper':
      return LucideIcons.partyPopper;
    case 'activity':
      return LucideIcons.activity;
    case 'ambulance':
      return LucideIcons.ambulance;
    case 'shieldCheck':
      return LucideIcons.shieldCheck;
    default:
      return LucideIcons.graduationCap;
  }
}

Color mapColor(String colorName) {
  switch (colorName.toLowerCase()) {
    case 'blue':
      return Colors.blue;
    case 'orange':
      return Colors.orange;
    case 'green':
      return Colors.green;
    case 'purple':
      return Colors.purple;
    case 'red':
      return Colors.red;
    case 'amber':
      return Colors.amber;
    case 'indigo':
      return Colors.indigo;
    case 'teal':
      return Colors.teal;
    case 'pink':
      return Colors.pink;
    default:
      return Colors.grey;
  }
}
