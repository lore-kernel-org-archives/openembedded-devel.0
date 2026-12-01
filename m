Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5890.1796107519872212305
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=UTBD6zBU;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=CMR01W9L;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L1Za4080496
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rC9iXPSRyrG
	ovZPVF/tTpEK0fVq287KKn5N0Vt4f1t4=; b=UTBD6zBUakzDLUQl0h83hg34K3u
	VG1PFUV3OHWF7OxrmXRNxj+Py535kK4K8MYnY6KTX74VyyUNEvI9vnGnaGTydKvI
	EXYg50fnyQQnCwDPxLo0IU2GNjuyxT2RpLspDVv1kyOIqOl0tgsBLt537wBhlUd3
	LrnuX1Tz0GH9UDrnIq4qzhx20+bM5rGCbNnMTDJmjY15akUxt5KY3XA5PbWJCKrb
	8jNE+zS58DmttWkK6MEU9JtSNP3GYHOtN9R89U7R8b9O86RJX8AZqMoL++zLAKMe
	jNaJJ5mw6bUFbBwYyM+9Fv/P8jQZlzNVR12RW1yYsFg7df7AIj+wr1035fw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793mfw0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:18 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso11261030eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107517; x=1796712317; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rC9iXPSRyrGovZPVF/tTpEK0fVq287KKn5N0Vt4f1t4=;
        b=CMR01W9L4Bu3Z0cKjbN8rrCfu92I2LutvP8eUhLXUvhZB++5NVixWKyeFyC9KqGHqw
         fFnkwWnWqffGzdiEnhYl5Jr4EW1VgWKxPQzUQ3qJ9QJHAmfQSycpByo2d/JmP1B7WD8S
         8xptJt1q8U/MGAiIMGI/9hiaDphKzIZ+/+X4T102AmQtQD6UGM3ouc1LGc42mKdbhUXs
         KniuiE87c2yT4OlsaqZBOXF28fJZ053wBn8JfQr4tVpWZEA0ssn/4wSgO2uq4idc3f1f
         FfCnUbRAYnCstA/25HqrIU8xFKcJOf5lqh4Pa4XdlTjz9lBdHnOESLautufOMWf5uAdF
         lmAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107517; x=1796712317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rC9iXPSRyrGovZPVF/tTpEK0fVq287KKn5N0Vt4f1t4=;
        b=rpgtjznBYQXVnrDx2X2uARj03kuIkixLHIq59TVREVfr3WV4KolU+GK3vvTN5pQIGA
         smOsVD34je5lwhsp1OC7kOpUk8aSNPr/+fpbCEOhauaiFkwVmX6Cb0+oujsodyWIg6hA
         WvjQzY8ZzWzqrt76h8u/Hu9vmB4HNSH6eoqoUaEIS//Q3NruIjd1sCGeMqbHj2KGbhhT
         YCp3F9LXfHBHHHwAUNmQXCkbBgYLXm55Vcev2Vq52kaDvBePAc4WET2vzvFlc7ks7tSz
         2v3Mz5pvServFrjmYZpHzATTAIrTzc8a6CcAlz6Cv1NpGemTLi0UZrHb7ClcdNAVNBOI
         VLVQ==
X-Gm-Message-State: APuU4Z/yik3lMCK6/sDbUXqIXQFmwknQxT57BwOSMuXCpNOk9+0dGKo8
	S+iUdIfyavXw2sDB9jnMikA5M5El+a6BbaPh4iw2xN/CdCfhGvaiqcfDbl4nw7JC3TjSLH8+5j0
	cCOFIN+UKa/p9ByMN0tT1ZocFKQezJFbKJQDALXerwXuisHpEZ3BwyTH177rCZWS80ohwd9rYcG
	B8YmhftSuGD/y7Fh14EJRbBQ==
X-Gm-Gg: AZFdTZcf1YS+hAVK3Bx4T1qG6512iHaTXYEtHk4rJiSP7KhUlgaey2XiaNy3WmrS5dF
	CVSdbRXq2K5n8khd1DZSitH/robntjQuP5hlQtazF2Kc4pIMN9LsShxXQFei75k7GXRU8DAdQWT
	GJhBsJL5MoDA7ai2tFz0N/DEweUugWzgo92PQjABKr+fugyys9pJ9uSvj/3wNikAOBULVK90cHi
	0L+e5iW2OBscsLX7KGwdfw7V6bawusbJbMLWS6Wn09JNDj7s9J6eVvFOM32db0CiniKCTLaNQHk
	/pcoyxVON6kGXvbl6iUSfh6tLLrSjWxb9H01pSQ8b5HHUFkl7t2/qrq4YXb8eeE99k+L399T/Fh
	Y4CeKyvVriUsWbX2ikEeSzw9Zk5cNDrSVrMPzcr1laflXDuuOiFvB5Yj9HMiQ2LtwoVV3dkCjbM
	Z25M0u
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr36346912eec.35.1796107517083;
        Mon, 30 Nov 2026 22:45:17 -0800 (PST)
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr36346890eec.35.1796107516527;
        Mon, 30 Nov 2026 22:45:16 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.45.15
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:45:16 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 40/45] mailcap: Fetch from github.com/InfrastructureServices/mailcap
Date: Tue,  1 Dec 2026 12:13:56 +0530
Message-ID: <20261201064402.3934788-40-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX4Ru4N0nLEjMI
 2tRdYJLjOm+JHhuwfSVjtzAUh03PY0ULYh8+US1gvmkaIG1smpJbmVrPRZCa3nj0t7OCMk2oG24
 wZO0KeXj0eU6h91Im4lEziWl4twEims=
X-Proofpoint-ORIG-GUID: E8jj9cwEiV5y8uWqMYCnrYs4ORbhSYxC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX33BF4cWj6Wkv
 tj0jNPFH3pW1mBrRHuoTMz/K+1bz9oQtQIIB1KOngXVkhnZiCZzQd8+0iu+dvH8GRM57NScqpob
 hninCSpbx1bhVu7+x6vU7vY8cZRswXIe3UMxE8RbvePNLIsa4GSyTbjG13MtbaZZ9bPg7qw5H1a
 kPVBrSqpMQp5qiSC667O2mYwCaLadDdfZIEpssU3P/FQ0v8RmKQRbrN9cm/lZVaKLlreL62NRnQ
 BSGn7ZEWxszh+60JzT2MnxU7RKkUiKNkxUfTQGCHU5MANLpYYmJACoBjkicgmsjAiEfvIOT+EPj
 7JMAfHoXFpVum6jV4FKIzcOy3Ir2rp+d6E2zNgtc3L29XyugPcpy+yok2Nnw0Yr0d5bomg/ktw1
 AG0+xy18gQW/C7frYJdAj7iedJIaN3E61IKvUcvAUhY6+V3rfPIkxVEO1cH7glclul2+OopyCa7
 J+kMXyeMCviiUfmzjlw==
X-Proofpoint-GUID: E8jj9cwEiV5y8uWqMYCnrYs4ORbhSYxC
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e6cfe cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17 a=NEAV23lmAAAA:8
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=lViJMyulAAAA:8
 a=XEQRnViFAAAA:8 a=EUspDBNiAAAA:8 a=L5febQR9TYft4Lm_7REA:9
 a=bBxd6f-gb0O0v-kibOvt:22 a=gb9IC-u5QvZuJU0a8fSk:22 a=1XHicvQM08eBGpD5cucn:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133735
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

releases.pagure.org is gone and upstream moved to GitHub, which has no
release tarballs. Fetch the r2-1-54 tag with git; its tree matches the
old release tarball (a GitHub tag archive would fail the src-uri-bad QA
check).

The tags use dashes (r2-1-54), which the git tag check cannot map to PV,
and the listings with dotted versions (Fedora) are behind a bot wall, so
mark the upstream version as unknown.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 00b9df8f34ab7f76a7ab6fb65168a5ec00f73b4e)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-support/mailcap/mailcap_2.1.54.bb | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/meta-oe/recipes-support/mailcap/mailcap_2.1.54.bb b/meta-oe/recipes-support/mailcap/mailcap_2.1.54.bb
index 8385b63543..af5839dd84 100644
--- a/meta-oe/recipes-support/mailcap/mailcap_2.1.54.bb
+++ b/meta-oe/recipes-support/mailcap/mailcap_2.1.54.bb
@@ -1,5 +1,5 @@
 SUMMARY = "Helper application and MIME type associations for file types"
-HOMEPAGE = "https://pagure.io/mailcap"
+HOMEPAGE = "https://github.com/InfrastructureServices/mailcap"
 DESCRIPTION = "The mailcap file is used by the metamail program. Metamail reads the \
 mailcap file to determine how it should display non-text or multimedia \
 material. Basically, mailcap associates a particular type of file \
@@ -16,9 +16,11 @@ SECTION = "System Environment/Base"
 LICENSE = "PD & MIT"
 LIC_FILES_CHKSUM = "file://COPYING;md5=8dce08227d135cfda1f19d4c0c6689de"
 
-SRC_URI = "https://releases.pagure.org/${BPN}/${BP}.tar.xz"
+SRC_URI = "git://github.com/InfrastructureServices/mailcap.git;protocol=https;branch=master;tag=r${@d.getVar('PV').replace('.', '-')}"
+SRCREV = "9699055a1b4dfb90f7594ee2e8dda705fa56d3b8"
 
-SRC_URI[sha256sum] = "9a4032202fc0d2b0858f41b167389a9cfe52ac24ec282e6479b90765319de113"
+# Release tags are r2-1-54, which the git tag check cannot map to PV
+UPSTREAM_VERSION_UNKNOWN = "1"
 
 inherit update-alternatives
 
-- 
2.55.0

