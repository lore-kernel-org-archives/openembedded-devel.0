Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5877.1796107508834568131
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=ndi4rBXD;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=M8yCknkz;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L8KL306110
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VIq9GUK94nY
	6XifIETl4WvKIicIhZqkWdXU/3aYWoWg=; b=ndi4rBXDmpHKolSX6lTx8FZuZDj
	FVq7LTgRn+vpOGaUoPQtQfKB+zdt8+Gh8viPPuTni3J+xWTuUhPevQVLoA/jZ0iP
	QZU9OL/Xsy6ihioOvSpq7kOSDjlAC2PfP82/KcUTefybuhntqNhI6sa8qL1Uh7ue
	NZd19VQ2jKE8wCXFZa7TQfAGjTdyn5yCZ/89MI5KyKnJrZ48009oNpv8hK0QtD+1
	Yirzx9LajIqsiFD9omad7z2qIOsFeATlfF/yHnNnWN7yNpTw7IRYJZn4nfYFfSUB
	YXzc2c+7TImdCUDBxDzMEp2sNWYK/Ieu/LDfJGUkkKNMnbFhogF4dHp/xtw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbhu0e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:08 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3846d5f54c1so12378867eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107508; x=1796712308; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VIq9GUK94nY6XifIETl4WvKIicIhZqkWdXU/3aYWoWg=;
        b=M8yCknkzILBkqqoPEjh3NdrgisLuMe3TN7k1RanL/v6daBWOOoyDe/IYyyuL2lOAtB
         /N3kChFlxI6+Ay03gD10jWea/LmkwtF3mW5lCGl/v0UrDf3UHm7nzzSNTLB9rlvFtC9f
         +VgAMCotFYctxdOkvukWJh8y0NdbGSt4Vj6TlEGCnjJD2xqr0WMEVaHwqNUXZ2b1p3L6
         gfazjWExMYmtTIeRUX0VCFA9B7GsSHLsh3Y0EltoFeRpP8yWvFN6aguu8fMKWUu+rL7r
         JYwGInLneRrN0WJZuIYdSUWnixR1yEki2cPo7owvy4BpfPqI+l1U2opbv2Q4fuTD11BU
         JWvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107508; x=1796712308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VIq9GUK94nY6XifIETl4WvKIicIhZqkWdXU/3aYWoWg=;
        b=z8+e58GeZOIlIAQkqFg+v3svJmm8B3TyiPvoP9jGiBdONLevvGopd4T0vBJ2rKILsG
         3gpI6XbilRp7ExdKhIemigIE3g/e8FYx57XZk+F8c/UXX3Z31NlfeKuYNfdIHjHrE76q
         lVoujHy39ki5Ik5+oiA8bDQ9tcyXzg79Qm68pVoEAG2Eirnnhi/1lmIMBVK6zEKUROEF
         xSIpCOpvWZysHd3ZzVse2G9evKzd6hjkWrFbxohfHdzhs1+HrXtSZf289JDe8hzEXNEB
         cKOhqD7OScTktbTUoeYcAJwr6X91l2Q79IdOj/4cNQKDMw7I3Tyz3nLY7eizCZqkSXma
         V5dA==
X-Gm-Message-State: APuU4Z8Lz9VKiKGjLrx2pvvoWj8POwht+LNfuz/h1drNLDdvYtbwKAE3
	/II4JVf/28dLpfOGxTL6ywOu7uIaCH+Ways78C25pYpMimK/QfIJwNo/iU3RqEYl5qTBeqGGm68
	BJWORPOyiMdHhVidMlIaZKPWoCMQtOirOvkvVWRLZFlltSWKIuFo1scCUz584zafg0/h4TjcEbb
	r+QpcHmzyMO2CZKtzHISPOEA==
X-Gm-Gg: AZFdTZflVGtoA69Hs38v6quOlPMJTwJTshBKQYOFEioe7ODL+ixEtP8njYJjRy6MJ7y
	R9Q8fx5QF4Zk5sByyEOKIC3dojDhTFxLaPYN4qeW1PLGMNntFhCZEb5ph77FQrQyUVMZ9yI0NG3
	oC53wm3FtUBcM4X6No5dc++pPJbEnAPb1FlVE7CzlPn0a1GJe2tM3+Hco9ROKtlhOqgBYNfvoYG
	LOYebaDX9yi23R8a/aUhn7XEzJQvE9jFhBescT6Kg6bIxTHiPn664WjfZVP3qJWxbSDYX/93vLS
	2tLwp0mwjQ+9yFw+FeBd4oeNy5ztJ21qUilXzxJwei5gO8Nj2+jaOb9RR0cOBXaHVoZX95z/WSb
	EBl1jPBVdMlFejatG//MckV409BE/TXnvu2hJ8DhSIS4BfruZSU57zTmLtp0AorVOLqQLqxEG3a
	ffgUNm
X-Received: by 2002:a05:693c:69d4:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-3865adbb1d2mr28315715eec.22.1796107507464;
        Mon, 30 Nov 2026 22:45:07 -0800 (PST)
X-Received: by 2002:a05:693c:69d4:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-3865adbb1d2mr28315689eec.22.1796107506819;
        Mon, 30 Nov 2026 22:45:06 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.45.05
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:45:06 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 34/45] libstatgrab: upgrade 0.92.1 -> 0.92.2
Date: Tue,  1 Dec 2026 12:13:50 +0530
Message-ID: <20261201064402.3934788-34-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0e6cf4 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=mDV3o1hIAAAA:8
 a=zhr3djV_AAAA:8 a=Oc4yQqseAAAA:20 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8
 a=AnkjNMw1feHcGw8mF9MA:9 a=6Ab_bkdmUrQuMsNx7PHu:22 a=X3_GIOwPb4fq3w8puA-b:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX1PkoqftPnpcp
 CXRYKML8v+kLS4sLdgZ0KDj3pUB06gmWYOlq0QYEGHqyVtj1vshbT+zXrNY/5L9VM5ID47r3wSv
 Gg+ytsr2PwRVN4pIw2InZCzm+zbeeaY=
X-Proofpoint-GUID: 1ytgqE_wLTHEr6KZ7x77asbW9dKATt0r
X-Proofpoint-ORIG-GUID: 1ytgqE_wLTHEr6KZ7x77asbW9dKATt0r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX0XBCNEWHMCDe
 jyEKaxmOw4bRsMxC2JQFS6Plz+XcKT1wIdPN8wUSfe2nKE262Cj5IZ2qtcuzPwxghYLrxp9XpCf
 94yS0UeufpCbEj04brNp6NmcQFSCQ7vLVs7MJuFFJo6Zxwe0w/o8aG66VMoZ9mfTALjZISsFZqG
 AU+qFUppE7CSJWYmSmcNmDDUPP2AqC/vw7dZNm87V+ge/dtcGGb85CJXGZ2xZ6yRPVea200r7Ie
 BbhAx5wGjHlppZtRmvgecO03PkrIxlbrVHzqxml7jlqeYdecn/9Rm1yaqLZAaWyZ6G53xgaGsTT
 RH7rXpRvU7k4ruFODMOgRjFtt/EVyVOp78vEpFf4l1UN5ajRX+/qFERj8OOk0OaLRMoWXl6UDDz
 FgFlYrA9BTlZSrHrXwyGhGI8SvJYNVTKzvJqAs/YPwcvoJENLFynqUHCrksda3TrcvES0afDg69
 k1ANFl0PQG2/cjSVbAA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133728
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug-fix release:
- Fix buffer overruns when reading process command lines and when the
  number of entries decreases between samples or grows from zero to one.
- Fix use-after-free and double-free errors after empty or failed
  statistics refreshes, and a memory leak when cleaning up user stats.
- Initialise process session IDs on platforms which do not provide them.
- Fix virtual memory usage calculation in the vm_stats example and the
  build on OmniOS.

Derive the release tag in SRC_URI from PV and anchor the upstream check
regex on the release tag.

License-Update: COPYING updated to the current FSF text; the FSF postal
address was replaced by the https://www.gnu.org/licenses/ URL.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit f0b46ebc467003e9ce09f48b2d1e02609710fd93)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../{libstatgrab_0.92.1.bb => libstatgrab_0.92.2.bb}      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)
 rename meta-oe/recipes-extended/libstatgrab/{libstatgrab_0.92.1.bb => libstatgrab_0.92.2.bb} (77%)

diff --git a/meta-oe/recipes-extended/libstatgrab/libstatgrab_0.92.1.bb b/meta-oe/recipes-extended/libstatgrab/libstatgrab_0.92.2.bb
similarity index 77%
rename from meta-oe/recipes-extended/libstatgrab/libstatgrab_0.92.1.bb
rename to meta-oe/recipes-extended/libstatgrab/libstatgrab_0.92.2.bb
index 85d3853f4c..89ffd9b4ac 100644
--- a/meta-oe/recipes-extended/libstatgrab/libstatgrab_0.92.1.bb
+++ b/meta-oe/recipes-extended/libstatgrab/libstatgrab_0.92.2.bb
@@ -2,19 +2,19 @@ DESCRIPTION = "Utilities to collect and visualise system statistics"
 HOMEPAGE = "http://www.i-scream.org/libstatgrab/"
 
 LICENSE = "GPL-2.0-or-later"
-LIC_FILES_CHKSUM = "file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263"
+LIC_FILES_CHKSUM = "file://COPYING;md5=570a9b3749dd0463a1778803b12a6dce"
 
 DEPENDS = "ncurses"
 
 PACKAGES:prepend = "statgrab statgrab-dbg saidar saidar-dbg ${PN}-mrtg "
 
 # don't use the git tag unless docbooc2x is available to build the manpages
-SRC_URI = "https://github.com/libstatgrab/libstatgrab/releases/download/LIBSTATGRAB_0_92_1/libstatgrab-${PV}.tar.gz \
+SRC_URI = "https://github.com/libstatgrab/libstatgrab/releases/download/LIBSTATGRAB_${@d.getVar('PV').replace('.', '_')}/libstatgrab-${PV}.tar.gz \
           "
-SRC_URI[sha256sum] = "5688aa4a685547d7174a8a373ea9d8ee927e766e3cc302bdee34523c2c5d6c11"
+SRC_URI[sha256sum] = "ff559fcd4da75a4023af986c02c52ad51d4b68ae83fc0c8c461026126a8ebefa"
 
 UPSTREAM_CHECK_URI = "https://github.com/${BPN}/${BPN}/releases"
-UPSTREAM_CHECK_REGEX = "(?P<pver>\d+(\_\d+)+)"
+UPSTREAM_CHECK_REGEX = "releases/tag/LIBSTATGRAB_(?P<pver>\d+(_\d+)+)"
 
 # Perl5 is for tests only
 EXTRA_OECONF = "--without-perl5 --with-mnttab=/proc/mounts"
-- 
2.55.0

