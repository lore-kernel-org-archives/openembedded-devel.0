Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71912.1797931758015462587
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=I9ESYj/D;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=g+3NLf9h;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9C40h2794304
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JxJ76RRy/6u
	MdOgpr5M+S7pDNkdBTBAXRUwSv0ppdPY=; b=I9ESYj/DWklrL6FDvefPG5Ja7Hp
	ZXA3iaKaEAoQ4yepkqAiCptwOjTzZMe3h4H7R+kO5UkVh1EktAfTcpajJSbQKJAC
	FYDNJH+G/tSxs4cnYwjhtCR2eKm5o1GpEnuoXQej3su5zcwGZPxo8pwvLNCAADDO
	layXPa5c0yIKIznaRPJfovgJB6qVLo5RJDE/LW9hbOUtdiKGRWmSdt/vQJ2CBE0M
	DL4Wvl5nwVhnG3Qu8vueNtCKcdnbtnRm91kFPwXlvtxJ1Mfp4QDFzV2DXDemXAxo
	DZXsRG6K3NaoX3M2KJ+VJ+40jVC43lrZhzds0J7gI9eNxzS3Ja059FvQzmg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6jba4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:16 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b6202bd000so1336560c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931756; x=1798536556; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JxJ76RRy/6uMdOgpr5M+S7pDNkdBTBAXRUwSv0ppdPY=;
        b=g+3NLf9hn51kCOn07TXFOo/FahYiWVf8VlGVdQzAgVBK3d6WNOVmVrh7zTJiq8Jc5b
         7/KZ+uqJWugtWYe+AUB57LAVlVVscTSIwAJpjw4sZwi1wYbWgbIjEsoJTpVF+3F2TVI5
         6uU7QkY/2OKHQEDkXw8aWdmP6wZxDWd3QB00wcZ9sGbLoxUTkThGAhrEqCElBKtJmf41
         qAqgfj7SYNpQLCe3ah+9mD2BZdeWgW0Ei32crrud2kndAFfZA+rGjEvHcmmspyiNucaH
         BiIy5QUswQe1puAZ4Xe9SNhlbnVHxPh0aecBjig1lWrRxExorydfk7A0Ji8t4AnuZPLB
         HEVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931756; x=1798536556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JxJ76RRy/6uMdOgpr5M+S7pDNkdBTBAXRUwSv0ppdPY=;
        b=ynVQxywrtCEYS+IHYWX1OIeP1qjAFg/CS9c0YZZlxOFJ+LoZ64ovv1VvFXAIfBINqZ
         mSDOgp5/Is2jrI3iVDn7LzsxA/uc9DE1+1WWI2NPVuaaoaqFBRMXAiiD40ktCIZ2y84u
         7EcZKEV8wI+BeEATJS9sZZ2v11yyr4d93JK6owgg73wuwojJSMjUqaBX4T7SNVn1cLga
         O5w5sjngh6nn/gd8wJQCQczJIuATG9oXb0n4SdwkGBr4ThNYdtWx33CYkJ3NmmdLsVdj
         8FOoWC2sGxeqLetp5GfZoKwBvT6YeKGt4ilYgUkmUqYuY/u+zTR3bGeNLHjIXonSqbF4
         XH1A==
X-Gm-Message-State: AB4q+uFhF0Rlex6/MLba1ge7EE5p3S0hih/+jRwnDyepCX6lZH1S0eD1
	1UDNIYqovWxCcCNX4tATQxtOTcGchioLfkKmN8re66LEi6Hk9W2ewGymUMJE8NtJwm+qPrWqrqW
	JnIb6QC0O413oraQDEXykrV/AylQYqWXyxCnY/o9LqfmxMdsf5gWDxQyWKFKrE+7EltL4hLrJLS
	1LrRzmF1jPKH8U6K71M/9QQA==
X-Gm-Gg: AZFdTZcFQ4j/YQFRALSHU9x71tDawL+97fPEsavOWh49X5HWnHpbFBBSE1ehs8VvuJi
	4EecB2lBuZEDdXbCVSbk7NI49hnHlhXwUt7IoMj1qGUjQ/2hW+SMnAKHMnSspgXX/SL2JHBQais
	Hoi5kEWsQbH5aY8GXNYpQLbd9tn+jiDITP5TRvYZ3uG6HKFzm7adSachFDqOcj9vPGvoHmcwnWe
	rsL+MsmzleWXcNNCDLn+SwWdppgRBiHoxJRv2UoNskiYmPFxba9VcIyepw2u6WlThtyusevnCNT
	o+jsN4sTIOajQj1Os6vgMa72Zok8X5Dg9pfG5sc2m6ojq9/salpAqJzaqOsz0bfkQNz3gLRhbr+
	fFwW+O5M9Jet/odGM4ykjwp0hAfYsDRZHhs17nf5PovHpoQO3EHgFIo4JmzpXRww4YoqrWcQTuj
	mlzsALHdSf+2G5Lcc=
X-Received: by 2002:a05:701a:694c:20b0:1b5:283:79c8 with SMTP id a92af1059eb24-1c9b3640253mr1476959c88.4.1797931755839;
        Tue, 22 Dec 2026 01:29:15 -0800 (PST)
X-Received: by 2002:a05:701a:694c:20b0:1b5:283:79c8 with SMTP id a92af1059eb24-1c9b3640253mr1476940c88.4.1797931755331;
        Tue, 22 Dec 2026 01:29:15 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.13
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:14 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-gnome][PATCH 12/56] gnome-settings-daemon: Fix LICENSE
Date: Tue, 22 Dec 2026 14:58:08 +0530
Message-ID: <20261222092853.1254691-12-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a42ec cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=S-mtXrZ5TwLKQtygbp0A:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX7EGuu7AZTlh9
 uBeqwecOm/lDI9WT9TQsTnmE+XeOioZh7aZungiMrX0h2r1rva/U/fFfqSqQwYlvjNqSjwCPB7n
 e0efz/ZnzbO5glyD+sRSkfj26iKJnK0=
X-Proofpoint-ORIG-GUID: o9T1qTTdiC6EjrdZWhHunoTDZl4_tcHx
X-Proofpoint-GUID: o9T1qTTdiC6EjrdZWhHunoTDZl4_tcHx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX2RqsmmSLcuob
 Vmro2TRCMGj7mSF7t4+kOU/ZWObqX+gDjtVHJnr7jcxqyQqXCCkx5sgA+4RCazzbKjhADZEpQ2I
 6hKLxyVFdah/0dusZRGDkZznR8y7MJFgCv80ICMho4BWElKZvbPgyIEXZZpYgOLGZlzJma9tw4C
 MOTcdogCyh4pidGShX1PVzpUJEdUYG2iJrK9vpqIaXEzjbqXljH7J6XuqZJSZGnZnbTwBPAgNae
 mZw++f+PIxYPyL4IdtabBvC5AbDKNxyt7Ytizo4lhfXMHUiw6QasP0ryWewtn6h1lNLJWyF89ku
 lshc+ayfeNSLNqL+9F7JX8qbogs+VVF/xG5gIOGgS+UZAMEt9l4Fcbgwr9lvz4WUSJLne5Q3AKF
 hbbJ3TMRU7289qRDHSuLBAdtnKU2KEWxDJKi00NpFAyHbYe0TvXKslKmuKM+YwTKPxl9q807FsD
 8DFlFzHIPlIxmwzUD2A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134808
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

gnome-settings-daemon is not LGPL-2.0-only. COPYING is the GPL-2.0 text
and most sources are GPL-2.0-or-later; the wwan plugin (enabled by
default) is GPL-3.0-or-later and a few helpers are LGPL-2.0-or-later
and LGPL-2.1-or-later.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 816298d4efacf9afce987bfc4729a17a7ab5353e)
[Anuj: use & and | license operators for wrynose]
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../gnome-settings-daemon/gnome-settings-daemon_49.1.bb         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-gnome/recipes-gnome/gnome-settings-daemon/gnome-settings-daemon_49.1.bb b/meta-gnome/recipes-gnome/gnome-settings-daemon/gnome-settings-daemon_49.1.bb
index a9b5aceb1d..3de994252b 100644
--- a/meta-gnome/recipes-gnome/gnome-settings-daemon/gnome-settings-daemon_49.1.bb
+++ b/meta-gnome/recipes-gnome/gnome-settings-daemon/gnome-settings-daemon_49.1.bb
@@ -1,5 +1,5 @@
 SUMMARY = "Window navigation construction toolkit"
-LICENSE = "LGPL-2.0-only"
+LICENSE = "GPL-2.0-or-later & GPL-3.0-or-later & LGPL-2.0-or-later & LGPL-2.1-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=59530bdf33659b29e73d4adb9f9f6552"
 
 
-- 
2.55.0

