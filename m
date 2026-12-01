Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5879.1796107503217896791
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Undxc97f;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=D+hTNkGy;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L9vg024667
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=DuTVXhRCGrW
	SWS4wVbdjKpVzgqkVq1hYvmoka/g9AWw=; b=Undxc97ftsG1r7dR6dA6V9qtb3k
	3u9LV7Icspwd+E8l4yRXYSDCnJoiLUMUoDiGpqNrhEALvMtQM7n//lLFeKriHZWO
	Ihh892ZqRxhcNKUYEaEqhesmZ4SOBZMbJjVV+JNQx0MHpr9E7YD1NCbRjcjOrJoE
	vfo0hMu5T9TtvfoxKnbGP4pT99CEbDWwkvncVTwXvibYhhAe2Owc3g7Ytpyz3Yx5
	rwGbdjdpCxLDUINKOWZknqUBn6ho9JrwtDtlGcDvNcIo5Jxv1+z4kpS79877PAde
	cPha0QQE6RuM1yCMniibHKC2STD2hTfpb/m/B5FAQ8rCTjhC75ojiROpknw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgt3vj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:01 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso11260875eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107501; x=1796712301; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DuTVXhRCGrWSWS4wVbdjKpVzgqkVq1hYvmoka/g9AWw=;
        b=D+hTNkGyqVgQhRXanpWu7hsk8Cz/itnSJSjPWuD8pHiH0orhfmZgILyKgeui1RJnXA
         tma7m6JwahEfVH0CFH/rvKOHxecok9jOUX1Nu7TVtqofc7hGVs/3MICgnsBHCIG3dKYg
         HpfQtJ8HAOA6yZTk5cDZ5jutSw0eoV+1uhmkGkhg/nIZICFQNqTAXhRyqD/knjW0Rvgi
         yqH+2ZIEtI5RetK50DblafETLcjgUcRTgUNunmrkwTFr/KCfECh75ZPmAatD+tqaV4nC
         OXNB1014YZ3EUXxKrut+L1NUZKOSDdVa7g7YBwas7RTt/3rstopZo9DhSevQkliff6A3
         HUNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107501; x=1796712301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DuTVXhRCGrWSWS4wVbdjKpVzgqkVq1hYvmoka/g9AWw=;
        b=QAqHIpbn1fwjcv5LrTFNTa1DLExP/AJMNl5kvc7D3k+qeIkkQ9KqAP/AEy3mkD5IEf
         8iZfj8AY0YIYzSpQe/u0A7kdkxZohHizhqH+/p9Il5zsDJUWdXdJ8wIFijEXAqepDCkX
         AfNsXTXQLx3JPdpN+lbli4MdDwt1/pGUd8TxycPLwyWf2ap1B79C8kXNjty8fsjGk6TN
         JTANcblovqZtK+Eiw662+g5hfeKh1qgxyflKLLEVJtr4nHOcVJwRC+E3hGGM9FiLm6K+
         i0rGVFzxrKCRazI7dyoavSdS4mfBzaoTyFVFfr6/E0nrk8YWmPVm94ZeYs5tZTbzV8Rr
         m5QQ==
X-Gm-Message-State: APuU4Z+yNzf8YqyYR/bcdEKZUTgNgCPhG+fO77RKJMxEBQKK2dAwXvQw
	zWdmGiRNCCUKxJ8RKSvkxHkZK4ei5PvEWqWyI8xfuL304yUTZvuo2VvbZ3OTGDKqME8eTqi5m1s
	6djqkRIbwUbnDSREaU916la2lMLIHZaTZQBsLHr0n5pz07WiUKQXPbCSGQ5pLN6wSpQSX8wNOvv
	JSAdGyyKr2i84qH0Im72MVWw==
X-Gm-Gg: AZFdTZfcli7nHimvqhw2+X+N+9O4Qwkxto7STTFkpmnQxCYks8x/9dMWsbqblXhkkcK
	9fcwUTrQY3AtDEKSBmfnSANxRXBIzbF61YMNt8NGroF9O9lA1FwSc/A4CNIGjUPigqssXMWPzV/
	uN+xciOCgpFuOsfMIxPN+h0Eg4FW/i38auPTshpR4QFBHfTPRf/hbpXers8FrSN0bHI26tmH8tw
	nK6KmijWav8/YBwpPCw8wUXyaV25uXFdnRZpjjg6N+pfnGD5NTa0QpqxikmNV83azfe6QrVaUVK
	Ck7Nm3IxQ//EYhLP5w/2Cz6nTGlmXIiUiQoXXJHHclWsSAVwtVVtx1QOnRavbJMIWTfFse6BDts
	/qMR3e2JbJ/taWPE+Xw5UDw3Zd1D7ugUFfJGhMrRw8+q9KDy50hqdEicqOkfY0W07FPVzJ+hbHb
	XskCHd
X-Received: by 2002:a05:693c:39cc:b0:386:48c1:6c5e with SMTP id 5a478bee46e88-38648c1719dmr32355727eec.37.1796107500739;
        Mon, 30 Nov 2026 22:45:00 -0800 (PST)
X-Received: by 2002:a05:693c:39cc:b0:386:48c1:6c5e with SMTP id 5a478bee46e88-38648c1719dmr32355703eec.37.1796107500243;
        Mon, 30 Nov 2026 22:45:00 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.59
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:45:00 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 30/45] imapfilter: upgrade 2.8.6 -> 2.8.7
Date: Tue,  1 Dec 2026 12:13:46 +0530
Message-ID: <20261201064402.3934788-30-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX3n0bP81q1y5H
 qKUET7GKTumXkVzbZe/oJ+D5BV8Gg6HZMxu4GsugECMLkYOOXjZratDH3EbNPftrRGFH+cn9nzs
 5xFcMxDKG4Vz5HJ8cXMoG5rCl6hzSz0w2juECBPY3iNj555QuvrNBKE4Q/1gDajk1ZS6s3XYBbo
 hrY7zCBNJBcThCWUxm/Qnynxi7gsKVn8qbZvHbhZcn59kW3EH8Z5IPMCjmH2D8gMmGc0o3EK6Ws
 KJTACsL1svrYvLycdv0UJ5QKtVE2xJASXIN/cPfdqEHHJ1Lqhpx64yi9vsT7YrTBACbHygG3Ky2
 6F1W9cbU25shQOtZEAM6KUU0VCCpVAcWdtyV8PeYx/5un7MiIdOhbmts1QOOGEZs6yK9ec7SjU6
 jgSKjP5iPLnv5ciWRTWpnd+4N3KxvuSRGpP03h+sPd0yLF/Xu9FbDj7vJrN080bfnJCUN767u6J
 04kB+kr38ilnY33OYyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX6z7gznh9fQMx
 4QNdZUAD6c7BRXtRoL3Dz/FgCKkE8Z70foX7R7k0Q5QwAZAyEf5bGP5afcQ+4sL3U73eCstEoSo
 knkQN4b/9oNCVw1GGy6mORSM46HBiTA=
X-Proofpoint-GUID: QQ6AZm-ku38W_EB7AIS-5gwiwTWD4sXZ
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e6ced cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=NEAV23lmAAAA:8 a=dho8BdzN42QA6hQmA8sA:9 a=scEy_gLbYbu1JhEsrz4S:22
 a=KuGfWhskl-Da4OfIp0J5:22
X-Proofpoint-ORIG-GUID: QQ6AZm-ku38W_EB7AIS-5gwiwTWD4sXZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133724
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- Fix buffer overflows and out-of-bounds reads when parsing malicious
  or malformed server responses
- Better handling of control characters in mailbox names in UTF-7
  and UTF-8 modes, plus other UTF-7/UTF-8 conversion fixes
- Fix truncation of long commands, NIL personal namespace handling
  and several memory leaks

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit a8ca9178a2ea2a2195ec7797c926fcc331e1592d)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../imapfilter/{imapfilter_2.8.6.bb => imapfilter_2.8.7.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/imapfilter/{imapfilter_2.8.6.bb => imapfilter_2.8.7.bb} (91%)

diff --git a/meta-oe/recipes-support/imapfilter/imapfilter_2.8.6.bb b/meta-oe/recipes-support/imapfilter/imapfilter_2.8.7.bb
similarity index 91%
rename from meta-oe/recipes-support/imapfilter/imapfilter_2.8.6.bb
rename to meta-oe/recipes-support/imapfilter/imapfilter_2.8.7.bb
index 6485316a23..2f533474c2 100644
--- a/meta-oe/recipes-support/imapfilter/imapfilter_2.8.6.bb
+++ b/meta-oe/recipes-support/imapfilter/imapfilter_2.8.7.bb
@@ -2,7 +2,7 @@ SUMMARY = "IMAPFilter is a mail filtering utility that processes mailboxes based
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=c9e8d74e78283c6319317d3cb15eded4"
 
-SRCREV = "e9a00548a6d56030b99ffde2985c4af32cb8aff7"
+SRCREV = "89be8b401fe41222d05fd8899a5103869a51e713"
 SRC_URI = "git://github.com/lefcha/imapfilter;protocol=https;branch=master;tag=v${PV} \
            file://ldflags.patch \
 "
-- 
2.55.0

