import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ProductEntity extends Equatable {
  final String title;
  final double  price;
  final String description;
  final String image;

  ProductEntity({required this.title, required this.price, required this.description, required this.image});

  @override
  List<Object?> get props => [title,price,description,image];
}