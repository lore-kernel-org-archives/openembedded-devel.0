Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71909.1797931750136291656
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=ib6vha87;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=NYdPoWZ2;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BOvW010772
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gH5j7esecHj
	ZN2v1h3i4E6mHyh0SamPTEB6E/qbBNow=; b=ib6vha87OzK6ok7S8j2Z1IgcJix
	WchLsD538NeONLAi439OhA6wOIkIZ4HYwaE+eTwgkDy6dIBJIZ7VFamKwwQD5uwB
	0yVtydeDEumeyzrah7leoUfemNgn+NiDB9LKjlVOkdXocMuQD7nN9A5iZaedC3UE
	s+b1C7vmJ/mLGbVA5hVvMPPgV1pyayPN8Te6bOBd3jFz8wsL+zO0ZDZSiJk2l79a
	zKPJR9MwdHaNQXGWunWDkcHXh4Z2xHfHZIRNBslLEQC92Kqocf67TxXt172/CLW8
	vqVug3HOULVuTecguniMlczbBXmGjAgsER79PXSN4ypRopalPYgiR/xNUHg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pkqde-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:09 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38abcd4209eso1000176eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931749; x=1798536549; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gH5j7esecHjZN2v1h3i4E6mHyh0SamPTEB6E/qbBNow=;
        b=NYdPoWZ2SBOJMl5+VbrWuO3mMnydWl99E007VcGsHUJk9NcaU2Dlci+zR7N3E4INFw
         PYik2SO4XMEVTibtYlo9rgXD17+BBEucJH+5tqtg+nozqwHkPwk2axvL1NteYMMk69T+
         M0+cShxbS/qX19BkeVymF6NX28+oz4Pjh4bX8APRzXyUqDQFuFMTq9r3pCKfmmGnkwOA
         2vAQDODhTGmGcUkEmMZEf+fE0kx0q+4jIh/kJzf5GiDX9ipm1iuGh2MF3kZlwSrFd6J2
         ytwmOOWQdLDCjqzO+5J3q/W2gh/NRki8q6Lrlr5bEAjC+A2n831wjkZkvkyP1I5rY2Wb
         eh/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931749; x=1798536549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gH5j7esecHjZN2v1h3i4E6mHyh0SamPTEB6E/qbBNow=;
        b=kmZWHft3ma4g/+ehttcxm1v+aJwupqYrG/B28+BjBIoSjl2ntZuabSGD3qHHAA8LX3
         0q29IKJmPsxXPmgEVCZEr7CGrFfN0AQC4sf86fsdZ6EbV/6b+J12orvhNgtz5/v31Pca
         PBCmThQu37OublBDedl+XCvSxG0sqUuXXnxFyCBBdAcFwZyN0Q5kgfmpbS4rile3Hvi6
         ogagg0IuXEhwF/ibixGc5xhSI5Np9hQZruVU2taTqgBxPvMPcwfndxoib8p/azzYzdWi
         7WtLUsYLFL3dvAmu8kZ+FWCOxiAxXQ5cyAFYDvS5QT0tsBPKFe4A9W/+BXUl9sMXumEH
         QIog==
X-Gm-Message-State: AB4q+uEg9GS1qzC/SOkE+wOa9w0icZl0Eqyw7Ly3KhB8c1bTojuu1HrS
	7ar79C0Hh2e+62H5bIS1OASR/1L3gxXJyCmTXRd/MxIrDejyBli5wvVbsSjsmLOQ2pmzsR9HyC7
	hzs/xNasHYIAq4UEA3QMw1W90MtgBqbOB/Xfsl2h5AEU4rVt2EG1UUqdtGfY10hDMEU1mgzhKEd
	wGyQLwNt8bs4jLCRjoxAUwWA==
X-Gm-Gg: AZFdTZezgKxAPTV8ZsFuC0ZgDckfN++Qgfi2SP0z8Es8QBve0k6Ud6qQ4zvD+71qOgM
	J4oM8akwDuMFQfCQYKW2hRfVo2/81NSeUJYJhRtDbvkzgC8aF2v3T3qF0a+tQEESengrY6Bulyy
	LiU+XrABwixKTUYcBypw5EnfGFtj/bCYJF3qIezYaOeh4XapeGbhUGWacbGCYWLOluRMKLTjMDW
	RGxYw1UeB9OBUkC1vg0qTehuW/6lCCw/ui9r5DNh4SoT3cKFZJHcJtZ4f7WoZGZ/3YGpOtuGQz+
	kRWqyg/D4OWCJVmieZoD9OEoVKhj3GWxlRb732Z52aP0XddfA5LQrkSk14hqBb6soDpkHi4gvLq
	3+dxf3NnmfIIGaiykStEqhbqvpH8YSJmxd+zGkXVWEOnAJJgL+AZnqpFVQnZiYU89AW8HB9/RRL
	7/2v0//KTsurkTXhY=
X-Received: by 2002:a05:701a:cc4b:10b0:1b5:1a6c:af64 with SMTP id a92af1059eb24-1c9b8186185mr1400630c88.17.1797931748780;
        Tue, 22 Dec 2026 01:29:08 -0800 (PST)
X-Received: by 2002:a05:701a:cc4b:10b0:1b5:1a6c:af64 with SMTP id a92af1059eb24-1c9b8186185mr1400618c88.17.1797931748179;
        Tue, 22 Dec 2026 01:29:08 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.06
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:07 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 08/56] log4c: Fix LICENSE to LGPL-2.1-only
Date: Tue, 22 Dec 2026 14:58:04 +0530
Message-ID: <20261222092853.1254691-8-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b2a42e5 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=FP58Ms26AAAA:8
 a=EUspDBNiAAAA:8 a=EkRPpJEQ_bqSyB9UgyMA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXwqm2eLIFga8Z
 U6XPq48OGNnafatlLDeEXsovcARhD45OJUtxfxCo7AVpG5jttOnlkmq3pi5qszIzOGQkG7fLbES
 s29x6d1arB8A2d2i/GX6CDoomX8/VMc=
X-Proofpoint-GUID: kai82oSV8_wHJ26KtMqaY7_Ck-LZMJU_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX5RaftimyDejX
 Fx3KpRprbvwpEOCsj46iGZTA7WFZgSxRMz1sxtXD022YC1TfwVLGVzEqmbpDAGYstRmxi/AjoqL
 8ytMTYAhfsPcSzSicFSfeYpe5qjroSmjVMNWpGjnGkMBm147T3XyY/bESUgWtsW0fL/JNfkTjmj
 GTgQa2pbbODPkbMCFAO52lskxmNMO+idqnaL3IgVpo2f5R0iE7pskJ/wdzDRmAFFd3te/IaOdZE
 PHL1LgikGRKkl/L/BIZVWrdIZ2Q7mq19V8ydSkp4bJIRksOPLmOOfL4hyeEmll7NH/Map+8tnRV
 f/YUUnuEPAP1SUsCrlNl86btRoGynQ+/viWraASkYp4E0tJWWGT0iLuN2he+ykCZJBJKd/8r560
 9XFoP8RXNZgeMGsyJGkPV5e4DmfLwZj+IlvLr0/FKnagwg5Yxm+BkvRvwSrv7FS2WEee8agN+sw
 yggJ4WMYVJ1EGIG1WLg==
X-Proofpoint-ORIG-GUID: kai82oSV8_wHJ26KtMqaY7_Ck-LZMJU_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134804
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

README states the libraries are under the GNU LGPL and COPYING is the
LGPL-2.1 text, without an 'or later' grant.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 7946fcae2abe8b59fa17fda798451ab66a75ee7c)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-support/log4c/log4c_1.2.4.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-support/log4c/log4c_1.2.4.bb b/meta-oe/recipes-support/log4c/log4c_1.2.4.bb
index eca800dc5e..945338f8d0 100644
--- a/meta-oe/recipes-support/log4c/log4c_1.2.4.bb
+++ b/meta-oe/recipes-support/log4c/log4c_1.2.4.bb
@@ -1,6 +1,6 @@
 SUMMARY = "Log4c is a C library for flexible logging to files, syslog and other destinations"
 HOMEPAGE = "http://log4c.sourceforge.net"
-LICENSE = "LGPL-2.0-only"
+LICENSE = "LGPL-2.1-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=4fbd65380cdd255951079008b364516c"
 
 SRC_URI = "${SOURCEFORGE_MIRROR}/${BPN}/${BP}.tar.gz \
-- 
2.55.0

