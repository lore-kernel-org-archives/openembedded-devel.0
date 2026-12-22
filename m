Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71280.1797931776671915964
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=CI7LN7iB;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=AC2biFjX;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BERM2023096
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Skzopu5ejiU
	oX18FwrR+deEL1gwP9c3urS5wIDQVAtM=; b=CI7LN7iBpu1r2WUjXGrhOuRDTr2
	t8G/LpzZJnpJ/GKZtzpgs70H04oX4jPCZBC6nrQz/0euR6IqNJEN02OKgIei108g
	NQ236buaF/CV3wjsBqsCYyxm4WGy4buX5i49TCMQphZXEdvwQjBIHZq1TjSK/5TH
	D5huKmvluMJX/ojHgJQCWYfp2I8bTk6D9FCY+3Bd8z+YH6G6LqcJvKiGvsRTqDXB
	Ot/M4YrqgmFXO+QGnqaAieES0RLNuJEFU6YutRpb1VoFMys1Y4QjtA3DZrnoA9H0
	5tXOlCcl7Gp9G2H+sooUTbBYPb78tTMqoiMoUOkYbjG1kTZGCWsQFD0j/Hw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvat57u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:35 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d6036854so1213707c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931775; x=1798536575; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Skzopu5ejiUoX18FwrR+deEL1gwP9c3urS5wIDQVAtM=;
        b=AC2biFjXWksrUcsF5cH5viJak5NRN5/aVa/YbG4J4LVe16Aqda8bPjV5LOsztpEzHz
         qZ8XEDsB75gTmfuxbjfQT3S0t5RBicgcL+az4AzSn9+U3suua4pNc/k5OImPv93nAoDj
         oumr1uaHTwGbTsfuMWftaSvVrzdt92rBQQa9o0c3BxJY828m7iKfRD/UkCBiuqOeXgFR
         egxi2aC5zfVdpvz+6u/qOUUCY86lioMDfKcrPJ7eWj+jYk6LcPptsV3zhtdox+9nOO+d
         R+nrSes/8Xs4fS3EZyiHekuixmxRKyOLuiRGoEVFSR6WNH63UyS3nFhXWKJJiC6CDhGI
         izcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931775; x=1798536575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Skzopu5ejiUoX18FwrR+deEL1gwP9c3urS5wIDQVAtM=;
        b=VDsveUbG1UbWSPoQ1EoYYgf57DgZO39IlhrmGdwZSV5Fl+Fw51vBg3AcdsdNMcfLI8
         irmzDRBJ6TkBhtsAso41j2p4NkEPzH1UPafTU6ku437gFQeUb7+vfJFYB/2M8tWOYoqz
         eCmRGdyIcjdCgYDk6BydqW6MrLEpnm6jCD+HB6pOtLXxiCRvrHn9cH1msBV+3mBVftg/
         q1jkmsx41xnDSnZqFUtPSBiPHDfSKojcxNNNbXTReFIetM8zbEvFmdFooHRGNQHgNH8H
         EW+yXWedeUypISkinB/aBHuMm0Fr32Ktj+QixpPt4GwWRlj8HZB/ektCG/l+Br9moCuJ
         ASVg==
X-Gm-Message-State: AB4q+uH9GdOlRSdVhQhfs2KNI5SY7J3ygDwOKAjM9bTrNbHfArfXedGk
	0M+QqSL83GzNiLOykf497KwmKoJOMz4qNBRpDK4rCdcSMrwe3IOeQAw2FKKjvpoIpXNsvUwutZZ
	pFe9aennYbRVcXRQLo4+OT/F9c57q5ayHDD5ctJUZEG1m2qxe+zEHdR6BGUTqTgjqeL9bHGkok9
	n/fWbhXJnAQYD+nK4KAXy6iQ==
X-Gm-Gg: AZFdTZeavSO8HASucEV1WerGlYKTSRbjQbQAmiO7/jevNFJ1Vd93p8OsRa/FrR/ZUaI
	NVkNcdJfqUAOOe9pvLCB3Ybe/UJ0KIhvGkQ4bLq4P+P295MZy3wiNqQJ9T5sbjQOZ9+iSXIKWc+
	fDHOCh8i7dR7rlDXTq0OCKGsV3xpobS7zKpE5EOfKbJ0PkaHPnXpZz4NRlkub9GIhRAuHKvghtU
	qDI/BAPc4Bva1MUygLCD28OKsK3pXAAx/N/Ok2pQtZFP6QUCloY2oQBwJQImyxkuKezDm62uyzP
	wyhR2DlO8Jmi4paaZbImi07p+n27wkkPIEG5DL0lp16g8+TTNVyofWnEpbOX7dpqFS8QwYiX70j
	IbMioIJiC8rktRzhktTSl1Qd1je+WIAjCVfVxziodtR9BaVpAxINTbXeRaldfIUzFE9ql3pvCLV
	8OsoRji1AFFl2auXQ=
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr1341206c88.9.1797931774759;
        Tue, 22 Dec 2026 01:29:34 -0800 (PST)
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr1341189c88.9.1797931774178;
        Tue, 22 Dec 2026 01:29:34 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.33
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:33 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-multimedia][PATCH 25/56] fswebcam: Fetch from codeberg
Date: Tue, 22 Dec 2026 14:58:21 +0530
Message-ID: <20261222092853.1254691-25-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a42ff cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=SXzkmgPmAAAA:8 a=NEAV23lmAAAA:8 a=l_iFJqHZ4iZBaGONHQIA:9
 a=vBUdepa8ALXHeOFLBtFW:22 a=EWLf6cg6Bh5aS0AxDgDu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXwxvLkKfdqqG0
 OVuVnCX4/iRTJ6ibC7e0BVDz6F1Re29DBG5rtWGp2CKRIEpMbrJjhs4HGl1Au2aPICpf9I4v75u
 COLXnLk4sHUIqXnHcqWOzDsRmZv38Ft5zbbbCJdN9EugelnSsplIF4J9INm0JRdTHAzOF2nC3o2
 VK3oC2cgfQ/F4L4+iWldULpWK2JEabDOj00eiLdDPR+A8rEnaelcOEQv7IAL1B0jvomyeQ9cb0r
 5r0fFGxcNqZJKE2F51maJLAJwl+FTBRB4PVndqIg0oNAmbGAuj/usSOu7mqOvgVXx0YIZjJCFQs
 pWg0buiYEpSEcqxYcqH3/6PJCX1Tq8p2s9ND6FdvpEck0AYIHVfZMMUtM/EdPJIU6bc0FZuDssQ
 rOuFZeRSdo3yqPhHtZ0CLMTWpRlrnUiNsUp/yk+p9uJL0/Jd0pQmcoCO8b8RTth/dIH8fX78CwX
 JdMx2E4pc57TKiHU0LQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX68L6ZLlyDTMe
 oaxi6GluHDRbeeL+40WrUSUF2KFSFPFnstQLVAUjTbokJQfFAuPIl/3P1kzzZr2885OzyScSWe5
 eRYi6jbF8h0rqkyw3hhH6S3rXMAs48k=
X-Proofpoint-GUID: BqxFsPYq8Vtzg7njTpEKRRphRK4SACQ1
X-Proofpoint-ORIG-GUID: BqxFsPYq8Vtzg7njTpEKRRphRK4SACQ1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134821
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The GitHub repository was replaced by a single commit pointing to
codeberg.org/fsphil/fswebcam, so its master branch and tags no longer
hold the recipe's SRCREV and a fetch without a mirror fails. Codeberg
has the same 20200725 tag.

Add an UPSTREAM_CHECK_GITTAGREGEX for the date tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 3cd745f563ee67f2e38aea00133e8a6f051d0db3)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../recipes-multimedia/fswebcam/fswebcam_20200725.bb          | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/meta-multimedia/recipes-multimedia/fswebcam/fswebcam_20200725.bb b/meta-multimedia/recipes-multimedia/fswebcam/fswebcam_20200725.bb
index bc4f324da5..fa0f5c3f23 100644
--- a/meta-multimedia/recipes-multimedia/fswebcam/fswebcam_20200725.bb
+++ b/meta-multimedia/recipes-multimedia/fswebcam/fswebcam_20200725.bb
@@ -15,9 +15,11 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=393a5ca445f6965873eca0259a17f833"
 
 DEPENDS = "gd"
 
-SRC_URI = "git://github.com/fsphil/fswebcam.git;protocol=https;branch=master;tag=${PV}"
+SRC_URI = "git://codeberg.org/fsphil/fswebcam.git;protocol=https;branch=master;tag=${PV}"
 SRCREV = "db35d4bbd336885a44f017ff142bc9523dbdce3c"
 
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+)$"
+
 # Compile gd with PACKAGECONFIG fontconfig for easier font selection
 RRECOMMENDS:${PN} = "ttf-dejavu-sans"
 
-- 
2.55.0

