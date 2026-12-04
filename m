Received: from mx0a-000eb902.pphosted.com (mx0a-000eb902.pphosted.com [205.220.165.212])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2791.1796406281052094987
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 09:44:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@garmin.com header.s=pps1 header.b=PJtmg1ba;
 dkim=pass header.i=@garmin.com header.s=selector2 header.b=c2wDBdtC;
 spf=pass (domain: garmin.com, ip: 205.220.165.212, mailfrom: prvs=7798d92f63=colin.mcallister@garmin.com)
Received: from pps.filterd (m0220295.ppops.net [127.0.0.1])
	by mx0a-000eb902.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4Ejm6l3374939;
	Fri, 4 Dec 2026 11:44:40 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garmin.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps1; bh=zIYFTY2UzvS1F5ShcCcw0gGvFkn
	4lFJ0+hRSSoRzJEo=; b=PJtmg1baMWkwca5DwHT0sIdz4NvD7fI4gYEExPhP+gd
	Pb1HJ7irWYsjqsemTgFUAVTpG5JkXr1UYotOCU/YIXc/13W/RBnNq1XBhQikqgPe
	GO/EcUjD67OMyymbqbr7NAdjjt7lDDajzJLLr5drj9IBFjO6QwslHuCMLsD4uDNe
	rcOzDETPk6Y/HdSaEnlE5o/90x5bUPxkvbR4BEKF5UCGoxlH7M2+TiMLJ5yugAp7
	r1RRZ0S/bCdco2twkmd5ndXxvNFKd8acQ/DJhl6Il9kA3uYVdoym24oyI3L++uSX
	F8dOb8wZwWchRsQai1yFMlbJoqdxmIvxYCRh4wJXa8g==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11020081.outbound.protection.outlook.com [52.101.56.81])
	by mx0a-000eb902.pphosted.com (PPS) with ESMTPS id 4jbq92hhvk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:44:39 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fgpkPO/0xwLnZvwPw3wXhbBr/wa0AnKMooy2/f/OnJxFutKN+eNeM3EYCPj4q/Twsw10iUjv8i+xIye9FMFThgYAAsdxR8ddlzEjfKgbLJoK+lr6BBsdNuWdphHojht0yP/zojYZEbxNrPTihXYzGVcVCWdyjCFONjKoFPBEDJsiAtlGxwrmb+7dYM9myExSKSrXTNTkcLQHPJzV/KrruKXtaKBn790M1/TMTca5/6KU1bBmVo/uIYFgSLsCAdjYAYwrd7VKdRUehw+zP/0VU+EeMxEbqKArX/WDG5YSXTjtAeOEPN19x5ok4GrnGTDWQHljrjREKVQCEA88HttXRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zIYFTY2UzvS1F5ShcCcw0gGvFkn4lFJ0+hRSSoRzJEo=;
 b=g7hovvzmZ9MZ54chLcHaLLNL+nUY/HKNgCMUqiiT2jMRkoiqPXYFUtwuB9tgSov9BeXARBKFlaVwIN4Ysg4P4m/YRbCy9FgZpnMEuK1P817sJTjJQx3/PipRl/XFBLzMFHcf2shxZMy7qwFjnoR/ubVJH9Q0Ep2QuxJ5yCqw15tHrSycGMUNAmdx2Jt8TaWkLrXGMcko9HhAs6liMVi3B/1dBGlXfdgNT5mBgLpo2hdSc6yKVzDuLeI2LP/JtZEsuHLiwTH/BM7MEc/lXUGynQBFv+e7PE3Jp7yuqNYA0Tr4Aavhm5M9C1HHqIwvcmfsPAobhFffSp/TCH1f3hp2EQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 204.77.163.244) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=garmin.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=garmin.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garmin.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zIYFTY2UzvS1F5ShcCcw0gGvFkn4lFJ0+hRSSoRzJEo=;
 b=c2wDBdtCKZh0ptaWnR50q9OgLU88v5tmywORQ10J8BAdV/TUrrM+GYb3UcK7cpX7n2fNax/XSZwnaZpk09i7MsCXth7qSzZkJmc9C2dr9kYHS2vxfHOMNUzv+nVA/JGCx9Fjl8cGWIrWhQQ7h6uKg8EahT1st/QWGS7QQ2PMaKKFXg4kNJnEYKrp2OOMjef5Fm2kL66ZvCS9wyBbjvEXWbS2tDeCM1wfDGieBNC0WRbVWp1EybUDQQBolrnVSy6SJStXoyA72VIuNd9TbbED6kQ+TIWaask6/hlbVdcvaJBwcEIRUl/+e1TU2n5izPY+lAA/8kInoiUFRunJ/xwu2g==
Received: from CH2PR04CA0016.namprd04.prod.outlook.com (2603:10b6:610:52::26)
 by SA2PR04MB7660.namprd04.prod.outlook.com (2603:10b6:806:147::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 17:44:36 +0000
Received: from CH7PEPF0000001A.namprd21.prod.outlook.com
 (2603:10b6:610:52:cafe::8e) by CH2PR04CA0016.outlook.office365.com
 (2603:10b6:610:52::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 17:44:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 204.77.163.244) smtp.mailfrom=garmin.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=garmin.com;
Received-SPF: Pass (protection.outlook.com: domain of garmin.com designates
 204.77.163.244 as permitted sender) receiver=protection.outlook.com;
 client-ip=204.77.163.244; helo=edgetransport.garmin.com; pr=C
Received: from edgetransport.garmin.com (204.77.163.244) by
 CH7PEPF0000001A.mail.protection.outlook.com (10.167.244.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Fri, 4 Dec 2026 17:44:35 +0000
Received: from cv1wpa-exse02.ad.garmin.com (10.5.221.23) by cv1wpa-edge3
 (10.60.4.253) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 11:44:44 -0600
Received: from KC3WPA-EXSE03.ad.garmin.com (10.65.32.86) by
 cv1wpa-exse02.ad.garmin.com (10.5.221.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 11:44:34 -0600
Received: from ola-jnrkg73.ad.garmin.com (10.5.209.17) by smtp.garmin.com
 (10.65.32.86) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 09:44:34 -0800
From: "Colin McAllister" <colin.mcallister@garmin.com>
To: <openembedded-devel@lists.openembedded.org>
CC: Gyorgy Sarvari <skandigraun@gmail.com>, Khem Raj <raj.khem@gmail.com>,
        Colin Pinnell McAllister <colin.mcallister@garmin.com>
Subject: [meta-webserver][kirkstone][PATCH] nginx: set CVE_PRODUCT
Date: Fri, 4 Dec 2026 11:44:31 -0600
Message-ID: <20261204174432.905976-1-colin.mcallister@garmin.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001A:EE_|SA2PR04MB7660:EE_
X-MS-Office365-Filtering-Correlation-Id: 6909032e-da4a-461f-2fc4-08df522e4316
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|10067099003|56012099006|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: d7IGp2comhv7nYgHgPl9b8y13cVEBkeWKCbUmUOzmXHz+xl82v8t4c3F23wA7whQW4hBac8qQx5i6K9/HfkXQpy/nPXcdW+JLYNWIWECPKDlrHbWjpW09vSjsyFbKCPJrlI0yuKTpFQ/DsK/+mrr31rVmqT1l2HlU2CgE9dEumHtiR8K2BmlMX8g/hwp4QmK9bjqJmMAh12jxcBJ5qJYtZCP/nEBK8dmUnog/wpu/LG44KHyFLboj7ORdrOWsdcjAaCVgIe3bo/L0J1LL9H6LjR8kOkyeLQyEWyQy222ED5Qhv6ed+TI2/Ote0KygCR2QUqp0RRVsOdCiMpUOurFrNTdDbQK67/AABUK/65qgP4JfYjO/A8FvBqYgztafgIBjZ/09R7TtpY/wyiDXgsCRMDJuNknxl3Fbqpr0y1ZtFXJUyYXPdtSC0WCSu0at2/atcdca9WMVknAZ6Qvl1jH1wGRZozd2AInGX2EYfO0KbHwNQLBsNDBrXEcphb/cJag0koUNeQdiVbGLmYmo20LyDcEWaLOU9AANT4hWBjI6opGTKHLA09D62rN8Gg+9/jOyh5HdLBe4vfvSKYDY8fopMduUeb6ySTJdMYx8Vm0QF+uIVBKp1Bz3e5v4P35QIygxD5Ts/CYkiplAZ1ySwXAKH1ckQJ0c+Pe+49Ip/GCcff/0Q7Y4OcE46zdbiiIoZjgC72RnGuvs7Ng23qG8KybFQ==
X-Forefront-Antispam-Report: CIP:204.77.163.244;CTRY:US;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:edgetransport.garmin.com;PTR:extedge.garmin.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5/tzqOoMhN39StjaiIkXPwP6a1f/VmfYfeWTdyqtfoKOAfKTKbP7WoEaL0SSwT++OpoKNaBFXSUbgZx+riSclt2NDV9E2OEWH/zn+sOEuciEPZxlFhIZK5XcFVMDBD3HdWzx5LdX2VNWb9KzR512zirN/JDcsFOnAzibyXgnR+t9cDMcy9S1tqJ4OFhPPufNV0jfZQbOf+GZImPZoZgFn8KHxetsL6tJPFAoBZ115T3b6wa5rZknwYfExzTSz//ynbu6FevMvQX3CMTXAG93Sptmljm2s9Rh5mnPr6Cvy6+qTRjDyPCneN9BQVsvr0U+bzOmVu4o2j1P5uKOkC0BRNi3SdOvVIfk4I+otHNUPiGnY8RW5QqtDAT4JacjqfjgzDgRcTvFV6uynZLyjWjWcvpD8EyuIwFEJha3ZdApJ3E2wcZZbL0grgiIy2CqywGe
X-Exchange-RoutingPolicyChecked: G/YxpRUFz1UGuVLWlaqY9thovxXj3FuxzDDm1b379Tpf3fZAilkTr/2RtkagNv26rN1EmRvFXgdYcWGvMpm+5wUZrOglz0xxJ31QkYX191DjH+rD9LNT0GWfjUOZfIYxo82HxioGPieAGtft6Ns+C6GY0yHgz0oTCY1eAP+e+lBNKkZl7tv22obqhbI222s4PJ2OtAF3HywoHHFwFzE6MUKPNaHZ8U3iCJopRaf7agOA9A42RW6tOzDhEsXFLEUgBX9qDyXoHpowLWA8fz5MiuiKn2HgqILmISg15MvOv8aJlFwye1U+r1swFQvYOEUTZ88R/uOx+uJc53ApYSvfiA==
X-OriginatorOrg: garmin.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:44:35.6355
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6909032e-da4a-461f-2fc4-08df522e4316
X-MS-Exchange-CrossTenant-Id: 38d0d425-ba52-4c0a-a03e-2a65c8e82e2d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=38d0d425-ba52-4c0a-a03e-2a65c8e82e2d;Ip=[204.77.163.244];Helo=[edgetransport.garmin.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001A.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR04MB7660
X-Authority-Analysis: v=2.4 cv=C4V8WgP+ c=1 sm=1 tr=0 ts=6b12fc07 cx=c_pps
 a=H8KQetTyUVx2NtQIo3bL5Q==:117 a=YA0UzX50FYCGjWi3QxTvkg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=qm69fr9Wx_0A:10
 a=VkNPw1HP01LnGYTKEx00:22 a=mT958ORwFhrKhj1UMJhN:22 a=YTLoTrrJEVZ6FbNdITQk:22
 a=pGLkceISAAAA:8 a=NbHB2C0EAAAA:8 a=zckbM_QPzA4zu9iQjgAA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MCBTYWx0ZWRfX8OS7QguTKG92
 cVZfbisRpjJo+Fq2zHTcWKNiaW8bSTPjPsXKQ6c8hXQwBMFVvAeEgR607IYgZKnI21O/z2Smm79
 4+/rxumFlLAjJXMprZqfBJSgS0dsK2r8/USnRmD0hK6i+NIdmCHKjDj8AHCyEtGdmFrgl7UQ3jL
 lJsbu+W86zxVnsZXW78r8IP36Ymo4qXnUFXGSQYUxN+j/zjK4SmGN9z+GhWbvc3L9AkVLA4FwOn
 sjwwnWG229hIwLIfMik5tUSr+J69D8EqaOk86vj62xOU7Q9AOQQEYZtMHd47NR5PLHlFStB0vUu
 MFj3uRKTmR8cHI66IBP4S9tHUG6tE34R2opFGN+ewSU0tAwAtF/+KLKEhQp1LiO4S9DhCWQkkG7
 DEHWxWOh4Hnkq/eoPXQ4s9LOAnLuc0P/pEkX27axHvyuO8dTmidClOiNLTEj0sM2OHOWqtIEE/N
 hOX4DI9g/vlqAlg0Hz6+n5DKcYWymVZXxT62Jdl8=
X-Proofpoint-ORIG-GUID: eP7RD7Dp5oyqdHah-JFdT9v64Aht94RO
X-Proofpoint-GUID: eP7RD7Dp5oyqdHah-JFdT9v64Aht94RO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MCBTYWx0ZWRfX9SBznnoHskZY
 RLHC4hI2Q67Fi4mZZUxo4iTsfXYT7RnmaSaTVvOYWhZckaEYcTYAjPVMoMDjU8a379mV3IClSQ1
 MaFA2mZd7uKQrts/aU4BXy3G/WBsrq8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0
 lowpriorityscore=0 spamscore=0 malwarescore=0 suspectscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc=notification route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040070
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 20:09:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134085
Content-Type: text/plain; charset="utf-8"

From: Gyorgy Sarvari <skandigraun@gmail.com>

nginx has a long history, and has used multiple CPEs
over time. Set CVE_PRODUCT to reflect current and historic
vendor:product pairs.

Signed-off-by: Gyorgy Sarvari <skandigraun@gmail.com>
Signed-off-by: Khem Raj <raj.khem@gmail.com>
(cherry picked from commit d25aadbbb53d54382b4b82b1f78a69d4d117fd28)
Signed-off-by: Colin Pinnell McAllister <colin.mcallister@garmin.com>
---
 meta-webserver/recipes-httpd/nginx/nginx.inc | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-webserver/recipes-httpd/nginx/nginx.inc b/meta-webserver/recipes-httpd/nginx/nginx.inc
index 6a53a50505..ec64f80cab 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx.inc
+++ b/meta-webserver/recipes-httpd/nginx/nginx.inc
@@ -190,3 +190,5 @@ USERADD_PARAM:${PN} = " \
     --home ${NGINX_WWWDIR} \
     --groups www-data \
     --user-group ${NGINX_USER}"
+
+CVE_PRODUCT = "nginx:nginx f5:nginx_open_source f5:nginx"
-- 
2.53.0

