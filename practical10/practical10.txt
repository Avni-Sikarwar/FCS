echo "=================================="
echo "     CLOUD COMPUTING EXPERIMENT"
echo "=================================="


echo ""
echo "STEP 1: System Information"
hostname
date
echo ""
echo "STEP 2: Creating Cloud Storage"
mkdir -p CloudStorage


echo "Cloud Computing Practical Experiment" > CloudStorage/sample.txt
echo "Student: Avni Sikarwar" >> CloudStorage/sample.txt


echo ""
echo "STEP 3: Cloud Storage Files"
ls -l CloudStorage


echo ""
echo "STEP 4: Viewing Stored File"
cat CloudStorage/sample.txt

echo ""
echo "STEP 5: Infrastructure as a Service (IaaS)"
echo "IaaS provides virtual machines, storage, and networking."
echo "Examples: AWS EC2, Azure Virtual Machines."
echo ""
echo "STEP 6: Platform as a Service (PaaS)"
echo "PaaS provides platforms for application development."
echo "Examples: Google App Engine, Heroku."


echo ""
echo "STEP 7: Software as a Service (SaaS)"
echo "SaaS provides software through the internet."
echo "Examples: Gmail, Google Docs, Microsoft 365."


echo ""
echo "STEP 8: Cloud Deployment Models"
echo "Public Cloud: Shared cloud infrastructure."
echo "Private Cloud: Dedicated cloud infrastructure."
echo "Hybrid Cloud: Combination of public and private cloud."
echo "Community Cloud: Shared by organizations with common needs."


echo ""
echo "Cloud Computing experiment completed."
echo "Note: CloudStorage is a local simulation,"
echo "not an actual remote cloud storage service."
