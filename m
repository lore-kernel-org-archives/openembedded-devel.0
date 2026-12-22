Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71268.1797931759189240378
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=ZqoBelDe;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Z+AnxiSJ;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BA943322316
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Gtk/OuMfgz1
	nKM1sVS44vdqN4Nzm8FZU10U/rZt8FIY=; b=ZqoBelDeIHmfowjfh8QILxT7MBh
	dwME3NJtD209uLFbrIQ9LleQ42LHgjPmm6J8aTMLCL2FUJiaf40bHuDjgxUGQ0HY
	aQS/LNukxHOh9fcE6zCSRxkgw7seMQV+nX4LOYaGDJaOnBoym8FtZap+VTbTb6W8
	iL+ayPcl147KtwLERuSdUehQYUsOFnJwGd/YeN/o8q9eJNhAIwC+EwAnYVYuJBOL
	uFj7jF37oiE3BIA5DWHTSXIueGzeWrqhbtfLmKunKGhLwd/2loZgnyVuAe9eStnV
	5WOn44YJ3YStjNbsC/RRo/Vr1MufQW3n6anFbCu3eVwwNBsq9cD44koqfVw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gec8x9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:18 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d6036854so1213364c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931757; x=1798536557; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Gtk/OuMfgz1nKM1sVS44vdqN4Nzm8FZU10U/rZt8FIY=;
        b=Z+AnxiSJ1Hx107V8kppY+BgW7KvbvSQmCxZvFWybJTNXMNyBl5nLKWokBlAdc/Kktj
         +4kBZBqvU1FIyziVQybS5p7ksKLUjBZbOe1SkvriVPtZJG3DSxMkvrBP8CWTUKr9uOiC
         jOf1tb4sh+OyUKjwDIoBVEAgzrYFUcYv5Auohb8Lfznwu4WLBtzZ2NbX86FvbU9+Cj5e
         QZ6rlrjNLB2lC1/BLfa8xX4K+cKIwWAoWEsoh0GFgqKCYiYMZgjzFsIVvaX5/UAsJbTx
         nKh0luBVonod+KqqXP867A57HNNTuwShl2VH+egn5o/jru///Tvj20cBA/BNXWj44lxA
         +sBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931757; x=1798536557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Gtk/OuMfgz1nKM1sVS44vdqN4Nzm8FZU10U/rZt8FIY=;
        b=qtYoR1E1K4+Qh4/8H2thGlppETUsGUTP0OTbxn0ZbfhDWghN0V57jwc9tiMofHGHED
         naE6y5k80/8qR4PSPCFc7kJtHZB9VG2XgeSWQWHM1Jj+yrAt5qMwfVTunjYz7e5EArQF
         tY2ArxziDKftxFajPGRN2SG8cIbJbjl3t4crYzERuz8p7GUaB38DgH42G6akXvdhbWS+
         gOoNe7Dw56cJ2ASw4z6SVAOz7dGfpdl03OLLtpTdBQQyMGwG4B50XAmY31wjO6pR1K/F
         T/eySbKXVb15U/vB3lx+h8/PBWOh1jqS5Jsl00zmap7AWf8XhzIOLKrndJSb5FzQICBS
         9iLg==
X-Gm-Message-State: AB4q+uERp6I3eoKP/dfOfLR+66lXiK4gIhcCVcQU8xCdosNF939rgqUK
	mvjUoJNVA0/dK3ky1jgDsi379Ai38oGQrh0eb2yLtryYTG33EoaJhXfIQcRfUk1qGmGI3xs44wX
	mm2+IDBehXXQLL/ceciRrRdla10GkcNYGrhXomyu4rFXVF4zbOXaWeHEwTh8Hfh7H0LcHsaUMPf
	TgJG8KvetfPjspZ712Ftn5ag==
X-Gm-Gg: AZFdTZdB8CeXZXLQJZEHVOPQ0GTerC+TKEuuTyotRaAv7KDpWL/tPyPIjAVfUcObmX2
	HYwJtml5sOEiZ8XKJRBhulwvu00/iuRokOJ0PuYIeXccML7G7zV4YNLdJiatVgSN+46rQdnP+ZD
	XirlzveCzlKeG1VdtaKmShH369H1te1OwugGnG28/kqSFgDxVbrIHVIsmw5vo+NGgMbr/PuHoOK
	ZrctyXYWGGBIB1XAYQYljJKctpZ4YdaoL7C3CSsBdSFQEuKPWhswhhnAllFCF6NoQGKOLlIfyE7
	1M6ASfJJI9b/bpngYM/O9k14/CsefZML+MTN9uxpUI4Zhid+9zxgUT3zUpk4oxiUBmYaOwIGE/5
	CznLQoB/hcPYCnxpQ49OdPOohdTJ9OmsBSVLb4eRoMobrvQiDwzFcLWh4T0oTZYK13glnO6iGDp
	RMLRSkqSXdVBu/lYk=
X-Received: by 2002:a05:7022:29c:10b0:1b7:86d3:3c0e with SMTP id a92af1059eb24-1c9b8c2a17dmr1449457c88.24.1797931757161;
        Tue, 22 Dec 2026 01:29:17 -0800 (PST)
X-Received: by 2002:a05:7022:29c:10b0:1b7:86d3:3c0e with SMTP id a92af1059eb24-1c9b8c2a17dmr1449435c88.24.1797931756674;
        Tue, 22 Dec 2026 01:29:16 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.15
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:16 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-gnome][PATCH 13/56] libpanel: Fix LICENSE
Date: Tue, 22 Dec 2026 14:58:09 +0530
Message-ID: <20261222092853.1254691-13-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Zk-c_yHO2tw0JYeTbtPcMTPJV0RdZEMs
X-Proofpoint-GUID: Zk-c_yHO2tw0JYeTbtPcMTPJV0RdZEMs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX3X2Q3pr+Ur5C
 y4KNCvKzHAw680IuZR+agSEChTfChk25UGRAokEgWdcpcMNKwTnQC97HTmLpLCj1zihHGgO69hB
 ezU4QIRFMyjY8EUeI7doMVMB40uTF++Js2LHKKpNZPiTMru9FGEpXfqx4tIM8AZHu09B+VOGIDd
 BAgekhXE7kmTfchbMwKcRVq6uWyaGQjyQLeWQOXBQvKkY9KaOJS5ymGlC+BLB8wys0XcB5LGXBs
 /aBoIVwXnd2pr7UTlrEhY82AWVnxxi32sY0Y3F17YEECBFWI7KbVEVUzMjp/PCOIKj6EqwbebhF
 VEdv68p4IPYZItQ3r4eOmZTB2LS7QSI2QvhnS5+vVm2vWS2HGu5OBBN2Ut7WzfX5Rk6EsnEHuoS
 W96tZE+PLW+CK760V6h6GU76WdUEXTb1bg5qz4KOtSd29IYw+rV/0zK2x1EcQJ1OziazdIvTE0X
 rGW2HnV4cJBJl9DTxJw==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a42ee cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=8UvoBhD3X9sWPKhyHTsA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX6vZLa0+jzG/H
 IcHb6C7gqkmxRgfWw6dJF0RYtH43zm7vSWNx7Gos58yzRNPsYyv0I00CMahle8mceDoPmrWzeDa
 Bkz5tIS5BAXf6NvbFgLBlYkzfL1BN3Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134809
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Upstream declares LGPL-3.0-or-later in meson.build and COPYING is the
LGPL-3.0 text; a few sources (e.g. panel-settings.c) are SPDX-tagged
GPL-3.0-or-later.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 97d0623dac0fef7412bdb3a909bdb17cb67c11da)
[Anuj: use & and | license operators for wrynose]
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-gnome/recipes-gnome/libpanel/libpanel_1.10.4.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-gnome/recipes-gnome/libpanel/libpanel_1.10.4.bb b/meta-gnome/recipes-gnome/libpanel/libpanel_1.10.4.bb
index 68cff85f9e..350af37341 100644
--- a/meta-gnome/recipes-gnome/libpanel/libpanel_1.10.4.bb
+++ b/meta-gnome/recipes-gnome/libpanel/libpanel_1.10.4.bb
@@ -1,5 +1,5 @@
 # your responsibility to verify that the values are complete and correct.
-LICENSE = "LGPL-2.1-only"
+LICENSE = "GPL-3.0-or-later & LGPL-3.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=3000208d539ec061b899bce1d9ce9404"
 
 GNOMEBASEBUILDCLASS = "meson"
-- 
2.55.0

