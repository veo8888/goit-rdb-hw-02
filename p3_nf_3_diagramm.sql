CREATE TABLE IF NOT EXISTS `mydb_goit_hw_02_nf_3`.`Customer` (
  `order_id` INT NOT NULL AUTO_INCREMENT,
  `customer_name` VARCHAR(45) NOT NULL,
  `customer_address` DATE NOT NULL,
  `order_date` DATE NOT NULL,
  PRIMARY KEY (`order_id`))
ENGINE = InnoDB

CREATE TABLE IF NOT EXISTS `mydb_goit_hw_02_nf_3`.`Order` (
  `order_id` INT NOT NULL AUTO_INCREMENT,
  `customer_id` INT NOT NULL,
  `order_date` DATE NOT NULL,
  `Customer_order_id` INT NOT NULL,
  PRIMARY KEY (`order_id`),
  INDEX `fk_Order_Customer_idx` (`Customer_order_id` ASC) VISIBLE,
  CONSTRAINT `fk_Order_Customer`
    FOREIGN KEY (`Customer_order_id`)
    REFERENCES `mydb_goit_hw_02_nf_3`.`Customer` (`order_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB

CREATE TABLE IF NOT EXISTS `mydb_goit_hw_02_nf_3`.`Order_item` (
  `order_id` INT NOT NULL AUTO_INCREMENT,
  `quantity` INT NOT NULL,
  `product_id` INT NOT NULL,
  `Order_order_id` INT NOT NULL,
  `Product_product_id` INT NOT NULL,
  PRIMARY KEY (`order_id`),
  INDEX `fk_Order_item_Order1_idx` (`Order_order_id` ASC) VISIBLE,
  INDEX `fk_Order_item_Product1_idx` (`Product_product_id` ASC) VISIBLE,
  CONSTRAINT `fk_Order_item_Order1`
    FOREIGN KEY (`Order_order_id`)
    REFERENCES `mydb_goit_hw_02_nf_3`.`Order` (`order_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Order_item_Product1`
    FOREIGN KEY (`Product_product_id`)
    REFERENCES `mydb_goit_hw_02_nf_3`.`Product` (`product_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB

CREATE TABLE IF NOT EXISTS `mydb_goit_hw_02_nf_3`.`Product` (
  `product_id` INT NOT NULL AUTO_INCREMENT,
  `product_name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`product_id`))
ENGINE = InnoDB
