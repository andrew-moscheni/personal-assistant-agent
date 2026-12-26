"""
    Task 0: create two databases: one for storing documents, such as my resume and
    cover letter, and another one to store job details in tabular format

    Task 1: Find recent, relevant job openings based on database of provided documents
"""
'TODO: Create the databases and create a script to initialize them with data'
# import dependencies
from langchain.agents import create_agent
from langchain.tools import tool


# create database_retrieval tool for documents
@tool('db_retrieve_user_documents', description="Retrieve documents relevant to the user, including "
                                                "resumes and cover letters.")
def db_retrieve_user_documents(user_id: int):
    'TODO: Implement this function'
    pass


# get jobs based from job_id from the relational database if there are any
#   return jobs NOT_APPLIED, within a WEEK, sorted by RANK FROM VECTOR STORE
@tool('db_retrieve_jobs', description="Retrieve documents relevant to the user, including "
                                      "resumes and cover letters.")
def db_retrieve_jobs(job_id: int):
    'TODO: Implement this function'
    pass


#create a tool for the agent to retrieve job openings from job boards
@tool('retrieve_jobs_from_board', description="Retrieve documents relevant to the user, including "
                                              "resumes and cover letters.")
def retrieve_jobs_from_board():
    'TODO: Implement this function'
    pass


agent = create_agent(
    agent="",
    tools=[db_retrieve_user_documents, db_retrieve_jobs, retrieve_jobs_from_board],
    system_prompt="You are helping someone look for relevant jobs based upon their resume and previous cover"
                  "letters. Return the jobs that are most relevant to the skills, interests, and experience"
                  "of the user. Ensure these postings have only been posted within the past week. Go"
                  "to as many job boards as possible and ensure that no duplicate postings are returned."
)

user_id = input("Enter your user id: ")
response = agent.invoke({
    'messages': [
        {'role': 'user',
         'content': f'Retrieve job postings based on the resume and cover letter of user {user_id}'}
    ]
})

print(response['messages'][-1].content)

# Subtask 1c): Add the jobs retrieved to the vector store
# convert the job postings to vector embeddings using job_id as the key

# Subtask 1d): Return the jobs to the user
#   Rank | Job | Company | Link to posting on company site
