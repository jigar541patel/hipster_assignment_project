class ApiConstants {
  static const endpoint = EndPoint();

  static const baseUrl = "https://reqres.in/api/";
}

class EndPoint {
  const EndPoint();

  final login = "login";
  final dashboard = "dashboard";
  final findJobList = "find-jobs/list";
  final savedJobList = "find-jobs/savedJobsList";
  final profileView = "profileView";
  final getProfile = "profile";
  final getCountryList = "countryList";
  final getStateList = "countryWiseStateList";
  final getCityList = "stateWiseCityList";
  final getExperience = "experience/list/";
  final getEducation = "education/list/";
  final getCertificate = "certificate/list/";
  final getSkills = "skill/list/";
  final getLanguage = "language/list/";
  final getDegreeLevelList = "degreeLevelList";
  final getDegreeList = "degreesLists";
  final getMajorSubjectList = "majorSubjectList";
  final getResultTypesList = "resultTypesList";
  final addExperience = "experience/add/";
  final addLanguage = "language/add/";
  final addSkills = "skill/add/";
  final addEducation = "education/add/";
  final addCertificate = "certificate/add/";
  final deleteExperience = "experience/delete/";
  final deleteSkill = "skill/delete";
  final deleteLanguage = "language/delete";
  final deleteEducation = "education/delete/";
  final deleteCertificate = "certificate/delete/";
  final getRegister = "register";
  final sendOTP = "sendOTP";
  final searchSkillList = "skill/searchTypeahead?query=";
  final getAllLanguageList = "languagesList";
  final getJobExperiencesList = "jobExperiencesList";
  final getLanguageLevelList = "languageLevelsList";
  final changeAvailability = "availability";
  final appliedJobs = "find-jobs/appliedJobs";
  final submitJob = "find-jobs/apply";
}
