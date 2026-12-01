Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5867.1796107481983652746
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=StHSExXh;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=QEOkizXT;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L0Qu4080486
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=lU4l4BB8Ny+
	DAc3C6UwJ+0w6212SqIu0HY8IXNycERA=; b=StHSExXhbcv+8cQkD2LyuNs0nqN
	OyKMA59m7xFza4uThx/IJjrBkF5PWzpFR4fGqVZdUw1Zi6GAOkP47JM17hI4yR/W
	T0U2OzJ/6m4WOburKcemg2bUKzp3ltUueLHrkD2q46O3HK6JJs1CTCnGA+gHway7
	ZJUb+alQzGMj/L/ro50RnKhmU4OF7e4lFpJml9NKfHC3t9qYyjihdN84sLzKz6Uz
	4vYzNVBU+GOmQa/mrVY20KVmxU94NE+Ayt0tlcsJSE1YK4W6nsqhBPbDDPTikm8l
	102usFVuuHPZZ0h3XB5ivdZxDmVqGOAtjs3BZKQR9uz/BkYOtpRYUHDQX6w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793mfrx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:40 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso13287200eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107480; x=1796712280; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lU4l4BB8Ny+DAc3C6UwJ+0w6212SqIu0HY8IXNycERA=;
        b=QEOkizXTk1SCCHfl4jtdLWxes9wOZii8Yv0K5p3ssyzgpB+/fHIJiIBcJQI/4gzWZi
         rENpoyIJ4ovHl3NXtKEnR0MjaOdOXSkp5DpHF8ohhgXq0XgEM2I8eaBZPTdDM5QqKvgs
         PqTOH1eEj6GlfUWb3vnk6WlB8qXWN54kwsTcNf+kW6muXEOS7bXKYJ9DwaFypfhWConE
         e48ksmw1OvcKc1bPrzZgJXxUUN6NEAWacfEL9QGGfDTOEOXW2syynbHkSXVA3a09svFP
         Vn8mXZKrCD2FfRiXpwKdh6OID1qgUNvLrNY3NEWbKYu3LXCV6oZv8DcB/gWQ/Gr2ZkhF
         gkVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107480; x=1796712280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lU4l4BB8Ny+DAc3C6UwJ+0w6212SqIu0HY8IXNycERA=;
        b=fCxuqDBHBhTlwHNjIrIjoFRTietaNv/NUb2evOK+AmNcOgx1GWFZbOYACz67h4Hvo8
         +OZgkovjfGKkVLT56WD1d6iNkm7rMLyYzwjv4fHGuy/+zze91W75ycvJobTrWdj0H9b6
         fuINjBJPXWz+lwOroxzjgVF1wE3vi3xqvbcb3AcX9g6IQQWCOOVgc5jNBkmxtFZEAPyB
         rQpz4IBbYIyMtWuYpNAtk5mLkEs6pYqBzgDXzYLPj/5BJU5Oa9wA8SIHNiu7gq09AlI3
         jOThtDYlPNSBCrt+gyEfcH2ULeGSVBKmoBds8m3ZyVWZ3jZJOTED8Lb/YPRw13IZo6A8
         mokA==
X-Gm-Message-State: APuU4Z9Ael70gkBIELLdGFMFaAEOI6OxHOhgdcgiyso3SzxJvEY7wOcO
	YYsOCeP5mNXGwJBc6mF2o1JtfX+wr0IG1n6nCbD546cTWf6zleqo8oFMupY5+dv4zqSb4MoCHVH
	zEsKwtpu4SNIQRkENMeFx5cmDYS8obQNQxLKwFaL+W2VrxgujY/KxeQTwbDNgPkHC3rQ3mZwHyn
	cD6kCikZV9I6wk84YCnX7VbA==
X-Gm-Gg: AZFdTZernjK0DCKGrL2ot86OxHlrjFHYoF8F3T6r15J+6X9z7+2bqXn+1SaFL5o5yp+
	EocEnvVYOxgFoUm5/8pjUrZ2O5j3heezFdyomRRw64+n+QvO/NbHwfHBy+LnvafRhiXS6ouWGRH
	ZxQgoUvV3iO537loBXqzm4QlwZ2wV/xRjIPmH6sylrrR6Dj+jzU22kXYP7UNmO9jgKsKvdo7SfE
	jB5rFrz3wkfcswFYjlBu1Y7D5p6P9vIcOvKfRltuObg4SwSaV0vTF3A2Fjoe/5N4qHHc1wmEjcN
	A07weOFXJ0L+5hZzLr/9GQasRmLfQePqngXgTF5JfjOaowcUdKKdU9AV+ZdNPoLxUZCV0nkaJx+
	OKUMQEcoy3x/BkrC/e/po3AP5Jr/ZEuLsn4wZyoKpLnBn5Q44HrQMECoNSzhjgds6/yBsxp7lKw
	IQEH3D
X-Received: by 2002:a05:7300:f496:b0:385:551d:854a with SMTP id 5a478bee46e88-38570845477mr33718130eec.28.1796107479537;
        Mon, 30 Nov 2026 22:44:39 -0800 (PST)
X-Received: by 2002:a05:7300:f496:b0:385:551d:854a with SMTP id 5a478bee46e88-38570845477mr33718112eec.28.1796107478983;
        Mon, 30 Nov 2026 22:44:38 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.37
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:38 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 17/45] conserver: only inherit useradd with systemd
Date: Tue,  1 Dec 2026 12:13:33 +0530
Message-ID: <20261201064402.3934788-17-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX9mmAZbOfLsxM
 OkWhkF5M/war8FEs+pDgAnzmXQbeedrtyK03uQ7mL0PojWxgP/2LX/Hxuli5EZb9l5tsG8XJlZh
 wBZdY66SEIOxiss0oNQYr+s6BvpbP9Q=
X-Proofpoint-ORIG-GUID: osdi2cWMBjLZfvyqvMOd3zRdV-Vw9iYN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX9kC+QX45kO0q
 p8ZqpqihuaVtUZ1jeZK52iPSmNUyFa29RljiSTM1vyite9XDdJtLzUTgFNGX+fqEqz1fOc0buCe
 OjslZmUB3bxp1nbQGb79e6tpDeq5J+5jTZm1DU+UCswwavtaQ/br3Hv9T3iYvux1GAvizKJhpP0
 SbcUiiTaAcoVRBeVIb6wDe7OZTLMrYNtjv9EzkelkLN/w9wFuEZjMs5qlDffQ+jRbcB2tcXumLI
 Oj6/f+R3dFCqBx850K94BGpb//YgIC6jHzDEmdJNyD4oV3c9mzKs6bvb04o4jdJhgB2cYd05O9c
 7ZvURpcsztXqBM0918/FJ4WthfUG+lFAsuw7rgtG26vlBfte6MxtJhwlUluTcSVfMK33aqv1KdW
 3zHIwN3yy4rsNIpHMa6oGlK/K4UtPNcD2WPvqkVoAG1qEwNs3MKc34id1ZbcqiPK32+5Ht9W3Ir
 oK77SP/Gez5SUgAUbRg==
X-Proofpoint-GUID: osdi2cWMBjLZfvyqvMOd3zRdV-Vw9iYN
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e6cd8 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=NEAV23lmAAAA:8
 a=jIbkme_7AAAA:8 a=EUspDBNiAAAA:8 a=ofMg6IzrPDHRsS3hllcA:9
 a=bBxd6f-gb0O0v-kibOvt:22 a=4Z6V1Uo88S3JekNeKaJk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133711
Content-Type: text/plain; charset="utf-8"

From: Peter Suti <peter.suti@streamunlimited.com>

With multilib enabled and systemd not in DISTRO_FEATURES, parsing
fails:

    ERROR: .../conserver_8.3.0.bb: .../conserver_8.3.0.bb inherits
    useradd but doesn't set USERADD_PACKAGES

Without systemd, USERADD_PACKAGES only holds whitespace. That passes
the "if not useradd_packages" check in useradd.bbclass, but for a
multilib variant multilib.bbclass filters the variable through
suffix_filter(), which returns " ".join(val.split()). The result is an
empty string and the check fails.

Fix this by inheriting useradd only when systemd is enabled, as the
user is only needed by conserver.service. USERADD_PACKAGES can then be
set unconditionally. chrony does the same for its privdrop user.

Tested on qemux86-64 with MULTILIBS = "multilib:lib32", both with
INIT_MANAGER = "sysvinit" and "systemd":

    bitbake -p
    bitbake -e conserver
    bitbake -e lib32-conserver

With sysvinit, useradd is not inherited, so as before no user is
created. With systemd, USERADD_PACKAGES is "conserver" and
"lib32-conserver" and both inherit useradd.

Fixes https://github.com/openembedded/meta-openembedded/issues/1058

AI-Generated: Claude Code, Opus 5.5
Signed-off-by: Peter Suti <peter.suti@streamunlimited.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 110814e9d8e4a43dfdf882121e19447968b00aa5)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-connectivity/conserver/conserver_8.3.0.bb | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/meta-oe/recipes-connectivity/conserver/conserver_8.3.0.bb b/meta-oe/recipes-connectivity/conserver/conserver_8.3.0.bb
index c32d6f9646..29bb6d147d 100644
--- a/meta-oe/recipes-connectivity/conserver/conserver_8.3.0.bb
+++ b/meta-oe/recipes-connectivity/conserver/conserver_8.3.0.bb
@@ -17,7 +17,8 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=b28513e7b696027d3d2b8dbf117f9fe5"
 
 DEPENDS = "libxcrypt"
 
-inherit autotools ptest systemd useradd
+inherit autotools ptest systemd
+inherit_defer ${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'useradd', '', d)}
 
 SRC_URI = "\
     git://github.com/bstansell/conserver;protocol=https;branch=master;tag=v${PV} \
@@ -80,9 +81,7 @@ RDEPENDS:${PN}-ptest += "bash"
 
 SYSTEMD_SERVICE:${PN} = "${PN}.service"
 
-USERADD_PACKAGES = "\
-    ${@bb.utils.contains('DISTRO_FEATURES', 'systemd', '${PN}', '', d)} \
-"
+USERADD_PACKAGES = "${PN}"
 USERADD_PARAM:${PN} = "\
     -M -d /invalid -r -U -s ${sbindir}/nologin conserver; \
 "
-- 
2.55.0

