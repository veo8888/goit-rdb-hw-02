CREATE TABLE IF NOT EXISTS `mydb_goit_hw_02_nf_1`.`Order` (
  `order_id` INT NOT NULL AUTO_INCREMENT,
  `product_name` VARCHAR(45) NOT NULL,
  `quantity` INT NOT NULL,
  `customer_address` DATE NOT NULL,
  `order_date` DATE NOT NULL,
  `customer_name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`order_id`, `product_name`))
ENGINE = InnoDB