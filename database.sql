-- MySQL dump 10.13  Distrib 8.4.7, for Win64 (x86_64)
--
-- Host: localhost    Database: revente
-- ------------------------------------------------------
-- Server version	8.4.7

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin_settings`
--

DROP TABLE IF EXISTS `admin_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `privacy_policy` longtext,
  `terms_conditions` longtext,
  `disclaimer` longtext,
  `about_us` longtext,
  `refund_policy` longtext,
  `name` varchar(50) NOT NULL,
  `min_value` tinyint NOT NULL,
  `max_value` tinyint NOT NULL,
  `increment_value` tinyint NOT NULL,
  `company_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `mobile` varchar(12) DEFAULT NULL,
  `instagram_link` text NOT NULL,
  `facebook_link` text NOT NULL,
  `youtube_link` text NOT NULL,
  `twitter_link` text NOT NULL,
  `whatsapp_no` varchar(12) DEFAULT NULL,
  `address` text,
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_settings`
--

LOCK TABLES `admin_settings` WRITE;
/*!40000 ALTER TABLE `admin_settings` DISABLE KEYS */;
INSERT INTO `admin_settings` VALUES (1,'<h3 style=\"font-family: Raleway, sans-serif; color: rgb(33, 37, 41);\">Privacy Policy&nbsp;</h3><p style=\"font-family: Raleway, sans-serif;\">This Privacy Policy describes Our policies and procedures on the collection, use and disclosure of Your information when You use the Service and tells You about Your privacy rights and how the law protects You.</p><p style=\"font-family: Raleway, sans-serif;\">We use Your Personal data to provide and improve the Service. By using the Service, You agree to the collection and use of information in accordance with this Privacy Policy. This Privacy Policy has been created with the help of the&nbsp;<a href=\"https://www.privacypolicies.com/privacy-policy-generator/\" target=\"_blank\" style=\"color: rgb(13, 110, 253); text-decoration-line: underline;\">Privacy Policy Generator</a>.</p><h2 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Interpretation and Definitions</h2><h3 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Interpretation</h3><p style=\"font-family: Raleway, sans-serif;\">The words of which the initial letter is capitalized have meanings defined under the following conditions. The following definitions shall have the same meaning regardless of whether they appear in singular or in plural.</p><h3 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Definitions</h3><p style=\"font-family: Raleway, sans-serif;\">For the purposes of this Privacy Policy:</p><ul style=\"padding-left: 2rem; font-family: Raleway, sans-serif;\"><li><p><span style=\"font-weight: bolder;\">Account</span>&nbsp;means a unique account created for You to access our Service or parts of our Service.</p></li><li><p><span style=\"font-weight: bolder;\">Affiliate</span>&nbsp;means an entity that controls, is controlled by or is under common control with a party, where \"control\" means ownership of 50% or more of the shares, equity interest or other securities entitled to vote for election of directors or other managing authority.</p></li><li><p><span style=\"font-weight: bolder;\">Application</span>&nbsp;refers to Revente, the software program provided by the Company.</p></li><li><p><span style=\"font-weight: bolder;\">Company</span>&nbsp;(referred to as either \"the Company\", \"We\", \"Us\" or \"Our\" in this Agreement) refers to Revente.</p></li><li><p><span style=\"font-weight: bolder;\">Cookies</span>&nbsp;are small files that are placed on Your computer, mobile device or any other device by a website, containing the details of Your browsing history on that website among its many uses.</p></li><li><p><span style=\"font-weight: bolder;\">Country</span>&nbsp;refers to: Tamil Nadu, India</p></li><li><p><span style=\"font-weight: bolder;\">Device</span>&nbsp;means any device that can access the Service such as a computer, a cellphone or a digital tablet.</p></li><li><p><span style=\"font-weight: bolder;\">Personal Data</span>&nbsp;is any information that relates to an identified or identifiable individual.</p></li><li><p><span style=\"font-weight: bolder;\">Service</span>&nbsp;refers to the Application or the Website or both.</p></li><li><p><span style=\"font-weight: bolder;\">Service Provider</span>&nbsp;means any natural or legal person who processes the data on behalf of the Company. It refers to third-party companies or individuals employed by the Company to facilitate the Service, to provide the Service on behalf of the Company, to perform services related to the Service or to assist the Company in analyzing how the Service is used.</p></li><li><p><span style=\"font-weight: bolder;\">Usage Data</span>&nbsp;refers to data collected automatically, either generated by the use of the Service or from the Service infrastructure itself (for example, the duration of a page visit).</p></li><li><p><span style=\"font-weight: bolder;\">Website</span>&nbsp;refers to REVENTE, accessible from&nbsp;<a href=\"https://elzsi.in/searchgenie/elzsi.in\" rel=\"external nofollow noopener\" target=\"_blank\" style=\"color: rgb(13, 110, 253); text-decoration-line: underline;\">r</a>evente</p></li><li><p><span style=\"font-weight: bolder;\">You</span>&nbsp;means the individual accessing or using the Service, or the company, or other legal entity on behalf of which such individual is accessing or using the Service, as applicable.</p></li></ul><h2 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Collecting and Using Your Personal Data</h2><h3 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Types of Data Collected</h3><h4 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Personal Data</h4><p style=\"font-family: Raleway, sans-serif;\">While using Our Service, We may ask You to provide Us with certain personally identifiable information that can be used to contact or identify You. Personally identifiable information may include, but is not limited to:</p><ul style=\"padding-left: 2rem; font-family: Raleway, sans-serif;\"><li><p>Email address</p></li><li><p>First name and last name</p></li><li><p>Phone number</p></li><li><p>Address, State, Province, ZIP/Postal code, City</p></li><li><p>Usage Data</p></li></ul><h4 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Usage Data</h4><p style=\"font-family: Raleway, sans-serif;\">Usage Data is collected automatically when using the Service.</p><p style=\"font-family: Raleway, sans-serif;\">Usage Data may include information such as Your Device\'s Internet Protocol address (e.g. IP address), browser type, browser version, the pages of our Service that You visit, the time and date of Your visit, the time spent on those pages, unique device identifiers and other diagnostic data.</p><p style=\"font-family: Raleway, sans-serif;\">When You access the Service by or through a mobile device, We may collect certain information automatically, including, but not limited to, the type of mobile device You use, Your mobile device unique ID, the IP address of Your mobile device, Your mobile operating system, the type of mobile Internet browser You use, unique device identifiers and other diagnostic data.</p><p style=\"font-family: Raleway, sans-serif;\">We may also collect information that Your browser sends whenever You visit our Service or when You access the Service by or through a mobile device.</p><h4 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Information Collected while Using the Application</h4><p style=\"font-family: Raleway, sans-serif;\">While using Our Application, in order to provide features of Our Application, We may collect, with Your prior permission:</p><ul style=\"padding-left: 2rem; font-family: Raleway, sans-serif;\"><li>Information regarding your location</li></ul><p style=\"font-family: Raleway, sans-serif;\">We use this information to provide features of Our Service, to improve and customize Our Service. The information may be uploaded to the Company\'s servers and/or a Service Provider\'s server or it may be simply stored on Your device.</p><p style=\"font-family: Raleway, sans-serif;\">You can enable or disable access to this information at any time, through Your Device settings.</p><h4 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Tracking Technologies and Cookies</h4><p style=\"font-family: Raleway, sans-serif;\">We use Cookies and similar tracking technologies to track the activity on Our Service and store certain information. Tracking technologies used are beacons, tags, and scripts to collect and track information and to improve and analyze Our Service. The technologies We use may include:</p><ul style=\"padding-left: 2rem; font-family: Raleway, sans-serif;\"><li><span style=\"font-weight: bolder;\">Cookies or Browser Cookies.</span>&nbsp;A cookie is a small file placed on Your Device. You can instruct Your browser to refuse all Cookies or to indicate when a Cookie is being sent. However, if You do not accept Cookies, You may not be able to use some parts of our Service. Unless you have adjusted Your browser setting so that it will refuse Cookies, our Service may use Cookies.</li><li><span style=\"font-weight: bolder;\">Web Beacons.</span>&nbsp;Certain sections of our Service and our emails may contain small electronic files known as web beacons (also referred to as clear gifs, pixel tags, and single-pixel gifs) that permit the Company, for example, to count users who have visited those pages or opened an email and for other related website statistics (for example, recording the popularity of a certain section and verifying system and server integrity).</li></ul><p style=\"font-family: Raleway, sans-serif;\">Cookies can be \"Persistent\" or \"Session\" Cookies. Persistent Cookies remain on Your personal computer or mobile device when You go offline, while Session Cookies are deleted as soon as You close Your web browser. Learn more about cookies on the&nbsp;<a href=\"https://www.privacypolicies.com/blog/privacy-policy-template/#Use_Of_Cookies_Log_Files_And_Tracking\" target=\"_blank\" style=\"color: rgb(13, 110, 253); text-decoration-line: underline;\">Privacy Policies website</a>&nbsp;article.</p><p style=\"font-family: Raleway, sans-serif;\">We use both Session and Persistent Cookies for the purposes set out below:</p><ul style=\"padding-left: 2rem; font-family: Raleway, sans-serif;\"><li><p><span style=\"font-weight: bolder;\">Necessary / Essential Cookies</span></p><p>Type: Session Cookies</p><p>Administered by: Us</p><p>Purpose: These Cookies are essential to provide You with services available through the Website and to enable You to use some of its features. They help to authenticate users and prevent fraudulent use of user accounts. Without these Cookies, the services that You have asked for cannot be provided, and We only use these Cookies to provide You with those services.</p></li><li><p><span style=\"font-weight: bolder;\">Cookies Policy / Notice Acceptance Cookies</span></p><p>Type: Persistent Cookies</p><p>Administered by: Us</p><p>Purpose: These Cookies identify if users have accepted the use of cookies on the Website.</p></li><li><p><span style=\"font-weight: bolder;\">Functionality Cookies</span></p><p>Type: Persistent Cookies</p><p>Administered by: Us</p><p>Purpose: These Cookies allow us to remember choices You make when You use the Website, such as remembering your login details or language preference. The purpose of these Cookies is to provide You with a more personal experience and to avoid You having to re-enter your preferences every time You use the Website.</p></li></ul><p style=\"font-family: Raleway, sans-serif;\">For more information about the cookies we use and your choices regarding cookies, please visit our Cookies Policy or the Cookies section of our Privacy Policy.</p><h3 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Use of Your Personal Data</h3><p style=\"font-family: Raleway, sans-serif;\">The Company may use Personal Data for the following purposes:</p><ul style=\"padding-left: 2rem; font-family: Raleway, sans-serif;\"><li><p><span style=\"font-weight: bolder;\">To provide and maintain our Service</span>, including to monitor the usage of our Service.</p></li><li><p><span style=\"font-weight: bolder;\">To manage Your Account:</span>&nbsp;to manage Your registration as a user of the Service. The Personal Data You provide can give You access to different functionalities of the Service that are available to You as a registered user.</p></li><li><p><span style=\"font-weight: bolder;\">For the performance of a contract:</span>&nbsp;the development, compliance and undertaking of the purchase contract for the products, items or services You have purchased or of any other contract with Us through the Service.</p></li><li><p><span style=\"font-weight: bolder;\">To contact You:</span>&nbsp;To contact You by email, telephone calls, SMS, or other equivalent forms of electronic communication, such as a mobile application\'s push notifications regarding updates or informative communications related to the functionalities, products or contracted services, including the security updates, when necessary or reasonable for their implementation.</p></li><li><p><span style=\"font-weight: bolder;\">To provide You</span>&nbsp;with news, special offers and general information about other goods, services and events which we offer that are similar to those that you have already purchased or enquired about unless You have opted not to receive such information.</p></li><li><p><span style=\"font-weight: bolder;\">To manage Your requests:</span>&nbsp;To attend and manage Your requests to Us.</p></li><li><p><span style=\"font-weight: bolder;\">For business transfers:</span>&nbsp;We may use Your information to evaluate or conduct a merger, divestiture, restructuring, reorganization, dissolution, or other sale or transfer of some or all of Our assets, whether as a going concern or as part of bankruptcy, liquidation, or similar proceeding, in which Personal Data held by Us about our Service users is among the assets transferred.</p></li><li><p><span style=\"font-weight: bolder;\">For other purposes</span>: We may use Your information for other purposes, such as data analysis, identifying usage trends, determining the effectiveness of our promotional campaigns and to evaluate and improve our Service, products, services, marketing and your experience.</p></li></ul><p style=\"font-family: Raleway, sans-serif;\">We may share Your personal information in the following situations:</p><ul style=\"padding-left: 2rem; font-family: Raleway, sans-serif;\"><li><span style=\"font-weight: bolder;\">With Service Providers:</span>&nbsp;We may share Your personal information with Service Providers to monitor and analyze the use of our Service, to contact You.</li><li><span style=\"font-weight: bolder;\">For business transfers:</span>&nbsp;We may share or transfer Your personal information in connection with, or during negotiations of, any merger, sale of Company assets, financing, or acquisition of all or a portion of Our business to another company.</li><li><span style=\"font-weight: bolder;\">With Affiliates:</span>&nbsp;We may share Your information with Our affiliates, in which case we will require those affiliates to honor this Privacy Policy. Affiliates include Our parent company and any other subsidiaries, joint venture partners or other companies that We control or that are under common control with Us.</li><li><span style=\"font-weight: bolder;\">With business partners:</span>&nbsp;We may share Your information with Our business partners to offer You certain products, services or promotions.</li><li><span style=\"font-weight: bolder;\">With other users:</span>&nbsp;when You share personal information or otherwise interact in the public areas with other users, such information may be viewed by all users and may be publicly distributed outside.</li><li><span style=\"font-weight: bolder;\">With Your consent</span>: We may disclose Your personal information for any other purpose with Your consent.</li></ul><h3 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Retention of Your Personal Data</h3><p style=\"font-family: Raleway, sans-serif;\">The Company will retain Your Personal Data only for as long as is necessary for the purposes set out in this Privacy Policy. We will retain and use Your Personal Data to the extent necessary to comply with our legal obligations (for example, if we are required to retain your data to comply with applicable laws), resolve disputes, and enforce our legal agreements and policies.</p><p style=\"font-family: Raleway, sans-serif;\">The Company will also retain Usage Data for internal analysis purposes. Usage Data is generally retained for a shorter period of time, except when this data is used to strengthen the security or to improve the functionality of Our Service, or We are legally obligated to retain this data for longer time periods.</p><h3 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Transfer of Your Personal Data</h3><p style=\"font-family: Raleway, sans-serif;\">Your information, including Personal Data, is processed at the Company\'s operating offices and in any other places where the parties involved in the processing are located. It means that this information may be transferred to — and maintained on — computers located outside of Your state, province, country or other governmental jurisdiction where the data protection laws may differ than those from Your jurisdiction.</p><p style=\"font-family: Raleway, sans-serif;\">Your consent to this Privacy Policy followed by Your submission of such information represents Your agreement to that transfer.</p><p style=\"font-family: Raleway, sans-serif;\">The Company will take all steps reasonably necessary to ensure that Your data is treated securely and in accordance with this Privacy Policy and no transfer of Your Personal Data will take place to an organization or a country unless there are adequate controls in place including the security of Your data and other personal information.</p><h3 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Delete Your Personal Data</h3><p style=\"font-family: Raleway, sans-serif;\">You have the right to delete or request that We assist in deleting the Personal Data that We have collected about You.</p><p style=\"font-family: Raleway, sans-serif;\">Our Service may give You the ability to delete certain information about You from within the Service.</p><p style=\"font-family: Raleway, sans-serif;\">You may update, amend, or delete Your information at any time by signing in to Your Account, if you have one, and visiting the account settings section that allows you to manage Your personal information. You may also contact Us to request access to, correct, or delete any personal information that You have provided to Us.</p><p style=\"font-family: Raleway, sans-serif;\">Please note, however, that We may need to retain certain information when we have a legal obligation or lawful basis to do so.</p><h3 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Disclosure of Your Personal Data</h3><h4 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Business Transactions</h4><p style=\"font-family: Raleway, sans-serif;\">If the Company is involved in a merger, acquisition or asset sale, Your Personal Data may be transferred. We will provide notice before Your Personal Data is transferred and becomes subject to a different Privacy Policy.</p><h4 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Law enforcement</h4><p style=\"font-family: Raleway, sans-serif;\">Under certain circumstances, the Company may be required to disclose Your Personal Data if required to do so by law or in response to valid requests by public authorities (e.g. a court or a government agency).</p><h4 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Other legal requirements</h4><p style=\"font-family: Raleway, sans-serif;\">The Company may disclose Your Personal Data in the good faith belief that such action is necessary to:</p><ul style=\"padding-left: 2rem; font-family: Raleway, sans-serif;\"><li>Comply with a legal obligation</li><li>Protect and defend the rights or property of the Company</li><li>Prevent or investigate possible wrongdoing in connection with the Service</li><li>Protect the personal safety of Users of the Service or the public</li><li>Protect against legal liability</li></ul><h3 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Security of Your Personal Data</h3><p style=\"font-family: Raleway, sans-serif;\">The security of Your Personal Data is important to Us, but remember that no method of transmission over the Internet, or method of electronic storage is 100% secure. While We strive to use commercially acceptable means to protect Your Personal Data, We cannot guarantee its absolute security.</p><h2 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Children\'s Privacy</h2><p style=\"font-family: Raleway, sans-serif;\">Our Service does not address anyone under the age of 13. We do not knowingly collect personally identifiable information from anyone under the age of 13. If You are a parent or guardian and You are aware that Your child has provided Us with Personal Data, please contact Us. If We become aware that We have collected Personal Data from anyone under the age of 13 without verification of parental consent, We take steps to remove that information from Our servers.</p><p style=\"font-family: Raleway, sans-serif;\">If We need to rely on consent as a legal basis for processing Your information and Your country requires consent from a parent, We may require Your parent\'s consent before We collect and use that information.</p><h2 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Links to Other Websites</h2><p style=\"font-family: Raleway, sans-serif;\">Our Service may contain links to other websites that are not operated by Us. If You click on a third party link, You will be directed to that third party\'s site. We strongly advise You to review the Privacy Policy of every site You visit.</p><p style=\"font-family: Raleway, sans-serif;\">We have no control over and assume no responsibility for the content, privacy policies or practices of any third party sites or services.</p><h2 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Changes to this Privacy Policy</h2><p style=\"font-family: Raleway, sans-serif;\">We may update Our Privacy Policy from time to time. We will notify You of any changes by posting the new Privacy Policy on this page.</p><p style=\"font-family: Raleway, sans-serif;\">We will let You know via email and/or a prominent notice on Our Service, prior to the change becoming effective and update the \"Last updated\" date at the top of this Privacy Policy.</p><p style=\"font-family: Raleway, sans-serif;\">You are advised to review this Privacy Policy periodically for any changes. Changes to this Privacy Policy are effective when they are posted on this page.</p><h2 style=\"color: rgb(33, 37, 41); font-family: Raleway, sans-serif;\">Contact Us</h2><p style=\"font-family: Raleway, sans-serif;\">If you have any questions about this Privacy Policy, You can contact us:</p><ul style=\"padding-left: 2rem; font-family: Raleway, sans-serif;\"><li><p>By email: revente@gmail.com</p></li><li><p>By visiting this page on our website:revente</p></li></ul>','<div><div><b><span style=\"font-family: Helvetica;\">TERMS AND CONDITIONS&nbsp;</span></b><span style=\"font-family: Helvetica;\">?</span></div><div><br></div><div>Welcome to the Rvente app. These Terms and Conditions (\"Terms\") govern your use of the Revente app (\"App\") provided by [Your Company Name] (\"Company,\" \"we,\" \"us,\" or \"our\"). By accessing or using the App, you agree to comply with and be bound by these Terms. If you do not agree to these Terms, please do not use the App.</div><div><b><br></b></div><div><b>1. **Use of the App:**</b></div><div><b>&nbsp;</b> &nbsp;- You must be at least [age] years old to use this App. By using the App, you represent and warrant that you are of legal age to form a binding contract with the Company.</div><div><b><br></b></div><div><b>2. **User Account:**</b></div><div><b>&nbsp;</b> &nbsp;- To access certain features of the App, you may be required to create a user account. You are responsible for maintaining the confidentiality of your account credentials and for all activities that occur under your account.</div><div><b><br></b></div><div><b>3. **Acceptable Use:**</b></div><div><b>&nbsp; </b>&nbsp;- You agree not to use the App for any unlawful or prohibited purpose. You may not interfere with the proper functioning of the App, engage in unauthorized access, or attempt to gain unauthorized access to any data, accounts, or networks.</div><div><b><br></b></div><div><b>4. **Intellectual Property:**</b></div><div><b>&nbsp;</b> &nbsp;- The App and its content, including but not limited to text, graphics, logos, and images, are the property of the Company and are protected by intellectual property laws. You may not reproduce, distribute, or create derivative works without our prior written consent.</div><div><b><br></b></div><div><b>5. **Privacy Policy:**</b></div><div>&nbsp; &nbsp;- Your use of the App is also governed by our Privacy Policy, which can be found at [link to Privacy Policy]. By using the App, you consent to the terms of the Privacy Policy.</div><div><b><br></b></div><div><b>6. **Disclaimers:**</b></div><div><b>&nbsp;</b> &nbsp;- The App is provided \"as is\" without any warranties. We do not guarantee the accuracy, reliability, or completeness of the information provided through the App.</div><div><b><br></b></div><div><b>7. **Limitation of Liability:**</b></div><div><b>&nbsp;</b> &nbsp;- To the maximum extent permitted by law, we shall not be liable for any direct, indirect, incidental, consequential, or punitive damages arising out of or in connection with the use of the App.</div><div><b><br></b></div><div><b>8. **Changes to Terms:**</b></div><div><b>&nbsp; </b>&nbsp;- We reserve the right to update, change, or modify these Terms at any time without notice. It is your responsibility to review the Terms periodically for changes.</div><div><b><br></b></div><div><b>9. **Termination:**</b></div><div><b>&nbsp; </b>&nbsp;- We reserve the right to terminate or suspend your access to the App at our sole discretion, without prior notice, for any reason, including without limitation, a breach of these Terms.</div><div><b><br></b></div><div><b>10. **Contact Information:**</b></div><div><b>&nbsp; &nbsp; </b>- For questions or concerns regarding these Terms, please contact us at [Your Contact Information].</div><div><br></div><div>By using the Revente app, you acknowledge that you have read, understood, and agreed to the terms of these Terms and Conditions.</div><div><br></div></div><div><br></div>\"\"\"','<div><span style=\"font-weight: bolder;\">&nbsp;&nbsp;</span></div><div><br></div><div>Welcome to the Revente app. By using our application, you agree to comply with and be bound by the following disclaimer. Please read the disclaimer carefully before using the app.</div><div><br></div><div>1. **Information Accuracy:**</div><div>&nbsp; &nbsp;- The information provided by the Revente&nbsp;app is for general informational purposes only. We do not guarantee the accuracy, completeness, or reliability of the information.</div><div><br></div><div>2. **Search Results:**</div><div>&nbsp; &nbsp;- Revente&nbsp;provides search results based on algorithms and third-party data sources. We do not endorse or guarantee the accuracy, relevance, or quality of the search results.</div><div><br></div><div>3. **Third-Party Content:**</div><div>&nbsp; &nbsp;- The app may include links to third-party websites, content, or services. We are not responsible for the content or practices of these third-party entities. Use them at your own risk.</div><div><br></div><div>4. **No Endorsement:**</div><div>&nbsp; &nbsp;- Reference to any specific product, service, or entity does not constitute an endorsement or recommendation by Revente&nbsp;. Users are encouraged to independently verify any information before making decisions based on it.</div><div><br></div><div>5. **User Responsibility:**</div><div>&nbsp; &nbsp;- Users are responsible for their use of the app and any actions taken based on the information provided. We are not liable for any direct, indirect, incidental, consequential, or other damages resulting from the use of our app.</div><div><br></div><div>6. **No Professional Advice:**</div><div>&nbsp; &nbsp;- The information provided by the app is not intended to be a substitute for professional advice. Users should seek the advice of qualified professionals for specific information or concerns.</div><div><br></div><div>7. **Changes to Disclaimer:**</div><div>&nbsp; &nbsp;- Revente&nbsp;reserves the right to update, change, or modify this disclaimer at any time without notice. It is the user\'s responsibility to review the disclaimer periodically for changes.</div><div><br></div><div>8. **Contact Information:**</div><div>&nbsp; &nbsp;- For questions or concerns regarding this disclaimer, please contact us at [Your Contact Information].</div><div><br></div><div>By using the Revente&nbsp;app, you acknowledge that you have read, understood, and agreed to the terms of this disclaimer.</div>','<p class=\"MsoNormal\" style=\"mso-margin-top-alt:auto;mso-margin-bottom-alt:auto;\nline-height:normal;mso-outline-level:2\"><b><span style=\"font-size:18.0pt;\nfont-family:&quot;Times New Roman&quot;,&quot;serif&quot;;mso-fareast-font-family:&quot;Times New Roman&quot;;\nmso-font-kerning:0pt;mso-ligatures:none;mso-fareast-language:EN-IN\">About Us<o:p></o:p></span></b></p>\n\n<p class=\"MsoNormal\" style=\"mso-margin-top-alt:auto;mso-margin-bottom-alt:auto;\nline-height:normal\"><span style=\"font-size:12.0pt;font-family:&quot;Times New Roman&quot;,&quot;serif&quot;;\nmso-fareast-font-family:&quot;Times New Roman&quot;;mso-font-kerning:0pt;mso-ligatures:\nnone;mso-fareast-language:EN-IN\">Welcome to Revent, the premier platform for\nvendors to showcase and sell their machinery products. Our mission is to\nconnect suppliers and buyers in the machinery industry, making it easier than\never to find the right equipment for your needs.<o:p></o:p></span></p>\n\n<p>Becoming a vendor on Revente opens up a world of possibilities. Imagine\ntransforming that idle Xerox machine sitting in your office into a valuable\nasset for another business in need. Or perhaps you have medical equipment like\ndialysis machines that could benefit healthcare providers seeking\ncost-effective solutions. Whatever your product may be, Revente ensures that it\nfinds its next purposeful use, contributing to sustainability by extending its\nlifecycle.<o:p></o:p></p>\n\n<p>Our seller platform is designed with your convenience in mind. You\'ll have\naccess to a robust seller dashboard where you can create detailed listings with\ncomprehensive product descriptions, high-quality images, and even virtual tours\nif needed. Real-time analytics and market insights empower you to optimize your\nlistings and pricing strategies, ensuring maximum visibility and\ncompetitiveness in the marketplace.<o:p></o:p></p>\n\n<p>Join us on Revente and discover the power of turning unused assets into\nopportunities. As a vendor, you\'re not just selling products; you\'re contributing\nto a sustainable economy, fostering innovation, and connecting with buyers who\nappreciate the value of what you have to offer. Together, let\'s redefine\ncommerce by reshaping how surplus equipment finds new homes and continues to\ndrive productivity and progress worldwide.<o:p></o:p></p>','<h2>Cancellation and Refund Policy<o:p></o:p></h2><p>At Revent, we strive to ensure a smooth and satisfactory experience for both\nour vendors. This Cancellation and Refund Policy outlines the terms and\nconditions regarding the cancellation of services and refunds.<o:p></o:p></p><h3>For Vendors<o:p></o:p></h3><h4>Cancellation of Subscription<o:p></o:p></h4><ul type=\"disc\">\n <li class=\"MsoNormal\" style=\"mso-margin-top-alt:auto;mso-margin-bottom-alt:auto;\n     line-height:normal;mso-list:l1 level1 lfo1;tab-stops:list 36.0pt\">Vendors\n     can cancel their monthly subscription at any time. The cancellation will\n     take effect at the end of the current billing cycle.<o:p></o:p></li>\n <li class=\"MsoNormal\" style=\"mso-margin-top-alt:auto;mso-margin-bottom-alt:auto;\n     line-height:normal;mso-list:l1 level1 lfo1;tab-stops:list 36.0pt\">Vendors\n     who opt for an annual subscription can cancel at any time. However, the\n     cancellation will only take effect at the end of the annual billing cycle.\n     No pro-rated refunds will be issued for the remaining period of the\n     subscription.<o:p></o:p></li>\n</ul><h4>Refunds<o:p></o:p></h4><p class=\"MsoNormal\" style=\"mso-margin-top-alt:auto;mso-margin-bottom-alt:auto;\nline-height:normal;mso-outline-level:2\">\n\n\n\n\n\n\n\n\n\n\n\n</p><ul type=\"disc\">\n <li class=\"MsoNormal\" style=\"mso-margin-top-alt:auto;mso-margin-bottom-alt:auto;\n     line-height:normal;mso-list:l0 level1 lfo2;tab-stops:list 36.0pt\">Refunds\n     for monthly subscriptions are not available. Once a payment is made, it is\n     non-refundable.<o:p></o:p></li>\n <li class=\"MsoNormal\" style=\"mso-margin-top-alt:auto;mso-margin-bottom-alt:auto;\n     line-height:normal;mso-list:l0 level1 lfo2;tab-stops:list 36.0pt\">Refunds\n     for annual subscriptions are not available. However, if a vendor\n     experiences a service issue that cannot be resolved by our support team, a\n     partial refund may be considered at our discretion.<o:p></o:p></li>\n</ul>','slider range',5,20,5,'Revente Pvt Ltd','tes@gmail.com','9876543211','https://www.instagram.com/sampleprofile','https://www.facebook.com/samplepage','https://www.youtube.com/user/samplechannel','https://twitter.com/sampleprofile','9876543211','abc street, Medavakkam,Chennai-603103','2023-09-22 00:00:00','2026-07-29 01:33:00');
/*!40000 ALTER TABLE `admin_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `banners`
--

DROP TABLE IF EXISTS `banners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `banners` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(50) NOT NULL,
  `banner_desc` varchar(255) DEFAULT NULL,
  `banner_image` varchar(100) NOT NULL,
  `banner_video` varchar(255) DEFAULT NULL,
  `is_display` enum('YES','NO') NOT NULL DEFAULT 'YES',
  `position` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `banners`
--

LOCK TABLES `banners` WRITE;
/*!40000 ALTER TABLE `banners` DISABLE KEYS */;
INSERT INTO `banners` VALUES (1,'Banner 1','It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, co','1237451101721184696.jpg',NULL,'YES',1,'2024-05-08 17:00:33','2024-09-24 05:22:07'),(2,'Banner 2','Banner 2','17110802161715167849.png',NULL,'YES',2,'2024-05-08 17:00:49','2024-09-25 05:31:01'),(3,'Banner 3','is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here\', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, an','10200361041715342729.png',NULL,'NO',3,'2024-05-08 17:01:07','2024-05-17 16:30:26'),(4,'Arch test','Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Phasellus facilis','6123465641715348712.jpg',NULL,'NO',4,'2024-05-10 19:15:12','2024-05-17 16:30:33'),(5,'Machinery Products','Over 25 years online. Large Marketplace with More than 11 million Visitors','6854941041782888136.jpg',NULL,'YES',5,'2026-07-01 06:42:16','2026-07-01 06:42:16'),(6,'Promo Video','Homepage promotional video banner','','1786324694_promo.mp4','YES',0,'2026-07-29 06:08:14','2026-08-09 19:48:14');
/*!40000 ALTER TABLE `banners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `capture_payment`
--

DROP TABLE IF EXISTS `capture_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `capture_payment` (
  `pk` int NOT NULL AUTO_INCREMENT,
  `id` varchar(255) DEFAULT NULL,
  `entity` varchar(255) DEFAULT NULL,
  `amount` varchar(255) DEFAULT NULL,
  `net_amount` varchar(255) DEFAULT NULL,
  `currency` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `invoice_id` varchar(255) DEFAULT NULL,
  `international` varchar(255) DEFAULT NULL,
  `method` varchar(255) DEFAULT NULL,
  `amount_refunded` varchar(255) DEFAULT NULL,
  `refund_status` varchar(255) DEFAULT NULL,
  `captured` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `card_id` varchar(255) DEFAULT NULL,
  `bank` varchar(255) DEFAULT NULL,
  `wallet` varchar(255) DEFAULT NULL,
  `vpa` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `contact` varchar(255) DEFAULT NULL,
  `fee` varchar(255) DEFAULT NULL,
  `tax` varchar(255) DEFAULT NULL,
  `error_code` varchar(255) DEFAULT NULL,
  `error_description` varchar(255) DEFAULT NULL,
  `created_at` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`pk`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `capture_payment`
--

LOCK TABLES `capture_payment` WRITE;
/*!40000 ALTER TABLE `capture_payment` DISABLE KEYS */;
INSERT INTO `capture_payment` VALUES (1,'pay_NdXUOErhDL5RJD','payment','99900','999','INR','captured','','','','netbanking','0','','1','ELZSI Search Genie','','ICIC','','','void@razorpay.com','+918525031739','2358','360','','','1708520594'),(2,'pay_NdXWMEFFNy3oLP','payment','249900','2499','INR','captured','','','','netbanking','0','','1','ELZSI Search Genie','','ICIC','','','void@razorpay.com','+918525031739','5898','900','','','1708520706'),(3,'pay_OkhSkzZUC2AUIp','payment','10000','100','INR','captured','','','','netbanking','0','','1','','','IOBA','','','smarthersm54@gmail.com','+919445792380','236','36','','','1723621185'),(4,'pay_PIiOpAoTAUj9hB','payment','100','1','INR','captured','','','','netbanking','0','','1','','','PUNB_R','','','smarthersm54@gmail.com','+919445792380','2','0','','','1731048047'),(5,'pay_PJ5jPdNjOC7UOj','payment','10000','100','INR','captured','','','','upi','0','','1','Revente','','','','abc@okaxis','void@razorpay.com','+919095705959','236','36','','','1731130213'),(6,'pay_PKnbLgECgxeHg7','payment','10000','100','INR','captured','','','','netbanking','0','','1','Revente','','CNRB','','','void@razorpay.com','+919876543210','236','36','','','1731503046'),(7,'pay_PKoEUPdWVF4DGK','payment','10000','100','INR','captured','','','','netbanking','0','','1','Revente','','CNRB','','','void@razorpay.com','+918637623694','236','36','','','1731505269');
/*!40000 ALTER TABLE `capture_payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(70) NOT NULL,
  `category_image` varchar(100) DEFAULT NULL,
  `is_display` enum('YES','NO') NOT NULL,
  `category_position` tinyint NOT NULL,
  `cat_delete_flag` tinyint DEFAULT '0',
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'CNC Machine','image1.png','YES',5,0,'2024-05-07 13:52:03','2024-05-16 18:51:25'),(2,'Xerox Machine','image2.png','YES',4,0,'2024-05-07 15:26:29','2026-07-01 07:03:42'),(3,'Lathe Machine','image3.png','YES',3,0,'2024-05-07 15:26:43','2026-07-01 07:03:54'),(4,'Machine Tools','image4.png','YES',1,0,'2024-05-07 15:27:03','2026-07-01 07:04:12'),(5,'X Ray Machine','image5.png','YES',0,0,'2024-05-07 15:27:30','2024-05-07 10:02:29'),(6,'Angle Grinder','image6.png','YES',6,0,'2024-05-07 15:27:48','2026-07-01 07:03:28'),(7,'Boring Machine','image1.png','YES',7,0,'2024-05-07 15:28:01','2026-07-01 07:03:19'),(8,'Dialysis Machine','image7.png','YES',8,0,'2024-05-07 15:28:15','2026-07-01 07:03:12'),(9,'New Test','4762237321715345124.png','YES',9,0,'2024-05-10 17:08:58','2026-07-01 07:02:56'),(10,'Vending Machine','15733249891715429989.jpeg','YES',10,0,'2024-05-11 17:49:49','2026-07-01 07:02:48'),(11,'saratest','1933138901715603130.png','NO',14,0,'2024-05-13 17:55:30','2026-07-01 06:47:59'),(12,'saratestee','1962815221720416549.jpeg','NO',13,0,'2024-05-13 18:22:14','2026-07-01 06:47:54'),(13,'Testing category for check the','6495975201720416539.jpeg','NO',11,0,'2024-05-14 16:56:41','2026-07-01 06:47:41'),(14,'sdd','7455392941720421770.png','NO',12,0,'2024-07-08 06:56:10','2026-07-01 06:47:47'),(15,'Motors','18058431991782888373.jpg','YES',2,0,'2026-07-01 06:46:13','2026-07-01 06:46:13'),(16,'Washing Machine','1785235941_washing.jpeg','YES',15,0,'2026-07-28 10:46:21','2026-07-28 05:22:21');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faqs`
--

DROP TABLE IF EXISTS `faqs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `faqs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` enum('USER','DRIVER') NOT NULL DEFAULT 'USER',
  `question` text NOT NULL,
  `answer` text NOT NULL,
  `position` int NOT NULL DEFAULT '0',
  `status` enum('ACTIVE','INACTIVE') NOT NULL DEFAULT 'ACTIVE',
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faqs`
--

LOCK TABLES `faqs` WRITE;
/*!40000 ALTER TABLE `faqs` DISABLE KEYS */;
INSERT INTO `faqs` VALUES (1,'USER','i havn\'t received this order','Answer',11,'ACTIVE','2022-03-16 13:29:05','2023-07-19 20:03:31'),(2,'USER','Items are missing from my order','Answer',0,'ACTIVE','2022-03-16 13:29:05','2022-03-16 13:29:05'),(3,'DRIVER','ret','ert',234,'ACTIVE','2023-03-31 18:38:45','2024-10-18 13:39:46'),(4,'DRIVER','test','test',1,'ACTIVE','2023-04-04 18:57:30','2024-10-16 11:02:28'),(5,'USER','BBBDDDDD','CCCCCCCCCCC',22,'INACTIVE','2024-11-07 12:12:45','2024-11-07 12:13:05'),(6,'USER','Can I earn money by selling my products in this website?','Yes in revente website, you can exclusively sell products as a vendor and earn money.',0,'ACTIVE','2026-07-29 07:36:26','2026-07-29 02:06:26');
/*!40000 ALTER TABLE `faqs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2026_07_23_075809_add_status_to_users_table',1),(2,'0001_01_01_000000_create_users_table',1),(3,'0001_01_01_000001_create_cache_table',1),(4,'0001_01_01_000002_create_jobs_table',1),(5,'2026_07_28_065603_add_remember_token_to_users_table',2),(6,'2026_07_29_052213_add_banner_video_to_banners_table',3);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `title` varchar(50) NOT NULL,
  `content` varchar(100) NOT NULL,
  `notify_type` int NOT NULL COMMENT '1=enquiry,2=seller_expiry',
  `notify_date` date NOT NULL,
  `notify_time` varchar(10) NOT NULL,
  `product_id` int DEFAULT NULL,
  `notification_is_read` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,1,'New Enquiry from Gowtham','You have an enquiry for this product Used Heidelberg Sork on  04 July 2024',0,'2024-07-04','11:31',NULL,0,'2024-07-04 11:31:29','2024-07-04 06:01:29'),(2,120,'New Enquiry from new user','You have received an enquiry for \"new xerox machine\".',1,'2026-06-27','09:36',81,1,'2026-06-27 09:36:28','2026-06-27 09:37:48'),(3,131,'New Enquiry from ','You have received an enquiry for \"Electric Motor\".',1,'2026-07-01','07:20',83,0,'2026-07-01 07:20:35','2026-07-01 07:20:35');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_enquiry`
--

DROP TABLE IF EXISTS `product_enquiry`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_enquiry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `vendor_id` int DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL,
  `status` enum('ENQUIRED','PROCESSING','CLOSED') NOT NULL DEFAULT 'ENQUIRED',
  `re_enquired_date` date DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=93 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_enquiry`
--

LOCK TABLES `product_enquiry` WRITE;
/*!40000 ALTER TABLE `product_enquiry` DISABLE KEYS */;
INSERT INTO `product_enquiry` VALUES (87,157,94,1,'new','PROCESSING',NULL,'2026-07-21 11:33:37','2026-07-29 11:03:28'),(88,155,94,NULL,'i want this','ENQUIRED',NULL,'2026-07-21 11:37:24','2026-07-21 11:37:24'),(89,159,94,NULL,'I need more details.','ENQUIRED',NULL,'2026-07-21 11:58:31','2026-07-21 11:58:31'),(90,159,96,61,'I need date of manufacturing.','ENQUIRED',NULL,'2026-07-22 05:50:40','2026-07-29 05:52:07'),(91,146,3,1,'new','ENQUIRED',NULL,'2026-07-29 11:24:40','2026-07-29 11:24:40'),(92,165,7,2,'1111111','ENQUIRED',NULL,'2026-07-30 04:03:12','2026-07-30 04:03:12');
/*!40000 ALTER TABLE `product_enquiry` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_images`
--

DROP TABLE IF EXISTS `product_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_images` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `product_images` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=194 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_images`
--

LOCK TABLES `product_images` WRITE;
/*!40000 ALTER TABLE `product_images` DISABLE KEYS */;
INSERT INTO `product_images` VALUES (1,1,'12166502041715168061.png','2024-05-08 17:04:21','2024-05-08 11:34:21'),(2,1,'3704487501715168061.png','2024-05-08 17:04:21','2024-05-08 11:34:21'),(3,2,'19578404031715329018.png','2024-05-10 13:46:58','2024-05-10 08:16:58'),(4,2,'11711644771715329018.png','2024-05-10 13:46:58','2024-05-10 08:16:58'),(5,3,'7029756331715329302.png','2024-05-10 13:51:42','2024-05-10 08:21:42'),(6,3,'13139418801715329302.png','2024-05-10 13:51:42','2024-05-10 08:21:42'),(7,4,'1302609871715409698.jpg','2024-05-11 12:11:38','2024-05-11 06:41:38'),(8,5,'11769798071715411847.jpg','2024-05-11 12:47:27','2024-05-11 07:17:27'),(9,6,'15888245121715412078.jpg','2024-05-11 12:51:18','2024-05-11 07:21:18'),(10,7,'14497227231715424002.jpg','2024-05-11 16:10:02','2024-05-11 10:40:02'),(11,7,'14021564461715424002.jpg','2024-05-11 16:10:02','2024-05-11 10:40:02'),(12,7,'12589624441715424002.jpg','2024-05-11 16:10:02','2024-05-11 10:40:02'),(13,8,'16142267621715424136.jpg','2024-05-11 16:12:16','2024-05-11 10:42:16'),(14,8,'4751983931715424136.jpg','2024-05-11 16:12:16','2024-05-11 10:42:16'),(15,8,'15119941331715424136.jpg','2024-05-11 16:12:16','2024-05-11 10:42:16'),(33,13,'13086796581715583025.jpg','2024-05-13 12:20:25','2024-05-13 06:50:25'),(34,14,'11361936171715583274.jpg','2024-05-13 12:24:34','2024-05-13 06:54:34'),(37,9,'2111220681715593841.jpg','2024-05-13 15:20:41','2024-05-13 09:50:41'),(38,15,'19727844291715596081.jpg','2024-05-13 15:58:01','2024-05-13 10:28:01'),(39,15,'15208965731715596081.jpg','2024-05-13 15:58:01','2024-05-13 10:28:01'),(40,16,'9551669351715597419.jpg','2024-05-13 16:20:19','2024-05-13 10:50:19'),(41,17,'15951065881715598625.jpg','2024-05-13 16:40:25','2024-05-13 11:10:25'),(45,19,'16584371521715600397.jpg','2024-05-13 17:09:57','2024-05-13 11:39:57'),(48,20,'9206052581715602806.jpg','2024-05-13 17:50:06','2024-05-13 12:20:06'),(49,20,'5920684981715602806.jpg','2024-05-13 17:50:06','2024-05-13 12:20:06'),(53,22,'1141667761715666872.jpg','2024-05-14 11:37:52','2024-05-14 06:07:52'),(54,22,'10872962151715666872.jpg','2024-05-14 11:37:52','2024-05-14 06:07:52'),(55,11,'5152050631715667183.jpg','2024-05-14 11:43:03','2024-05-14 06:13:03'),(61,26,'6298375291715671377.jpg','2024-05-14 12:52:57','2024-05-14 07:22:57'),(63,27,'3376737011715671406.jpg','2024-05-14 12:53:26','2024-05-14 07:23:26'),(64,27,'2692957481715671406.jpg','2024-05-14 12:53:26','2024-05-14 07:23:26'),(65,28,'4989427811715671428.jpg','2024-05-14 12:53:48','2024-05-14 07:23:48'),(66,28,'6922189961715671428.jpg','2024-05-14 12:53:48','2024-05-14 07:23:48'),(67,29,'6981227341715671460.jpg','2024-05-14 12:54:20','2024-05-14 07:24:20'),(68,29,'18046627491715671460.jpg','2024-05-14 12:54:20','2024-05-14 07:24:20'),(69,30,'4330509911715671487.jpg','2024-05-14 12:54:47','2024-05-14 07:24:47'),(70,31,'5906926851715672520.jpg','2024-05-14 13:12:00','2024-05-14 07:42:00'),(71,32,'1664270971715674296.jpg','2024-05-14 13:41:36','2024-05-14 08:11:36'),(73,33,'11655699451715684169.jpg','2024-05-14 16:26:09','2024-05-14 10:56:09'),(74,34,'9313683361715690931.jpg','2024-05-14 18:18:51','2024-05-14 12:48:51'),(75,34,'1278914301715690931.jpg','2024-05-14 18:18:51','2024-05-14 12:48:51'),(76,34,'17643096561715690931.jpg','2024-05-14 18:18:51','2024-05-14 12:48:51'),(77,26,'15458508301715690967.jpg','2024-05-14 18:19:27','2024-05-14 12:49:27'),(78,35,'13571148521715691372.jpg','2024-05-14 18:26:12','2024-05-14 12:56:12'),(79,33,'18242076271715693316.jpg','2024-05-14 18:58:36','2024-05-14 13:28:36'),(80,36,'21349564841715696206.jpg','2024-05-14 19:46:46','2024-05-14 14:16:46'),(81,37,'13112720641715696745.jpg','2024-05-14 19:55:45','2024-05-14 14:25:45'),(82,37,'20504091161715696745.jpg','2024-05-14 19:55:45','2024-05-14 14:25:45'),(83,37,'8527097631715696745.jpg','2024-05-14 19:55:45','2024-05-14 14:25:45'),(84,38,'3468686991715696746.jpg','2024-05-14 19:55:46','2024-05-14 14:25:46'),(85,38,'10159063441715696746.jpg','2024-05-14 19:55:46','2024-05-14 14:25:46'),(86,38,'6282364771715696746.jpg','2024-05-14 19:55:46','2024-05-14 14:25:46'),(88,40,'12259234031715697139.jpg','2024-05-14 20:02:19','2024-05-14 14:32:19'),(89,41,'2295922661715698292.jpg','2024-05-14 20:21:32','2024-05-14 14:51:32'),(90,42,'1148621921715698535.jpg','2024-05-14 20:25:35','2024-05-14 14:55:35'),(91,43,'19937594071715769520.jpg','2024-05-15 16:08:40','2024-05-15 10:38:40'),(92,43,'1254005341715769520.jpg','2024-05-15 16:08:40','2024-05-15 10:38:40'),(93,44,'3707005951715773305.jpg','2024-05-15 17:11:45','2024-05-15 11:41:45'),(94,45,'5397743661715773754.jpg','2024-05-15 17:19:14','2024-05-15 11:49:14'),(95,46,'21003229701715774623.jpg','2024-05-15 17:33:43','2024-05-15 12:03:43'),(96,46,'14597999541715774623.jpg','2024-05-15 17:33:43','2024-05-15 12:03:43'),(97,47,'17392465131715777451.jpg','2024-05-15 18:20:51','2024-05-15 12:50:51'),(98,47,'11878656581715777451.jpg','2024-05-15 18:20:51','2024-05-15 12:50:51'),(99,47,'18890285401715777451.jpg','2024-05-15 18:20:51','2024-05-15 12:50:51'),(100,48,'16866777661715777452.jpg','2024-05-15 18:20:52','2024-05-15 12:50:52'),(101,48,'9314750011715777452.jpg','2024-05-15 18:20:52','2024-05-15 12:50:52'),(102,48,'21382256901715777452.jpg','2024-05-15 18:20:52','2024-05-15 12:50:52'),(103,49,'17315476781715777452.jpg','2024-05-15 18:20:52','2024-05-15 12:50:52'),(104,49,'11984791411715777452.jpg','2024-05-15 18:20:52','2024-05-15 12:50:52'),(105,49,'17229338961715777452.jpg','2024-05-15 18:20:52','2024-05-15 12:50:52'),(106,50,'19891139871715777452.jpg','2024-05-15 18:20:52','2024-05-15 12:50:52'),(107,50,'3836477041715777452.jpg','2024-05-15 18:20:52','2024-05-15 12:50:52'),(108,50,'12732990141715777452.jpg','2024-05-15 18:20:52','2024-05-15 12:50:52'),(109,51,'18151395791715780358.jpg','2024-05-15 19:09:18','2024-05-15 13:39:18'),(110,52,'15662273931715780560.jpg','2024-05-15 19:12:40','2024-05-15 13:42:40'),(111,53,'13822642401715781463.jpg','2024-05-15 19:27:43','2024-05-15 13:57:43'),(112,54,'957762801715837714.jpg','2024-05-16 11:05:14','2024-05-16 05:35:14'),(113,54,'11133025011715837714.jpg','2024-05-16 11:05:14','2024-05-16 05:35:14'),(114,54,'5954059711715837714.jpg','2024-05-16 11:05:14','2024-05-16 05:35:14'),(115,55,'12249848771715838030.jpg','2024-05-16 11:10:30','2024-05-16 05:40:30'),(116,56,'14658480821715854789.jpg','2024-05-16 15:49:49','2024-05-16 10:19:49'),(117,57,'3200654751715859578.jpg','2024-05-16 17:09:38','2024-05-16 11:39:38'),(118,57,'16944375681715859578.jpg','2024-05-16 17:09:38','2024-05-16 11:39:38'),(119,57,'4580970121715859578.jpg','2024-05-16 17:09:38','2024-05-16 11:39:38'),(120,58,'5642698071715861735.jpg','2024-05-16 17:45:35','2024-05-16 12:15:35'),(121,58,'8001397791715861735.jpg','2024-05-16 17:45:35','2024-05-16 12:15:35'),(122,59,'13589100431715934164.jpg','2024-05-17 13:52:44','2024-05-17 08:22:44'),(123,59,'7588269791715934164.jpg','2024-05-17 13:52:44','2024-05-17 08:22:44'),(124,60,'10079430341716182519.jpg','2024-05-20 10:51:59','2024-05-20 05:21:59'),(125,60,'12018471461716182556.jpg','2024-05-20 10:52:36','2024-05-20 05:22:36'),(126,61,'18131382241716543183.jpg','2024-05-24 15:03:03','2024-05-24 09:33:03'),(128,63,'20932301551723274310.png','2024-08-10 07:18:30','2024-08-10 07:18:30'),(129,64,'8841291941723274493.png','2024-08-10 07:21:33','2024-08-10 07:21:33'),(130,65,'13097582431723621266.jpg','2024-08-14 07:41:06','2024-08-14 07:41:06'),(131,66,'6027295801723621632.jpg','2024-08-14 07:47:12','2024-08-14 07:47:12'),(132,6,'14038703711723628348.png','2024-08-14 09:39:08','2024-08-14 09:39:08'),(133,67,'13927864981726575743.jpg','2024-09-17 12:22:23','2024-09-17 12:22:23'),(134,67,'12208316591726575743.jpg','2024-09-17 12:22:23','2024-09-17 12:22:23'),(135,67,'20413806301726575743.jpg','2024-09-17 12:22:23','2024-09-17 12:22:23'),(136,68,'3278755001726575744.jpg','2024-09-17 12:22:24','2024-09-17 12:22:24'),(137,68,'10349694471726575744.jpg','2024-09-17 12:22:24','2024-09-17 12:22:24'),(138,68,'16131721611726575744.jpg','2024-09-17 12:22:24','2024-09-17 12:22:24'),(139,69,'11107668361727244462.jpg','2024-09-25 06:07:42','2024-09-25 06:07:42'),(140,69,'15840563741727244462.jpg','2024-09-25 06:07:42','2024-09-25 06:07:42'),(141,69,'5068222961727244462.jpg','2024-09-25 06:07:42','2024-09-25 06:07:42'),(142,70,'11947687271727244842.jpg','2024-09-25 06:14:02','2024-09-25 06:14:02'),(143,71,'2379363221728025481.jpg','2024-10-04 07:04:41','2024-10-04 07:04:41'),(144,71,'13878136521728025481.jpg','2024-10-04 07:04:41','2024-10-04 07:04:41'),(145,71,'8693214381728025481.jpg','2024-10-04 07:04:41','2024-10-04 07:04:41'),(146,72,'12291304081730900170.jpg','2024-11-06 13:36:10','2024-11-06 13:36:10'),(147,72,'9578863131730900170.jpg','2024-11-06 13:36:10','2024-11-06 13:36:10'),(148,72,'20301581831730900170.jpg','2024-11-06 13:36:10','2024-11-06 13:36:10'),(149,73,'12194554541731068293.jpg','2024-11-08 12:18:13','2024-11-08 12:18:13'),(150,73,'5541486901731068293.jpg','2024-11-08 12:18:13','2024-11-08 12:18:13'),(151,73,'4204507811731068293.jpg','2024-11-08 12:18:13','2024-11-08 12:18:13'),(152,74,'15090232481731131050.jpg','2024-11-09 05:44:10','2024-11-09 05:44:10'),(153,74,'16964629041731131050.jpg','2024-11-09 05:44:10','2024-11-09 05:44:10'),(154,75,'10333503431731505026.jpg','2024-11-13 13:37:06','2024-11-13 13:37:06'),(155,76,'9536969961731505773.jpg','2024-11-13 13:49:33','2024-11-13 13:49:33'),(156,76,'19607755501731505773.jpg','2024-11-13 13:49:33','2024-11-13 13:49:33'),(157,77,'3171499341778573422.jpg','2026-05-12 08:10:22','2026-05-12 08:10:22'),(159,77,'990345481778573422.jpg','2026-05-12 08:10:22','2026-05-12 08:10:22'),(162,78,'5843764981778580652.jpg','2026-05-12 10:10:52','2026-05-12 10:10:52'),(163,79,'17824601154340.png','2026-06-26 07:48:35','2026-06-26 07:48:35'),(164,79,'17824601155724.png','2026-06-26 07:48:35','2026-06-26 07:48:35'),(165,80,'9692307761782538140.jpg','2026-06-27 05:29:00','2026-06-27 05:29:00'),(166,81,'17825467873864.jpg','2026-06-27 07:53:07','2026-06-27 07:53:07'),(167,82,'17828012935716.png','2026-06-30 06:34:53','2026-06-30 06:34:53'),(168,83,'17828901363387.jpg','2026-07-01 07:15:36','2026-07-01 07:15:36'),(169,83,'17828901361496.jpg','2026-07-01 07:15:36','2026-07-01 07:15:36'),(170,83,'17828901369247.jpg','2026-07-01 07:15:36','2026-07-01 07:15:36'),(171,83,'17828901366382.jpg','2026-07-01 07:15:36','2026-07-01 07:15:36'),(172,83,'17828901362575.jpg','2026-07-01 07:15:36','2026-07-01 07:15:36'),(173,84,'17829858146687.png','2026-07-02 09:50:14','2026-07-02 09:50:14'),(174,84,'17829858147661.png','2026-07-02 09:50:14','2026-07-02 09:50:14'),(175,84,'17829858145677.png','2026-07-02 09:50:14','2026-07-02 09:50:14'),(176,85,'17830569363340.png','2026-07-03 05:35:36','2026-07-03 05:35:36'),(177,85,'17830569366972.png','2026-07-03 05:35:36','2026-07-03 05:35:36'),(178,86,'17830571549846.png','2026-07-03 05:39:14','2026-07-03 05:39:14'),(179,86,'17830571543917.png','2026-07-03 05:39:14','2026-07-03 05:39:14'),(180,86,'17830571543865.png','2026-07-03 05:39:14','2026-07-03 05:39:14'),(181,87,'17830590603434.png','2026-07-03 06:11:00','2026-07-03 06:11:00'),(182,87,'17830590601039.jpg','2026-07-03 06:11:00','2026-07-03 06:11:00'),(183,88,'17839201042264.png','2026-07-13 05:21:44','2026-07-13 05:21:44'),(184,88,'17839201043175.png','2026-07-13 05:21:44','2026-07-13 05:21:44'),(185,90,'uploads/products/IlMfyuWEYbXoELIcxRwjWv72NlkpJPAFPCaOc01K.webp','2026-07-20 08:09:27','2026-07-20 02:39:27'),(186,91,'uploads/products/cNthEuIYJDox46eai8t6WVMeFw8Nk4oBCsP7FOvP.webp','2026-07-20 08:24:24','2026-07-20 02:54:24'),(187,92,'uploads/products/shJvwHcIzosEsQHW0O8T2YPjdoCKE9sbud7mqNtO.webp','2026-07-20 08:25:49','2026-07-20 02:55:49'),(188,93,'uploads/products/HconFkW9xf84wc5kliZF7LqeQPJEa9lR6ChECISZ.png','2026-07-21 11:22:19','2026-07-21 05:52:19'),(189,94,'uploads/products/ukYrCvnTIIWVd0BVFELymKDvOldifXnodfRdSrzN.png','2026-07-21 11:36:09','2026-07-21 06:06:09'),(190,95,'uploads/products/gxK7xzmqxPjfW9n2ElnfcFSfLOfUeQY595Ln8nGj.png','2026-07-22 05:34:00','2026-07-22 00:04:00'),(191,96,'uploads/products/JDkjtb5I4EyLrvoEwwghokGn3t7TzTVmWvW6RDOy.png','2026-07-22 05:49:08','2026-07-22 00:19:08'),(192,100,'img/uploads/product_lists/1785239314_sam.jpeg','2026-07-28 11:48:34','2026-07-28 06:18:34'),(193,101,'img/uploads/product_lists/1785239898_sam.jpeg','2026-07-28 11:58:18','2026-07-28 06:28:18');
/*!40000 ALTER TABLE `product_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_likes`
--

DROP TABLE IF EXISTS `product_likes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_likes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `product_likes` tinyint NOT NULL DEFAULT '1' COMMENT '0-unlike,1-like',
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_likes`
--

LOCK TABLES `product_likes` WRITE;
/*!40000 ALTER TABLE `product_likes` DISABLE KEYS */;
INSERT INTO `product_likes` VALUES (1,39,3,1,'2024-08-22 17:16:57','2024-11-13 11:28:42'),(2,40,4,1,'2024-08-28 07:28:47','2024-08-28 07:28:47'),(10,101,1,1,'2024-09-25 05:36:08','2024-09-25 05:36:08'),(11,103,3,1,'2024-09-26 12:42:55','2024-09-26 12:42:55'),(25,101,14,1,'2024-11-09 05:20:16','2024-11-09 05:20:16'),(26,101,71,1,'2024-11-09 05:20:58','2024-11-09 05:20:58'),(27,101,13,1,'2024-11-09 05:21:31','2024-11-09 05:21:31'),(29,107,71,1,'2024-11-09 05:22:17','2024-11-09 05:22:17'),(30,107,14,1,'2024-11-09 05:22:21','2024-11-09 05:22:21'),(31,109,73,1,'2024-11-09 05:40:56','2024-11-09 05:40:56'),(32,109,71,1,'2024-11-09 05:41:33','2024-11-09 05:42:30'),(33,109,2,1,'2024-11-09 05:45:23','2024-11-13 13:00:56'),(35,110,71,1,'2024-11-09 06:50:16','2024-11-09 06:50:23'),(36,111,74,1,'2024-11-09 07:16:59','2024-11-09 07:16:59'),(37,111,72,1,'2024-11-09 07:17:24','2024-11-09 07:17:24'),(54,113,3,1,'2024-11-13 11:38:42','2024-11-13 12:44:22'),(56,111,2,1,'2024-11-13 12:57:44','2024-11-13 12:57:44'),(60,111,3,1,'2024-11-13 13:15:34','2024-11-13 13:15:34'),(63,114,76,1,'2024-11-13 14:11:14','2024-11-13 14:11:14'),(69,113,73,1,'2024-11-13 14:47:40','2024-11-13 14:47:40'),(70,113,71,1,'2024-11-13 15:51:53','2024-11-13 15:51:53'),(72,116,14,1,'2026-05-12 08:12:23','2026-05-12 08:12:23'),(76,117,77,1,'2026-06-11 14:15:09','2026-06-11 14:15:09');
/*!40000 ALTER TABLE `product_likes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_lists`
--

DROP TABLE IF EXISTS `product_lists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_lists` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `vendor_id` int DEFAULT NULL,
  `category_id` int NOT NULL,
  `is_product_verified` tinyint(1) NOT NULL DEFAULT '0',
  `product_name` varchar(100) DEFAULT NULL,
  `product_type` tinyint NOT NULL DEFAULT '1' COMMENT '1-new,2-used',
  `price` int DEFAULT NULL,
  `make` varchar(100) DEFAULT NULL,
  `model` varchar(100) DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `location` varchar(50) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `posted_date` date DEFAULT NULL,
  `post_expired_at` date DEFAULT NULL,
  `is_display` enum('YES','NO') NOT NULL DEFAULT 'YES',
  `delete_flag` tinyint NOT NULL DEFAULT '1' COMMENT '0=deleted,1=not deleted',
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_lists`
--

LOCK TABLES `product_lists` WRITE;
/*!40000 ALTER TABLE `product_lists` DISABLE KEYS */;
INSERT INTO `product_lists` VALUES (1,39,1,1,0,'CNC Machine',1,11,'fdf','fdf','dfsdf','Chennai','ra new description','2024-05-08','2024-10-16','YES',1,'2024-05-08 17:04:21','2024-08-28 07:41:10'),(2,39,1,1,0,'Printing Machine',1,11,'fdf','fdf','dfsdf','Chennai','ra new description','2024-05-10','2024-10-16','YES',1,'2024-05-10 13:46:58','2024-08-28 07:41:24'),(3,39,1,1,0,'Used Heidelberg Sork',1,11,'fdf','fdf','dfsdf','Chennai','ra new description','2024-05-10','2024-10-16','YES',1,'2024-05-10 13:51:42','2024-08-28 07:41:32'),(4,40,2,4,0,'motor machine',1,12000,'h','B','C','Chennai','Worth product','2024-05-11','2024-10-17','YES',1,'2024-05-11 12:11:38','2024-08-28 07:44:59'),(5,40,2,3,0,'vending machines',1,23567,'g','g','ch','hi','Ch','2024-05-11','2024-09-11','YES',1,'2024-05-11 12:47:27','2024-08-28 07:45:03'),(6,45,2,2,0,'CNC Machine',1,100,'assaf','asfasf','asffsa','Chennai','check edit edit','2024-05-11','2024-06-10','YES',0,'2024-05-11 12:51:18','2024-08-14 09:39:08'),(7,45,2,2,0,'Chugh',1,13468,'g','hi','chi','ggg','Chi','2024-05-11','2024-06-10','YES',0,'2024-05-11 16:10:02','2024-05-11 16:10:10'),(8,45,2,2,0,'Ffftvv',1,0,'fyi','chi h','Tg','veg','Chhibber','2024-05-11','2024-06-10','YES',0,'2024-05-11 16:12:16','2024-05-11 16:12:23'),(9,45,2,4,0,'the',1,1457,'fh','','fh','thi','Fh','2024-05-11','2024-06-10','YES',0,'2024-05-11 16:15:12','2024-05-13 16:19:41'),(10,47,3,4,0,'guy',1,1354,'g','g','f','g','Chhetri','2024-05-11','2024-06-10','YES',0,'2024-05-11 18:06:58','2024-05-13 12:34:57'),(11,47,3,2,0,'Ghai',1,13468,'chi','guitar','guys','thud','Cuuvkvfrdh','2024-05-13','2024-06-12','YES',1,'2024-05-13 10:25:39','2024-05-13 10:25:39'),(12,47,3,3,0,'g log',1,246621,'gnus','hjkov','cloud','Guinevere','Floors hjko','2024-05-13','2024-06-12','YES',1,'2024-05-13 10:43:11','2024-05-13 10:43:11'),(13,47,3,4,0,'giggle',1,135678,'fhitt ur','fhknde','fh ji','jjjj','Dbjjttgerhk','2024-05-13','2024-06-12','YES',1,'2024-05-13 11:04:29','2024-05-13 11:04:29'),(14,47,3,6,0,'thi',1,13578,'chi','chi','chi','fh','Chamomile','2024-05-13','2024-06-12','YES',1,'2024-05-13 12:24:34','2024-05-14 12:14:05'),(15,49,5,2,0,'thunder',1,1235,'dghhh','chkog','dghhh','cbhj','Conking','2024-05-13','2024-06-12','YES',1,'2024-05-13 15:58:01','2024-05-13 15:58:01'),(16,45,2,6,0,'fghhh',1,1345,'fg hi','the','chi','the','Fbhjk','2024-05-13','2024-06-12','YES',0,'2024-05-13 16:20:19','2024-05-13 16:20:52'),(17,45,2,4,0,'fhhh',1,2345,'dghhh','dghhh','dgh','dghh','Dghhh','2024-05-13','2024-05-06','YES',0,'2024-05-13 16:40:25','2024-05-13 16:44:08'),(18,45,2,5,0,'dghhh',1,1356,'fg','Dhull','dghhh','fhjjk','Shannon','2024-05-13','2024-06-12','YES',0,'2024-05-13 16:45:35','2024-05-15 18:28:22'),(19,51,6,4,0,'dghhh',1,3456,'fgj','fhh','fgh','fgj','Dghhh','2024-05-13','2024-06-12','YES',1,'2024-05-13 17:09:57','2024-05-13 17:09:57'),(20,52,7,4,0,'laptop',1,12000,'pig','1.2','1','Chennai','Description','2024-05-13','2024-06-12','YES',0,'2024-05-13 17:44:58','2024-05-13 17:53:16'),(21,47,3,4,0,'fvhj',1,23567,'chi','fh ji','cha','gjk','Ghkjgdds','2024-05-14','2024-06-13','YES',0,'2024-05-14 11:28:06','2024-05-14 11:43:14'),(22,39,1,2,0,'TShaped',1,1200,'German','2019','V2.O','Chennai','Testing','2024-05-14','2024-06-13','YES',0,'2024-05-14 11:37:52','2024-05-14 16:27:39'),(23,45,2,3,0,'rung',1,24567789,'chicvd','gbkjg','chi','thi','Chuck','2024-05-14','2024-06-13','YES',1,'2024-05-14 12:50:26','2024-05-14 12:50:26'),(24,45,2,5,0,'dickcissel',1,1357,'can','fh','can','chi','Chni','2024-05-14','2024-06-13','YES',1,'2024-05-14 12:51:00','2024-05-14 12:51:00'),(25,45,2,3,0,'eyysdy',1,246,'chi','chi','Tughlaq','chill','Xcjkcck','2024-05-14','2024-06-13','YES',1,'2024-05-14 12:51:33','2024-05-14 12:51:33'),(26,45,2,2,0,'uciciv',1,246,'chi','chi','chi','thi','Cvjk','2024-05-14','2024-06-13','YES',1,'2024-05-14 12:52:57','2024-05-14 12:52:57'),(27,45,2,2,0,'hi fauvism',1,23678,'civic','click','cuccjvk','ificvi','Yxcuvk','2024-05-14','2024-06-13','YES',1,'2024-05-14 12:53:26','2024-05-14 12:53:26'),(28,45,2,2,0,'difficult',1,1357,'chic','chic','ucivvi','icvivi','Ucciivkv','2024-05-14','2024-06-13','YES',1,'2024-05-14 12:53:48','2024-05-14 12:53:48'),(29,45,2,2,0,'cI ixydycu',1,24562,'hiccup','if cub','ucicvkcviivccy','ffuccyfudy','Cuffing','2024-05-14','2024-06-13','YES',1,'2024-05-14 12:54:20','2024-05-14 12:54:20'),(30,45,2,2,0,'ysxucuvj',1,4632,'check','chi','chit','fjord','Xchvjugtd','2024-05-14','2024-06-13','YES',1,'2024-05-14 12:54:47','2024-05-14 12:54:47'),(31,45,2,2,0,'egghead',1,24532,'Gunn','choke','cubic','uvula','Fh. Hi L','2024-05-14','2024-06-13','YES',1,'2024-05-14 13:12:00','2024-05-14 13:12:00'),(32,45,2,2,0,'fh',1,2345,'can','can','u j','the','H. Hi','2024-05-14','2024-06-13','YES',1,'2024-05-14 13:41:36','2024-05-14 13:41:36'),(33,39,1,4,0,'Reas',1,12000,'artb','20123','Test',NULL,'Testing','2024-05-14','2024-06-13','YES',0,'2024-05-14 16:26:09','2024-05-14 20:21:41'),(35,53,8,13,0,'Testingprint machine',1,1000,'2 years','a123','machine','Chennai','Good product for test','2024-05-14','2024-06-13','YES',1,'2024-05-14 18:26:12','2024-05-14 18:26:12'),(36,53,8,13,0,'bznzjn',1,123456789,'','','','Chennai','sentences or a single sentence that forms a unit”. Length and appearance do not determine whether a ','2024-05-14','2024-06-13','YES',1,'2024-05-14 19:46:46','2024-05-14 19:46:46'),(37,53,8,13,0,'android',1,1346,'','','','Perumbakkam','gjgwjdgjwggjgj','2024-05-14','2024-06-13','YES',1,'2024-05-14 19:55:45','2024-05-14 19:55:45'),(38,53,8,13,0,'android',1,1346,'','','','Perumbakkam','gjgwjdgjwggjgj','2024-05-14','2024-06-13','YES',1,'2024-05-14 19:55:46','2024-05-14 19:55:46'),(39,39,1,5,0,'Thermo',1,2000,'CV4','2014','Mnc','Chennai','thi','2024-05-14','2024-06-13','YES',0,'2024-05-14 20:02:17','2024-05-15 19:01:15'),(40,39,1,5,0,'Thermo',1,2000,'CV4','2014','Mnc','Chennai','thi','2024-05-14','2024-06-13','YES',0,'2024-05-14 20:02:19','2024-05-14 20:21:49'),(41,39,1,5,0,'Thermometer',1,2000,'RTw','2019','Gb','Chennai','Testing','2024-05-14','2024-06-13','YES',0,'2024-05-14 20:21:32','2024-05-17 12:25:02'),(42,61,11,2,0,'smog xerox machine',1,12800,'centric','z','com','Chennai','Xerox machinery','2024-05-14','2024-06-13','YES',1,'2024-05-14 20:25:35','2024-05-14 20:26:15'),(43,61,11,2,0,'chuck lbs lbs red uvknoncyRw hi ononvuwCyuvibibobobz',1,1356,'hcjckv','udid','ucciiv','chichi','Yxcukvkvzta','2024-05-15','2024-06-14','YES',1,'2024-05-15 16:08:40','2024-05-15 16:08:40'),(45,45,2,9,0,'dhdyxy',1,2000,'Tata','Isuzus','Yahya','ysususu','Usgsgisbksbisbksnskbks','2024-05-15','2024-06-14','YES',1,'2024-05-15 17:19:14','2024-05-15 17:19:14'),(47,64,13,3,0,'test',1,300000,'','','','chennai','gshshshsgood product','2024-05-15','2024-06-14','YES',1,'2024-05-15 18:20:51','2024-05-15 18:20:51'),(48,64,13,3,0,'test',1,300000,'','','','chennai','gshshshsgood product','2024-05-15','2024-06-14','YES',1,'2024-05-15 18:20:52','2024-05-15 18:20:52'),(49,64,13,3,0,'test',1,300000,'','','','chennai','gshshshsgood product','2024-05-15','2024-06-14','YES',0,'2024-05-15 18:20:52','2024-05-16 12:18:31'),(50,64,13,3,0,'test',1,300000,'','','','chennai','gshshshsgood product','2024-05-15','2024-06-14','YES',1,'2024-05-15 18:20:52','2024-05-15 18:20:52'),(51,45,2,4,0,'fhjj',1,1346,'chi','fh h','chi','thi','If vivid','2024-05-15','2024-06-14','YES',1,'2024-05-15 19:09:18','2024-05-15 19:09:18'),(52,45,2,6,0,'product',1,123456,'milk','gok','ch','volute','Fh Kurd','2024-05-15','2024-06-14','YES',1,'2024-05-15 19:12:40','2024-05-15 19:12:40'),(53,69,14,4,0,'X-ray machine',1,30000,'2000','abc','a1','Chennai','Good product','2024-05-15','2024-06-14','YES',0,'2024-05-15 19:27:43','2024-05-16 17:21:02'),(54,72,15,4,0,'abc',1,300,'hJajajaajkakaaa','hahahaha','bajajshaua','vabanabab','Banan','2024-05-16','2024-06-15','YES',1,'2024-05-16 11:05:14','2024-05-16 11:05:14'),(56,45,2,3,0,'fgj',1,2345,'','','','dghh','Fgj jig','2024-05-16','2024-06-15','YES',1,'2024-05-16 15:49:49','2024-05-16 15:49:49'),(57,69,14,4,0,'abcpro',1,10000000,'','','','Chennai','Good product ghchnvvbcbchchxvcbcbcbcb bcbcbcbcbcbcbcb bcbcbcbcbcbcbcbcbchsrukppoutr was dhlmbdzvntes','2024-05-16','2024-06-15','YES',1,'2024-05-16 17:09:38','2024-05-16 17:09:38'),(58,77,16,10,0,'vending machine for product',1,50000,'2000','a1','abc123','Chennai','Good product','2024-05-16','2024-06-15','YES',1,'2024-05-16 17:45:35','2024-05-16 17:45:35'),(59,75,19,6,0,'testarch',1,1234,'','','','delhi','goof product vjgucufjcjufuffjcsyag','2024-05-17','2024-06-16','YES',1,'2024-05-17 13:52:44','2024-05-17 13:52:44'),(60,89,21,5,1,'Lenovo',1,140000,'fg','moi','dug','Chennai','Machine','2024-05-20','2024-06-19','NO',0,'2024-05-20 10:51:59','2024-07-14 23:41:16'),(61,54,22,9,1,'xyz',1,5000,'aha','','vszb','chennai','good product','2024-05-24','2024-06-23','NO',0,'2024-05-24 15:03:03','2024-07-14 23:40:49'),(62,95,25,9,0,'rev',1,15000,'vag','gags','','Chennai','Good product','2024-05-25','2024-06-24','YES',0,'2024-05-25 11:43:54','2024-05-28 11:09:24'),(63,39,1,5,0,'motor Machine',1,1000,'aaaa','bbbb','cccccc','Bangalore','ra new description\n','2024-08-10','2024-09-09','YES',1,'2024-08-10 07:18:30','2026-06-26 07:26:48'),(64,39,1,5,0,'motor',2,2000,'eeeee','ffff','gggg','chennai','tttt new description','2024-08-10','2024-09-09','YES',1,'2024-08-10 07:21:33','2024-08-10 07:21:33'),(65,90,26,5,0,'Dench',1,12000,'56','2009','Mcs','Chennai','1','2024-08-14','2024-09-13','YES',0,'2024-08-14 07:41:06','2024-11-05 12:49:54'),(66,90,26,4,0,'Tiles',1,2000,'Zcv','2009','Mnc','Chennai','testing','2024-08-14','2024-09-13','YES',0,'2024-08-14 07:47:12','2024-11-05 12:49:51'),(67,91,28,3,0,'R',1,2,'r','1981','full','Chennai','you r','2024-09-17','2024-10-17','YES',0,'2024-09-17 12:22:23','2024-09-17 14:59:18'),(68,91,28,3,0,'R',1,2,'r','1981','full','Chennai','you r','2024-09-17','2024-10-17','YES',0,'2024-09-17 12:22:24','2024-09-17 14:59:20'),(69,101,29,4,0,'abone new',1,50000,'','','','delhi','good','2024-09-25','2024-12-06','YES',1,'2024-09-25 06:07:42','2024-11-06 13:35:23'),(70,101,29,5,0,'xy used',2,80000,'','','','Bangalore','good','2024-09-25','2024-12-06','YES',1,'2024-09-25 06:14:02','2024-11-06 13:35:03'),(71,90,26,6,0,'Chainsaw',1,5000,'Raw','2019','Metal','Chennai','Testing','2024-10-04','2024-12-05','YES',1,'2024-10-04 07:04:41','2024-11-05 13:24:01'),(72,101,29,8,0,'gsdgy',1,2500,'xc','xg','df','fg','gddg','2024-11-06','2024-12-06','YES',1,'2024-11-06 13:36:10','2024-11-06 13:36:10'),(73,105,31,6,0,'test',2,700,'2','2','22','22','Test','2024-11-08','2024-12-08','YES',1,'2024-11-08 12:18:13','2024-11-08 12:18:13'),(74,109,33,4,0,'lathe machine',2,500,'ab','2001','cd','Mumbai','Good and well polished','2024-11-09','2024-12-09','YES',1,'2024-11-09 05:44:10','2024-11-09 05:44:10'),(75,114,37,4,0,'aa',2,58,'hhh','Uddhav','dud','gsgsgs','Did','2024-11-13','2024-12-13','YES',1,'2024-11-13 13:37:06','2024-11-13 13:37:06'),(76,115,38,7,0,'re',1,25000,'fg','fg','fg','fg','Fg','2024-11-13','2024-12-13','YES',1,'2024-11-13 13:49:33','2024-11-13 13:49:33'),(77,116,39,6,0,'test',0,100,'12','2015','1','Chennai','Eeejijeijeije','2026-05-12','2026-06-11','YES',1,'2026-05-12 08:10:22','2026-05-12 08:10:52'),(78,117,40,4,0,'Lathe',2,10000,'test','2019','1','chennai','Test description','2026-05-12','2026-07-11','YES',1,'2026-05-12 10:10:52','2026-06-11 14:12:43'),(79,120,0,6,0,'new24',1,4500,'45427','model:2454','478','chennai','new24product','2026-06-26','2026-07-26','YES',1,'2026-06-26 07:48:35','2026-06-26 07:48:35'),(80,123,41,2,0,'xerox mechine',2,30000,'2015','2015','b','Chennai','Good condition','2026-06-27','2026-07-27','YES',1,'2026-06-27 05:29:00','2026-06-27 05:29:00'),(83,131,0,15,0,'Electric Motor',1,50000,'2025','Bronze','Electric Motor','Chennai','An electric motor is a machine that converts electrical energy into mechanical energy. Most electric','2026-07-01','2026-07-31','YES',1,'2026-07-01 07:15:36','2026-07-01 07:15:36'),(84,120,0,6,0,'larger plate',1,25000,'chennai','type-552','478','chennai','new','2026-07-02','2026-08-01','YES',1,'2026-07-02 09:50:14','2026-07-02 09:50:14'),(88,139,0,15,0,'new',1,232324,'new','new','nww','chennai','new Product Image *','2026-07-13','2026-08-12','YES',1,'2026-07-13 05:21:44','2026-07-13 06:00:58'),(92,148,NULL,2,0,'Xerox WorkCentre 6515/DNI Laser A4 1200 x 2400 dpi 30 ppm Wi-Fi',1,25000,'Xerox','WorkCentre 6515/DNI','Laser Printer','Chennai','Laser A4 multifunction printer with 1200 x 2400 dpi resolution, print speed up to 30 ppm, and built-in Wi-Fi connectivity.',NULL,NULL,'YES',1,'2026-07-20 08:25:49','2026-07-20 02:55:49'),(93,157,NULL,10,0,'Beverage Vending Machine',1,25000,'Atlantis','Atlantis Classic 4-Lane','Tea & Coffee Vending Machine','Banglore','ATLANTIS CLASSIC 4 Lane Tea & Coffee Vending Machine 3 Ltrs hot Tank',NULL,NULL,'YES',1,'2026-07-21 11:22:17','2026-07-21 05:52:17'),(94,157,NULL,10,0,'new vending machine 23',1,50000,'chennai','v24','4587','chennai','new vending machine 23',NULL,NULL,'YES',1,'2026-07-21 11:36:09','2026-07-22 05:18:55'),(96,157,61,4,0,'Typewriting Machine',1,18990,'Pune','XECH Typewriter Retro Wireless Keyboard','Old Style','Chennai','Bring vintage charm to your modern desk with the XECH Typewriter Retro Wireless Keyboard.',NULL,NULL,'YES',1,'2026-07-22 05:49:08','2026-07-22 05:21:12'),(101,164,1,16,0,'LG 8kg Front Load Washing Machine FHB1208Z4P',1,42000,'Japan','LG 8kg Front Load Washing Machine FHB1208Z4P','Front Load','Chennai','LG 8 kg 5 Star Wi-Fi Inverter Fully Automatic Front Load Washing Machine (FHB1208Z4P, Smart Diagnosis, Platinum Silver)','2026-07-28','2027-01-28','YES',1,'2026-07-28 11:58:18','2026-07-28 06:28:18');
/*!40000 ALTER TABLE `product_lists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `request_reply_images`
--

DROP TABLE IF EXISTS `request_reply_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `request_reply_images` (
  `id` int NOT NULL AUTO_INCREMENT,
  `request_reply_id` int NOT NULL,
  `request_reply_images` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `request_reply_images`
--

LOCK TABLES `request_reply_images` WRITE;
/*!40000 ALTER TABLE `request_reply_images` DISABLE KEYS */;
INSERT INTO `request_reply_images` VALUES (1,1,'5271847901696919711.jpg','2023-10-10 12:05:11','2023-10-10 06:35:11'),(4,3,'8945031161696920247.jpg','2023-10-10 12:14:07','2023-10-10 06:44:07'),(6,5,'380076201696924691.jpg','2023-10-10 13:28:11','2023-10-10 07:58:11'),(7,6,'1504661961696924936.jpg','2023-10-10 13:32:16','2023-10-10 08:02:16'),(8,7,'16201743911696924973.jpg','2023-10-10 13:32:53','2023-10-10 08:02:53'),(9,8,'5736562011696931622.jpg','2023-10-10 15:23:42','2023-10-10 09:53:42'),(10,9,'2235509371705744691.jpg','2024-01-20 15:28:11','2024-01-20 09:58:11'),(11,10,'16079991141705744975.jpg','2024-01-20 15:32:55','2024-01-20 10:02:55'),(12,11,'3203627821709967183.jpg','2024-03-09 12:23:03','2024-03-09 06:53:03'),(13,12,'7555019511709969772.jpg','2024-03-09 13:06:12','2024-03-09 07:36:12'),(14,13,'16611132071710312803.jpg','2024-03-13 12:23:23','2024-03-13 06:53:23'),(15,14,'15592823591710509838.jpg','2024-03-15 19:07:18','2024-03-15 13:37:18'),(16,15,'14437497881710510115.jpg','2024-03-15 19:11:55','2024-03-15 13:41:55'),(17,15,'21322407981710510115.jpg','2024-03-15 19:11:55','2024-03-15 13:41:55'),(18,16,'19178091361710831477.jpg','2024-03-19 12:27:57','2024-03-19 06:57:57'),(19,16,'21064965841710831477.jpg','2024-03-19 12:27:57','2024-03-19 06:57:57'),(20,17,'3031605431710831689.jpg','2024-03-19 12:31:29','2024-03-19 07:01:29'),(21,18,'16595476871710831788.jpg','2024-03-19 12:33:08','2024-03-19 07:03:08');
/*!40000 ALTER TABLE `request_reply_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `request_reply_lists`
--

DROP TABLE IF EXISTS `request_reply_lists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `request_reply_lists` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `request_id` int NOT NULL,
  `available_qty` int NOT NULL DEFAULT '1',
  `reply_desc` varchar(150) DEFAULT NULL,
  `is_display` enum('YES','NO') NOT NULL DEFAULT 'YES',
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `request_reply_lists`
--

LOCK TABLES `request_reply_lists` WRITE;
/*!40000 ALTER TABLE `request_reply_lists` DISABLE KEYS */;
INSERT INTO `request_reply_lists` VALUES (1,10,4,15,'description','YES','2023-10-10 12:05:11','2023-10-10 12:05:11'),(3,10,4,20,'test description','YES','2023-10-10 12:14:07','2023-10-10 12:14:07'),(5,10,9,20,'test description','YES','2023-10-10 13:28:11','2023-10-10 13:28:11'),(6,10,9,25,'test description','YES','2023-10-10 13:32:16','2023-10-10 13:32:16'),(7,10,9,25,'test description','YES','2023-10-10 13:32:53','2023-10-10 13:32:53'),(8,10,10,10,'test description','YES','2023-10-10 15:23:42','2023-10-10 15:23:42'),(9,22,15,10,'we have the same','YES','2024-01-20 15:28:11','2024-01-20 15:28:11'),(10,22,15,33,'It is a very serious  issue and offense\nChildren are playing and people are walking and easily  can end up in fatal accident inside RLM premise itself','YES','2024-01-20 15:32:55','2024-01-20 15:32:55'),(11,34,18,2,'Testing send','YES','2024-03-09 12:23:03','2024-03-09 12:23:03'),(12,34,18,2,'needed','YES','2024-03-09 13:06:12','2024-03-09 13:06:12'),(13,34,18,1,'good','YES','2024-03-13 12:23:23','2024-03-13 12:23:23'),(14,19,18,10,'Test','YES','2024-03-15 19:07:18','2024-03-15 19:07:18'),(15,19,21,5,'Test','YES','2024-03-15 19:11:55','2024-03-15 19:11:55'),(16,38,16,5,'Good products','YES','2024-03-19 12:27:57','2024-03-19 12:27:57'),(17,34,25,3,'Archios','YES','2024-03-19 12:31:29','2024-03-19 12:31:29'),(18,34,25,2,'2nd reply','YES','2024-03-19 12:33:08','2024-03-19 12:33:08');
/*!40000 ALTER TABLE `request_reply_lists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seller_ratings`
--

DROP TABLE IF EXISTS `seller_ratings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seller_ratings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `vendor_id` int NOT NULL,
  `rating` float(10,1) NOT NULL DEFAULT '0.0',
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seller_ratings`
--

LOCK TABLES `seller_ratings` WRITE;
/*!40000 ALTER TABLE `seller_ratings` DISABLE KEYS */;
INSERT INTO `seller_ratings` VALUES (1,39,1,4.0,'hhy','2024-05-11 11:17:25','2024-05-16 15:19:11'),(2,39,2,4.5,'test','2024-05-11 11:19:04','2024-05-11 05:49:19'),(3,45,3,3.7,'  Describe your Experience...','2024-05-15 17:36:14','2024-05-17 15:26:09'),(4,39,45,5.0,'fgu','2024-05-15 18:27:29','2024-05-15 18:50:03'),(5,67,3,4.0,'Check','2024-05-15 18:51:51','2024-05-15 18:51:51'),(6,67,2,5.0,'  Describe your Experience...','2024-05-15 18:53:12','2024-05-15 18:53:12'),(7,71,55,5.0,'  Describe your Experience...','2024-05-16 11:24:57','2024-05-16 11:26:39'),(8,71,53,3.0,'  Describe your Experience...','2024-05-16 11:27:28','2024-05-16 11:30:24'),(9,45,34,1.0,'  Describe your Experience...','2024-05-16 15:10:48','2024-05-17 13:38:22'),(10,45,35,5.0,'  Describe your Experience...','2024-05-16 15:40:54','2024-05-16 15:40:54'),(11,45,8,1.0,'  Describe your Experience...','2024-05-16 15:45:46','2024-05-17 13:51:47'),(12,45,2,1.0,'  Describe your Experience...','2024-05-16 15:51:57','2024-05-16 15:52:06'),(13,69,2,5.0,'  Describe your Experience...','2024-05-16 17:10:22','2024-05-16 17:10:22'),(14,69,15,5.0,'  Describe your Experience...','2024-05-16 17:11:40','2024-05-16 17:11:40'),(15,69,3,5.0,'  Describe your Experience...','2024-05-16 17:12:07','2024-05-16 17:12:07'),(16,69,1,5.0,'Good ','2024-05-16 17:14:45','2024-05-16 17:14:45'),(17,69,14,5.0,'  Describe your Experience...','2024-05-16 17:18:09','2024-05-16 17:18:15'),(18,76,15,5.0,'  Describe your Experience...','2024-05-16 17:24:18','2024-05-16 18:19:19'),(19,70,15,5.0,'  Describe your Experience...','2024-05-16 17:31:13','2024-05-16 17:31:13'),(20,77,16,4.0,'  Describe your Experience...','2024-05-16 17:46:41','2024-05-16 17:46:41'),(21,79,46,4.0,'','2024-05-16 19:00:44','2024-05-16 19:00:44'),(22,76,46,5.0,'','2024-05-16 19:30:33','2024-05-16 19:30:33'),(23,76,35,5.0,'','2024-05-16 19:33:07','2024-05-16 19:33:07'),(24,76,36,5.0,'','2024-05-16 19:36:58','2024-05-16 19:36:58'),(25,76,50,5.0,'','2024-05-16 19:55:15','2024-05-16 19:55:15'),(26,39,46,4.0,'ggy','2024-05-17 11:00:16','2024-05-17 11:00:16'),(27,39,13,4.0,'ghh','2024-05-17 11:03:41','2024-05-17 11:03:41'),(28,81,13,3.0,'dydy','2024-05-17 11:42:36','2024-05-17 11:42:52'),(29,39,8,4.0,'hhg','2024-05-17 12:28:37','2024-05-17 12:28:37'),(30,39,6,5.0,'ghh','2024-05-17 12:29:56','2024-05-17 12:29:56'),(31,45,15,3.0,'  Describe your Experience...','2024-05-17 13:34:24','2024-05-17 13:34:24'),(32,75,1,2.0,'','2024-05-17 13:46:30','2024-05-17 13:46:36'),(33,45,1,5.0,'  Describe your Experience...','2024-05-17 13:51:32','2024-05-17 13:51:59'),(34,75,19,3.0,'','2024-05-17 13:54:10','2024-05-17 13:54:15'),(35,45,13,1.0,'  Describe your Experience...','2024-05-17 13:55:10','2024-05-17 13:55:10'),(36,75,16,3.0,'','2024-05-17 14:00:12','2024-05-17 14:00:12'),(37,75,8,5.0,'','2024-05-17 14:01:38','2024-05-17 14:01:38'),(38,82,19,5.0,'','2024-05-17 15:09:12','2024-05-17 15:09:12'),(39,82,8,5.0,'','2024-05-17 15:37:02','2024-05-17 15:37:02'),(40,76,19,1.0,'  Describe your Experience...','2024-05-20 10:24:16','2024-05-20 10:24:21'),(41,89,19,5.0,'Good','2024-05-20 10:56:43','2024-05-20 10:56:43'),(42,89,21,1.0,'  Describe your Experience...','2024-05-20 11:23:33','2024-05-20 11:23:33');
/*!40000 ALTER TABLE `seller_ratings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `signupotp`
--

DROP TABLE IF EXISTS `signupotp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `signupotp` (
  `id` int NOT NULL AUTO_INCREMENT,
  `mobile` varchar(12) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `otp` varchar(6) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=146 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `signupotp`
--

LOCK TABLES `signupotp` WRITE;
/*!40000 ALTER TABLE `signupotp` DISABLE KEYS */;
INSERT INTO `signupotp` VALUES (2,'7200130110',NULL,'1234','2024-05-07 17:03:06','2024-05-07 11:33:06'),(3,'9623669656',NULL,'1234','2024-05-09 20:14:17','2024-05-09 14:44:17'),(6,'9955555555',NULL,'1234','2024-05-09 20:32:13','2024-05-09 15:02:13'),(12,'9635866545',NULL,'1234','2024-05-11 17:25:04','2024-05-11 11:55:04'),(24,'9808252525',NULL,'1234','2024-05-14 19:09:35','2024-05-14 13:39:35'),(27,'2824532466',NULL,'1234','2024-05-14 19:12:54','2024-05-14 13:42:54'),(28,'6699658666',NULL,'1234','2024-05-14 19:13:08','2024-05-14 13:43:08'),(56,'2522222222',NULL,'1234','2024-05-16 16:46:56','2024-05-16 11:16:56'),(60,'9639639637',NULL,'1234','2024-05-16 18:45:55','2024-05-16 13:15:55'),(73,'9443345811',NULL,'1234','2024-05-17 19:59:39','2024-05-17 14:29:39'),(78,'','shankar345@gmail.com','1234','2024-08-29 12:51:50','2024-08-29 12:51:50'),(79,'','shankar1234@gmail.com','1234','2024-08-29 12:53:56','2024-08-29 12:53:56'),(82,'','expeditaz@icloud.com','1234','2024-09-25 23:14:18','2024-09-25 23:14:18'),(83,'','reidadrienne@ymail.com','7842','2024-10-09 22:08:34','2024-10-09 22:08:34'),(86,'','smarthersm85@gmail.com','0352','2024-11-05 12:28:03','2024-11-05 12:28:03'),(88,'','smarthersm80@gnail.com','3511','2024-11-09 05:07:10','2024-11-09 05:07:10'),(94,'','smarthersm46@gmail.com','5908','2024-11-13 09:42:39','2024-11-13 09:42:39'),(96,'','archanacse27@gmail.com','5139','2024-11-13 12:58:34','2024-11-13 12:58:34'),(98,'','aadhianu2907@gmail.com','0739','2024-11-13 13:46:30','2024-11-13 13:46:30'),(100,'','smarther45@gmail.com','2920','2024-11-14 14:29:15','2024-11-14 14:29:15'),(108,'','test@example.com','4382','2026-05-21 10:36:08','2026-05-21 10:36:08'),(109,'','newuser@example.com','9253','2026-05-21 10:37:55','2026-05-21 10:37:55'),(110,'','explore@example.com','8154','2026-05-21 10:39:00','2026-05-21 10:39:00'),(112,'','larjun2406@gmail.com','5978','2026-05-22 13:06:41','2026-05-22 13:06:41'),(116,'','ragupathisubburam17@gmail.com','3471','2026-06-11 06:37:19','2026-06-11 06:37:19'),(118,'0','karguvelsakthiguru@gmail.com','1234','2026-06-25 07:48:00','2026-06-25 07:48:00'),(125,'','smartherpm2@gmail.com','6537','2026-06-26 14:30:04','2026-06-26 14:30:04'),(139,'0','karuvelsakthiguru@gmail.com','1234','2026-07-02 05:51:25','2026-07-02 05:51:25');
/*!40000 ALTER TABLE `signupotp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sort_lists`
--

DROP TABLE IF EXISTS `sort_lists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sort_lists` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `is_display` enum('YES','NO') NOT NULL DEFAULT 'YES',
  `position` tinyint NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sort_lists`
--

LOCK TABLES `sort_lists` WRITE;
/*!40000 ALTER TABLE `sort_lists` DISABLE KEYS */;
INSERT INTO `sort_lists` VALUES (1,'Newest','YES',1,'2023-09-26 00:00:00','2023-09-26 13:02:37'),(2,'Oldest','YES',2,'2023-09-26 00:00:00','2023-09-26 13:02:40');
/*!40000 ALTER TABLE `sort_lists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sub_categories`
--

DROP TABLE IF EXISTS `sub_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sub_categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` tinyint NOT NULL,
  `sub_category_name` varchar(40) NOT NULL,
  `is_display` enum('YES','NO') NOT NULL DEFAULT 'YES',
  `sub_category_position` tinyint NOT NULL,
  `sub_delete_flag` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sub_categories`
--

LOCK TABLES `sub_categories` WRITE;
/*!40000 ALTER TABLE `sub_categories` DISABLE KEYS */;
INSERT INTO `sub_categories` VALUES (1,1,'Notebooks','YES',1,0,'2023-09-19 00:00:00','2023-09-19 12:57:23'),(2,1,'Pens','YES',2,0,'2023-09-19 00:00:00','2023-09-19 12:57:27'),(3,1,'Diary','YES',3,0,'2023-09-19 00:00:00','2023-09-19 12:57:30'),(4,2,'Smart Watch','YES',4,1,'2023-09-19 00:00:00','2023-10-11 11:54:52'),(5,2,'Power Banks','YES',5,1,'2023-09-19 00:00:00','2023-10-11 11:54:52'),(6,3,'new','YES',0,1,'2023-09-25 15:45:39','2023-10-11 11:50:32'),(7,3,'sub test','YES',0,1,'2023-09-29 19:42:15','2023-10-11 11:50:32'),(8,3,'sub testt2','YES',0,1,'2023-09-29 19:45:18','2023-10-11 11:50:32');
/*!40000 ALTER TABLE `sub_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subscription_lists`
--

DROP TABLE IF EXISTS `subscription_lists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subscription_lists` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(20) NOT NULL,
  `duration` varchar(40) NOT NULL,
  `description` varchar(100) DEFAULT NULL,
  `amount` int NOT NULL DEFAULT '0',
  `is_display` enum('YES','NO') NOT NULL DEFAULT 'YES',
  `position` int NOT NULL,
  `delete_flag` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subscription_lists`
--

LOCK TABLES `subscription_lists` WRITE;
/*!40000 ALTER TABLE `subscription_lists` DISABLE KEYS */;
INSERT INTO `subscription_lists` VALUES (1,'FREE','3','Get Benefits of Our Trail Pack',0,'YES',1,0,'2023-10-03 00:00:00','2024-07-16 16:22:19'),(2,'3 Months','90','Get Packages of Our Services',999,'YES',7,0,'2023-10-03 00:00:00','2024-05-16 17:23:26'),(3,'6 Months','180','Get Six Months of Full Packages',1599,'YES',3,0,'2023-10-03 00:00:00','2024-05-11 13:05:50'),(4,'12 Months','365','Get One Year of Full Packages',2499,'YES',4,0,'2023-10-12 23:50:06','2024-05-11 13:05:59'),(5,'new off','12','Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Phasellus faci',123,'YES',6,0,'2024-05-10 17:16:02','2024-10-04 06:37:27'),(6,'10 Lorem ipsum dolor','300','Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Phasellus facilisis odio sed mi.\r\nCurabitu',9999,'NO',10,0,'2024-05-10 19:20:54','2026-07-01 07:07:03'),(7,'testp','30','offer',100,'YES',2,0,'2024-05-16 10:58:06','2024-05-17 13:47:48');
/*!40000 ALTER TABLE `subscription_lists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transaction`
--

DROP TABLE IF EXISTS `transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transaction` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `subscription_type` varchar(100) DEFAULT '0',
  `buyer_name` varchar(25) DEFAULT NULL,
  `email` varchar(125) DEFAULT NULL,
  `phone` varchar(13) DEFAULT NULL,
  `payment_id` varchar(100) DEFAULT NULL,
  `amount` float(15,2) NOT NULL DEFAULT '0.00',
  `txndate` date DEFAULT NULL,
  `payment_status` varchar(10) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transaction`
--

LOCK TABLES `transaction` WRITE;
/*!40000 ALTER TABLE `transaction` DISABLE KEYS */;
INSERT INTO `transaction` VALUES (1,90,'New',NULL,NULL,NULL,'pay_OkhSkzZUC2AUIp',100.00,'2024-08-14','PAID','2024-08-14 07:39:50','2024-08-14 07:39:50'),(2,90,'Renewal',NULL,NULL,NULL,'pay_PIiOpAoTAUj9hB',1.00,'2024-11-08','PAID','2024-11-08 06:40:52','2024-11-08 06:40:52'),(3,101,'New',NULL,NULL,NULL,'pay_PJ5jPdNjOC7UOj',100.00,'2024-11-09','PAID','2024-11-09 05:30:26','2024-11-09 05:30:26'),(4,101,'New',NULL,NULL,NULL,'pay_PKnbLgECgxeHg7',100.00,'2024-11-13','PAID','2024-11-13 13:04:12','2024-11-13 13:04:12'),(5,111,'New',NULL,NULL,NULL,'pay_PKoEUPdWVF4DGK',100.00,'2024-11-13','PAID','2024-11-13 13:41:15','2024-11-13 13:41:15');
/*!40000 ALTER TABLE `transaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_address`
--

DROP TABLE IF EXISTS `user_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_address` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `title` varchar(40) NOT NULL,
  `address` varchar(200) NOT NULL,
  `user_latitude` varchar(50) NOT NULL,
  `user_longitude` varchar(50) NOT NULL,
  `is_default` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_address`
--

LOCK TABLES `user_address` WRITE;
/*!40000 ALTER TABLE `user_address` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(40) NOT NULL,
  `mobile` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `otp` varchar(6) DEFAULT NULL,
  `user_type` enum('VENDOR','USER','GUESTUSER','ADMIN','SUB_ADMIN') CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `city` varchar(40) DEFAULT NULL,
  `latitude` varchar(255) DEFAULT NULL,
  `longitude` varchar(255) DEFAULT NULL,
  `fcm_id` varchar(255) DEFAULT NULL,
  `password` varchar(150) DEFAULT NULL,
  `user_profile_image` varchar(100) DEFAULT NULL,
  `api_token` varchar(100) DEFAULT NULL,
  `token_expired_at` datetime DEFAULT NULL,
  `user_last_login_at` datetime NOT NULL,
  `is_otp_verified` tinyint NOT NULL DEFAULT '0',
  `is_profile_updated` tinyint NOT NULL DEFAULT '0',
  `device_type` varchar(20) NOT NULL,
  `device_id` varchar(255) DEFAULT NULL,
  `user_status` enum('ACTIVE','INACTIVE') NOT NULL,
  `status_remarks` varchar(255) DEFAULT NULL,
  `is_vendor` tinyint NOT NULL DEFAULT '0',
  `referral_id` int DEFAULT '0',
  `user_delete_flag` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `status` varchar(255) NOT NULL DEFAULT 'Active',
  `role` varchar(255) NOT NULL DEFAULT 'Viewer',
  `team` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=168 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'ADMIN','9884004044','superadmin@gmail.com',NULL,'1234','ADMIN','xyz',NULL,NULL,NULL,'$2y$10$.zWnjPhcCrmr6AHyi/pAIu.yEm2KshE4huhxzlf3XBrQCbJh7h10a',NULL,NULL,NULL,'2023-09-25 00:00:00',1,1,'WEBSITE','dfdd','ACTIVE',NULL,0,NULL,0,'2023-09-25 00:00:00','2026-07-29 04:46:14','Active','Viewer',NULL,NULL,NULL),(2,'GUEST USER','9999977777','guestlogin@gmail.com',NULL,NULL,'GUESTUSER',NULL,NULL,NULL,NULL,'$2y$10$wcv6rqE6aA5wkFFwUtMdh.CTVjTlK5.5X5lWvfEq0A3hd2Z6c4CxK',NULL,'123456','2030-10-06 00:00:00','2023-10-06 00:00:00',1,1,'IOS','dfdf','ACTIVE',NULL,0,NULL,0,'2023-10-06 00:00:00','2024-05-07 08:14:44','Active','Viewer',NULL,NULL,NULL),(39,'Gowtham','9976610035','rgowtham37@gmail.com','100664894745005616880','9123','USER','Chennai',NULL,NULL,'ff',NULL,'18945605761715923553.jpg','c434f56200995972bccf60bf272f2ad1','2024-12-24 00:00:00','2024-10-25 05:08:45',1,1,'ANDROID','027ce8bc8a5cbf30','ACTIVE',NULL,1,0,0,'2024-05-17 10:56:32','2026-05-12 05:36:44','Active','Viewer',NULL,NULL,NULL),(40,'sasasa','9965555555','sas@gmil.com',NULL,NULL,'USER','2345678',NULL,NULL,'',NULL,NULL,'320f7e0c5510d7f1a293aebe93a52d53','2024-11-22 00:00:00','2024-05-09 20:17:08',1,0,'iOS','3F196BD8-B40A-4A2F-B4AB-1D94CC1F186A','ACTIVE',NULL,0,0,0,'2024-05-09 20:17:08','2024-11-13 10:56:48','Active','Viewer',NULL,NULL,NULL),(41,'Anagha','9955555555','a1@g.com',NULL,'1234','USER','hahaha',NULL,NULL,'',NULL,NULL,'569a44ef5678c69a6560f8a910a36b7a','2024-06-13 00:00:00','2024-05-14 18:09:46',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,0,0,0,'2024-05-09 20:30:27','2024-05-14 18:13:26','Active','Viewer',NULL,NULL,NULL),(42,'','9898989889',NULL,NULL,NULL,'USER',NULL,NULL,NULL,'',NULL,NULL,'38cbd6133d58ff87f3a6b5e68b66b4b7','2024-06-09 00:00:00','2024-05-10 10:17:08',1,0,'iOS','3F196BD8-B40A-4A2F-B4AB-1D94CC1F186A','ACTIVE',NULL,0,0,0,'2024-05-10 10:17:08','2024-05-10 10:17:08','Active','Viewer',NULL,NULL,NULL),(43,'testing','9956666656','superadminsas@gmail.com',NULL,NULL,'USER','chennai',NULL,NULL,'',NULL,NULL,'db58624db42f792005873656983bb2d1','2024-06-09 00:00:00','2024-05-10 10:28:45',1,0,'iOS','3F196BD8-B40A-4A2F-B4AB-1D94CC1F186A','ACTIVE',NULL,0,0,0,'2024-05-10 10:28:45','2024-05-10 17:14:48','Active','Viewer',NULL,NULL,NULL),(44,'priya','9665555555','priya@gmail.com',NULL,'1234','USER','Chennai',NULL,NULL,'ff',NULL,NULL,'582a41da6972903b77d377b0c0351ed3','2024-06-23 00:00:00','2024-05-24 15:00:49',1,1,'ANDROID','bd0293fe5171faab','ACTIVE',NULL,0,0,0,'2024-05-10 11:57:01','2024-05-24 15:01:42','Active','Viewer',NULL,NULL,NULL),(45,'Latha','9666666666','latha@gmail.com',NULL,'1234','USER',NULL,NULL,NULL,NULL,NULL,'6526391741715934924.jpg','acbc4ca89c8ea7454465fa6c125213d1','2024-06-23 00:00:00','2024-05-24 17:03:17',1,1,'iOS','A8D015F5-BFCD-4E8A-BFB1-BE08FAC961C3','ACTIVE',NULL,1,0,0,'2024-05-15 19:25:31','2024-05-24 17:12:57','Active','Viewer',NULL,NULL,NULL),(46,'fun','9636555536','thi@gmail.com',NULL,NULL,'USER','fh',NULL,NULL,'',NULL,NULL,'10985ef4f5c82417997d4e154d265ce0','2024-06-10 00:00:00','2024-05-11 17:25:22',1,1,'iOS','C7472079-A78F-47B2-B726-EEFC8E7306EC','ACTIVE',NULL,0,0,0,'2024-05-11 17:34:34','2024-05-11 17:43:02','Active','Viewer',NULL,NULL,NULL),(47,'Bhagavathy ','9658096522','bhag@gmail.com',NULL,NULL,'USER','Chennai',NULL,NULL,'',NULL,NULL,'134b0b7c495026f1da1529d7baab4ba8','2024-06-10 00:00:00','2024-05-11 17:46:55',1,1,'iOS','C7472079-A78F-47B2-B726-EEFC8E7306EC','ACTIVE',NULL,1,0,0,'2024-05-11 17:46:55','2024-05-14 12:19:18','Active','Viewer',NULL,NULL,NULL),(48,'mani','9668888888','mani@gmail.com',NULL,NULL,'USER','Chennai',NULL,NULL,'',NULL,'6160879901715594421.jpg','662ebf8273635ee4d6fcf41a2ddcb804','2024-06-12 00:00:00','2024-05-13 15:29:31',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,1,0,0,'2024-05-13 15:30:23','2024-05-13 15:49:25','Active','Viewer',NULL,NULL,NULL),(49,'fbm','2563322148','the@gmail.com',NULL,NULL,'USER','the',NULL,NULL,'',NULL,NULL,'66de11dca59dff070c35e4f5babfb5af','2024-06-12 00:00:00','2024-05-13 15:49:36',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,1,0,0,'2024-05-13 15:49:36','2024-05-13 15:58:08','Active','Viewer',NULL,NULL,NULL),(50,'testing2','5454976464','gv@gmail.com',NULL,NULL,'USER','Chennai',NULL,NULL,'',NULL,NULL,'451ef6c71406ef07d3aff705e2379ee9','2024-06-12 00:00:00','2024-05-13 17:00:29',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,0,0,0,'2024-05-13 17:00:29','2024-05-13 17:19:39','Active','Viewer',NULL,NULL,NULL),(51,'hhh','5669635515','Ruhi@gmail.com',NULL,NULL,'USER','thuja',NULL,NULL,'',NULL,NULL,'622c8cf67eae632a8fc782cdb84588ea','2024-06-12 00:00:00','2024-05-13 17:04:48',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,1,0,0,'2024-05-13 17:04:48','2024-05-13 17:17:06','Active','Viewer',NULL,NULL,NULL),(52,'gowthem','9808588080','ghj@gmail.com',NULL,NULL,'USER','Medavakkam',NULL,NULL,'',NULL,'5420952991715602317.jpg','fc0217d9c55dfd56efbd0ff5ea6e9e67','2024-06-12 00:00:00','2024-05-13 17:33:40',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,1,0,0,'2024-05-13 17:42:03','2024-05-14 16:24:12','Active','Viewer',NULL,NULL,NULL),(53,'S.archskjdhsjdassjhssjshjksdjhssdjsdsdas','1234567890','a1@gmail.om',NULL,'1234','USER',NULL,NULL,NULL,'',NULL,'16469523371715697081.jpg','5481b6b270caed11580efddfd0624ad3','2024-06-14 00:00:00','2024-05-15 19:50:35',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,1,0,0,'2024-05-14 16:38:07','2024-05-15 19:50:46','Active','Viewer',NULL,NULL,NULL),(54,'arch','1234555555','a1@gmail.com',NULL,'1234','USER','Chennai',NULL,NULL,'ff',NULL,'9375085101715696407.jpg','3560366c06768dc7df01eba1d8458a49','2024-06-24 00:00:00','2024-05-25 11:26:06',1,1,'ANDROID','bd0293fe5171faab','ACTIVE',NULL,1,0,0,'2024-05-14 19:49:37','2024-05-28 15:48:05','Active','Viewer',NULL,NULL,NULL),(55,'','9336558558',NULL,NULL,NULL,'USER',NULL,NULL,NULL,'ff',NULL,NULL,'3df058ebc5a70e7c6353455a58e573d2','2024-06-13 00:00:00','2024-05-14 19:10:24',1,0,'ANDROID','53c31ac06c771deb','ACTIVE',NULL,0,0,0,'2024-05-14 19:10:24','2024-05-14 19:10:24','Active','Viewer',NULL,NULL,NULL),(56,'Rajan','9558486325','raj@gmail.com',NULL,NULL,'USER','Chennai',NULL,NULL,'ff',NULL,NULL,'e800765a19882d6cd424d8364130e58f','2024-06-13 00:00:00','2024-05-14 19:14:19',1,1,'ANDROID','53c31ac06c771deb','ACTIVE',NULL,1,0,0,'2024-05-14 19:14:19','2024-05-14 19:24:39','Active','Viewer',NULL,NULL,NULL),(57,'','9095705858',NULL,NULL,'1234','USER',NULL,NULL,NULL,'ff',NULL,NULL,'8ef371750731e2bebfa0c513cabc3afa','2024-06-23 00:00:00','2024-05-24 15:00:29',1,0,'ANDROID','bd0293fe5171faab','ACTIVE',NULL,0,0,0,'2024-05-14 19:16:26','2024-05-24 15:00:29','Active','Viewer',NULL,NULL,NULL),(58,'Kalai S','6666666669','kalai@gmail.com',NULL,'2299','USER','Chennai',NULL,NULL,'',NULL,NULL,'c71c9cba9303e8ae3377a87cab4f4460','2024-06-13 00:00:00','2024-05-14 19:27:30',1,1,'iOS','C7472079-A78F-47B2-B726-EEFC8E7306EC','ACTIVE',NULL,0,0,0,'2024-05-14 19:27:30','2024-11-06 13:01:48','Active','Viewer',NULL,NULL,NULL),(59,'shiva','9888888888','shiva@gmail.com',NULL,NULL,'USER','Chennai',NULL,NULL,'FCMToken',NULL,'9278126511715697491.jpg','7d9604bd4b30ad578435c6262c71a37f','2024-06-13 00:00:00','2024-05-14 19:38:34',1,1,'iOS','C7472079-A78F-47B2-B726-EEFC8E7306EC','ACTIVE',NULL,0,0,0,'2024-05-14 20:05:24','2024-05-14 20:08:11','Active','Viewer',NULL,NULL,NULL),(60,'Smarther ','9080919235','smarther@gmail.com',NULL,NULL,'USER','Chennai',NULL,NULL,'',NULL,NULL,'afda1376522891fa86bb5413a8a676a4','2024-06-13 00:00:00','2024-05-14 20:18:17',1,1,'iOS','C7472079-A78F-47B2-B726-EEFC8E7306EC','ACTIVE',NULL,1,0,0,'2024-05-14 20:18:17','2024-05-14 20:22:51','Active','Viewer',NULL,NULL,NULL),(61,'Kavitha','9685968596','kavitha@gmail.com',NULL,NULL,'USER','Chennai',NULL,NULL,'',NULL,'12615055001715769146.jpg','23e8249b69ca45339fc99adc3eae31dc','2024-06-13 00:00:00','2024-05-14 20:23:14',1,1,'iOS','C7472079-A78F-47B2-B726-EEFC8E7306EC','ACTIVE',NULL,1,0,0,'2024-05-15 15:57:41','2024-05-15 16:44:30','Active','Viewer',NULL,NULL,NULL),(62,'Gucci','9090000020','tc@gmail.com',NULL,'1234','USER','ufcuxtesvi',NULL,NULL,'',NULL,NULL,'fe4613297c264297d8ddc39a5f861133','2024-06-15 00:00:00','2024-05-16 11:38:42',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,0,0,0,'2024-05-15 16:37:04','2024-11-09 05:35:51','Active','Viewer',NULL,NULL,NULL),(63,'chishfkshlskhskdhscmnbxncbxnbxbxncbxxncb','8386098625','fgg@gmail.com',NULL,NULL,'USER','heheh',NULL,NULL,'',NULL,NULL,'009e8f047438ad5d93cc178425faaaf9','2024-06-14 00:00:00','2024-05-15 16:44:38',1,1,'iOS','C7472079-A78F-47B2-B726-EEFC8E7306EC','ACTIVE',NULL,1,0,0,'2024-05-15 16:44:38','2024-05-15 17:13:29','Active','Viewer',NULL,NULL,NULL),(64,'chdhf.cc','1111111111','bccbcgx@m.c',NULL,'1234','USER','chennai',NULL,NULL,'ff',NULL,NULL,'e7a2c297bf47c23cb13753b52840abc9','2024-06-14 00:00:00','2024-05-15 17:29:44',1,1,'ANDROID','bd0293fe5171faab','ACTIVE',NULL,1,0,0,'2024-05-15 18:19:24','2024-05-15 18:19:24','Active','Viewer',NULL,NULL,NULL),(65,'iaiaj.s..','2222222222','7@gmail.com',NULL,'1234','USER','chennai',NULL,NULL,'',NULL,NULL,'75074f9498687b39091742166be83b82','2024-06-15 00:00:00','2024-05-16 16:47:37',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,0,0,0,'2024-05-15 17:26:30','2024-05-16 16:48:13','Active','Viewer',NULL,NULL,NULL),(66,'Siva','1231231231','siva@gmail.com',NULL,'1234','USER','Chennai',NULL,NULL,'',NULL,NULL,'bf5160867f1494e5d411d6dd2e410ccf','2024-06-15 00:00:00','2024-05-16 11:36:10',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,0,0,0,'2024-05-15 18:29:17','2024-05-16 11:36:53','Active','Viewer',NULL,NULL,NULL),(67,'hxhccj','9658096580','hchccj@gmail.com',NULL,NULL,'USER','Chennai ',NULL,NULL,'',NULL,NULL,'7f5de3da857859478d4d380b1078fd01','2024-06-14 00:00:00','2024-05-15 18:44:50',1,1,'iOS','C7472079-A78F-47B2-B726-EEFC8E7306EC','ACTIVE',NULL,0,0,0,'2024-05-15 18:44:50','2024-05-15 19:02:31','Active','Viewer',NULL,NULL,NULL),(68,'at.as','1011111111','at@g.com',NULL,'1234','USER','chen127',NULL,NULL,'',NULL,'18719805861715779868.jpg','01c89af1b1d612a98eacaf0f70211df7','2024-06-15 00:00:00','2024-05-16 11:37:04',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,0,0,0,'2024-05-15 19:01:20','2024-05-16 11:37:36','Active','Viewer',NULL,NULL,NULL),(69,'Archana','9095705050','arch2@gmail.com',NULL,'1234','USER','Chennai',NULL,NULL,'',NULL,'4893621381715781492.jpg','3674940bdeaae89b6dc93a3bfdc4c549','2024-06-15 00:00:00','2024-05-16 17:05:48',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,1,0,0,'2024-05-15 19:28:13','2024-05-16 17:22:55','Active','Viewer',NULL,NULL,NULL),(70,'hchchc','9095707171','acvc@g.com',NULL,'1234','USER','Bach',NULL,NULL,NULL,NULL,NULL,'fc9d72af5289ad1e5a203a8fe2873440','2024-06-15 00:00:00','2024-05-16 17:28:58',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,0,0,0,'2024-05-15 19:36:35','2024-05-16 17:28:58','Active','Viewer',NULL,NULL,NULL),(71,'dghhh','9786541230','vxxgx@g.com',NULL,'1234','USER','hffhch',NULL,NULL,'',NULL,NULL,'2a6e92ebdc0850adea4c9002ca6102d3','2024-06-15 00:00:00','2024-05-16 11:18:45',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,0,0,0,'2024-05-15 19:50:58','2024-05-16 11:31:53','Active','Viewer',NULL,NULL,NULL),(72,'arch','5555555555','bsnsn@g.com',NULL,NULL,'USER','Chennai',NULL,NULL,'',NULL,'13916295721715836751.jpg','2191c4bd937edabaf39f2711ce4cee39','2024-06-14 00:00:00','2024-05-15 19:55:10',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,1,0,0,'2024-05-16 10:49:39','2024-05-16 11:15:46','Active','Viewer',NULL,NULL,NULL),(73,'choohxxgkkgd','9655486668','iyddyo@gmail.com',NULL,NULL,'USER','dittos',NULL,NULL,'',NULL,NULL,'59a8f29a2d9332bdec1e9275f2ac9ea6','2024-06-15 00:00:00','2024-05-16 15:58:06',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,0,0,0,'2024-05-16 15:58:06','2024-05-16 16:22:28','Active','Viewer',NULL,NULL,NULL),(74,'xhochkhd','8568368357','itddyi@gmail.com',NULL,NULL,'USER','igxhidkdg',NULL,NULL,'',NULL,NULL,'4d3adc0a3022789fbb41541b46ca66c9','2024-06-15 00:00:00','2024-05-16 16:22:36',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,0,0,0,'2024-05-16 16:22:36','2024-05-16 16:26:26','Active','Viewer',NULL,NULL,NULL),(75,'Arch','3333344444','ar@g.com',NULL,'1234','USER','chennai ',NULL,NULL,'ff',NULL,'140351941715938529.jpg','8bbb6b44415771faa0f89ec50c27655c','2024-06-16 00:00:00','2024-05-17 19:19:20',1,1,'ANDROID','bd0293fe5171faab','ACTIVE',NULL,1,0,0,'2024-05-16 16:48:25','2024-05-17 19:19:20','Active','Viewer',NULL,NULL,NULL),(76,'at.ccc','9639639639','a@g.com',NULL,'1234','USER','Chennai ',NULL,NULL,NULL,NULL,'15173403601715867240.jpg','c0feefdf8726c0556ff3ca6e25be1107','2024-07-07 00:00:00','2024-06-07 14:58:11',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,1,0,0,'2024-05-16 16:48:45','2024-06-07 14:58:11','Active','Viewer',NULL,NULL,NULL),(77,'Kevin','9879879879','ke1@gmail.com',NULL,NULL,'USER','Chennai',NULL,NULL,'',NULL,'13069084971715861772.jpg','55f16dd84260047ed450e5d4fa420a4d','2024-06-15 00:00:00','2024-05-16 17:42:47',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,1,0,0,'2024-05-16 17:46:14','2024-05-16 17:46:57','Active','Viewer',NULL,NULL,NULL),(78,'','1234569639',NULL,NULL,NULL,'USER',NULL,NULL,NULL,'ff',NULL,NULL,'a10960b2e29bfe94d64f6e9c03417d71','2024-06-15 00:00:00','2024-05-16 18:46:28',1,0,'ANDROID','bd0293fe5171faab','ACTIVE',NULL,0,0,0,'2024-05-16 18:46:28','2024-05-16 18:46:28','Active','Viewer',NULL,NULL,NULL),(79,'kavi','1234567899','k@g.com',NULL,'1234','USER','chennai',NULL,NULL,'ff',NULL,'18461597961716542337.jpg','60e7763eea898edf8e58ef409541eb8c','2024-06-23 00:00:00','2024-05-24 14:47:23',1,1,'ANDROID','bd0293fe5171faab','ACTIVE',NULL,0,0,0,'2024-05-16 18:47:33','2024-05-24 14:50:11','Active','Viewer',NULL,NULL,NULL),(80,'','3333355555',NULL,NULL,'1234','USER',NULL,NULL,NULL,'ff',NULL,NULL,'310de75dc5698c0f02ed4f8c67a2d5ea','2024-06-16 00:00:00','2024-05-17 13:39:37',1,0,'ANDROID','bd0293fe5171faab','ACTIVE',NULL,0,0,0,'2024-05-16 19:04:55','2024-05-17 13:39:37','Active','Viewer',NULL,NULL,NULL),(81,'Rangan','3362582858','ran@gmail.com',NULL,NULL,'USER','Chennai',NULL,NULL,'ff',NULL,NULL,'1b1edc2e94508216284f3f9b61e2afee','2024-06-16 00:00:00','2024-05-17 11:10:11',1,1,'ANDROID','53c31ac06c771deb','ACTIVE',NULL,1,0,0,'2024-05-17 11:10:11','2024-05-17 11:49:20','Active','Viewer',NULL,NULL,NULL),(82,'afsf','3333333366','gdgsg@chc.com',NULL,NULL,'USER','chdhchch',NULL,NULL,'ff',NULL,'15425768131715939038.png','9d8b571f249bb785d382e11193d70f97','2024-06-16 00:00:00','2024-05-17 15:06:21',1,1,'ANDROID','bd0293fe5171faab','ACTIVE',NULL,1,0,0,'2024-05-17 15:06:21','2024-05-17 15:13:58','Active','Viewer',NULL,NULL,NULL),(83,'kl','9924245545','kl@gmail.com',NULL,NULL,'USER','hshsh',NULL,NULL,'ff',NULL,NULL,'8e19afc112ce519e58adf1fb4da84ab2','2024-06-16 00:00:00','2024-05-17 16:54:56',1,1,'ANDROID','ef7ffa86c033e209','ACTIVE',NULL,0,0,0,'2024-05-17 16:54:56','2024-05-17 16:55:13','Active','Viewer',NULL,NULL,NULL),(84,'jsjsh','6764242424','hsh@gmail.com',NULL,NULL,'USER','hahah',NULL,NULL,'ff',NULL,NULL,'a08177e6fbce1b790a8f6f8a58222d5a','2024-06-16 00:00:00','2024-05-17 16:55:43',1,1,'ANDROID','ef7ffa86c033e209','ACTIVE',NULL,0,0,0,'2024-05-17 16:55:43','2024-05-17 16:56:18','Active','Viewer',NULL,NULL,NULL),(85,'fufy','9957657657','ghtb@gmail.com',NULL,NULL,'USER','ytty',NULL,NULL,'ff',NULL,NULL,'e1aff87bd3f9f037ffdd7b989f54112e','2024-06-16 00:00:00','2024-05-17 17:05:14',1,1,'ANDROID','53c31ac06c771deb','ACTIVE',NULL,0,0,0,'2024-05-17 17:05:14','2024-05-17 17:05:30','Active','Viewer',NULL,NULL,NULL),(86,'Ganapathy ','9940344422','smarthersm28@gmail.com','114182600820587684181',NULL,'USER','chennai',NULL,NULL,'',NULL,NULL,'56191abd370701cd6674b6f24e3efa54','2024-08-24 00:00:00','2024-07-25 07:34:47',1,1,'iOS','C7472079-A78F-47B2-B726-EEFC8E7306EC','ACTIVE',NULL,0,0,0,'2024-05-17 17:05:21','2024-07-25 07:34:47','Active','Viewer',NULL,NULL,NULL),(87,'','9639639630',NULL,NULL,NULL,'USER',NULL,NULL,NULL,'ff',NULL,NULL,'23fcd742b5dbff2d546351256b4619d5','2024-06-16 00:00:00','2024-05-17 19:18:54',1,0,'ANDROID','bd0293fe5171faab','ACTIVE',NULL,0,0,0,'2024-05-17 19:18:54','2024-05-17 19:18:54','Active','Viewer',NULL,NULL,NULL),(88,'shanmugapriya','9666666852','shanmugapriya@gmail.com',NULL,NULL,'USER','Chennai',NULL,NULL,'',NULL,NULL,'6620888989137b4d56c374988aa79d7f','2024-06-19 00:00:00','2024-05-20 10:27:36',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,0,0,0,'2024-05-20 10:31:22','2024-05-20 10:45:23','Active','Viewer',NULL,NULL,NULL),(89,'Smarther','9080919286','smartger@gmail.com',NULL,NULL,'USER',NULL,NULL,NULL,'',NULL,NULL,'ae6531047e8c4eb748ba18531f2413ea','2024-06-19 00:00:00','2024-05-20 10:49:04',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,1,0,0,'2024-05-20 10:49:04','2024-05-24 17:11:54','Active','Viewer',NULL,NULL,NULL),(90,'Bhagavathy','9445792380','smarthersm54@gmail.com','105708201664379512054','1234','USER','Chennai',NULL,NULL,'dwLjYUbdRhO3kXzZTh49iN:APA91bFc6-eRdvaYK5Hb_o-gUpcw7Eh2Zbl5ktRowfeAh_jDEMoH2d9zfJTSkyoo3EVCli9gvh4fb9defzlklr4cLPvrNCuf-Di6TFE36tXRR2jm5YEQg0U',NULL,NULL,'697666b39bab2a8ad0965150e4febcc0','2024-12-08 00:00:00','2024-11-08 06:43:42',1,1,'ANDROID','de7da336d6443ace','ACTIVE','test',1,0,0,'2024-05-20 11:03:53','2024-11-08 06:43:42','Active','Viewer',NULL,NULL,NULL),(91,'raja','9443345811','mrrajamani@gmail.com','105964695285133388662','1234','USER','Chennai',NULL,NULL,'cQnfFV5kSiySOLs75PHTAk:APA91bFcPdQD_qbzmBP1f2D9e6w8cCuXS0-PcCjNxB9U-N_PwkBhDvZXlxe3h1lu7s1OKeHM-nXXa-h4_WHTFJqKrUZMOsM_BEXShZyfSVOp3oTyhVBcw1Q',NULL,NULL,'a3c4882003251344a98a2851c8f6e371','2026-07-09 00:00:00','2026-06-09 05:32:58',1,1,'ANDROID','e3e6bb97581ebe9f','ACTIVE','test',1,0,0,'2024-09-17 12:18:39','2026-06-09 05:32:58','Active','Viewer',NULL,NULL,NULL),(92,'','1234567888',NULL,NULL,NULL,'USER',NULL,NULL,NULL,'ff',NULL,NULL,'2626232edafe4958753914533f8bee8b','2024-06-23 00:00:00','2024-05-24 15:01:53',1,0,'ANDROID','bd0293fe5171faab','ACTIVE',NULL,0,0,0,'2024-05-24 15:01:53','2024-05-24 15:01:53','Active','Viewer',NULL,NULL,NULL),(93,'ios','8888888888','ios@gmail.com',NULL,'1234','USER','Chennai',NULL,NULL,NULL,NULL,NULL,'5c3c15556380eccb3dfeafa07f200eb4','2024-06-23 00:00:00','2024-05-24 17:33:42',1,1,'iOS','C7472079-A78F-47B2-B726-EEFC8E7306EC','ACTIVE',NULL,1,0,0,'2024-05-24 15:47:34','2024-05-24 17:35:14','Active','Viewer',NULL,NULL,NULL),(94,'itv','8787576276','fhv@gmail.com',NULL,NULL,'USER','Chennai ',NULL,NULL,'',NULL,NULL,'5ac9022f56097eece4bf7c0f1c9d7776','2024-06-23 00:00:00','2024-05-24 17:24:54',1,1,'iOS','C7472079-A78F-47B2-B726-EEFC8E7306EC','ACTIVE',NULL,1,0,0,'2024-05-24 17:24:54','2024-05-24 17:33:32','Active','Viewer',NULL,NULL,NULL),(95,'Archios','3184527694','aios@gmail.com',NULL,NULL,'USER',NULL,NULL,NULL,'',NULL,NULL,'987b67a481a30258dfd336d281195576','2024-10-10 00:00:00','2024-05-25 11:26:31',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE','trst',1,0,0,'2024-05-25 11:26:31','2024-08-30 05:04:40','Active','Viewer',NULL,NULL,NULL),(96,'Vishal Smarther','9635528555','smarthersm47@gmail.com','111334074125560514227',NULL,'USER','Chennai ',NULL,NULL,'',NULL,NULL,'699d684c4f4dcff2731535f7e180aa24','2024-08-25 00:00:00','2024-07-26 04:48:53',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,0,0,0,'2024-07-26 04:48:53','2024-07-26 04:49:39','Active','Viewer',NULL,NULL,NULL),(97,'Shanmugapriya','9639639888','smarthersm68@gmail.com','108981816227214090749','1234','USER','Chennai ',NULL,NULL,'dfdfdrrfdf',NULL,'15893547471727245568.jpg','e2251a4da2f32d72dd294030b2ee7ecc','2024-12-06 00:00:00','2024-11-06 09:42:42',1,1,'Android','fdfdvrrdfdf','ACTIVE',NULL,1,0,0,'2024-07-26 04:49:49','2024-11-06 09:42:42','Active','Viewer',NULL,NULL,NULL),(98,'','','shanmupriyapandian@gmail.com','100197068993785535348',NULL,'USER',NULL,NULL,NULL,'',NULL,NULL,'49f1e324daee353c53d984f35e9d613c','2024-08-25 00:00:00','2024-07-26 04:49:58',1,0,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,0,0,0,'2024-07-26 04:49:58','2024-07-26 04:49:58','Active','Viewer',NULL,NULL,NULL),(99,'Guhan','6538386838','smartherecommerce@gmail.com','108684922677788386867',NULL,'USER','chennai',NULL,NULL,'ff',NULL,NULL,'6e8a2b06046848976a6fdfa75e7bfc27','2024-12-05 00:00:00','2024-11-05 13:23:36',1,1,'ANDROID','de7da336d6443ace','ACTIVE',NULL,1,0,0,'2024-08-29 12:07:50','2024-11-05 13:23:48','Active','Viewer',NULL,NULL,NULL),(100,'','','MUSKZJOPSPTHO2RUWG4MVGR57A-00@cloudtestlabaccounts.com','114511771608884998672',NULL,'USER',NULL,NULL,NULL,'deR4ulUGQI6FbIR7USv9ED:APA91bHVzBID1dXDmgy0O4t6wnPgDsN4aUdVqxZD7qe7tkDBUkTPHZU6LSjKk49R1RkaX7PwFZOU0VPHeKTKgl1LDHg5h_CpY6Ks5vSXZKWEbpyJOD7E2co',NULL,NULL,'663d7852f77973cf8842e97f9db2870d','2024-12-22 00:00:00','2024-11-22 10:32:34',1,0,'ANDROID','c6b7fb2f9fdc3c0a','ACTIVE',NULL,0,0,0,'2024-09-17 06:49:57','2024-11-22 10:32:34','Active','Viewer',NULL,NULL,NULL),(102,'','','smarthersm69@gmail.com',NULL,NULL,'USER',NULL,NULL,NULL,'',NULL,NULL,'0c42a6e45c9420ded37697f3242da433','2024-10-25 00:00:00','2024-09-25 06:19:41',1,0,'ANDROID','799d47b2e7107b96','ACTIVE',NULL,0,0,0,'2024-09-25 06:19:41','2024-10-25 05:46:44','Active','Viewer',NULL,NULL,NULL),(103,'anu','8525031739','anuaadhi1997@gmail.com','103645319502576641925','6367','USER','chenai',NULL,NULL,'ff',NULL,NULL,'cbb1c29a4ae8841d0fcafff9038193ff','2024-12-09 00:00:00','2024-11-09 10:38:29',1,0,'ANDROID','5f3b9916e1577889','ACTIVE',NULL,0,0,1,'2024-09-26 12:16:24','2024-11-11 13:11:07','Active','Viewer',NULL,NULL,NULL),(104,'Anitha','9487545811','anithasharlina@gmail.com','117348978353410567977',NULL,'USER','chennai',NULL,NULL,'ff',NULL,NULL,'2df1c219f6cd20c02d61b0acfb785d6e','2024-11-27 00:00:00','2024-09-27 15:32:44',1,1,'ANDROID','03dee3e874b039de','ACTIVE',NULL,0,0,0,'2024-09-27 15:32:44','2024-11-07 05:48:49','Active','Viewer',NULL,NULL,NULL),(106,'Zayn','9788720459','bhagavathy27@gmail.com',NULL,'6638','USER','Chennai',NULL,NULL,'ff',NULL,NULL,'dfedb14b0bbcfe0199cd5c6a93a14ab8','2024-12-05 00:00:00','2024-11-05 12:50:35',1,1,'ANDROID','de7da336d6443ace','ACTIVE',NULL,0,0,0,'2024-11-05 12:50:35','2024-11-06 13:02:33','Active','Viewer',NULL,NULL,NULL),(107,'arch','9095705851','arch@gmail.com','100979111461963964874','4213','USER','Chennai',NULL,NULL,'ff',NULL,NULL,'a0d9cecad6a825714d914dcba4f53c19','2024-12-09 00:00:00','2024-11-09 05:13:58',1,1,'ANDROID','772e76fbbaf087bd','ACTIVE',NULL,1,0,0,'2024-11-06 13:02:53','2024-11-09 06:22:31','Active','Viewer',NULL,NULL,NULL),(108,'','','henryblack.16722@gmail.com','110794104504533858697',NULL,'USER',NULL,NULL,NULL,'c6GIbDsNQOCHfPH8va-Z-G:APA91bEmsGDlbom0kkd733LBYeB0wflT6INUb_S8jH8C29KCdHaEBI7Sdonnj7oz12j1P8tdLnzVKB8Z8aAO2T2cpulVwsmAKsV6uOJWElgixsEzpO0yKHM',NULL,NULL,'36ca4968c213f9e5bd95fe7ea16457cc','2024-12-07 00:00:00','2024-11-07 16:40:20',1,0,'ANDROID','090cd21631b6b781','ACTIVE',NULL,0,0,0,'2024-11-07 16:40:20','2024-11-07 16:40:20','Active','Viewer',NULL,NULL,NULL),(109,'Rekha','9095705859','arch2794@gmail.com',NULL,'9381','USER',' Madurai ',NULL,NULL,'',NULL,NULL,'294e674061f5fa4a933c467b67b225d5','2024-12-13 00:00:00','2024-11-13 13:22:23',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,1,0,0,'2024-11-09 05:35:00','2024-11-22 06:22:16','Active','Viewer',NULL,NULL,NULL),(110,'Niven','9777777777','archu0589@gmail.com',NULL,'5190','USER','Pune ',NULL,NULL,NULL,NULL,'19099213491731134094.jpg','bd88f032d8881e6a85045de5fc2de0d6','2024-12-09 00:00:00','2024-11-09 06:48:24',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,0,0,0,'2024-11-09 06:35:20','2026-06-11 06:39:46','Active','Viewer',NULL,NULL,NULL),(111,'Shriii','8637623694','smarthersm83@gmail.com',NULL,'5791','USER','medavakkam',NULL,NULL,'',NULL,'20097274601731134115.jpeg','46684e92498113826788b700444067cf','2024-12-13 00:00:00','2024-11-13 13:40:42',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,1,0,0,'2024-11-09 06:23:29','2024-11-13 13:42:01','Active','Viewer',NULL,NULL,NULL),(115,'iosuser','7888888888','iosbackup19@gmail.com',NULL,'5779','USER','Madurai ',NULL,NULL,'',NULL,NULL,'f1dc50df5e705fcb57830293bc1a8eca','2024-12-13 00:00:00','2024-11-13 13:49:03',1,1,'iOS','D90CCEB6-4BA4-4D1F-9253-1D6B0F079344','ACTIVE',NULL,1,0,0,'2024-11-13 13:47:24','2024-11-13 14:10:13','Active','Viewer',NULL,NULL,NULL),(117,'Anu','8765432111','smarthersm45@gmail.com',NULL,'1234','USER','chennai',NULL,NULL,NULL,NULL,NULL,'3d9fe148393a940367065370512b4877','2026-06-14 00:00:00','2026-05-15 10:38:33',1,1,'iOS','C7472079-A78F-47B2-B726-EEFC8E7306EC','ACTIVE',NULL,1,0,0,'2026-05-12 10:04:50','2026-05-15 10:38:33','Active','Viewer',NULL,NULL,NULL),(118,'','','maribethcasteel.80482@gmail.com','105663388636557152875',NULL,'USER',NULL,NULL,NULL,'fcgiAW8VSjy2rsh9Gq0Id8:APA91bFhB-G43t5uE5y6RrQs5HIIvg4p7TNAQHQg0YnfTzhHx1PPv4ThOq7b_MyJC0l8WL4MAywH_DUe2f5XpPgY6I8-obKDcHJmBcqtes1t7DjcVlZvcO4',NULL,NULL,'eaa9e3e80d82676de1204b81b124772f','2026-06-20 00:00:00','2026-05-21 10:36:58',1,0,'ANDROID','e9868558de406e93','ACTIVE',NULL,0,0,0,'2026-05-21 10:36:58','2026-05-21 10:36:58','Active','Viewer',NULL,NULL,NULL),(119,'max fouriot','0677547577','maxfouriot69@gmail.com','116532180356515504953',NULL,'USER','viroflay ',NULL,NULL,'',NULL,NULL,'7520ad08aabe33fbaf4e22e4fcb808d1','2026-07-04 00:00:00','2026-06-04 16:34:46',1,1,'iOS','51232578-CDA9-4DFE-BCA1-980769F011B8','ACTIVE',NULL,0,0,0,'2026-06-04 16:34:46','2026-06-04 16:34:57','Active','Viewer',NULL,NULL,NULL),(121,'kumar','9003162488','smartherteam@gmail.com','109426482153758748547',NULL,'USER','Medavakkam ',NULL,NULL,'cArazxjbTaK0KxENmeUMpq:APA91bE7nVSq7rGcXlHU6qkqS-j4paIz5hBJVPAR_OQ8OZ3Qh2RQtiJ2dM99rdSMaSgu0WBDAZrFZ33Db4nyeTMleX-ih0rTyFiPrUfHX2lho_vWS4YDn7k',NULL,NULL,'40c1d3be27df820dbb2645f6641887f9','2026-07-26 00:00:00','2026-06-26 08:52:29',1,1,'ANDROID','d418f8c923e5d897','ACTIVE',NULL,0,0,0,'2026-06-26 08:52:29','2026-06-26 08:52:50','Active','Viewer',NULL,NULL,NULL),(122,'user 1','','new@gmail.com',NULL,NULL,'USER',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'0000-00-00 00:00:00',0,0,'',NULL,'ACTIVE',NULL,0,0,0,'2026-06-26 09:34:36','2026-06-26 09:34:58','Active','Viewer',NULL,NULL,NULL),(123,'Gokila Raman','7558187657','gokilaraman@gmail.com','110165018779963114757',NULL,'USER','Chennai',NULL,NULL,'',NULL,NULL,'a19936a37f4cf63f10fb4b9c0b760663','2026-07-30 00:00:00','2026-06-30 06:22:33',1,1,'iOS','EC1918AA-8918-45EA-B82B-BDD7F5E84F1A','ACTIVE',NULL,1,0,0,'2026-06-26 14:07:57','2026-06-30 06:22:33','Active','Viewer',NULL,NULL,NULL),(124,'Gokila raman','9797673375','smartherpm2@gmail.com','112789140253147955854','7099','USER','coimbatore',NULL,NULL,NULL,NULL,NULL,'4367f8b9d7bc9942e2db4352565986a2','2026-07-30 00:00:00','2026-06-30 06:20:36',1,1,'iOS','EC1918AA-8918-45EA-B82B-BDD7F5E84F1A','ACTIVE',NULL,1,0,0,'2026-06-26 14:30:55','2026-06-30 06:22:16','Active','Viewer',NULL,NULL,NULL),(125,'Karguvel Sakthiguru','9363088342','smarthersm94@gmail.com','115206480520077286825',NULL,'USER','Chennai',NULL,NULL,'',NULL,NULL,'b04de63f1023d57490ada12766b3b41b','2026-07-27 00:00:00','2026-06-27 05:42:35',1,1,'iOS','1C4C441E-80C1-4D3D-A1A7-680F11BB6229','ACTIVE',NULL,0,0,0,'2026-06-27 05:42:35','2026-06-27 05:42:50','Active','Viewer',NULL,NULL,NULL),(127,'new user','9363883424','we@gmail.com',NULL,NULL,'USER','Chennai',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'0000-00-00 00:00:00',0,0,'',NULL,'ACTIVE',NULL,0,0,0,'2026-06-27 09:35:01','2026-06-27 09:35:38','Active','Viewer',NULL,NULL,NULL),(128,'Shankar ','9361606979','arumugashankar2205@gmail.com','106093211491657505980','1275','USER','Medavakkam ',NULL,NULL,'cG_a6hihRxaBT89DSckh02:APA91bGRbP_zffWgKid3C_vBlSP8bzRRhKwvji41i2fvXY95yrVK-Q3p0ZCrC09sqFV0cg9xNkfY8zkqFx6jxdYhRd6P4kpe8ivGgzbpBW-45D9-h4DoG4k',NULL,NULL,'0690cfc67c3a6f6a75026c42ccc6ec53','2026-07-29 00:00:00','2026-06-29 11:29:17',1,1,'ANDROID','8d5b5913c6cfc68f','ACTIVE',NULL,0,0,0,'2026-06-29 11:29:17','2026-06-29 13:50:03','Active','Viewer',NULL,NULL,NULL),(129,'Shankar','9696969696','smarthersm79@gmail.com',NULL,'1608','USER','Chennai',NULL,NULL,'fRBU9DAYTM2ap8UTeB9-1Y:APA91bH99BUne0p_azZyqZ35ETTujAh01cMTn2WT_KzurfzK70II5VYRsZScpJuvxMNE602U9AusUwLM5ED3WWWDDjR0M9wHGfbg_65W8OAxOERcXxZ1y4E',NULL,NULL,'cacfb96dd85c70d201ae3db5dc3030eb','2026-07-29 00:00:00','2026-06-29 11:59:33',1,1,'ANDROID','8d5b5913c6cfc68f','ACTIVE',NULL,0,0,0,'2026-06-29 11:59:33','2026-06-29 13:48:36','Active','Viewer',NULL,NULL,NULL),(131,'Archana','9095705859','smarthersm80@gmail.com',NULL,NULL,'','Radha nagar , 87,  Smart Homes, \r\nPerumb',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'0000-00-00 00:00:00',0,0,'',NULL,'ACTIVE',NULL,1,0,0,'2026-07-01 05:07:34','2026-07-01 07:08:27','Active','Viewer',NULL,NULL,NULL),(132,'','','smarthersm@gmail.com',NULL,NULL,'USER','',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'0000-00-00 00:00:00',0,0,'',NULL,'ACTIVE',NULL,0,0,0,'2026-07-01 07:17:04','2026-07-01 07:17:04','Active','Viewer',NULL,NULL,NULL),(134,'groot','7546748495','lict@gmail.com',NULL,NULL,'USER','Kalattipettai',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'0000-00-00 00:00:00',0,0,'',NULL,'ACTIVE',NULL,0,0,0,'2026-07-02 06:37:43','2026-07-03 05:40:24','Active','Viewer',NULL,NULL,NULL),(135,'gurtu','4654564654','hut@gmail.com',NULL,NULL,'','RR Resort Chennai',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'0000-00-00 00:00:00',0,0,'',NULL,'ACTIVE',NULL,1,0,0,'2026-07-06 05:04:18','2026-07-06 08:01:50','Active','Viewer',NULL,NULL,NULL),(136,'','','simojaber61@gmail.com','102454040413761114487','8318','USER',NULL,NULL,NULL,'',NULL,NULL,'cb3eadd378ec5b2d6f4c4fe711288065','2026-08-06 00:00:00','2026-07-07 08:51:42',1,0,'iOS','130BE429-7109-4F65-9EA4-D24653DB41A8','ACTIVE',NULL,0,0,0,'2026-07-07 08:51:31','2026-07-07 08:52:09','Active','Viewer',NULL,NULL,NULL),(139,'Karguvel sakthiguru','9363088342','karguvelsakthiguru@gmail.com','110072650904639732278',NULL,'','guru',NULL,NULL,NULL,'$2y$10$3J7bwrcwG54Xom0N1L.nSOnmgO5r08.Dz7qs9VtQu8v2jWaycX6/G','1783503700.jpg',NULL,NULL,'0000-00-00 00:00:00',0,0,'',NULL,'ACTIVE',NULL,1,0,0,'2026-07-08 09:40:42','2026-07-13 05:14:16','Active','Viewer',NULL,NULL,NULL),(140,'Scull Guru','7489564646','schullking21@gmail.com','102150061441649738623',NULL,'USER','chennai',NULL,NULL,NULL,'$2y$10$L5LaVK0AIpe/1UoEJlfUN.igPfWSf0.b6LldwBKa5YHKJ2MQ2FjIm','1783507059.jpg',NULL,NULL,'0000-00-00 00:00:00',0,0,'',NULL,'ACTIVE',NULL,0,0,0,'2026-07-08 10:18:55','2026-07-08 10:37:39','Active','Viewer',NULL,NULL,NULL),(141,'Archana','2000000000','archu11@gmail.com',NULL,NULL,'USER','Chennai',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'0000-00-00 00:00:00',0,0,'',NULL,'ACTIVE',NULL,0,0,0,'2026-07-10 11:06:36','2026-07-10 11:09:23','Active','Viewer',NULL,NULL,NULL),(142,'Archana','9095705859','arch11@gmail.com',NULL,NULL,'','6G, F1, Smart Homes, Sri Varathapuram\r\nP',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'0000-00-00 00:00:00',0,0,'',NULL,'ACTIVE',NULL,1,0,0,'2026-07-10 11:21:10','2026-07-10 11:28:29','Active','Viewer',NULL,NULL,NULL),(143,'Archana','2222222222','archu@gmail.com',NULL,NULL,'USER','Chennai',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'0000-00-00 00:00:00',0,0,'',NULL,'ACTIVE',NULL,0,0,0,'2026-07-13 04:55:18','2026-07-13 04:56:06','Active','Viewer',NULL,NULL,NULL),(144,'','','akshayars2024@gmail.com',NULL,NULL,'USER',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-14 07:21:21',1,0,'WEB',NULL,'ACTIVE',NULL,0,0,0,'2026-07-14 07:21:21','2026-07-14 01:53:28','Active','Viewer',NULL,NULL,NULL),(145,'Akshaya R S','9025299806','akshayars@gmail.com',NULL,NULL,'USER','Bengaluru',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-14 07:36:16',1,1,'WEB',NULL,'ACTIVE',NULL,0,0,0,'2026-07-14 07:36:16','2026-07-14 02:13:34','Active','Viewer',NULL,NULL,NULL),(146,'abbi','2222222222','aks2006hayars@gmail.com',NULL,NULL,'VENDOR','Chennai',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-29 11:23:55',1,1,'WEB',NULL,'ACTIVE',NULL,1,0,0,'2026-07-14 07:55:13','2026-07-29 05:56:45','Active','Viewer',NULL,NULL,NULL),(147,'Akshaya R S','2222222222','aks06hayars@gmail.com',NULL,NULL,'USER','Bengaluru',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-14 07:56:22',1,1,'WEB',NULL,'ACTIVE',NULL,0,0,0,'2026-07-14 07:56:22','2026-07-14 02:26:52','Active','Viewer',NULL,NULL,NULL),(148,'Akshaya R S','1111111111','akshayarscode@gmail.com',NULL,NULL,'VENDOR','Chennai',NULL,NULL,NULL,NULL,'storage/img/uploads/profile/bx0ERwulHHkOKoe7oinWGeDTFBTzxbIQ0NI1iWaB.webp',NULL,NULL,'2026-07-21 10:19:11',1,1,'WEB',NULL,'ACTIVE',NULL,1,0,0,'2026-07-14 08:23:38','2026-07-21 04:49:11','Active','Viewer',NULL,NULL,NULL),(149,'aaaaaaaaaaaaaaaaaa','8888888888','1@gmail.com',NULL,NULL,'USER','Mumbai',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-14 10:16:49',1,1,'WEB',NULL,'ACTIVE',NULL,0,0,0,'2026-07-14 10:16:49','2026-07-14 04:47:40','Active','Viewer',NULL,NULL,NULL),(150,'','','aa@gmail.com',NULL,'1270','USER',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-15 05:17:31',0,0,'WEB',NULL,'ACTIVE',NULL,0,0,0,'2026-07-15 05:17:34','2026-07-14 23:47:34','Active','Viewer',NULL,NULL,NULL),(151,'','','a@gmail.com',NULL,'6436','USER',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-17 06:44:57',0,0,'WEB',NULL,'ACTIVE',NULL,0,0,0,'2026-07-17 06:44:59','2026-07-17 01:18:57','Active','Viewer',NULL,NULL,NULL),(152,'','','fg@gmail.com',NULL,'5731','USER',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-17 06:56:27',0,0,'WEB',NULL,'ACTIVE',NULL,0,0,0,'2026-07-17 06:56:27','2026-07-17 01:30:54','Active','Viewer',NULL,NULL,NULL),(153,'akshayars123','','akshayars123@gmail.com',NULL,NULL,'VENDOR',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-20 11:42:32',1,0,'WEBSITE',NULL,'ACTIVE',NULL,1,0,0,'2026-07-20 11:37:18','2026-07-20 06:25:25','Active','Viewer',NULL,NULL,NULL),(154,'Akshaya R S','1111111111','aksh1234@gmail.com',NULL,NULL,'USER','Chennai',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-20 11:49:37',1,1,'WEBSITE',NULL,'ACTIVE',NULL,0,0,0,'2026-07-20 11:47:37','2026-07-20 06:20:11','Active','Viewer',NULL,NULL,NULL),(155,'Sudha','6333333333','sudha@gmail.com',NULL,NULL,'VENDOR','Hyderabad',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-21 11:36:38',1,1,'WEBSITE',NULL,'ACTIVE',NULL,1,0,0,'2026-07-20 11:56:31','2026-07-21 06:06:38','Active','Viewer',NULL,NULL,NULL),(156,'Ravi','9999999999','ravi@gmail.com',NULL,NULL,'VENDOR','Delhi',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-21 05:21:34',1,1,'WEBSITE',NULL,'ACTIVE',NULL,1,0,0,'2026-07-21 05:19:28','2026-07-20 23:54:49','Active','Viewer',NULL,NULL,NULL),(157,'Akshaya','9090000000','aksh123@gmail.com',NULL,NULL,'VENDOR','Hyderabad',NULL,NULL,NULL,NULL,'storage/img/uploads/profile/Ge0GDJIfDu5VFCSFCcoUlBZUBI2DzqGN4k0NVdiq.webp',NULL,NULL,'2026-07-23 11:07:37',1,1,'WEBSITE',NULL,'ACTIVE',NULL,1,0,0,'2026-07-21 05:35:28','2026-07-23 05:37:37','Active','Viewer',NULL,NULL,NULL),(158,'vani s','7777777777','vani@gmail.com',NULL,NULL,'USER','Pune',NULL,NULL,NULL,NULL,'storage/img/uploads/profile/4ZR3y6F2UUHs9ueZROjjsFFJs6wMa3bf7SrQqZdi.webp',NULL,NULL,'2026-07-21 07:05:49',1,1,'WEBSITE',NULL,'ACTIVE',NULL,0,0,0,'2026-07-21 06:40:39','2026-07-21 01:35:49','Active','Viewer',NULL,NULL,NULL),(159,'shek','3333333333','demo@gmail.com',NULL,NULL,'USER','Delhi',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-22 07:59:42',1,1,'WEBSITE',NULL,'ACTIVE',NULL,0,0,0,'2026-07-21 10:25:37','2026-07-22 02:29:42','Active','Viewer',NULL,NULL,NULL),(160,'smarthersm74','','smarthersm74@gmail.com',NULL,NULL,'USER',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-21 12:02:12',1,0,'WEBSITE',NULL,'ACTIVE',NULL,0,0,0,'2026-07-21 12:02:08','2026-07-21 06:32:12','Active','Viewer',NULL,NULL,NULL),(161,'demo','','demo@gmail.cm',NULL,NULL,'USER',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-22 05:24:35',1,0,'WEBSITE',NULL,'ACTIVE',NULL,0,0,0,'2026-07-22 05:24:31','2026-07-21 23:54:35','Active','Viewer',NULL,NULL,NULL),(162,'demo123','','demo123@gmail.cm',NULL,NULL,'USER',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-22 05:24:50',1,0,'WEBSITE',NULL,'ACTIVE',NULL,0,0,0,'2026-07-22 05:24:45','2026-07-21 23:54:50','Active','Viewer',NULL,NULL,NULL),(163,'aksh','','aksh@gmail.com',NULL,NULL,'USER',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-22 08:01:48',1,0,'WEBSITE',NULL,'ACTIVE',NULL,0,0,0,'2026-07-22 08:01:43','2026-07-22 02:31:48','Active','Viewer',NULL,NULL,NULL),(164,'Akshaya R S','9999999999','admin@revente.com',NULL,NULL,'ADMIN',NULL,NULL,NULL,NULL,'$2y$12$or0YJcUEwWETiNyOz8hC5.fKdiu0Y/WJkjD5avSs.D9N1psNb2f.u','img/uploads/profile/1785321945_logo1.png',NULL,NULL,'2026-07-28 06:22:50',1,1,'WEBSITE',NULL,'ACTIVE',NULL,0,0,0,'2026-07-28 06:22:50','2026-07-29 10:46:02','Active','Viewer',NULL,NULL,'yZMvQ1klXPPpVlIFTe9DDP48pi1DNN5fWpQNAk4dwRyzXrTL9nkv1tfaVqTA'),(165,'sudha','1111111111','aks@gmail.com',NULL,NULL,'VENDOR','Bengaluru',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-30 04:01:06',1,1,'WEBSITE',NULL,'ACTIVE',NULL,1,0,0,'2026-07-30 04:01:00','2026-07-29 22:35:08','Active','Viewer',NULL,NULL,NULL),(166,'akka','5424545475','akdswf@gmail.com',NULL,NULL,'VENDOR','Chennai',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-10 01:16:21',1,1,'WEBSITE',NULL,'ACTIVE',NULL,1,0,0,'2026-08-10 01:16:15','2026-08-09 19:51:03','Active','Viewer',NULL,NULL,NULL),(167,'adcgtv','','adcgtv@GMAIL.COM',NULL,NULL,'USER',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-10 06:04:50',1,0,'WEBSITE',NULL,'ACTIVE',NULL,0,0,0,'2026-08-10 06:04:40','2026-08-10 00:34:50','Active','Viewer',NULL,NULL,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_details`
--

DROP TABLE IF EXISTS `vendor_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `category_id` int NOT NULL,
  `seller_name` varchar(40) DEFAULT NULL,
  `company_name` varchar(50) DEFAULT NULL,
  `company_address` varchar(100) DEFAULT NULL,
  `contact_mobile` varchar(12) DEFAULT NULL,
  `contact_email` varchar(100) DEFAULT NULL,
  `gst_no` varchar(15) DEFAULT NULL,
  `whatsapp_no` varchar(12) DEFAULT NULL,
  `is_notify` tinyint NOT NULL DEFAULT '1',
  `verified_flag` tinyint NOT NULL DEFAULT '0',
  `subscription_id` int NOT NULL DEFAULT '0',
  `subscription_from` date DEFAULT NULL,
  `subscription_to` date DEFAULT NULL,
  `current_subscription_status` enum('ACTIVE','INACTIVE') NOT NULL DEFAULT 'INACTIVE',
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_details`
--

LOCK TABLES `vendor_details` WRITE;
/*!40000 ALTER TABLE `vendor_details` DISABLE KEYS */;
INSERT INTO `vendor_details` VALUES (1,39,0,'Gowtham','Smarther','Chennai','9442525522','smarthersm74@gmail.com','','9442525522',1,0,2,'2024-05-14','2024-08-11','ACTIVE','2024-05-08 12:10:12','2024-05-21 16:14:37'),(2,45,0,'got','Tg','china','5522558448','fht@gmail.com',NULL,'7899889000',1,1,2,'2024-05-11','2024-08-08','ACTIVE','2024-05-10 19:47:20','2024-05-24 17:12:57'),(3,47,0,'fh','Dan','Ajith','7855154566','fh@gmail.com',NULL,NULL,1,0,2,'2024-05-11','2024-08-08','ACTIVE','2024-05-11 18:06:51','2024-05-13 14:01:02'),(4,48,0,'Priya','smar','Perumbakkam','9658965896','chfd@gmail.com',NULL,NULL,1,0,2,'2024-05-13','2024-08-10','ACTIVE','2024-05-13 15:39:59','2024-05-13 15:39:59'),(5,49,0,'chhh','dghhh','dghhh','5555525555','cvv@gmsil.com',NULL,NULL,1,0,3,'2024-05-13','2024-11-08','ACTIVE','2024-05-13 15:57:29','2024-05-13 15:57:29'),(6,51,0,'dnn can but','fgjjk','chi','4556558808','dghh@gmail.com',NULL,NULL,1,0,2,'2024-05-13','2024-08-10','ACTIVE','2024-05-13 17:09:26','2024-05-13 17:09:26'),(7,52,0,'Priya','SmG','Perumbakkam','8585858589','smg@gmail.com',NULL,NULL,1,0,2,'2024-05-13','2024-08-10','ACTIVE','2024-05-13 17:36:13','2024-05-13 17:37:52'),(8,53,0,'Sellerarch','smarther','Perumbakkam','1234567899','s1@gmail.com',NULL,NULL,1,0,3,'2024-05-14','2024-11-09','ACTIVE','2024-05-14 18:08:42','2024-05-14 18:08:42'),(9,56,0,'Sakthi','sakthi cars','Andhra','6466455787','sak@gmail.com',NULL,NULL,1,0,2,'2024-05-14','2024-08-11','ACTIVE','2024-05-14 19:15:45','2024-05-14 19:15:45'),(10,60,0,'Shiva','SLG','Chennai','9800980980','slg@gmail.com',NULL,NULL,1,0,2,'2024-05-14','2024-08-11','ACTIVE','2024-05-14 20:20:18','2024-05-14 20:20:30'),(11,61,0,'Gowtham','smog','Chennai','6996666699','smog@gmail.com',NULL,NULL,1,0,2,'2024-05-14','2024-08-11','ACTIVE','2024-05-14 20:24:40','2024-05-14 20:24:40'),(12,63,0,'txt if','if','yfzfzugzu','4322435365','jg@gmail.com',NULL,NULL,1,0,3,'2024-05-15','2024-11-10','ACTIVE','2024-05-15 17:11:00','2024-05-15 17:11:00'),(13,64,0,'hsbshskansbhshsjsnhshssjsjssnhsbshskansb','ghhsbshskansbhshsjsnhshssjsjssnsnmkaowiwuueerbjdkx','chennai','9999999999','a1@g.c',NULL,NULL,1,0,3,'2024-05-15','2024-11-10','ACTIVE','2024-05-15 17:25:25','2024-05-15 17:25:25'),(14,69,0,'Abc store','smarther solutions','chennai','9123456789','sm@gmail.com',NULL,NULL,1,0,3,'2024-05-15','2024-11-10','ACTIVE','2024-05-15 19:26:19','2024-05-15 19:26:19'),(15,72,0,'selt','abc','Perumbakkam','1236985470','ab@g.com',NULL,NULL,1,0,7,'2024-05-16','2024-06-14','ACTIVE','2024-05-16 11:01:15','2024-05-16 11:01:15'),(16,77,0,'Sellerabc','Abc solution','Perumbakkam','9012345678','abc1@gmail.com',NULL,NULL,1,0,2,'2024-05-16','2024-08-13','ACTIVE','2024-05-16 17:44:25','2024-05-16 17:44:25'),(17,76,0,'zzz','vbb','Chennai','2085280528','vv@c.b',NULL,NULL,1,0,7,'2024-05-16','2024-06-14','ACTIVE','2024-05-16 19:09:29','2024-05-16 19:09:29'),(18,81,0,'dhdy','jfud','vjvu','8585758285','cv@gmail.com',NULL,NULL,1,0,7,'2024-05-17','2024-06-15','ACTIVE','2024-05-17 11:12:53','2024-05-17 11:12:53'),(19,75,0,'abs','zyz','Perumbakkam','1233333333','az@f.c',NULL,NULL,1,0,6,'2024-05-17','2025-03-12','ACTIVE','2024-05-17 13:49:16','2024-05-17 13:49:16'),(20,82,0,'bzsknsj','zgjzshhj','shjsjsj','7994949494','sgshhs@b.c',NULL,NULL,1,0,6,'2024-05-17','2025-03-12','ACTIVE','2024-05-17 15:08:28','2024-05-17 15:08:28'),(21,89,0,'Priya','Smarther','Perumbakkam','9600623803','sm56@gmail.com',NULL,'8956238956',1,1,6,'2024-05-20','2025-03-15','ACTIVE','2024-05-20 10:50:59','2024-05-24 17:11:54'),(22,54,0,'arch','abv','chennai','3838838338','abc@gmail.com','ahchchch2535355','9095705858',0,0,6,'2024-05-24','2025-03-19','ACTIVE','2024-05-24 14:54:26','2024-05-24 15:12:49'),(23,94,0,'chi','guys','tiki','5558859666','nm@gmail.com','224','6464664646',1,0,2,'2024-05-24','2024-08-21','ACTIVE','2024-05-24 17:29:50','2024-05-24 17:29:50'),(24,93,0,'Kalai','kalaiSmarther','Chennai','9666555588','kalai@gmail.com','283','9655553311',1,0,7,'2024-05-24','2024-06-22','ACTIVE','2024-05-24 17:35:14','2024-05-24 17:35:14'),(25,95,0,'Sabc','abc solution','Perumbakkam','6555555555','a@g.com','123456708100496','8054255805',1,1,6,'2024-05-25','2025-03-20','ACTIVE','2024-05-25 11:29:34','2024-05-25 11:54:39'),(26,90,0,'Bhagavathy','Smarther','Radha Nagar','9445792380','smarthersm33@gmail.com','','9898989989',1,0,1,'2024-11-08','2024-11-10','ACTIVE','2024-08-14 07:39:28','2024-11-08 06:40:52'),(27,99,0,'tron','smarther','smarther','8284846656','smartherecommerce@gmail.com','123','9555855885',1,0,1,'2024-08-30','2024-09-01','ACTIVE','2024-08-30 05:08:58','2024-08-30 05:08:58'),(28,91,0,'Raja','bmart corporation','Chennai','9443345811','bmartcorporation@gmail.com','','9443345811',1,0,1,'2024-09-17','2024-09-19','ACTIVE','2024-09-12 06:56:57','2024-09-17 12:20:13'),(29,101,0,'arch','arch & co','Chennai','9095705959','smarthersm80@gmail.com','755758686868','9095705959',0,0,1,'2024-09-25','2024-09-27','ACTIVE','2024-09-25 05:57:11','2024-11-13 12:50:38'),(30,97,0,'gddg','gdg','vdgd','5635353355','arch@gmail.com','hdgd63535535253','9532353565',1,0,1,'2024-10-04','2024-10-06','ACTIVE','2024-10-04 07:04:03','2024-10-04 07:04:03'),(31,105,0,'small','test 1','Chennai','8238238838','anu23@gmail.com','283893939300','2373783838',1,0,1,'2024-11-08','2024-11-10','ACTIVE','2024-11-08 11:56:51','2024-11-08 11:56:51'),(32,107,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,1,'2024-11-09','2024-11-11','ACTIVE','2024-11-09 05:28:33','2024-11-09 05:32:47'),(33,109,0,'Anitha','Anitha store','Bangalore','9095705859','arch2794@gmail.com','','9095705859',1,0,1,'2024-11-09','2024-11-11','ACTIVE','2024-11-09 05:39:53','2024-11-09 05:39:53'),(34,111,0,'Shri','Shri stores','siriseri','8637623694','smarthersm83@gmail.com','','8637623694',0,0,1,'2024-11-09','2024-11-11','ACTIVE','2024-11-09 07:05:58','2024-11-09 07:06:04'),(35,112,0,'harini','smarther','test','8484848488','hari123@gmail.com','727373668282','8787848949',1,0,1,'2024-11-13','2024-11-15','ACTIVE','2024-11-13 10:25:04','2024-11-13 10:25:04'),(36,113,0,'raj Anusuya','Babtain raj','Chennai','8484845454','raj123@gmail.com','7377372828','8484546646',1,0,1,'2024-11-13','2024-11-15','ACTIVE','2024-11-13 10:53:15','2024-11-18 09:49:01'),(37,114,0,'Hari','Hari store','fg','9555555555','hari@gmail.com','','9555555555',1,0,1,'2024-11-13','2024-11-15','ACTIVE','2024-11-13 13:32:52','2024-11-13 13:32:52'),(38,115,0,'Bindu','fast','gxg','7875545445','vv@g.com','','5757757575',1,0,1,'2024-11-13','2024-11-15','ACTIVE','2024-11-13 13:48:35','2024-11-13 13:48:35'),(39,116,0,'anu','Anu company','chennai','8283838838','anu7677@gmail.com','76ABVFR1234A1E3','2772838838',1,0,1,'2026-05-12','2026-05-14','ACTIVE','2026-05-12 08:08:59','2026-05-12 08:08:59'),(40,117,0,'Anu seller','Anu company','chennai','8828383883','anu7778@gmail.com','ABCFR1234F','8383838388',1,0,1,'2026-05-12','2026-05-14','ACTIVE','2026-05-12 10:08:36','2026-05-12 10:08:36'),(41,123,0,'Gokila','abc company','Medavakkam','4854242131','smartherpm2@gmail.com','bnbsgdukm3465','9633228818',1,0,1,'2026-06-27','2026-06-29','ACTIVE','2026-06-27 05:22:50','2026-06-27 05:22:50'),(48,120,0,'guru','old','grove street','9363088342','karguvelsakthiguru@gmail.com',NULL,'9363088342',1,0,2,'2026-06-30','2026-09-28','ACTIVE','2026-06-30 06:01:23','2026-06-30 06:01:55'),(49,124,0,'gg company','gg company','NSNSNSn','9633225580','gg@gmail.com','fub3456','9676373424',1,0,1,'2026-06-30','2026-07-02','ACTIVE','2026-06-30 06:22:16','2026-06-30 06:22:16'),(50,130,0,'guru1','new','post','9363645645','Karguvelsakthuguru@gmail.com',NULL,'9363645645',1,0,2,'2026-06-30','2026-09-28','ACTIVE','2026-06-30 06:28:59','2026-06-30 06:29:22'),(51,131,0,'Archana','Smarther','Radha nagar , 87,  Smart Homes, \r\nPerumbakkam','9095705859','smarthersm80@gmail.com',NULL,'9095705859',1,0,1,'2026-07-01','2026-07-04','ACTIVE','2026-07-01 07:08:27','2026-07-01 07:08:27'),(52,120,0,'guru','neon','chennai','9363088342','karguvelsakthiguru@gmail.com',NULL,'9363088342',1,0,3,'2026-07-02','2026-12-29','ACTIVE','2026-07-02 09:45:15','2026-07-02 09:45:42'),(53,135,0,'gurtu','new company rr','RR Resort Chennai','4654564654','hut@gmail.com',NULL,'4654564654',1,0,3,'2026-07-06','2027-01-02','ACTIVE','2026-07-06 08:01:21','2026-07-06 08:01:50'),(54,2,0,'GUEST USER','fhjfhj','ghghij','9999977777','guestlogin@gmail.com',NULL,'9999977777',1,0,5,'2026-07-06','2026-07-18','','2026-07-06 10:16:31','2026-07-06 10:16:31'),(55,142,0,'Archana','Smarther','6G, F1, Smart Homes, Sri Varathapuram\r\nPerumbakkam','9095705859','arch11@gmail.com',NULL,'9095705859',1,0,1,'2026-07-10','2026-07-13','ACTIVE','2026-07-10 11:28:29','2026-07-10 11:28:29'),(56,139,0,'Karguvel sakthiguru','guru','guru','9363088342','karguvelsakthiguru@gmail.com',NULL,'9363088342',1,0,3,'2026-07-13','2027-01-09','ACTIVE','2026-07-13 05:13:47','2026-07-13 05:14:16'),(57,148,0,'Akshaya','Ashok Leyland','Hosur','9025299806','akshayarscode@gmail.com',NULL,NULL,1,0,7,'2026-07-20','2026-08-19','ACTIVE','2026-07-20 11:01:56','2026-07-20 05:31:56'),(58,153,0,'Akshaya R S','Titan','church street, bangalore','9025299806','aksh123@gmail.com',NULL,NULL,1,0,4,'2026-07-20','2027-07-20','ACTIVE','2026-07-20 11:55:25','2026-07-20 06:25:25'),(59,155,0,'sudha','tvs','harur','63333 33333','sudha@gmail.com',NULL,NULL,1,0,4,'2026-07-20','2027-07-20','ACTIVE','2026-07-20 11:59:05','2026-07-20 06:29:05'),(60,156,0,'Ravi','Fastrack','Hosur','9999999999','ravi@gmail.com',NULL,NULL,1,0,4,'2026-07-21','2027-07-21','ACTIVE','2026-07-21 05:24:49','2026-07-20 23:54:49'),(61,157,0,'Akshaya R S','a123','salem','9025299806','aksh123@gmail.com',NULL,NULL,1,0,4,'2026-07-21','2027-07-21','ACTIVE','2026-07-21 05:37:25','2026-07-21 00:07:25'),(62,157,0,'Akshaya R S','ss','salem','9025299806','aksh123@gmail.com',NULL,NULL,1,0,7,'2026-07-21','2026-08-20','ACTIVE','2026-07-21 05:41:49','2026-07-21 00:11:49'),(63,157,0,'Akshaya R S','ss','salem','9025299806','aksh123@gmail.com',NULL,NULL,1,0,7,'2026-07-21','2026-08-20','ACTIVE','2026-07-21 05:45:56','2026-07-21 00:15:56'),(64,157,0,'Akshaya R S','Titan','Hosur','4587896541','aksh123@gmail.com',NULL,NULL,1,0,4,'2026-07-22','2027-07-22','ACTIVE','2026-07-22 06:08:35','2026-07-22 00:38:35'),(65,146,0,'new','new','new','4563475347','aks2006hayars@gmail.com',NULL,NULL,1,0,4,'2026-07-29','2027-07-29','ACTIVE','2026-07-29 11:26:45','2026-07-29 05:56:45'),(66,165,0,'aks','Titan','Hosur','9999999999','aks@gmail.com',NULL,NULL,1,0,3,'2026-07-30','2027-01-26','ACTIVE','2026-07-30 04:05:08','2026-07-29 22:35:08'),(67,166,0,'Akshaya','titan','hosur','8888888888','aks@gmail.com',NULL,NULL,1,0,3,'2026-08-10','2027-02-06','ACTIVE','2026-08-10 01:21:03','2026-08-09 19:51:03');
/*!40000 ALTER TABLE `vendor_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_payment`
--

DROP TABLE IF EXISTS `vendor_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_payment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `business_name` varchar(50) DEFAULT NULL,
  `category_id` int NOT NULL,
  `sub_category_id` varchar(20) NOT NULL,
  `shop_name` varchar(40) DEFAULT NULL,
  `shop_address` varchar(100) DEFAULT NULL,
  `shop_latitude` varchar(50) DEFAULT NULL,
  `shop_longitude` varchar(50) DEFAULT NULL,
  `work_time_from` time DEFAULT NULL,
  `work_time_to` time DEFAULT NULL,
  `contact_mobile` varchar(12) DEFAULT NULL,
  `contact_email` varchar(100) DEFAULT NULL,
  `is_notify` tinyint NOT NULL DEFAULT '1',
  `subscription_id` int NOT NULL DEFAULT '0',
  `subscription_from` date DEFAULT NULL,
  `subscription_to` date DEFAULT NULL,
  `payment_id` varchar(100) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_payment`
--

LOCK TABLES `vendor_payment` WRITE;
/*!40000 ALTER TABLE `vendor_payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `vendor_payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_subscription_details`
--

DROP TABLE IF EXISTS `vendor_subscription_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_subscription_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `vendor_id` int DEFAULT NULL,
  `subscription_id` int DEFAULT NULL,
  `subscription_from` date DEFAULT NULL,
  `subscription_to` date DEFAULT NULL,
  `amount` varchar(10) DEFAULT NULL,
  `notes` text,
  `payment_id` varchar(100) DEFAULT NULL,
  `payment_status` enum('PAID','UNPAID','PENDING','CANCELLED') NOT NULL DEFAULT 'UNPAID',
  `created_at` datetime NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_subscription_details`
--

LOCK TABLES `vendor_subscription_details` WRITE;
/*!40000 ALTER TABLE `vendor_subscription_details` DISABLE KEYS */;
INSERT INTO `vendor_subscription_details` VALUES (1,39,1,2,'2024-05-08','2024-08-05','999',NULL,NULL,'UNPAID','2024-05-08 12:10:12','2024-05-08 06:40:12'),(2,39,1,2,'2024-05-08','2024-08-05','999',NULL,NULL,'UNPAID','2024-05-08 12:11:59','2024-05-08 06:41:59'),(3,39,1,2,'2024-05-08','2024-08-05','999',NULL,NULL,'PAID','2024-05-08 12:43:39','2024-05-08 07:13:39'),(4,39,1,2,'2024-05-08','2024-08-05','999',NULL,NULL,'PAID','2024-05-08 12:45:06','2024-05-08 07:15:06'),(5,45,2,2,'2024-05-10','2024-08-07','999',NULL,NULL,'PAID','2024-05-10 19:47:20','2024-05-10 19:47:20'),(6,45,2,2,'2024-05-10','2024-08-07','999',NULL,NULL,'PAID','2024-05-10 19:48:39','2024-05-10 19:48:39'),(7,45,2,2,'2024-05-10','2024-08-07','999',NULL,NULL,'PAID','2024-05-10 19:50:30','2024-05-10 19:50:30'),(8,45,2,2,'2024-05-10','2024-08-07','999',NULL,NULL,'PAID','2024-05-10 19:57:37','2024-05-10 19:57:37'),(9,45,2,3,'2024-05-10','2024-11-05','1599',NULL,NULL,'PAID','2024-05-10 20:11:25','2024-05-10 20:11:25'),(10,45,2,2,'2024-05-10','2024-08-07','999',NULL,NULL,'PAID','2024-05-10 20:15:48','2024-05-10 20:15:48'),(11,45,2,2,'2024-05-11','2024-08-08','999',NULL,NULL,'PAID','2024-05-11 13:12:46','2024-05-11 13:12:46'),(12,45,2,3,'2024-05-11','2024-11-06','1599',NULL,NULL,'PAID','2024-05-11 15:02:28','2024-05-11 15:02:28'),(13,45,2,2,'2024-05-11','2024-08-08','999',NULL,NULL,'PAID','2024-05-11 15:04:10','2024-05-11 15:04:10'),(14,45,2,2,'2024-05-11','2024-08-08','999',NULL,NULL,'PAID','2024-05-11 15:12:40','2024-05-11 15:12:40'),(15,47,3,2,'2024-05-11','2024-08-08','999',NULL,NULL,'PAID','2024-05-11 18:06:51','2024-05-11 18:06:51'),(16,48,4,2,'2024-05-13','2024-08-10','999',NULL,NULL,'PAID','2024-05-13 15:39:59','2024-05-13 15:39:59'),(17,49,5,3,'2024-05-13','2024-11-08','1599',NULL,NULL,'PAID','2024-05-13 15:57:29','2024-05-13 15:57:29'),(18,51,6,2,'2024-05-13','2024-08-10','999',NULL,NULL,'PAID','2024-05-13 17:09:26','2024-05-13 17:09:26'),(19,52,7,2,'2024-05-13','2024-08-10','999',NULL,NULL,'PAID','2024-05-13 17:36:13','2024-05-13 17:36:13'),(20,53,8,3,'2024-05-14','2024-11-09','1599',NULL,NULL,'PAID','2024-05-14 18:08:42','2024-05-14 18:08:42'),(21,56,9,2,'2024-05-14','2024-08-11','999',NULL,NULL,'PAID','2024-05-14 19:15:45','2024-05-14 19:15:45'),(22,39,1,2,'2024-05-14','2024-08-11','999',NULL,NULL,'PAID','2024-05-14 20:20:03','2024-05-14 20:20:03'),(23,60,10,2,'2024-05-14','2024-08-11','999',NULL,NULL,'PAID','2024-05-14 20:20:18','2024-05-14 20:20:18'),(24,61,11,2,'2024-05-14','2024-08-11','999',NULL,NULL,'PAID','2024-05-14 20:24:40','2024-05-14 20:24:40'),(25,63,12,3,'2024-05-15','2024-11-10','1599',NULL,NULL,'PAID','2024-05-15 17:11:00','2024-05-15 17:11:00'),(26,64,13,3,'2024-05-15','2024-11-10','1599',NULL,NULL,'PAID','2024-05-15 17:25:25','2024-05-15 17:25:25'),(27,69,14,3,'2024-05-15','2024-11-10','1599',NULL,NULL,'PAID','2024-05-15 19:26:19','2024-05-15 19:26:19'),(28,72,15,7,'2024-05-16','2024-06-14','100',NULL,NULL,'PAID','2024-05-16 11:01:15','2024-05-16 11:01:15'),(29,77,16,2,'2024-05-16','2024-08-13','999',NULL,NULL,'PAID','2024-05-16 17:44:25','2024-05-16 17:44:25'),(30,76,17,7,'2024-05-16','2024-06-14','100',NULL,NULL,'PAID','2024-05-16 19:09:29','2024-05-16 19:09:29'),(31,81,18,7,'2024-05-17','2024-06-15','100',NULL,NULL,'PAID','2024-05-17 11:12:53','2024-05-17 11:12:53'),(32,75,19,6,'2024-05-17','2025-03-12','9999',NULL,NULL,'PAID','2024-05-17 13:49:16','2024-05-17 13:49:16'),(33,82,20,6,'2024-05-17','2025-03-12','9999',NULL,NULL,'PAID','2024-05-17 15:08:28','2024-05-17 15:08:28'),(34,89,21,6,'2024-05-20','2025-03-15','9999',NULL,NULL,'PAID','2024-05-20 10:50:59','2024-05-20 10:50:59'),(35,54,22,6,'2024-05-24','2025-03-19','9999',NULL,NULL,'PAID','2024-05-24 14:54:26','2024-05-24 14:54:26'),(36,94,23,2,'2024-05-24','2024-08-21','999',NULL,NULL,'PAID','2024-05-24 17:29:50','2024-05-24 17:29:50'),(37,93,24,7,'2024-05-24','2024-06-22','100',NULL,NULL,'PAID','2024-05-24 17:35:14','2024-05-24 17:35:14'),(38,95,25,6,'2024-05-25','2025-03-20','9999',NULL,NULL,'PAID','2024-05-25 11:29:34','2024-05-25 11:29:34'),(39,90,26,7,'2024-08-14','2024-09-12','100',NULL,'pay_OkhSkzZUC2AUIp','PAID','2024-08-14 07:39:28','2024-08-14 07:39:50'),(40,99,27,1,'2024-08-30','2024-09-01','0',NULL,NULL,'PAID','2024-08-30 05:08:58','2024-08-30 05:08:58'),(41,91,28,1,'2024-09-12','2024-09-14','0',NULL,NULL,'PAID','2024-09-12 06:56:57','2024-09-12 06:56:57'),(42,91,28,1,'2024-09-12','2024-09-14','0',NULL,NULL,'PAID','2024-09-12 06:57:01','2024-09-12 06:57:01'),(43,91,28,1,'2024-09-12','2024-09-14','0',NULL,NULL,'PAID','2024-09-12 06:57:05','2024-09-12 06:57:05'),(44,91,28,1,'2024-09-17','2024-09-19','0',NULL,NULL,'PAID','2024-09-17 12:20:13','2024-09-17 12:20:13'),(45,101,29,7,'2024-09-25','2024-10-24','100',NULL,NULL,'UNPAID','2024-09-25 05:57:11','2024-09-25 05:57:11'),(46,101,29,1,'2024-09-25','2024-09-27','0',NULL,'pay_PKnbLgECgxeHg7','PAID','2024-09-25 05:57:41','2024-11-13 13:04:12'),(47,90,26,1,'2024-10-04','2024-10-06','0',NULL,NULL,'PAID','2024-10-04 07:02:50','2024-10-04 07:02:50'),(48,97,30,1,'2024-10-04','2024-10-06','0',NULL,NULL,'PAID','2024-10-04 07:04:03','2024-10-04 07:04:03'),(49,90,26,1,'2024-11-08','2024-11-10','0',NULL,'pay_PIiOpAoTAUj9hB','PAID','2024-11-08 06:40:52','2024-11-08 06:40:52'),(50,105,31,1,'2024-11-08','2024-11-10','0',NULL,NULL,'PAID','2024-11-08 11:56:51','2024-11-08 11:56:51'),(51,105,31,1,'2024-11-08','2024-11-10','0',NULL,NULL,'PAID','2024-11-08 11:58:22','2024-11-08 11:58:22'),(52,107,32,1,'2024-11-09','2024-11-11','0',NULL,NULL,'PAID','2024-11-09 05:28:33','2024-11-09 05:28:33'),(53,109,33,1,'2024-11-09','2024-11-11','0',NULL,NULL,'PAID','2024-11-09 05:39:53','2024-11-09 05:39:53'),(54,111,34,1,'2024-11-09','2024-11-11','0',NULL,'pay_PKoEUPdWVF4DGK','PAID','2024-11-09 07:05:58','2024-11-13 13:41:15'),(55,112,35,1,'2024-11-13','2024-11-15','0',NULL,NULL,'PAID','2024-11-13 10:25:04','2024-11-13 10:25:04'),(56,113,36,1,'2024-11-13','2024-11-15','0',NULL,NULL,'PAID','2024-11-13 10:53:15','2024-11-13 10:53:15'),(57,114,37,1,'2024-11-13','2024-11-15','0',NULL,NULL,'PAID','2024-11-13 13:32:52','2024-11-13 13:32:52'),(58,115,38,1,'2024-11-13','2024-11-15','0',NULL,NULL,'PAID','2024-11-13 13:48:35','2024-11-13 13:48:35'),(59,116,39,1,'2026-05-12','2026-05-14','0',NULL,NULL,'PAID','2026-05-12 08:08:59','2026-05-12 08:08:59'),(60,117,40,1,'2026-05-12','2026-05-14','0',NULL,NULL,'PAID','2026-05-12 10:08:36','2026-05-12 10:08:36'),(61,123,41,1,'2026-06-27','2026-06-29','0',NULL,NULL,'PAID','2026-06-27 05:22:50','2026-06-27 05:22:50'),(65,120,48,2,'2026-06-30','2026-09-28','999','INR:99900','pay_T7jiapsZ8tOxei','PAID','2026-06-30 06:01:23','2026-06-30 06:01:55'),(66,124,49,1,'2026-06-30','2026-07-02','0',NULL,NULL,'PAID','2026-06-30 06:22:16','2026-06-30 06:22:16'),(67,130,50,2,'2026-06-30','2026-09-28','999','INR:99900','pay_T7kBeOdnVyjC0Q','PAID','2026-06-30 06:28:59','2026-06-30 06:29:22'),(68,131,51,1,'2026-07-01','2026-07-04','0',NULL,NULL,'PAID','2026-07-01 07:08:27','2026-07-01 07:08:27'),(69,120,52,3,'2026-07-02','2026-12-29','1599','INR:159900','pay_T8abIlMXuQy6fk','PAID','2026-07-02 09:45:15','2026-07-02 09:45:42'),(70,135,53,3,'2026-07-06','2027-01-02','1599','INR:159900','pay_TA8y2md1mu7x0k','PAID','2026-07-06 08:01:21','2026-07-06 08:01:50'),(71,2,54,5,'2026-07-06','2026-07-18','123','INR:12300','order_TABGarYP6DrVab','UNPAID','2026-07-06 10:16:31','2026-07-06 10:16:31'),(72,142,55,1,'2026-07-10','2026-07-13','0',NULL,NULL,'PAID','2026-07-10 11:28:29','2026-07-10 11:28:29'),(73,139,56,3,'2026-07-13','2027-01-09','1599','INR:159900','pay_TCrqs0RNc6g5vJ','PAID','2026-07-13 05:13:47','2026-07-13 05:14:16');
/*!40000 ALTER TABLE `vendor_subscription_details` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-17 17:59:38
