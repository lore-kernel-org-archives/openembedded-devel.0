Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7210.1796713167123274447
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:59:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=JESWfUVY;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=SaAHVHJw;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B867rFF344763
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 06:59:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=xaEiBMIrZFb
	HE2TpRcNgKJ3EdPvd1RCod4YOm2rt2Jk=; b=JESWfUVY38eSGKBWDv+LwjqVjwR
	LND50ofLYNJQVt+Yd+AFoNF+LcKtUNEQ+1N9a+rR/rnYHmGXLvE+4rRgY6AKkSH+
	C1LTIxkyDRcKcdbeLwcuLDp34YrHeLojP7wyuqb4abojkjbKBNbbvWmNrZnZwsi0
	np0sM9s2EAUegEvLxpKn4QVF78YBgUzWEH6sy3MJBkt6kKDTGC2UiJMLbLm8WGvC
	ffDqb/AvqwtbD2OuTc+fAiXTnjypLUiVSE1ezzW1ZUlpSIcCL/CLkHzbDEu7OvlD
	jDJJ9FIFYxuujq/yc5EJL7PNQ7sIDN45U2snsAGFhpBhOj6Y0Ev1ijNcMCQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf44ggm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:26 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso3984411c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 22:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796713166; x=1797317966; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xaEiBMIrZFbHE2TpRcNgKJ3EdPvd1RCod4YOm2rt2Jk=;
        b=SaAHVHJwq9K9RMopPesisLPMfWbWfzAjQKfdDNc4EnY7qU4nMLbEMvGNQlyBj+5V2p
         ap0z3slFtHJ1QRynTP6rWi78fjyNJmGGa/mzfaWldFiFZPVzjkWVxFXIuuBkZfVfFC6T
         3QOu3r1luQOxFERpnOURqywM6iVXW/UNqmWYIa1/OXlLDVa3GVy3om7FSR+WRH/qHykc
         OPptaYSYPkd8uqnPdDaekDLtG18g+NkosifYWkc1EyzTDk/SfmyR2YXgsQVUk0WnmJ+0
         wns7ywXBWyZk2jqFQz1PgB8X1R+58z8oRreeoIGbhyFtsCWcXlbPv/Owlz5h2wmu8U6Y
         GPBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713166; x=1797317966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xaEiBMIrZFbHE2TpRcNgKJ3EdPvd1RCod4YOm2rt2Jk=;
        b=sAAs0AyY/D4XgA0NgG2UHjTnx1YhEHCInpMtgKIhXMAO7To2rxMRYDaJqpxoHGqxzl
         cFTJudZ9FOsmMP7GdDiyzN4lxuU8/Ouxc6o9jtPPWg3S8uIXZ+FkQHFeYYulcdHVkxSg
         FuOOz3n1uuUzo6nBGbCs0/8BDwRpQ+Bs1AxrUEvSLs+O+FDXH5RIHZuNJH8yjpbEi6ef
         /68PDehIUnF4YQyhwhV09r1/VvJpBQzKC+STNSnlxH/Q6Z9JFzvVvJBhfxOxD2z0g4UN
         2aNcg1ozC46eo+WfbCg3B5aivgcXXu7WTENNdQItEg2QNdz/xM+idLDFGWttzNEoAUtA
         HaUA==
X-Gm-Message-State: APuU4Z8lZSSpfFgwIhUe6uAfqJKWwgnMRVeBhJiWXC5fuM1qwpDLuAem
	zpyQ7u5pUgWcVj0xvfWhi7wpMnZsXuS+1MMpwVHwykW48peSlRg8aO4Z08Bxw66+vn3T9yrAbK5
	M4TkK+m/q9+GoAcm8ZiG8Cur17Cv3s2uyJvB0efatTb3L2c+8CYj+NYwwR+aMzGh3bYuqxBnBY7
	wfEUqQeO+d+BCCPMqGDfIdJA==
X-Gm-Gg: AZFdTZcy7NBW2UJrymgfxeBmwfjKxmpft6g+beaH942Lk8/2txO3R2JCqLGer4P7f+r
	UKJ1GQykT0kzP3Tx0bOwEEoCmzjFNTkqncVJAxEC8WyNYOdc6D03BpT9BFg1DXibW2osSpy8Kxy
	UlxFcld7m3Eg3tYs1z8GVYLsgxPy57NKXu2KfpQ92a34WLGf13+D3NkdQaaygTDuqrbkUWYqqAR
	XYYj9lHhseEbWIQqDVxiBp+JVY6nyQEl2eDwrjzpriRmOSiih9CqzbVybEXafjlbmipjDJ2Ziil
	2URvwHPUHxzF+JFYhW1zIQqIioOKTEaKhIZ1gRKe1sGciRN9bGqlC7mwK7xBGJNSy+nbikHdBQ4
	sloVeoMWQhPaYwsUFPksf1GojHVfBBMfypkxfHb+5HPuSX56ocmaL09R43ochUgU6+Q9GBxlWwr
	79bUSj
X-Received: by 2002:a05:7022:b19c:20b0:191:444:425 with SMTP id a92af1059eb24-1b5d705ed06mr12466357c88.2.1796713165829;
        Mon, 07 Dec 2026 22:59:25 -0800 (PST)
X-Received: by 2002:a05:7022:b19c:20b0:191:444:425 with SMTP id a92af1059eb24-1b5d705ed06mr12466337c88.2.1796713165306;
        Mon, 07 Dec 2026 22:59:25 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm42483998c88.6.2026.12.07.22.59.24
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:59:25 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [oe][scarthgap][meta-gnome][PATCH 5/9] libgtop: upgrade 2.41.3 -> 2.41.4
Date: Tue,  8 Dec 2026 12:29:08 +0530
Message-ID: <20261208065913.3464820-5-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
References: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: uwuoELy0KlUBD5givCuThPJrAdxMtg0V
X-Proofpoint-GUID: uwuoELy0KlUBD5givCuThPJrAdxMtg0V
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b17aace cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=vaM9gTuQhgYQtFo05CcA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXy8w8ApttUpa5
 DCCcbalBhGe/Q4VoPVohWuahjMaf0uvB9drCc3iMekjIEIuduYLlqOIfw6IbI/ns+/KEOqbmgP6
 JAUKgLs8Y4BrhHFTT/MwyyhT6oGgtKM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXwujVDitCinDy
 HtxLq1FbSbRLUZhISuLmRdWRQhvRUHwyQWk140xn95YGriR+QpVrjdcH5EpoEeLyIQq0l6qd2eO
 xeZacPV3OpI2Ou+89QSNpBKq/uENmSvL8fCr0z6eVDnsvZSpOvU2jv22pUM1DxLgB+cjL3icN1W
 +hHYlaHaOt1bZ8UWau4U8j+xb2HzPNkOlTSyLEn+yc2ZqqKif8+0AiPcK9y9Kb2De0ID1nH7c1r
 rr9wYQV4rf2ZgN2vQjs/1I0bkzv3SYQGmpbFwEjWll7+8tUqVkQD0IquVdstZhdw7SEUnTZvGtd
 jzGo8GfVsfQbIZMZE6N10T6r1b6b4mcfaz+yWvzgo2N35U61kJdo4a3NpfUwRsJzC8cuPvPMKjL
 p5yq/5B0ZXgf0w3asr1FxgY/gmDxcwMVSEYB/Z5tVr98EVa1k6xt6JSxOqGX+F5t5fVkiX/MHKw
 2zQ7aXUITimxa5XNcjw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080025
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134216
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release: ensure null termination of a buffer and skip the
colon when parsing smaps values.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 5c5d0f8c3a26d7dc95b355e84a07e4af3abb98cf)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../libgtop/{libgtop_2.41.3.bb => libgtop_2.41.4.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/libgtop/{libgtop_2.41.3.bb => libgtop_2.41.4.bb} (80%)

diff --git a/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.3.bb b/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.4.bb
similarity index 80%
rename from meta-gnome/recipes-gnome/libgtop/libgtop_2.41.3.bb
rename to meta-gnome/recipes-gnome/libgtop/libgtop_2.41.4.bb
index 5587baa0f7..1b5630552c 100644
--- a/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.3.bb
+++ b/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.4.bb
@@ -7,6 +7,6 @@ inherit gnomebase lib_package gtk-doc gobject-introspection gettext upstream-ver
 
 ANY_OF_DISTRO_FEATURES = "${GTK3DISTROFEATURES}"
 
-SRC_URI[archive.sha256sum] = "775676df958e2ea2452f7568f28b2ea581063d312773dd5c0b7624c1b9b2da8c"
+SRC_URI[archive.sha256sum] = "d3c18158549218835a00517d9c454a2de825ac7808efe84101a8b7e2a8ab6663"
 
 DEPENDS = "glib-2.0 libxau"
-- 
2.55.0

