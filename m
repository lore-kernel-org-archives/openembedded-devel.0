Received: from rcdn-iport-7.cisco.com (rcdn-iport-7.cisco.com [173.37.86.78])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6023.1798011978660697327
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 23:46:18 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=bpP1TL24;
 spf=pass (domain: cisco.com, ip: 173.37.86.78, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5152; q=dns/txt;
  s=iport01; t=1798011978; x=1799221578;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=65+D202XUt7Cg0jUiMTjUR1RcwcDLRRV2hCGccll6UU=;
  b=bpP1TL244nl6y4pHkuW+WrUem9fdPPC7AuNwCJKqfoJsjwaOEb8IWP5R
   LZfed3ToOGola4rbL86NYot32jfZgrxN4adr6Qr5LdVXPwGk5GqJfCFc/
   sCONl7XKrIRdIeg6Y4i+fO39P6/ob1Gec62VCIllLMKATZZNAGh82Gjg/
   mxnGD/FVQLqGYUf6+T2tttVd8oiuTOLcRlZlwJGi8hgyVqwO0gWQtg/cx
   DQKFosYCG4wy3/btpY36wtJhLosS4KnWLBP4XnieVxGxcNfFArB//7SN0
   P/T3vyz2V9ZNhwfbYZbMXf+9jBalPZ5mGyUiIBjn9ToBp5W3FD+srEDce
   w==;
X-CSE-ConnectionGUID: 4OXROTbYQXWSaOzLbtZJ1w==
X-CSE-MsgGUID: gVWnNJBpQYSLvm+C4jxG5A==
X-IPAS-Result: =?us-ascii?q?A0BXAgDfeytr/5X/Ja1aglmCV3VhQkkDlCmCIYt5kjOBf?=
 =?us-ascii?q?gsBAQEPNw0EAQGTLwImNAkOAQIGBQEBAQEBCgEBBQEBAQIBBwWBDhOGTw2QE?=
 =?us-ascii?q?gE4ARgBWQMBAlojIYMCAYJ0AgERvF6CLIEBgwofAT8CQ1DbNAELFAGBOIVCi?=
 =?us-ascii?q?CpdGAGFACcbfYEQgRWDaoEFgVwCiCYEgxwSgVQejGwCgUWKLEiBHgNZLAFVE?=
 =?us-ascii?q?w0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BEoEDW4ErJl4hgQaBdQKCU?=
 =?us-ascii?q?IIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYAgCDQxxO?=
 =?us-ascii?q?RAwHCQvBRcmPBsHgQwnHBoWDgIlBhMfC4ECGAUHZgcVJygiDUgRLBQjFRkEP?=
 =?us-ascii?q?m4HlVSDIQEBcxoBK4F9FhmTOAeQFYIhoRGELYR2hzCVPBozhASUGpJVC5h9j?=
 =?us-ascii?q?guVbWiEa4FoPIFZTSMVgyIJShkPji4LC4NghRPDBSQ1AgEIAy8BAQcCBw4DC?=
 =?us-ascii?q?4FokgABAQ?=
IronPort-Data: A9a23:UYUSx6pjv7wB/gPSfYuNawqjEmJeBmJIZBIvgKrLsJaIsI4StFCzt
 garIBnUPP6NZ2rzc9kjPdyz/U0AupLTydcxTQtspXsyEXgR8ePIVI+TRqvS04x+DSFioGZPt
 Zh2hgzodZhsJpPkjk7zdOWn9T8sj/zgqoPUUIbsIjp2SRJvVBAvgBdin/9RqoNziLBVOSvV0
 T/Ji5OZYg7NNwJcaDpOtfvZ8kg35ZwehRtB1rAATaET1LPhvyF94KI3fcmZM3b+S49IKe+2L
 86r5K255G7Q4yA2AdqjlLvhGmVSKlIFFVHT4pb+c/HKbilq/kTe4I5iXBYvQRs/ZwGyojxE4
 I4lWapc5useFvakdOw1C3G0GszlVEFM0OevzXOX6aR/w6BaGpfh660GMa04AWEX0rpQMVtpy
 fYpEQAyVRmklca83ICZE/Y506zPLOGzVG8ekmtrwTecCbMtRorOBvyQo9RZxzw3wMtJGJ4yZ
 eJANmEpN0uGOUASfA5LWfrSn8/w7pX7WzZGqUiYo6Yty2PS1wd2lrPqNbI5f/TXGJUMwxnA+
 jquE2LRDS8lMvq94yK8w0mImOqMtn/5SK1PPejtnhJtqBjJroAJMzURTVa9rPyzh0KyVt4aJ
 0EK9y4Gqakp6FftScHwWRC9qnOIshMQHd1KHIUHBBql0KHY5UOdQ2MDVDMEMYZgv84tTjts3
 ViM9z/0OQFSXHSuYSr13t+pQfmaZ0D58Udqifc4cDY4
IronPort-HdrOrdr: A9a23:PczsI6D5/4g52ArlHemc55DYdb4zR+YMi2TDsHoBKyC9Hfb3qy
 nDppkmPHzP+VUssRMb+OxoUZPoKRi3yXcf2+Ys1NmZMDUOwFHJEKhSqa3/3jbnByryssRZ1a
 tmbuxCLeeYNykesS4/izPIdOrJB7K8gcSVuds=
X-Talos-CUID: 9a23:MCyl+mNFsAsplO5DBA5XzmkoEPEcQkLmxVDCB0WkO0QwV+jA
X-Talos-MUID: =?us-ascii?q?9a23=3ATtko9w7mMNffmqmkmm1yENWZxoxn3ZuoLmIniaw?=
 =?us-ascii?q?3gO2aMG9bZzWNo2meF9o=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="558157040"
Received: from rcdn-l-core-12.cisco.com ([173.37.255.149])
  by rcdn-iport-7.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 07:46:16 +0000
Received: from sjc-ads-22317.cisco.com (sjc-ads-22317.cisco.com [171.70.24.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-12.cisco.com (Postfix) with ESMTPS id EB5FC180001C1
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:46:15 +0000 (GMT)
Received: by sjc-ads-22317.cisco.com (Postfix, from userid 1893823)
	id 90005CC1288; Tue, 22 Dec 2026 23:46:15 -0800 (PST)
From: Virendrasinh Chauhan <cvirendr@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [Internal Review][meta-oe][wrynose][PATCH] net-snmp: fix CVE-2026-138295
Date: Tue, 22 Dec 2026 23:46:13 -0800
Message-ID: <20261223074614.1410557-1-cvirendr@cisco.com>
X-Mailer: git-send-email 2.44.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22317.cisco.com [171.70.24.49];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.49, sjc-ads-22317.cisco.com
X-Outbound-Node: rcdn-l-core-12.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:46:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134943
Content-Type: text/plain; charset="utf-8"

This patch applies the upstream VACM parser fix cited in [2], using the
Net-SNMP commit shown in [1]. The backport keeps net-snmp at 5.9.5.2.

[1] https://github.com/net-snmp/net-snmp/commit/e96e212a101d4c4beb51cf7cd7d89f1e342f9eed
[2] https://security-tracker.debian.org/tracker/CVE-2026-138295

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../net-snmp/net-snmp/CVE-2026-138295.patch   | 111 ++++++++++++++++++
 .../net-snmp/net-snmp_5.9.5.2.bb              |   1 +
 2 files changed, 112 insertions(+)
 create mode 100644 meta-networking/recipes-protocols/net-snmp/net-snmp/CVE-2026-138295.patch

diff --git a/meta-networking/recipes-protocols/net-snmp/net-snmp/CVE-2026-138295.patch b/meta-networking/recipes-protocols/net-snmp/net-snmp/CVE-2026-138295.patch
new file mode 100644
index 0000000000..cf2205eb55
--- /dev/null
+++ b/meta-networking/recipes-protocols/net-snmp/net-snmp/CVE-2026-138295.patch
@@ -0,0 +1,111 @@
+From b5398cafe301616d39bf6fd3df86b456ee51011d Mon Sep 17 00:00:00 2001
+From: Bart Van Assche <bvanassche@acm.org>
+Date: Thu, 11 Jun 2026 13:03:22 -0700
+Subject: [PATCH] snmpd: VACM: Fix out-of-bounds reads and integer overflows
+
+In sec2group_parse_oid(), change oidLen <= 0 into oidLen < 2 to
+guarantee that oidIndex[1] may be read.
+
+In access_parse_oid(), change oidLen <= 0 into oidLen < 4 to ensure that
+the following expressions stay inside the array bounds: oidIndex[0],
+oidIndex[groupNameL + 1], oidIndex[groupNameL + contextPrefixL + 2] and
+oidIndex[groupNameL + contextPrefixL + 3].
+
+In view_parse_oid(), check whether viewNameL < oidLen before
+subtracting these two variables. Remove the subtreeL < 0 test because it
+is guaranteed that subtreeL >= 0.
+
+CVE: CVE-2026-138295
+Upstream-Status: Backport [https://github.com/net-snmp/net-snmp/commit/e96e212a101d4c4beb51cf7cd7d89f1e342f9eed]
+
+(cherry picked from commit e96e212a101d4c4beb51cf7cd7d89f1e342f9eed)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ agent/mibgroup/mibII/vacm_vars.c | 29 ++++++++++++++---------------
+ 1 file changed, 14 insertions(+), 15 deletions(-)
+
+diff --git a/agent/mibgroup/mibII/vacm_vars.c b/agent/mibgroup/mibII/vacm_vars.c
+index ad6f6ddf9..43ca491a5 100644
+--- a/agent/mibgroup/mibII/vacm_vars.c
++++ b/agent/mibgroup/mibII/vacm_vars.c
+@@ -683,17 +683,17 @@ int
+ sec2group_parse_oid(oid * oidIndex, size_t oidLen,
+                     int *model, unsigned char **name, size_t * nameLen)
+ {
+-    int             nameL;
+-    int             i;
++    oid             nameL;
++    size_t          i;
+ 
+     /*
+      * first check the validity of the oid 
+      */
+-    if ((oidLen <= 0) || (!oidIndex)) {
++    if (oidLen < 2 || !oidIndex) {
+         return 1;
+     }
+     nameL = oidIndex[1];        /* the initial name length */
+-    if ((int) oidLen != nameL + 2) {
++    if (oidLen != nameL + 2) {
+         return 1;
+     }
+ 
+@@ -987,21 +987,21 @@ access_parse_oid(oid * oidIndex, size_t oidLen,
+                  unsigned char **contextPrefix, size_t * contextPrefixLen,
+                  int *model, int *level)
+ {
+-    int             groupNameL, contextPrefixL;
+-    int             i;
++    oid             groupNameL, contextPrefixL;
++    size_t          i;
+ 
+     /*
+      * first check the validity of the oid 
+      */
+-    if ((oidLen <= 0) || (!oidIndex)) {
++    if (oidLen < 4 || !oidIndex) {
+         return 1;
+     }
+     groupNameL = oidIndex[0];
+-    if ((groupNameL + 1) > (int) oidLen) {
++    if (groupNameL >= oidLen || oidLen - groupNameL < 4) {
+         return 1;
+     }
+     contextPrefixL = oidIndex[groupNameL + 1];  /* the initial name length */
+-    if ((int) oidLen != groupNameL + contextPrefixL + 4) {
++    if (oidLen - groupNameL - 4 != contextPrefixL) {
+         return 1;
+     }
+ 
+@@ -1468,15 +1468,18 @@ view_parse_oid(oid * oidIndex, size_t oidLen,
+                unsigned char **viewName, size_t * viewNameLen,
+                oid ** subtree, size_t * subtreeLen)
+ {
+-    int             viewNameL, subtreeL, i;
++    size_t          viewNameL, subtreeL, i;
+ 
+     /*
+      * first check the validity of the oid 
+      */
+-    if ((oidLen <= 0) || (!oidIndex)) {
++    if (oidLen < 1 || !oidIndex) {
+         return SNMP_ERR_INCONSISTENTNAME;
+     }
+     viewNameL = oidIndex[0];
++    if (viewNameL >= oidLen) {
++        return SNMP_ERR_INCONSISTENTNAME;
++    }
+     subtreeL = oidLen - viewNameL - 1;  /* the initial name length */
+ 
+     /*
+@@ -1486,10 +1489,6 @@ view_parse_oid(oid * oidIndex, size_t oidLen,
+         return SNMP_ERR_RESOURCEUNAVAILABLE;
+     }
+ 
+-    if (subtreeL < 0) {
+-        return SNMP_ERR_NOCREATION;
+-    }
+-
+     *viewName = (unsigned char *) malloc(viewNameL + 1);
+ 
+     if (*viewName == NULL) {
diff --git a/meta-networking/recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb b/meta-networking/recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb
index 1e3d1eba9a..b0288e0b5d 100644
--- a/meta-networking/recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb
+++ b/meta-networking/recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb
@@ -26,6 +26,7 @@ SRC_URI = "${SOURCEFORGE_MIRROR}/net-snmp/net-snmp-${PV}.tar.gz \
            file://0011-ac_add_search_path.m4-keep-consistent-between-32bit-.patch \
            file://netsnmp-swinst-crash.patch \
            file://CVE-2026-89147.patch \
+           file://CVE-2026-138295.patch \
            "
 SRC_URI[sha256sum] = "16707719f833184a4b72835dac359ae188123b06b5e42817c00790d7dc1384bf"
 
-- 
2.44.1

