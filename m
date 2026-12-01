Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5865.1796107472947457281
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=WVu/OhBU;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Gof5j8eR;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LRwi1946693
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=R9Uc/IWuIOl
	FnWRe3elG5XaE5Dyha7TJtk+zpFRrGCI=; b=WVu/OhBU16RzM3q4SUmDlZal+mz
	OuWvuYQh0i/Ki9OztbU3vTFgXaTM119rwS57MGSEK8MMcO+3f/wxmlZuyYQIjYFD
	lQ/HHvcGuv4zdir13X2O+8pP76lroGepBJrcISOa37/066wz2ug4nkIvwsbK3bsh
	CKg1FD8YUtvK3uAaj3BpFBhxy+4azhfAmzyL4X1z0j5lQuQcsBwfe3SmMjwBEkL6
	cCzcDzaiET689fraTgRJBT52pS4FDk3i4x0MK6zlAiY9AqGlP7rbAYodfZNylvcw
	HaIlP9hThRzcUTdMqh/CSoFBAshcnHATEEcEkPiWnx57xdwoOTqAvZaQPxw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphtwwe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:31 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386b8624cf7so6174086eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107470; x=1796712270; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R9Uc/IWuIOlFnWRe3elG5XaE5Dyha7TJtk+zpFRrGCI=;
        b=Gof5j8eRrH6WXQFgV048TRBSJI46Mb9VcS6jNNekFvgJypAGMKCtcCwuaEEkIRf1+y
         pR0aVVu1C5Bd6OvTMNFw2G5K7XrkgKGofHkravQ0uzt9xlyETC087JQsICdiid8DonqR
         0Fb3geQmRs4jJ9K7O9GXTRpgI7Pb1Vuo1CCr+Lkn1nxptVYDfjI5bjf8IGwTEfQPrjLv
         BnK9rwfDL1NKuN4RJzEYL4t86pqS1knp35UxEC17jMQDJeBVCY0jbHjsB5J1P+7sfBud
         yhCa9BwkGwmrm0yHabl/GbcnarF6sH5ReygB2BMooar7cB8NeaoYw6mIv80rZn+rT8iV
         QlLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107470; x=1796712270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=R9Uc/IWuIOlFnWRe3elG5XaE5Dyha7TJtk+zpFRrGCI=;
        b=cixipFf4ILTRFpXHVTygrUvfSUqI/svRynz6uh1kGM2SA6Wpo22Rhu0sL9Kqmi+pqe
         pgvqTM04FoNuzlMr+pDwFcBoK9LBOacf4HS7rbihb6GFOam+7+BO6Tab7SDH7WIuNtNj
         UW2dQ9936jxQ6xO77De26rLbYdbSHlmWXHefGK6ohgFMpeVfvqzj1TQW66NkTLS+eJA/
         9vGXAFIUdcX7o/5+a2RWsfFhVYaMVGRY77urHeb3Ew6BrT3YhEPxch/nBSdYEy6lREZV
         UFnSfOl4dtnP5FdOqSi3ILFP8wnfxnDJS1aL8H3payUBammWmiuPss0DRk5giOmBFZa4
         PjAg==
X-Gm-Message-State: APuU4Z9KSel9xL3uFXeArVSD27HX4WaE1tYeJx0iW3lrKWsGZQwCZNQd
	FVOHUt/jOcN/29Q6qrQTONVEqmbPUm9hIM0Gild6h3RtU2SDswcYSuQZm4KoX8F+36Jh64Dv326
	0+fQOybstePUEuS4MwVYsIv+5oKGj4M2Cg1OFgjQsqUyJWR49PHXtXV1oOd1Y7LLc45Oj/+YuMx
	DoaqgnU5ZT8JPN0rsULtIYRg==
X-Gm-Gg: AZFdTZemhMlL0tCagrkauI1zReEl9T1Jqmhpw1ZSthGJWMAhfEnP+iLYYhF4DmLJ37y
	1V85VllVmDT/TDgJKhTcEMjMo774FgImSMiIANNt2/nopBuYf/Yb9TZ7Ahs7ZQm4Bo7qqhclM6u
	UMNmNdcX06JrlNscVn8ls+CFhSJ0zGljb0ktbFYG95AVC7/a9RT08l+Zrfa9gqhbVZ70WdExjhJ
	Cdcjns+uWj5O3JK0CEytF30Hs6BD/mAcHcKPGoqgd2dt1phh0OzjmFR/M764WZVSNVnAKWwxAhZ
	2ZwKwLh8DoKh8FaDtzWgcqV6loL6YRZ0IKd1ryVqZfcuxeZKmpGy0lbVgudTITEtHQxXhVUmbWv
	xw7K1DItIfgpNMQFsrthD1g1ylsgYHwONz1dTTYD5bFqFkfXQca49/p8zB9HTwbFF4BT75rjtcy
	jIVzMZ
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr28684914eec.37.1796107470493;
        Mon, 30 Nov 2026 22:44:30 -0800 (PST)
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr28684891eec.37.1796107469933;
        Mon, 30 Nov 2026 22:44:29 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.28
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:29 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-filesystems][PATCH 12/45] owfs: Register systemd services on the server packages
Date: Tue,  1 Dec 2026 12:13:28 +0530
Message-ID: <20261201064402.3934788-12-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e6ccf cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=It5gjs9_Efxq6v_ha6EA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: hSjqReqcM5xF-6-I3s3vukMnmHc91d8G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfXyaiQTkBXhiLT
 C+k8JY2RNB6BGzViVQB+RnA9lC2DwfSsxa5tJBHiWcvyvfifSDtjLdCLWNWs5OCrM8YpofGjNxF
 BNkE1RGo240DMJh8ie8Y7UDXlJWScv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX9ZHdixReoTwN
 NCXFPu/uHjzf0tKDPQbUYs324k4+laaxUHBETwZGIAg6z+oomAKgxTW6xCuDYvYfWpa/Uhd2KLd
 ewCfzBeyKHnCi0PZbi98Lwdr4xUox0tyq8QFL1/W+dHVCxhZ78UHBL0e1Dl0OVy0rU74/vlCdPY
 GL1/F9r9Kf9bcNGP0V2TB4CmJz/wbBd+WtOOyE9vdq6/4sC4ApQDsEVlGzSkqP8EB4a7JDEUrET
 AM+fCiTYvivu5kXb2FNTsFNcAY/mmwi3PlyETRpQQVfF4fDHnaQ7oxZHJNS9tprPcATkaVH6AhP
 PXYXPPMzHpzpTEAJWvt0AWLpFytNBY3g7aPhgwG0rIZPOSIOzEBA0AOm51h9VrkcT502xgurQ14
 cAFNP9JBTlS//D7TqQefvfTRFmob6cNrzoxVAPhhfpoUKfdf5aax9MFwxdX4Qa9KGvH5zJ0j9Yq
 Gbi+jnWma87+qKLP+Ag==
X-Proofpoint-ORIG-GUID: hSjqReqcM5xF-6-I3s3vukMnmHc91d8G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133706
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The services were set on ${PN}-owftpd, ${PN}-owhttpd and ${PN}-owserver,
but the packages are named owftpd, owhttpd and owserver, and they were
not in SYSTEMD_PACKAGES either, so only owfs.service was enabled.

Use the real package names and add them to SYSTEMD_PACKAGES. Keep the
anonymous FTP server owftpd disabled by default, matching the initscripts
which are only installed for owhttpd and owserver.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 973f1eb6b00703da567efe5b46f22deb47eda093)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-filesystems/recipes-filesystems/owfs/owfs_3.2p4.bb | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/meta-filesystems/recipes-filesystems/owfs/owfs_3.2p4.bb b/meta-filesystems/recipes-filesystems/owfs/owfs_3.2p4.bb
index 94379939de..2df7acb36d 100644
--- a/meta-filesystems/recipes-filesystems/owfs/owfs_3.2p4.bb
+++ b/meta-filesystems/recipes-filesystems/owfs/owfs_3.2p4.bb
@@ -73,7 +73,9 @@ INITSCRIPT_NAME:owhttpd = "owhttpd"
 INITSCRIPT_PARAMS:owserver = "defaults 20"
 INITSCRIPT_PARAMS:owhttpd = "defaults 21"
 
+SYSTEMD_PACKAGES = "${PN} owftpd owhttpd owserver"
 SYSTEMD_SERVICE:${PN} = "owfs.service"
-SYSTEMD_SERVICE:${PN}-owftpd = "owftpd.service"
-SYSTEMD_SERVICE:${PN}-owhttpd = "owhttpd.service"
-SYSTEMD_SERVICE:${PN}-owserver = "owserver.service owserver.socket"
+SYSTEMD_SERVICE:owftpd = "owftpd.service"
+SYSTEMD_AUTO_ENABLE:owftpd = "disable"
+SYSTEMD_SERVICE:owhttpd = "owhttpd.service"
+SYSTEMD_SERVICE:owserver = "owserver.service owserver.socket"
-- 
2.55.0

