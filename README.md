# New Balance | E-Commerce Database Design

**UNC Charlotte | Data & Information Management | Fall 2026**

Team 7 — Academic Group Project | Team Leadership & Database Design

## Project Overview

This project focuses on the design and implementation of a relational database for New Balance's online ordering and returns process. Our objective was to develop a database that connects customer, product, order, payment, shipment, return, and refund information throughout the online purchasing lifecycle.

The project allowed us to apply database design concepts to a realistic business scenario while considering operational needs, data integrity, and reporting requirements.

## Business Objectives

- Maintain accurate and consistent customer and order information.
- Track orders throughout the shipping and delivery process.
- Connect returned items and refunds to their original purchases.
- Support operational reporting and business decision-making.
- Reduce unnecessary complexity within the database structure.

## Tools and Skills

| Tools | Skills |
|---|---|
| Microsoft Access | Relational database design |
| SQL | Data retrieval, joins, and aggregation |
| Draw.io | Entity-relationship modeling |
| Microsoft Word | Technical documentation |
| PowerPoint | Business and technical communication |

Additional concepts applied include database normalization, referential integrity, primary and foreign keys, composite keys, business requirements analysis, and process modeling.

## Database Design

Throughout the development process, our team refined the database structure based on business requirements, project scope, and instructor feedback.

**24 initial tables → 15 revised tables → 13 final tables**

This represents an approximately 46% reduction in the number of tables while maintaining the core functionality required within our final project scope.

Some important design decisions included:

- Combining guest and registered customers into a single customer entity.
- Separating general products from individual product variants.
- Preserving historical purchase prices at the order-item level.
- Connecting return requests to original order items through an associative entity with a composite primary key.
- Excluding warehouse and inventory management from the final project scope.

### Entity-Relationship Diagram

![New Balance Entity-Relationship Diagram](entity-relationship-diagram.png)

The final relational model consists of 13 tables designed in Third Normal Form (3NF).

## Database Implementation

The database was implemented in Microsoft Access using fictional sample data to demonstrate the relationships between entities and support basic operational reporting.

The final database includes:

| Database Object | Quantity |
|---|---:|
| Relational tables | 13 |
| SQL queries | 4 |
| Data entry forms | 2 |
| Operational reports | 2 |

## SQL Queries and Business Applications

| Query | Business Purpose |
|---|---|
| [Orders Not Delivered](orders-not-delivered.sql) | Identify orders without a recorded delivery date. |
| [Orders With Promotion](orders-with-promotion.sql) | Review promotional code usage and associated discounts. |
| [Refunds by Order](refunds-by-order.sql) | Summarize refund counts and amounts by customer order. |
| [Total Products Sold](total-products-sold.sql) | Compare gross ordered quantities across products. |

The queries demonstrate the use of INNER JOIN, LEFT JOIN, GROUP BY, COUNT, SUM, filtering, sorting, and column aliases.

### Sample Results

Using the fictional dataset, the queries identified:

- One order without a recorded delivery date.
- Three promotional orders with a combined discount amount of $47.
- Three refund records totaling $287 across two customer orders.
- Six units ordered across three products, with the 574 Core Sneakers having the highest ordered quantity.

These results demonstrate the reporting capabilities of the database rather than actual New Balance business performance.

## My Contributions & Project Leadership

I took on a leadership role within our five-member team, helping coordinate project deliverables, guide database design decisions, and maintain consistency across the different phases of development.

My individual contributions included:

- Coordinating team responsibilities and project deliverables.
- Leading the development and refinement of the Crow's Foot entity-relationship diagram.
- Reviewing business requirements and refining the database scope.
- Incorporating instructor feedback into the relational design.
- Helping simplify the database structure from 24 to 13 tables.
- Implementing database components in Microsoft Access.
- Developing and testing SQL queries.
- Preparing sample transactional data.
- Reviewing technical documentation for accuracy and consistency.
- Contributing to the final project presentation.

Beyond developing my technical skills, this project strengthened my ability to lead collaboratively, communicate technical concepts, manage competing priorities, and translate business requirements into practical technical solutions.

## Project Files

| File | Description |
|---|---|
| [Microsoft Access Database](new-balance-database.accdb) | Implemented database containing tables, relationships, queries, forms, and reports. |
| [Entity-Relationship Diagram](entity-relationship-diagram.png) | Visual representation of the final relational database design. |
| [Editable ERD](entity-relationship-diagram.pdf) | Original Draw.io database model. |
| [Business Rules](business-rules.pdf) | Business requirements, relationships, and operational constraints. |
| [Data Dictionary](data-dictionary.pdf) | Documentation of table attributes, key designations, and normalization. |
| [Database Object Index](database-object-index.pdf) | Overview of all 21 implemented database objects. |

The database file requires Microsoft Access to explore its full functionality. The accompanying documentation and SQL scripts can be reviewed directly through this repository.

## Assumptions and Limitations

The database was developed as an academic prototype and includes several simplifying assumptions:

- Each order can have a maximum of one shipment.
- Payment processing and gift card balance management occur externally.
- Warehouse operations and inventory management are outside the project scope.
- The sample dataset is limited and intended to demonstrate database functionality.
- Some complex business rules would require additional application-level validation in a production environment.
- Product quantity reporting does not currently account for cancellations or returned quantities.
- Refund reporting includes matching refund records regardless of processing status.

## Future Improvements

Potential enhancements include expanding the sample dataset, developing additional validation procedures, incorporating inventory management, and connecting the database to Power BI for interactive operational reporting.

## Project Reflection

One of my biggest takeaways from this project was understanding that effective database design is more than simply creating tables and establishing relationships. It also requires understanding the business process, identifying what information is necessary, and making intentional decisions about how that information should be structured.

This experience reinforced my interest in bridging business and technology through data-driven problem-solving, process improvement, and business analytics.

## Project Attribution

This project was completed collaboratively by Team 7 as part of the Data & Information Management course at UNC Charlotte during Fall 2026.

New Balance was selected as the subject of an academic case study. This project is not affiliated with, commissioned by, or representative of New Balance's actual internal database systems. All transactional data used in the database is fictional.
