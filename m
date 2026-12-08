Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6919.1796713171417182179
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:59:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=bROzu0tJ;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=CN0Kn3zD;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85x9YJ1299621
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 06:59:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JxILK9ciQEA
	is2/+6it9jGvHRR99JmKNMpSo3gYDmgo=; b=bROzu0tJzlRHXSjirs1JVWglvfA
	owS9dL5X3G344eggouh5FQm9I4K+vtbqGphHjGEYQFkfL/76Ru+q9TnnS+JGWB/f
	8f4IjZ+QjTkcmyV/wIuxv6W+ojbH4t5Zm7HHjY44/Ye7bzgSVzcMY7CU+dSZMSbn
	IRU46iwLfGhDAMAcUJRwyoXo4nMNJ+v+NfdIa8Amkw5FpwACfcwXUCFDOhFjBLGQ
	5gyRX/82vNLD20+bkYgL5Sp6PxfTrLhYjiwyctCqDYZTAgL5g7qlQKHV/NVB2Ls+
	PpyhhOg83GAzlXVCutWft3oaBMeXaQSuK3bbxeAQbsHx+ZWWDrnVqNYtqPg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewcj9k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:31 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so13827557c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 22:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796713170; x=1797317970; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JxILK9ciQEAis2/+6it9jGvHRR99JmKNMpSo3gYDmgo=;
        b=CN0Kn3zDnAPkO4mVrdoG4oeJ0nuMijtlICGdhmXkOCdYHB2IfWIee+6dKaP97ZtXyu
         +u5dG2zTMdYCfv6D61Mte0j0o5Ep2W0guGZsOVSoGRmGFhyjQP7E2rQvIOqyGbE7nCpq
         9MrczHM0sNUtwFumG9ce0yCy7lT9OXhCmqVV3vJXrDUypY6UF+fHUeUdaLj2mcpUFWBI
         TnAcbHerEa6zPqQGAlHFn6zKPFfgsxo/c2OAP7LTzYCZRQPxvgRWcHlhm0fNTQGOgLA4
         kTFOXe2KVWksLAbLzcrB2U8JULN6AW9eHb4TXrIrTkkVH9QSFbY5r2rMEfJqmcMNVM7Q
         LWyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713170; x=1797317970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JxILK9ciQEAis2/+6it9jGvHRR99JmKNMpSo3gYDmgo=;
        b=vPDk3UuiLtzlqm0In/43XYnvkzQs1DqtTtGN3/q4KGbP1zz+cHwPAVvG3+zocVoAs3
         FcyKMI7EmHJXK0lDFCSxKaHWt2jSScDF903+urZ7n5woaav6dTB/1hSYPMq0vFgznRLB
         K28WaIA8PAEzseOEUGC054CnCT2hUFtIEHvMQOkSu05KNUH9byu1sg4cipUMxssU1FA/
         8U6skZz3KnH8LG2L9jVnWPt+efB53BxXceZRBQqtkgWvFAHycYqvVB23dIlJlkl+xvaU
         t9YF9zceCWSOn62BPv8zJVgFnKvwVvq35ddbzDSfUI539udGoJ1OISlfkB+XFkLGUmrf
         YU0w==
X-Gm-Message-State: APuU4Z+X3yDuNvYX+xyNe6TyU6ui6lRgNw/A/QWg9Afnman1hblMp5Lz
	NMquh0UBsLVRmt/WfuUverdd1zRGvfPgAOSH4+GOy7e4M478qtKMYXwpPz2wYleJMQ0OCQmD5u1
	cjpT8rpFaKXJ9KEZ6/CrGsjq13ZpFEaGZk0h1u2YCu0GJX8bQ2N1kDIM13gXK25SSY/J+99qTDN
	9fkwp76bSBS3dL5OkLCyjjgQ==
X-Gm-Gg: AZFdTZfTMkD8sJ+9nVtqKi8elRTz8A+G+Lk+k1TKkuqoUff26eNCcc9a5SaXws3INqh
	OlgjFp08AF/baH6AjvRRK1BsiBFxYr2UJJJWWNnKTeSAgIpaOZ3/q68WJwEvCGYA/CBlkeR5EFY
	or+GPS2oFhJGNV+GqWaZEhnzu65i0vo3Jt7bIG7NTZrdouVorV8fLKkiQbiiukJv4fsJZ6h9DD7
	OW76jKRm2LH7gsLQTabBICLCZMbEj300j6YqhaAIwbnh4nKLQEJnhP8gmh9VjS7ueyvJlvFX8Ev
	xl8mzSdOyKMZAPiv0h1m8EeoFeEXCnyhA7GoXnn0CUUdXLf82G9K5JWJikq5U/gtHV7XXyy690O
	/OZ/y3GmUzV2xv+3+uB7bc5+dFkVBUycWy+1S95CEGZg/C+FxT13vm2m0IkyALd4Czh7nXXBNE7
	ifhAe9
X-Received: by 2002:a05:7023:e4f:20b0:1b5:d5fc:eed6 with SMTP id a92af1059eb24-1b5d7108a88mr13261530c88.28.1796713170329;
        Mon, 07 Dec 2026 22:59:30 -0800 (PST)
X-Received: by 2002:a05:7023:e4f:20b0:1b5:d5fc:eed6 with SMTP id a92af1059eb24-1b5d7108a88mr13261518c88.28.1796713169804;
        Mon, 07 Dec 2026 22:59:29 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm42483998c88.6.2026.12.07.22.59.28
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:59:29 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [oe][scarthgap][meta-oe][PATCH 8/9] ttf-google-fira: disable git LFS fetching
Date: Tue,  8 Dec 2026 12:29:11 +0530
Message-ID: <20261208065913.3464820-8-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
References: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXzLCB0El7LkPz
 VfBSqxrSI7U2HHU8yKasGAooe5ycV4abB/R5oPDBAfpEeHnME+UEGTRCa2j+7w7huXJ8ASuYw7V
 UuQHbzWdGKWCEY5ujERq7zqfi2kHeCYUSB1YeFv0+LRcVRlZpga6f0VcTOf1oDP2CDTDAPlcGAY
 rGQ6s19rf1tzOfPh8bbDIUJ8Nh+3hYA78ensXM8saHuabCJcZCti1zZTrGZnQFJpfOkoZKRwy/s
 s/yJUY6zgmsJCHZswNIchUuUvOzvutUyATl7YgpsVR4tuy1CBVhCW91qT+secb53T/kYr0BUg0c
 K2bV4ObUfXMsfCRt5KnP06yj9Dainbie3Xgrka0mbZegN8D5GV3+93RDtD5TCtrW3iKFFUWvkZ5
 I28gSzhQK9ctwZFsP7+HzJ724uxdFs+UbxNPIiBZWZPLTjbeOQhuA/jFVttoam+JPNtFH+FP9W4
 ywnoZcYdb8/yhLaOHNA==
X-Proofpoint-ORIG-GUID: 41fh2NNVv--CpBuNaCZk3VnnTPe8IlYH
X-Proofpoint-GUID: 41fh2NNVv--CpBuNaCZk3VnnTPe8IlYH
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b17aad3 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=NEAV23lmAAAA:8 a=6eumNDdyU6ien7pTT-oA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXwWKKvlAufWBk
 cJpCQ4DPTuJnC1si+VPkX41Dm62juglJtggKP/xyqt3R6SmjX3odDy9qWd6GSw2TBimXuC3VvYp
 rkyz09vwfxMRliSIljqjHBiJmxn4zkE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080025
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134219
Content-Type: text/plain; charset="utf-8"

From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>

The google/fonts repository declares LFS content in .gitattributes
(*.db filter=lfs). On hosts without git-lfs, do_fetch then fails:

  git: 'lfs' is not a git command.

None of the packaged Fira fonts are stored in LFS, so set lfs=0.

Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb b/meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb
index d618607496..5cc4968ec5 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb
@@ -17,11 +17,11 @@ SRCREV_firasans = "701bd391b1a4b3238de193a8523009ecef1be42c"
 SRCREV_firasanscondensed = "701bd391b1a4b3238de193a8523009ecef1be42c"
 SRCREV_firasansextracondensed = "701bd391b1a4b3238de193a8523009ecef1be42c"
 
-SRC_URI = "git://github.com/google/fonts.git;protocol=https;branch=main;subpath=ofl/firamono;name=firamono \
-           git://github.com/google/fonts.git;protocol=https;branch=main;subpath=ofl/firacode;name=firacode \
-           git://github.com/google/fonts.git;protocol=https;branch=main;subpath=ofl/firasans;name=firasans \
-           git://github.com/google/fonts.git;protocol=https;branch=main;subpath=ofl/firasanscondensed;name=firasanscondensed \
-           git://github.com/google/fonts.git;protocol=https;branch=main;subpath=ofl/firasansextracondensed;name=firasansextracondensed"
+SRC_URI = "git://github.com/google/fonts.git;protocol=https;branch=main;lfs=0;subpath=ofl/firamono;name=firamono \
+           git://github.com/google/fonts.git;protocol=https;branch=main;lfs=0;subpath=ofl/firacode;name=firacode \
+           git://github.com/google/fonts.git;protocol=https;branch=main;lfs=0;subpath=ofl/firasans;name=firasans \
+           git://github.com/google/fonts.git;protocol=https;branch=main;lfs=0;subpath=ofl/firasanscondensed;name=firasanscondensed \
+           git://github.com/google/fonts.git;protocol=https;branch=main;lfs=0;subpath=ofl/firasansextracondensed;name=firasansextracondensed"
 
 S = "${WORKDIR}"
 
-- 
2.55.0

