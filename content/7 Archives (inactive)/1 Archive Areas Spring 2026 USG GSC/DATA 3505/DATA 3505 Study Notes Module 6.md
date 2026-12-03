- Distributed data and databases; challenges and benefits of distributed data systems; strategies for integrating disparate databases into a cohesive whole.
- Business intelligence; data warehousing; online analytical processing (OLAP); data mining techniques.
- Object orientation and object-oriented databases, and how it relates to managing complex data structures.

- **Module 6 Introduction, Learning Objectives**
	- Recognize different **types of data**, and describe the importance of evaluating and using **metadata**.
	- Describe the **concepts of databases** and the software used to manage them.
	- Determine **responsibilities for data management** and apply the **FAIR (findable accessible interoperable and reusable) principles**.
	- Identify **data infrastructure** and **data factories**.

- **Video: Data Infrastructure and Data Factories (1:33)**
	- (verbatim wording seen just below title of this note page...)

- **12 THE USE OF PACKAGED APPLICATION SOFTWARE**
	- WHAT ARE *(off-the-shelf versus custom)* APPLICATION SOFTWARE PACKAGES? 
		- Most application packages provide the functionality that the package designer thinks is appropriate for a **broad range of businesses**. The **database** underlying these packages is designed to support the functionality provided by the package.
		- It is **highly unlikely that the requirement to share data** will have been taken into account. Where off-the-shelf application packages are used, it is **difficult to share data between systems**. This is especially true if the applications are from different vendors.
		- If off-the-shelf application packages are to be used and there is to be data sharing, a custom interface or set of interfaces must be developed.
	- THE IMPACT ON DATA MANAGEMENT
		- If an application package is to be procured, here are important issues:
			- **Is a reliable conceptual data model or logical schema available** for the package? If not, it will be impossible for the data management team to assess the difficulty of sharing data between this package and the rest of the enterprise’s systems before it is procured and implemented.
			- **Does the package match the functional and data requirements of the (*entire*) business?** 
			- **How will the enterprise handle the effects of the introduction by the vendor of new versions or releases of the package?** Support from vendors for old versions is often withdrawn, forcing the enterprise to upgrade, and the implementation of new versions may introduce a requirement to reengineer custom interfaces.
		- Often an assumption is made that to save money we accept a package that provides **80 per cent of the functionality we require** and **adapt our procedures and processes to match the product we have bought**. This *seldom works out in practice*, but even if it did nobody seems to take account of the **cost of changing the well-established business procedures and practices**. The normal situation is that, once the package has been bought, we discover that **the business is not prepared to change the way it works** and the off-the-shelf package has to be **tailored to meet the full business functionality**. 
		- When the true costs of developing, maintaining and managing interfaces as well as the tailoring required by the business area are included in the cost–benefit analysis, **off-the-shelf application packages often turn out to be a more expensive option than custom development**. 
	- SUMMARY: This chapter looked at some of the issues that the use of application software packages raises for data management.

- **Video: Distributed Databases Part 1 (9:31)**
	- Distributed vs Single-Node databases
		- **Single-node**: Database runs on single computer, a server. E.g., MySQL, SQL Server.
		- **Distributed**: Database runs across multiple computers. E.g., Google Spanner, Microsoft Azure Cosmos, all data warehouses.
	- Motivating problems
		- Have more than data than practical for one computer.
		- Computing time for huge data takes too long on one computer.
		- Want redundancy in case on system or component fails.
	- Can you just use a **larger computer**? Sometimes, but costs don't scale well with bigger computers. Or a size limit is hit. Or reliability suffers for specialized hardware.
	- **Fault tolerance**: big problem for single-node databases. Distributed databases offer better reliability.
	- Database "cluster" => multiple "nodes" (servers) networked to function as one.
	- Big-Compute Databases vs High-Availability Databases
		- **Big-Compute**: split, or "shard", data across different nodes; each node executes query against a subset of the entire data. Results from nodes are combined.
		- **High-Availability**: redundant copies of *same* data on different nodes; if one/some nodes fail, the remaining node(s) can still complete a query. Doesn't run faster, just more redundant.
	- (Examples of how big-compute and high-availability databases might work...)
	- Summary of **advantages** of **distributed databases**:
		- More **data storage**.
		- Perform queries over **larger amounts of data, faster**.
		- More **fault tolerant**.

- **13 DISTRIBUTED DATA AND DATABASES**
	- THE RATIONALE FOR DISTRIBUTING DATA
		- Two principal reasons why the enterprise may choose to distribute its data:
			- A conscious decision to distribute data as a consequence of a business, or legal, requirement to have data held closer to where it is used, probably to ensure that work is not disrupted by communications failures.
			- There are many existing systems dispersed throughout the enterprise, each of which has its own database. Desire to see this data managed as a cohesive whole; need to share data between legacy systems.
		- The distributed system should provide greater reliability and availability of data with a reduced response time for any particular query.
		- To *distribute* data (**top-down distribution**), we need to choose an approach to decide **what data is to be stored where and how that data is managed so that it appears as a cohesive whole**.
		- To *integrate* data from existing distributed independent systems (**bottom-up integration**) so that it appears as a cohesive whole, we need to know **how that integration is approached and how it is managed after integration**.
		- Using the terminology from the **three-level schema architecture**:
			- **Top-down distribution**: start with a **single logical schema** (the **global logical schema**) and **break it down** so that we have the required number of **local logical schemas**.
			- **Bottom-up integration**: start with the **local logical schemas** and **derive a global logical schema**.
			- In both cases, it is the responsibility of the ‘distributed database management system’ to know **how the various local logical schemas map to the global logical schema** and to **manage the distribution of the actual data**.
	- THE PERFECT DISTRIBUTED DATABASE SYSTEM?
		- Chris Date quote: "To the user, a distributed system should look exactly like a non-distributed system."
		- "User" can be *person* or *application program* that access the database.
		- 12 objectives to achieve "illusion" of non-distribution:
			1. **Local autonomy** – local data is owned and managed locally, with local accountability and security; no site depends on another for successful functioning.
			2. **No reliance on a central site** – all sites are equal, and none relies on a primary site for processing or communications.
			3. **Continuous operation** – installations at one site do not affect operations at another; there should never be a need for a planned shutdown; adding or deleting installations should not affect programs or activities; and likewise, portions of databases should be able to be created and destroyed without stopping any component.
			4. **Location independence** (also known as location transparency) – users do not have to know where data is physically stored; they act as if all data is stored locally.
			5. **Fragmentation independence** (transparency) – relations or tables can be fragmented for physical storage, but users are able to act as if data were not fragmented.
			6. **Replication independence** – relations and tables (and fragments of either) can be represented at the physical level by multiple, distinct stored copies or replicas at distinct sites; the user should be unaware as to whether they are interacting with the original data or a replica of the data.
			7. **Distributed query processing** – local computer and input–output activity occur at multiple sites, with data communications between the sites; both local and global optimization of query processing are supported (that is, the system finds the most efficient way to answer a query that involves accessing several databases).
			8. **Distributed transaction management** – single transactions are able to execute code at multiple sites, causing updates at multiple sites.
			9. **Hardware independence** – distributed database systems are able to run on different kinds of hardware with all machines participating as equal partners where appropriate.
			10. **Operating system independence** – distributed database systems are able to run under different operating systems.
			11. **Network independence** – distributed database systems are able to work with different communications networks.
			12. **Database independence** – distributed database systems are able to be built of different kinds of databases, provided they have the same interfaces.
	- TOP-DOWN FRAGMENTATION AND PARTITIONING
		- The development of **a set of local logical schemas from a global logical schema** involves using the techniques of *fragmentation* and partitioning.
		- ***Fragmentation*** is the splitting of a table (or relation) into fragments, *each of which represents a distinct subset of the data required at one or more specific sites*.
		- **Partitioning** involves *combining fragments so that all the fragments required at a particular site are grouped into a partition*.
		- Fragmentation can be *vertical*, *horizontal* or *hybrid*.
			- **Vertical fragmentation** involves **assigning each column of a table to one (and only one) fragment**. There is one exception to this: the **primary key column(s) must appear in each fragment** so that the original table can be reconstituted from the fragments.
			- **Horizontal fragmentation** involves **the assignment of the rows of the table to one (and only one) fragment**.
			- **Hybrid fragmentation** is a **combination of the vertical and horizontal fragmentation**, where **a vertical fragment is further fragmented horizontally** or **a horizontal fragment is further fragmented vertically**.
			- Any fragmentation should be **lossless** and **disjoint**.
				- **Lossless** means that **no data must be lost**; recombining the fragments provides all the data.
				- **Disjoint** means that **each data value (other than the primary key values in the case of vertical fragmentation) appears in only one fragment**.
			- All these fragments can be **grouped into a single partition** to be allocated to the database that is **local to the department that needs that partition**.
			- Each of the departmental **horizontal fragments** can form **partitions that are allocated to the departmental databases**. This implies that **some of the data is replicated**. The replication is of **complete fragments, not individual data values**.
			- The **aim** of fragmentation and partitioning, and any associated decisions about replication, is to **organize data so that it is placed closest to where it needs to be used**.
	- BOTTOM-UP INTEGRATION
		- Unfortunately, there is no commonly agreed process for **integrating disparate local logical schemas into a single global logical schema**. The task is the equivalent of **developing a corporate data model by joining project or area models**, a task that has a **high failure rate**.
		- The development of a global logical schema through the **direct combination of local logical schemas** is **equally likely to fail**.
		- The situation can be eased if there is a **common understanding of the global data requirements** that the global logical schema is to represent. Then it is a case of identifying **how each of the individual data requirements is handled in each of the local logical schemas** and **arranging a mapping to a common representation of the requirement** in the global logical schema. This kind of integration project is more likely to succeed if there is **an existing data management initiative** and a **corporate data model within the organisation**.
	- THE MANAGEMENT OF REPLICATION
		- When looking at the concepts of fragmentation and partitioning, we saw that **some or all of the data may be replicated in a distributed data system**. Replication is duplication of data and one of the fundamental principles of database design is that **duplication of data should be avoided**.
		- Replication, however, is **acceptable** because it is ‘**managed duplication**’; **replication implies that we have management procedures in place to ensure that the collective distributed database remains consistent**.
		- Replication may be:
			- **full** or **partial**; and also
			- **synchronous** or **asynchronous**;
			- and also subject to **primary–replica** or **update-anywhere** updating.
		- **Full replication** is where the **entire body of data, including all updates, is copied to every database instance within the distributed system**.
		- In **partial replication**, **only data that it is deemed necessary to hold at a site is copied to the database supporting that site**.
		- **Synchronous replication** is where all the copies of the data are held in a strictly consistent state. **Any update at any one site is copied to all the other sites that require it** and **all sites, including the originating site, commit that update to their databases simultaneously**.
		- In **asynchronous replication**, the **individual databases are allowed to become inconsistent for a time** with the intention that **all sites become consistent eventually**. The time that databases are inconsistent may be **very short, fractions of a second**, say, but in an environment where data is being constantly updated **the databases may never actually be totally consistent**. The time delays and the degree of consistency are largely dependent on the capacity, quality and reliability of the network that connects the sites.
		- (due to textbook glitch, had to use outside reading to learn about the third bullet item above--*primary-target* and *update-anywhere updating*...)
			- From IBM article: In **primary-target replication**, all database changes **originate at the primary database** and are **replicated to the target databases**. **Changes at the target databases are not replicated to the primary**.
			- From IBM article: In **update-anywhere replication**, **changes made on any participating database server** are **replicated to all other participating database servers**. This capability allows users to function autonomously even when other systems or networks in the replication system are not available.
	- SUMMARY: This chapter started by considering the rationale for distributing data and then looked at the techniques of fragmentation and partitioning, which are important when undertaking a top-down distribution of data. This was followed by a discussion of bottom-up integration. The chapter finished by discussing replication, which is important to both top-down distribution and bottom-up integration.

- **Video: What is Business Intelligence (1:40)**
	- BI is a technology-driven process of analyzing data and presenting actionable information to executives for decision-making. It combines a variety of tools, technologies, and methods...
		- Data mining
		- Predictive analysis
		- Text mining
		- Statistical analysis
		- Big data analytics
		- Data visualization
		- Key Performance Indicators (KPI)
		- Performance benchmarking
		- Querying
	- Increase overall profitability
	- Business Intelligence vs Business Analytics
		- Business Intelligence: uses past and current data to inform current decisions for current success. WHAT AND HOW?
		- Business Analytics: uses past data to explain current data and predict what will happen in the future. WHY AND WHAT NEXT?

- **14 BUSINESS INTELLIGENCE**
	- AN INTRODUCTION TO DATA WAREHOUSING
		- A data warehouse is a copy of the **transactional data of the enterprise**; the data **created in the operational-level systems** used by the enterprise as part of its **day-to-day operations**.
		- This  data is structured to make it easy for the data to be **queried and analyzed**. Senior management can use this copied data to **monitor the progress of the business** and, hence, to **make strategic decisions** that affect its future.
		- Data warehouses also contains some **aggregated or summarized data**, and include **human-readable metadata** (which helps managers and other users **understand the data in the warehouse**).
		- (Nice diagram that shows flow from **operational data systems** through **Extract-Transfer-Load (ETL) processes** into a **Data Warehouse** into various **Data Marts**...)
		- Warehouse data is:
			- **Subject oriented** – the data warehouse contains copies of data that are organised so that all the data relating to the same event or other subject of interest is associated with each other. ORGANIZED BY SUBJECT.
			- **Time variant** – the data is arranged so changes over time can be identified. TIME-STAMPED.
			- **Non-volatile** – once data is in the data warehouse, it is never updated or deleted. ARCHIVED.
			- **Integrated** – the data in the data warehouse is from most or all of the enterprise’s operational systems and is structured so that it is seen as a single collection of data. INTEGRATED.
		- Warehouse data can be used to, for example:
			- Compare sales between stores
			- Compare sales between brands
			- Identify purchasing patterns
			- Identify relationships between product purchases
		- **Data Marts**: a **subset** of warehouse data **relevant to a specific subject or business area**, **reduced in scope** from the warehouse, but may include **more aggregated or summarized data** on its subset.
		- Data warehouse and data mart data is a **historical copy of transactional data**, which **does not get updated**, therefore there is **no need for normalization**. Data can be structured more for **ease of querying** than for protecting data integrity.
	- THE MULTIDIMENSIONAL MODEL OF DATA
		- (hypercube idea...)
		- Data structured as multidimensional can be:
			- Used with **standard reporting tools**
			- **Queried using OLAP** techniques
			- Subject to **data mining**
	- STANDARD REPORTING TOOLS
		- (simple WHO and WHAT type queries...)
	- ONLINE ANALYTICAL PROCESSING (OLAP)
		- Used by senior managers and knowledge workers to query **historical**, **summarized**, **multidimensional** data.
		- Contrasts with **‘online transactional processing’ (OLTP)**, where **front-line staff** are interacting with databases in the course of their **day-to-day operations**. The data associated with OLTP is **current, up to date and, probably, relational**.
		- (more complex WHAT IF and WHY type queries...)
		- OLAP techniques based on:
			- **Slice**: selects a **subset of one dimension** (e.g., store, product, time). *Selects*, doesn't *calculate*.
			- **Dice**: selects a **subset of two or more dimensions** (e.g., one store & limited products & limited time period). *Selects*, doesn't *calculate*.
			- **Roll up**: **aggregates** values along **one or more dimensions**.  *Selects* **and** *calculate*s.
			- **Drill down**: creates **new hypercube** with **more detailed view of data along one or more dimensions**. Assumes that data is pulled from **warehouse** versus a mart.
	- DATA MINING
		- **Data mining** is the application of **advanced statistical and other techniques** against the **large volumes of data** held in a **data warehouse** to discover **previously unknown patterns** in the data that may be of interest to the business.
		- The patterns are discovered by **identifying the underlying rules and features** in the data.
		- Data mining is sometimes known as **knowledge discovery** in databases (KDD).
		- The techniques used in data mining include **statistical techniques**, **cluster analysis** and **neural networks**.
		- **Statistical techniques**:
			- Applied to **remove any erroneous or irrelevant data** before any further analysis is carried out
			- Sampling techniques can be used to **reduce the amount of data** that has to be analysed.
			- Other statistical techniques may be used to **identify classes** within data or to **find associations** within sets of data.
		- **Cluster analysis**:
			- Finds clusters or subsets of data where the data in the cluster (or subset) **share some common property**. 
			- Used to **predict future responses**.
		- Neural networks:
			- Useful in data mining because they ‘learn’ as they analyze data.
			- Once a neural network has been trained, it can be seen as **an ‘expert’ in the category of data that it has been trained to analyse**.
	- A RELATIONAL SCHEMA FOR A DATA WAREHOUSE
		- It is possible to **emulate the multidimensional view of data** using a **relational database management system**.
		- An N-dimensional cube can be represented using the schema known as a **star schema**. (Figure 14.3 shows a simple ERD diagram...)
			- At the center of the star is a single fact table.
			- Related tables that radiate out from the center can represent **dimensions**.
		- Another schema is the **snowflake schema**, which differs from the star on that the outer nodes **branch out further** to an arbitrary degree. (Figure 14.4 shows an example ERD diagram...)
		- Yet another schema is the **galaxy schema**, where **two or more fact tables** share **one or more dimensions**.. (Figure 14.5 shows an example ERD diagram...)
	- SUMMARY: This chapter provided an overview of the key techniques that are used to provide business intelligence, including data warehousing, data mining and OLAP. The multidimensional data model and its representation in a relational database were also introduced.

- **Video: Databases: Object oriented or relational? (7:13)**
	- **OO** versus **Relational**, **objects** or **entities**?
	- Models are "**good enough**," **without being perfect** in representing reality.
	- Objects are more natural, but slow. Relational model is solid and faster.
	- But the relational model suffers in new types of data, so enter **"object relational mapping" (ORM)**. (From other source: ORM translates between objects in code and rows in a relational database table.)

- **15 OBJECT ORIENTATION**
	- WHAT IS OBJECT ORIENTATION?
		- **Object orientation** is a programming paradigm where the world is seen as a collection of **objects** that exhibit both **state** and **behaviour**. The **state** of an object at any one time is the **aggregation of the values of the object’s attributes**. The **behaviour** is the set of **messages** to which the object can respond. Objects respond to messages by executing **methods**, short pieces of program code.
		- **Objects** are grouped into **classes**, where all the objects in the class **exhibit similar characteristics**.
		- An object has an **object identifier** that is used by the system to **uniquely identify the object**. The object identifier is **totally independent of the values of its attributes**, is **system generated** and is **hidden from the user**. This means that **object orientation has no equivalent to the primary key concept of the relational model** of data. 
	- THE FUNDAMENTAL CONCEPTS OF OBJECT ORIENTATION
		- There are **four fundamental concepts** underlying the object orientation programming paradigm. These are:
			- **Encapsulation** (or data hiding): the **implementation** of an object’s **data structure** and **methods** is **hidden** from the user. The only way that an object can **interact** with other objects is through the **passing of messages**. It is not possible to directly query the attributes of an object to find their values. 
			- **Inheritance**: the ability of **one object class** to **reuse the data structures and methods of another class** without reimplementing them.
			- **Polymorphism**: different objects in different classes respond to the same message by executing **different methods**.
			- **Aggregation** (containment): the ability to **group objects** to **make more complex or composite objects**.
	- OBJECT-ORIENTED DATABASES
		- The **Object Data Management Group (ODMG)**, which existed from 1993 to 2001, did, however, develop a **formal specification for object-oriented databases**. This specification includes a **data definition language** called **Object Definition Language (ODL)** and a **query language** called **Object Query Language (OQL)**.
		- **Extent**: a name that is given to all the instances of this class within the database. This name is **used by the OQL in its queries**.
		- **Keys**: not keys in the *relational* sense but are in fact *uniqueness constraints*. Remember that the equivalent in the object-oriented paradigm of the relational model’s primary key is the *system-generated object identifier*, which is hidden from the user. 
		- Each **attribute** is declared with a name and a literal type.
		- Each **relationship** is declared with both a **forward** and an **inverse** traversal path in the definition of each class involved in the relationship.
		- Although **_set_** is used in these declarations for the ‘many’ relationships, it is not the only collection literal type that can be used. A _set_ has no duplicates. If duplicates are possible, a **_bag_** collection type can be used. The elements of _sets_ and _bags_ are **unordered**. If there is an **implied order** in the ‘many’, a **_list_** collection type may be used.
		- **Methods** can also be specified. Only the method signature is included in the ODL specification; the methods themselves have to be implemented in another object-oriented programming language.
		- There is no explicit specification for **optionality** (mandatory or optional) for relationships. If it is required, optionality must be handled through the use of **methods**.
	- OBJECT-RELATIONAL DATABASES
		- In the versions of SQL published since 1999, the scope has been extended to include some **object-like facilities**. Databases using these extended facilities are often called **object-relational databases**. These object-relational facilities include **user-defined structured types and collection type**s, such as **MULTISETS** (‘multiset’ is another name for a ‘bag’ – a set where duplicates are allowed) and **ARRAYS**.
		- (Figures that show example SQL code...)
		- Structured types are **objects** and so may have **methods** and may exist in **inheritance hierarchies**. A structured type may, however, also be used as the **specification for a table** and, where inheritance is involved, this ability can be used to **directly implement entity subtypes**, something not previously possible. 
	- SUMMARY: This chapter provided an overview of the object-oriented programming paradigm and then looked at the specification of the ODL from the ODMG and the extensions to the SQL standard that make SQL ‘object relational’.

- **16 MULTIMEDIA**
	- WHAT IS MULTIMEDIA?
		- There is another category of data that is sometimes called ‘**multimedia data**’ and sometimes called ‘**unstructured data**’. This data includes **line figures** such as **charts**, **graphs** and **illustrations**; **photographs** and other **pixelated images** that are seen as pictures by the human eye; and digitized **audio** and **video**.
		- Storing and retrieving multimedia data presents challenges because of its characteristics:
			- Multimedia data is usually **complex**.
			- Multimedia data is usually **large**.
			- Multimedia data may have **many possible representations** – for example, a photograph may be in JPG, PNG, GIF or BMP format.
		- There is often a requirement to store multimedia data **with structured data.** E.g., images with textual descriptions.
	- STORING MULTIMEDIA OUTSIDE A DATABASE
		- The multimedia data may be **stored external to the structured database**, with only a **reference** to the multimedia stored within the database. 
		- When the multimedia data is stored externally like this, it is only **partially under the control of the database management system.** Users could access the multimedia data **without using the database management system** at all.
		- When storing multimedia data externally to the database, **a reference to the location of the multimedia data needs to be stored in the database**. Until recently, the only way to do this was to store the reference as a **path reference**. A well-intentioned attempt to ‘tidy up’ the directory structure on a hard disk could **cause havoc with direct references of this sort**.
		- The later versions of the SQL standard have yet another new datatype that helps to overcome the problems when multimedia data is stored externally. This is the **DATALINK datatype**. A column declared as being of the type DATALINK has values that are expressed as a **Uniform Resource Locator ( URL)**.
		- One advantage of this is that the multimedia data may be **held remotely from the database server**, perhaps close to where the data is used, to **reduce the overall network traffic**.
		- A DATALINK column may be declared with special properties that, in association with some additional ‘datalinker’ software, allow there to be **some control of the external multimedia data**:
			- One property ensures that the multimedia file **cannot be renamed or deleted**;
			- Another property **denies access to the multimedia file** other than as a result of **querying the database**;
			- A third property ensures that if the DATALINK reference is **deleted** from the database **an appropriate action is carried out** – **either the multimedia file is deleted or control is passed back to the normal file management system**.
	- STORING MULTIMEDIA INSIDE A DATABASE
		- Alternatively, the multimedia data can be **stored within the database**, which means that **access to the data is fully under the control of the database management system**. With recent releases of the SQL standard there are two new datatypes that enable the internal storage of multimedia data: **BINARY LARGE OBJECT (also known as BLOB)** and **CHARACTER LARGE OBJECT (also known as CLOB)**.
		- With the BLOB datatype, the multimedia data is stored as a **meaningless stream of bits** and it is **impossible to query the multimedia data itself**.
		- With the CLOB datatype, the multimedia data is stored as **a stream of text characters**. There can, therefore, be **limited querying of the multimedia data**.
		- Note that most word-processing software stores documents in a **proprietary format** and these word-processed documents **need to be stored using the BLOB datatype and not the CLOB datatype**. The text of the document can be stored using a CLOB, but the **formatting of the document is lost**. One way to store a document as text (so that it can be stored using the CLOB datatype) is to **format the document using HyperText Markup Language (HTML)**.
	- STORING MULTIMEDIA USING SPECIAL PACKAGES
		- Another way of handling multimedia data is to use **a specially designed ‘package’**. The ISO/IEC 13249 series of standards has created some **standard packages** that make use of  the **SQL structured-type feature** to support the handling of multimedia data, particularly for **full-text documents, still images and spatial data**.
		- The **Full-Text package** (ISO/IEC 13249-2) provides methods for **recording and querying large streams of text**. The querying can **test whether the text contains a pattern or a combination of patterns** – where the pattern can be a word or a phrase, can contain wildcard characters, or can include Boolean (AND or OR) conditions – and can **test for the proximity of words or phrases**, **for a synonym of a given word**, or **for words based on a given stem**.
		- The **Still Image package** (ISO/IEC 13249-5) provides methods for the **recording and the manipulation of images** such as photographs, with the images either being stored **internally**, as a **BLOB**, or **externally**, **referenced by a DATALINK value**. The manipulation methods allow the image to be **resized**, **scaled**, **rotated** and **displayed as a thumbnail**.
		- The **Spatial package** (ISO/IEC 13249-3) provides methods for the **recording and management of spatial data** (points, lines and areas) within **given spatial frames of reference** (latitude and longitude, national grids, etc.). The principal use of this package is for **geospatial and mapping applications**, but its use is **not restricted to this area**.
	- SUMMARY: This chapter looked at multimedia and approaches for handling multimedia with databases. The direct references and the DATALINK datatype for the handling of multimedia that is stored outside the database were discussed, as was the storage of the multimedia inside the database using the BINARY LARGE OBJECT (BLOB) and the CHARACTER LARGE OBJECT (CLOB) datatypes. The Full-Text, Still Image and Spatial packages specified in parts of ISO/IEC 13249 were introduced.


SIMPLE MARKDOWN TABLE EXAMPLE
| Header 1 | Header 2 | Header 3 |
|---|---|---|
| Row 1, Col 1 | Row 1, Col 2 | Row 1, Col 3 |
| Row 2, Col 1 | Row 2, Col 2 | Row 2, Col 3 |

| Header 1     | Header 2     | Header 3     |
| ------------ | ------------ | ------------ |
| Row 1, Col 1 | Row 1, Col 2 | Row 1, Col 3 |
| Row 2, Col 1 | Row 2, Col 2 | Row 2, Col 3 |

SIMPLE MARKDOWN IMAGE EMBEDDING EXAMPLE
![Embedded image description](ExampleEmbeddedImage.png)

- **HEADING**
	- SUBHEADING
		- 
	- SUBHEADING
		- 
	- SUBHEADING
		- 
	- SUBHEADING
		- 
	- SUBHEADING
		- 
	- SUMMARY: ...

- **Video: title (0:00)**
	- 
