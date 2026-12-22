Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71300.1797931813447939582
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=cz2Ao26p;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=kMV6v7hH;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BS6t3964953
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sYfXfkCxrd6
	RXXHGfoOQLMRjUetkvmZAtYrt7O/T2+o=; b=cz2Ao26pUrMt3hUIBc5E1fhINXo
	HojYa+BlW2WsBGj4YwDIvJ/FaFjVcqoQIvrXuqyQLrT0ZuGzYXqU6HDyGHSLnfDz
	QJj1R/1BUxno3kis9mX7wL//eubCtukYf78AtmZSqO4V3GBEOi+KoU9k8JWUuXeU
	QVit8ef95ZxPQTeDhu0ABwZHNC2xBv1z13g/HBD9T1mOIaYDGhNkDfdfE9WLjXy6
	Y/YMvQWu/6/gsnZxHj5etw4ssMAU8Dt/a9aFNjwHIX6KGp7RLpu+fTo7R0xq7t4J
	ysPesmrBIXLT1O+cW0M48TI6RA5NwAtnSGOwjsGOXwXuAiVheY4SZ4I2XOQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tgn82-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:12 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5ffcf15feso389808c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931812; x=1798536612; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sYfXfkCxrd6RXXHGfoOQLMRjUetkvmZAtYrt7O/T2+o=;
        b=kMV6v7hHT1BtSRGSKCv9+VKHqzpRBavJi9oLoHCelFkh//lEm6wOtM03BHt/rTpC6r
         p3PEpCAjcZYU5bIWNJVdpG2SXHkB2E1A6sxgrAfzl2Eyx0jRvL6OPYiEPgbQ/zdt0Xuh
         IWCPR9cPcldWXYx0otw3yow01IlKjurgUAAKW/zQlWg7UdRT/y5kEgWXitKchn296QhK
         H/cPB1CbzZ28dqaEtgz4Cen2DeB4yLYPMnQyzK770txxU9WxfdaMUpZz8+aqhAjVdafR
         LfMwYyLKAzAxDMDwaffL+9FGSpeW4yEFGLkvG6KYDUTLL09akJ7ghFJk/F1wLtYbpAVO
         HJpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931812; x=1798536612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sYfXfkCxrd6RXXHGfoOQLMRjUetkvmZAtYrt7O/T2+o=;
        b=RFvXxGIUVhuhEkwcdnTz5mow3fS0o16CnIMQkvwjDc+IrJ+DNWxEbCGX8RvRqpnfcW
         3x7lF4htdYZtadjBGO4q3RtHKOP5bY2Ua8NUMGexzGQIh+gEpM2e0R0f9r5HK/wynd9c
         kukKUKWLdP2lXyI6hNZao0lqrZOtQxY/X82/2bM1UEDQMBl9v7LT2dXYW8BR9XwRUpk6
         ABX8MnRNBfshZCkpNbKoXpO0ha2KGwx5kUyYSsLPZFdb3rjMgq4Bj4gZdmEbLVWuU++7
         x3WSm0X22pSdEl9/Tan7tjIsnfh7HAr1cUXZ9LALTS/hfo3wdfCS4Z5Fc5DInFcViVmC
         rE7Q==
X-Gm-Message-State: AB4q+uFWn8ACHvGCVBeTSh2rH9NVHqylvZVQshEZ7PD4cKl+W8Uobyrq
	lMbfQhgGQp0cKZMifNDruzzEXcIP4XjuQURwJ8u+dKHOma8jDuSupQDiIpKNG99fgykgHBnJr9P
	acDC5auWTUatwbRynmNAYLNQFWTlKbVfkEUKiF6MsjZdFy+sL6K7ZuRS8V+pOwy4Fg/CIS5FD+h
	YCWXWbfhCzF6MoUwsn+kpokw==
X-Gm-Gg: AZFdTZdoJmUagnrDd1iah81kVAj1MtOVYVbWesl9rx6yvg3wYoAlPuq3QflZI27TRE+
	rgHUCb/YB1cN2Gb9un1TPqEomFS/JFO4eWQMmXfkOt/eeZpxPbIQX6kzw+EH0T4CA9VVonBPwK+
	jiNmqdw0sLg5qRFsUEfAuqC/RjgPYMEejxByph4yeS92IosS61fO067VNt/kkXGxTQxL8KNOoV/
	JiRlJdV+km+S2y+0Bix0JGg8FaxEfyRinGPWYidPzzfUZYuNEYvok4xDxmzeWiFITSKD2fiyJ35
	06KbygjzfFx8pLT1fQIb8Fhv0xUaFPHS5/mUm+9RYYTeNfomSKgDhCmCVjMLK6SzSf6EkGgE2vK
	ImDHOBTjrebxHGmTyRc9ewm5f6OMqoA3CWc8JjNUdiK4MQGWatTRUot/BG8AynNLM5BkFfztVt4
	4664QlRuMzp3w2+vI=
X-Received: by 2002:a05:701a:cbe2:20b0:168:3243:c937 with SMTP id a92af1059eb24-1c9b8186998mr1270348c88.16.1797931812243;
        Tue, 22 Dec 2026 01:30:12 -0800 (PST)
X-Received: by 2002:a05:701a:cbe2:20b0:168:3243:c937 with SMTP id a92af1059eb24-1c9b8186998mr1270328c88.16.1797931811712;
        Tue, 22 Dec 2026 01:30:11 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.30.10
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:30:10 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 50/56] libsdl3: add alsa-lib to PACKAGECONFIG rdepends
Date: Tue, 22 Dec 2026 14:58:46 +0530
Message-ID: <20261222092853.1254691-50-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXx68rDk38HWqH
 Fc5VKIQHDkWS4JLdp76kTo3vY8SbuDJhKyrUjy6ricOr/vr/mbI5rmjWZPvlWEhsA+rH5jbGREl
 zBSNuzqvptB1SD06LVwS+dFf3xZeEk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX7oNzYzpjsa/I
 Na0vXI863uPjR+dgkAGQO8i7FDKbZjR9HpzvfbDIVnht7SGG1/JUifpLYOfVqMqaP/ZdBPYrq0L
 rmTM7zWOWGtQKQ9MT46hT/hPPhq0RNSsc4W83FANV7ZjxrW8Ts4lki3vYzxhIXlJTaYpZ4Xm87o
 5khNzxktKwLNvf078pEMKewr5gQJwwyNyRXH87n0BIgY7PIenwTk8/HtasdMa2acQkPkIBnvFE9
 dCbf18AhIPS7z9YHE7I/57Nsaj/G9V3vjcwfiSz5v7+f0E9qbNNZY4oZYZigTgHOukdcWb7xfAt
 Y2V30rWB3Cs70KxaTtJbgKDUKZPbky3Oly19ffV7eVPEWFp5RVRtqRs7HOhZSkdudQApc654qod
 6Qg2oqv5BktMXiVcbQBlreWzOVhVU34oT3z+F2TP0A+VE9Vn833NxujbtCmH5Hkmpkvofo1dPY6
 zdAaSsJnf7SAzoRSMQw==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a4324 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=JDY5MgE4J25fmpZEqDIA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: 3VexrZfvYs0FxqCx0evEP7bxB3QZx0yZ
X-Proofpoint-ORIG-GUID: 3VexrZfvYs0FxqCx0evEP7bxB3QZx0yZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134846
Content-Type: text/plain; charset="utf-8"

From: Babanpreet Singh <bbnpreetsingh@gmail.com>

libsdl3 loads libasound with dlopen(), so shlibs does not add a runtime
dependency on alsa-lib. Add it to the alsa PACKAGECONFIG rdepends.

AI-Generated: Uses Claude (claude-opus-5-5)
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 1aecd7fb69c3a1d68725e558370fa3d0f71c25ba)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.8.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.8.bb b/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.8.bb
index 34211a88ee..30a4a91b27 100644
--- a/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.8.bb
+++ b/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.8.bb
@@ -51,7 +51,7 @@ PACKAGECONFIG ??= " \
 	${@bb.utils.contains("TUNE_FEATURES", "neon","arm-neon","",d)} \
 	${@bb.utils.contains_any("DISTRO_FEATURES", "x11 wayland","","console-build",d)} \
 "
-PACKAGECONFIG[alsa]       = "-DSDL_ALSA=ON,-DSDL_ALSA=OFF,alsa-lib,"
+PACKAGECONFIG[alsa]       = "-DSDL_ALSA=ON,-DSDL_ALSA=OFF,alsa-lib,alsa-lib"
 PACKAGECONFIG[arm-neon]   = "-DSDL_ARMNEON=ON,-DSDL_ARMNEON=OFF"
 PACKAGECONFIG[console-build] = "-DSDL_UNIX_CONSOLE_BUILD=ON"
 PACKAGECONFIG[gles2]      = "-DSDL_OPENGLES=ON,-DSDL_OPENGLES=OFF,virtual/libgles2"
-- 
2.55.0

