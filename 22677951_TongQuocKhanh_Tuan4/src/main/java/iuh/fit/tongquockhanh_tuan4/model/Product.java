package iuh.fit.tongquockhanh_tuan4.model;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Setter
@Getter
@NoArgsConstructor
@Entity
@AllArgsConstructor
@Table(name = "products")
public class Product {
    @Id
    private String id ;
    private String name;
    private String author;
    private double price;
    private int quantity;
    private String image;
    private String description;
}
