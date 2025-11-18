# LLM Coding Challenge

## The data sources
There are three data sources that can be used by the bot to answer the user's questions.  
Some records in these data sources have in common the address of a location (1 Granada St, Asheville, NC).

1. `src/lr_sample.pdf` - a Loss Run document (as a PDF file) that contains information about a loss that occurred at the specified address.
2. `src/gvi.csv` - a csv file containing crime information for the same address.
3. an in-memory database containing a mini insurance database. In this database, there is a policy that covers a business at the said address. 
While not necessary for completing this task, the database diagram is shown at the end of this README.  
The `address` information is on the `properties` table that is in connected through a FK-PK relationship to the `policies` table.

## The supporting code
### The in-memory database
- the code is in the `db` package.
- the `database_main.py` in the `src` directory shows how to get a SQLAlchemy Engine object, checks the connectivity and data correctness.

### The command line conversation support
- this repo comes with support for command line conversation. It uses `prompt_toolkit`, if you prefer a different library, feel free to use it.
- an example of setting up a conversation, session is available in `src/conversation_main.py`
- the conversation session can be launched also using: `make run-terminal` command in a terminal window:
  - `exit` - will end the loop and exit
  - `db` - will run a query against the database
  - anything else will just echo the input back to the user

### The Conversation
The bot is expected to maintain a conversation and answer the user's questions.

**Individual Questions:**
1. Retrieve the details of the Loss Run document.
2. Retrieve a list with all the property type policies in the system
3. Get me a crime evaluation for the following address '1 Granada St.' 

**Sequential Questions:**
1. Provide a crime report for the address of property on policy HOME-2001
2. Do I have any policy that covers properties at the location of the loss run claim? If yes, provide the policy details and a detailed crime report for that address.

## Databse ER diagram:
```mermaid
erDiagram
    Client ||--o{ Policy : "has"
    Agent ||--o{ Policy : "manages"
    Vehicle ||--o{ Policy : "covered_by"
    Property ||--o{ Policy : "covered_by"
    Policy ||--o{ PolicyCoverage : "has"
    Coverage ||--o{ PolicyCoverage : "included_in"
    Policy ||--o{ Payment : "receives"

    Client {
        int id PK
        string first_name
        string last_name
        string email UK
        string phone
        string address
        string city
        string state
        string zip_code
    }

    Agent {
        int id PK
        string name
        string email UK
        string phone
    }

    Vehicle {
        int id PK
        string vin UK
        string make
        string model
        int year
    }

    Property {
        int id PK
        string address
        string city
        string state
        string zip_code
        string property_type
    }

    Policy {
        int id PK
        string policy_number UK
        int client_id FK
        int agent_id FK
        string policy_type
        date start_date
        date end_date
        decimal premium
        string status
        int vehicle_id FK
        int property_id FK
    }

    Coverage {
        int id PK
        string code UK
        string name
        string description
    }

    PolicyCoverage {
        int id PK
        int policy_id FK
        int coverage_id FK
        decimal limit_amount
        decimal deductible
    }

    Payment {
        int id PK
        int policy_id FK
        date payment_date
        decimal amount
        string method
        string status
    }
```