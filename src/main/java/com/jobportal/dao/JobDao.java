package com.jobportal.dao;

import com.jobportal.model.Jobs;
import java.sql.Connection;
import java.util.List;

public interface JobDao {
	boolean addJob(Jobs job);
	List<Jobs> getAllJobs();
	Jobs getJobById(String jobId);
	boolean updateJob(Jobs job);
	Boolean deleteJobById(int jobId);
}
