SELECT `citizen_data`.`Citizen_ID`,
    `citizen_data`.`Age`,
    `citizen_data`.`Gender`,
    `citizen_data`.`Region`,
    `citizen_data`.`Service_Usage_Frequency`,
    `citizen_data`.`Last_Visit_Days`,
    `citizen_data`.`Has_Chronic_Disease`,
    `citizen_data`.`Satisfaction_Score`,
    `citizen_data`.`Used_Mobile_App`,
    `citizen_data`.`Churned`
FROM `citizen_churn`.`citizen_data`;
