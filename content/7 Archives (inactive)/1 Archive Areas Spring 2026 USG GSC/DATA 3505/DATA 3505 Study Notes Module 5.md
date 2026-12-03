- This module elucidates the key roles and responsibilities of database administrators; emphasizes the importance of technical standards, physical database design, and the management of database management system software.
- This module delves into the vital role of metadata management.

- **Module 5 Introduction, Learning Objectives**
	- Describe the **concepts of databases** and the software used to manage them.
	- Determine **responsibilities** for data management and apply the **FAIR (findable accessible interoperable and reusable) principles**.
	- Describe what is meant by **data integrity**, and explain its importance. 
	- Identify **data infrastructure** and **data factories**.

- **Video: Database and Repository Administration (1:43)**
	- Database Administrators (DBA)
	- Metadata Repository, Metadata Management
	- Takeaway: they're important!

- **Video: A DAY IN THE LIFE OF A DATABASE ADMINISTRATOR or DBA (11:38)
	- DBA: performs or directs all activities related to maintaining and managing a database and database environment. A systems administrator responsible for a DB app and its environment.
	- DBA: skilled in DB like Oracle, very large databases. Very dedicated and focused on a task.
	- Become a DBA by first learning System Administration, then specializing in databases.
	- Get involved in entire "product setup", such as a website driven by database. Border blurs between DB and product supported by DB.
	- Salaries tend to be higher than system administrator.
	- Typical day for a DBA:
		- Check on systems and environment for issues and systems health. Log files review. Uses special tools and automation to do that.
		- Review of performance, tuning of performance.
		- Data backups, restoration after failure.
		- Collaborate with product team. Data merging and refreshing, development versus production environment.
		- After-hours and weekend work often required.
		- App and patch management, upgrades, updates. Scheduled maintenance. Testing after changes. Code reviews, troubleshooting problems.
		- Installing database software and building of database to support product.
		- Scripting, automation, documentation, data refreshes, security, audits.
		- Project-related work, new product rollouts, emails, meetings, reports.


- **DATABASE ADMINISTRATION**
	- DATABASE ADMINISTRATION RESPONSIBILITIES
		- **Database administration** is concerned with the **management and control** of the software used to **access physical data**.
			- **Development and maintenance of technical standards** covering the database administration function;
			- **Physical database design;**
			- **Management of the database management system software**;
			- Database administration **education and training.**
		- Technical standards
			- Standards need to be developed with **data sharing and interoperability** across the **whole enterprise** in mind. 
			- Need to consider the handling and storage of **semi-structured data and unstructured (or multimedia) data** as well as the more normal **structured data**.
			- Standards need to include how application development teams can **test the databases** they are developing or **test their application programs** with existing databases.
			- Standards must specify how **end-users are to access data**.
		- Database physical design
			- DBAs provide the expertise to the enterprise on all matters that have an impact on **database design**. 
			- In an ideal situation, DBAs who are part of the enterprise-wide data management function **design all the enterprise’s databases**, basing these designs on the **corporate data standards**. 
			- Or, have the responsibility for **reviewing and approving the database designs**. 
			- **Resolve conflicts** between application teams where **databases are to be shared**.
			- Ensure that the database designs can cope with **future data requirements**.
			- In many cases good database design is **sacrificed** in the pursuit of **enhanced performance**. This not only reduces the scope for data sharing in the short term but can also lead to **data inconsistency** and other forms of **poor-quality data**, and could also lead to an **inability to cope with future business change**.
			- Need a deep understanding of **relational theory** and **specific detailed knowledge of the particular database management system products in use**.
		- The management of the database management system software
			- The day-to-day duties of a database administrator include:
				- Management of the **security** of the database through the correct establishment of **new users**, the **granting** of appropriate access rights to users and the **investigation of security breaches**;
				- **Monitoring of the performance** of the database and **tuning** to improve performance where necessary;
				- **Guarding against catastrophic database failures** by taking regular database **backups** and **rehearsing the associated recovery procedures**;
				- Management of **upgrades** or **changes** to the database management system software.
			- With regard to the last of these, reference back to, and updating of, the **original data model** is important. **Poorly documented ad hoc changes** to a database structure can lead to **maintenance problems later on**.
		- Education and training
			- Database administrators must **maintain their own expertise** and constantly need to **update their training and education**. 
			- Database administrators may also be called upon to **provide advice on the training required by different categories of database user.**
	- PERFORMANCE MONITORING AND TUNING
		- Database administrators should be **constantly monitoring performance** and **taking appropriate remedial action** to ensure that the users receive a good level of service.
		- They still need to be **ready to respond** to unexpected poor performance.
		- The database administrator needs to **collaborate with the system manager** to overcome general system problems.
		- Database administrators need to be able to **guide application developers as to how to write efficient database queries**. The use of **poorly designed loops within the application code** itself can affect the performance of the system, **giving the impression that there is a database performance problem.**
		- The following actions within the control of the database administrator may be used to **alter performance**:
			- The **allocation of memory** as a buffer, or data cache, to store data that is often queried, to **reduce the number of disk reads required**;
			- The **allocation of tables**, or parts of tables, to files and the **allocation of those files to disk space**;
			- The **extent** to which database transactions are logged – writing to a log consumes resources, **but** logs are essential in the event that the database needs to be recovered;
			- The **application of locks** in multiuser situations, so that when a user is accessing some data, that data is locked to prevent another user reading incomplete data or attempting to apply a conflicting update, thus **minimizing the possibility of deadlocks** (two or more applications holding locks on data that others need to be able to proceed) or reducing the timeout interval (the time an application process can be suspended);
			- The use of **indexes** and the **clustering of data**.
			- Another option is to **denormalize the database,** moving away from the logical design to improve query performance. This affects data independence, **slows down update performance while improving retrieval performance**, and increases the possibility of inconsistent data. **Denormalization should be avoided if at all possible**.
	- SUMMARY: This chapter looked at the **roles and responsibilities of database administrators**, including the **development of database administration standards**, the **physical design of databases**, and the **management of the database management software** once it is in use including **education and training**. We also took a deeper look at the **monitoring of the performance of the database** and the actions that can be taken to **improve performance**.

- **REPOSITORY ADMINISTRATION**
	- **Repository administration** is concerned with the management and control of the software in which ‘information about information’ is stored, manipulated and defined. A **repository administrator** is, therefore, providing a **database administration service** to the **data management function**. 
	- REPOSITORIES, DATA DICTIONARIES, ENCYCLOPAEDIAS, CATALOGS AND DIRECTORIES
		- There are many systems, or subsystems, available that have the common primary purpose of **storing, manipulating or defining metadata** – ‘information about information’ – but they can appear under a number of different names, such as **repositories**, **data dictionaries**, **encyclopedias**, **catalogs** and **directories**.
		- **Catalogs and directories**, are usually provided as **part of a database management system**; each directory or catalog is, therefore, associated with a **single database instance**.
		- **Data dictionaries and encyclopedias** are normally associated with **tools that are used to support software engineering**; an instance of a data dictionary or an encyclopedia is often associated with a **single software-development project**.
		- **Repositories** have a **broader role** and are normally associated with **corporate data management initiatives**.
		- Directories or catalogs
			- As an **integral part of a database management system**, directories and catalogs are usually associated with **physical data**.
			- Directories and catalogs document the **data definitions** and the **schemas** that are used to **store the data**.
			- Provide the **mappings between the logical and internal schemas**, and **between the logical and external schemas**. Although their primary role is to **implement and manage the physical environment used for the storage of data**, they may also be used to **manage the database access controls**. Can also be used to **record more conceptual information, such as the conceptual data models, about the database**.
		- CASE tools
			- Increasingly, system development is supported by **computer-aided software engineering (CASE) tools**.
			- These tools usually have a sophisticated user interface that allows the analyst or developer to produce a range of **diagrams** to **support software engineering**, such as **data models, data flow diagrams and process models**. These tools are normally **associated with one particular software engineering methodology** and produce their diagrams using a **single notation** for each type of diagram. 
			- An encyclopedia or data dictionary that supports the CASE tool environment is **designed specifically for that purpose**. It has a **schema** that is **based on a conceptual data model**. In this case, the conceptual data model is a **metadata model** that **reflects the object types, properties and associations required by the methodology** that the CASE environment supports.
			- It is **not usually possible to modify this model** and it may **not even be known to you**. The **data structure** of the encyclopedia or data dictionary is **fixed**; any attempt to alter the structure of the encyclopaedia or data dictionary is **likely to interfere** with the coupling between the CASE application (the code of the application and the user interface) and the underlying database.
		- Repositories
			- A fully functional repository is based on a **flexible information or metadata model**. The **metadata model** and the **schema definition** of the repository should be available so that the underlying data structure can be **modified**. This allows an enterprise to **add new concepts** to the repository or to **adapt the concepts already supported** by the repository so that the repository structure can **match the methodology in use within the enterprise**, even if that methodology has been developed **in-house**. **Many of the products available today that are now called repositories were once known as data dictionaries**.
			- Should be capable of storing **many different types of model** and have a **significant level of functionality** such that it can **fully support the data management activities** and **co-ordinate the complete ‘set’ of data management tool**s. First and foremost, a repository is a software tool to **assist data managers to carry out their activities**. In theory, it is possible to implement a paper-based repository using some type of manual storage, but **in practice the complexity of information we need to control and store using the repository soon makes the non-automated approach impossible to manage**.
			- Should provide a **centralized source of information about the data used within the enterprise**. Must have **interfaces** with the other tools that **use or manage data**, but this can be very difficult to achieve in practice because of the differing environments in which the tools reside and the various personnel who are responsible for them. Nevertheless, **a well-structured and well-maintained repository becomes a reference point for information that should be readily accessible to all, whether by direct interrogation or the use of reports generated from the repository**.
	- REPOSITORY FEATURES
		- The repository acts as an **encyclopedia of knowledge about the organization and its goals, structure, functions and processes**. **Conceptual data models** and **process models** should be stored in the repository, as well as information about **design details** and the different **types of data** and **data structures** in use **across the enterprise**.
		- The repository should:
			- Be capable of dealing with the **definition of multiple object types with differing properties and complex relationships**.
			- Provide facilities to **handle multiple names for the objects** in a controlled manner.
			- Support such things as **database design and code generation**. 
			- Be able to be **partitioned to represent different views of information**, corresponding to different stages in the software-development life cycle.
			- Be able to be **maintained with effective version control**.
			- Have an **easy-to-use query language**, should have **compare and merge** facilities, should be able to represent information in **graphical format** and should be able to generate **formal documents**.
			- Should be able to **import and export information to and from other products**, such as CASE tools.
			- Be perceived as a **database of information**.
		- The procurement of a repository should follow the procedure for the procurement of any software. Good design is essential if the user requirements are to be satisfied. Ideally, therefore, **we should discipline ourselves to produce a suitable conceptual model based on an analysis of the requirements**. This will provide a blueprint for the repository that we can use to **evaluate the available products**.
		- The data management staff not only should have **authority** to **select and manage a repository** but should also be part of the **evaluation process** for other **systems development software tools** in order to **ensure correct links can be provided with the repository** and that the **principles of data management can be upheld**.		- 
	- THE REPOSITORY AS A CENTRALISED SOURCE OF INFORMATION
		- By setting up a repository, **data management is setting up a centralized source of information** – a knowledge base – that is of **potential use to everyone in the enterprise**. As well as **information about the data of the enterprise**, many repositories also contain **other information that is useful to information systems developers**, such as **process definitions, business rules and interface definitions**.
		- The repository has great potential as a **vehicle for dissemination of information** both in the form of **reports** and as an **online knowledge base of information**.
		- The **type of access we give to users** can play a critical part in the success of the repository. Decisions on **who is allowed to update the repository**, and **under what circumstances**, are **highly dependent on the planned use of the repository**.
		- The data management team has a **fundamental duty** to ensure that the information in the repository is **accurate and complete** and that it is **subject to quality assurance**.
		- Of equal importance to the design of the actual repository is the design of the **repository infrastructure** – the **technical environment in which the repository is used**. If the infrastructure is set up correctly, the repository should be **integrated into the working practices of the information technology or information systems department and those other departments that are going to make use of it**.
	- METADATA MODELS
		- Any system that **holds metadata**, irrespective of whether it is called a repository, a data dictionary or some other name, **needs a database designed to hold that metadata**. The conceptual data model for such a database is known as a **metadata model**.
		- Metadata model to record conceptual data models
			- A metadata model to support the recording of the results of conceptual data modeling using the **Ellis–Barker notation** has three major entity types – ENTITY TYPE, ATTRIBUTE and DOMAIN.
			- (lots of detail and a diagram...)
		- Metadata model to record SQL logical schemas 
			- A metadata model covering the concepts involved in the **logical schema for a SQL-based relational database** enables the tables and columns in many different databases to be recorded. The **uniqueness** and the **referential and general constraints** that may be declared for those tables and columns can also be recorded.
			- (this section relies heavily  on an ER diagram to explain this metadata model...)
			- A repository should support, through its metadata model, the recording of **metadata about both conceptual data models and database schemas**. It should also support the **mapping between objects in the conceptual data model and their implementation in a logical schema**.
	- SUMMARY: This chapter concentrated on the systems that fall within the responsibility of a repository administrator. The differences between directories and catalogs, encyclopaedias and data dictionaries, and repositories were discussed. The features of a repository and the way that a repository can be used as an enterprise-wide knowledge base were explored in more detail. There was also a brief introduction to metadata models.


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
