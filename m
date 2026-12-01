Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5870.1796107492335562303
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:52 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@qualcomm.com header.s=qcppdkim1 header.b=TFoLdCPB;
 dkim=fail reason="dkim: body hash did not verify" header.i=@oss.qualcomm.com header.s=google header.b=V4PPcs3M;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157huJ3936333
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pQVp1K0KB16BtlLBB030iQXyIuZHT4b9SkLTRJRcPpo=; b=TFoLdCPBBq0v/Oz1
	ccJ6vqtmuR2Gp9cmHgxzBe6ib1OxyuZdR+sK4pwja6MP9woQOZRKlLayGJ6TpOUc
	d8PInvNTBSQRYDF+TchRIRjTpuNq4j856qX5UzOGL99JJkvQoKe9eR2luweI6ehe
	0Va7hicMTnevsnUBgXvUl5prAwvIge8ZkDY6biUnyq7ch2wfaNEp97AzR7vc6Hc7
	PU7DFFKQrQ+mFKTK5+o1pQtYOycvqyjiz9wMJKViev9MNHuWEkHs/CYaTaYhtIf1
	dh48dYZzH61uXromOKdmxSg38VvGcvAqGosnTnVUnVHe3j3VGGBWDXGIG8BadRAc
	RnJTFg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth0bds-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:51 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5b37993ecso4025428c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107491; x=1796712291; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQVp1K0KB16BtlLBB030iQXyIuZHT4b9SkLTRJRcPpo=;
        b=V4PPcs3M6uuxw5WBOD8xMdyIksrihTTpWkeSgNUI9ophixgkMGYfchflUIwrVFILkZ
         4uxLyMI9QhqflSBjtaFtr6+PbI64FngH9jJRNfHNwbcKvWPPlS1gG5qYaYTcGOiIf3LR
         9DItEAOoPDneThv3tL8ChopGBD73P909igoZo53uS5m08DZ46McF6+0By04rCbl37cBp
         M+YEJHfmbzA7d+1ToK+l/dOYIf5upfc9JC8NLTDt8Lvj1bgKZAPSKRIDpE2eD8tD7pTB
         RUTUHAwvJGihzyY3VEqguRB22wf01uCgum3mH9BxFHlDIhG96KUhu360lXFoOfQlgsQO
         uBVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107491; x=1796712291;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pQVp1K0KB16BtlLBB030iQXyIuZHT4b9SkLTRJRcPpo=;
        b=pipK7S8AbBKFwf+VmKKuBTZXedttzoP0L/41/G1wzUK0oeleHT+QiCbTpxQMDl8GPB
         04T7UU+cvqpRWZX7qOTSRZvYKuI51+O1EZ80U+a273hD6JutsqUfGYiGAO4nRMfW8zDn
         sl4nFo9z1eQmEFCKr/wMo9SDvJW78MEEFjnLhy3pytQXbgK1Mi3eB/bB2rKsHOvgNcYR
         a3fkXifDgNzEpUrEpArDnDbjTR7f7Nj5P9+jnoYpFGcVIcE/mCkDIXhL0IFqG1VusBdw
         Czy021Q+Z6taf7tBNvQPqhTDRHq3AogKEsJEXGXVm0qROSrBJF7+lL0g8441ZkWLiBJt
         CsvA==
X-Gm-Message-State: APuU4Z80vI72+0NIP4JoxPp0T6sqAvAYuF3FfAzedfwMd9hhjAqv+V5f
	Qbo757V9Psdl5Q0KbPVuXlybnRQgHpvJQWPbf59aFww33uGCxEB++SrtnyLb4jdlEwAbqcxGcbN
	X5p5rFGiyUcJMgkFsy/S5zv77TQK+CyrrDPZi9mxwtvCvnACp8BcQxPCWxy/JmcwoNPXhH6L+zV
	McvRkJegnRk+F6Fy4nC48cqg==
X-Gm-Gg: AZFdTZdjXPJcgAb3JHIvZBIQmOj4SofoKZ6TiXLiBWydjxERV9FsFMjfJW5QxX76H0C
	OncFTGg0ejy/xqi/3/NYEf/20DkamXLfVldm6XtIg20Fw4bWItoEfuldy0dy0fAp1DoTBQ4pulm
	7S46wIfj5KQFsGfoNN9nV4Q7Qy+ymEeuEe/whFpQCIjqnMqlV1FSTEAlGYbzKDetEyEovLTyCbU
	USuZ/Y2lxf/eUc3m/+b3Da1trtCxRJZXUA6d8/w/RNIgfHxGmZ3ogpXfuijxJP2xIDQ3c6RV+37
	g+gUerKUibt/MK/qYwtGwTp5DePpCTN6GY1N7n3OGpVirzzkjUUQy/PS1mo1YVygkya6avojoVS
	DW68J5LNzuxey0FDisw7pWMrlQKoLyaQTRAKhZ7E1bIjf38DTjjKmYlpYasBv5VERdDuGpMkLQ/
	DpHFDc
X-Received: by 2002:a05:7301:4308:b0:385:496e:80d0 with SMTP id 5a478bee46e88-3856f55636amr39721863eec.29.1796107491133;
        Mon, 30 Nov 2026 22:44:51 -0800 (PST)
X-Received: by 2002:a05:7301:4308:b0:385:496e:80d0 with SMTP id 5a478bee46e88-3856f55636amr39721842eec.29.1796107490518;
        Mon, 30 Nov 2026 22:44:50 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.49
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:50 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-webserver][PATCH 24/45] apache2: upgrade 2.4.70 -> 2.4.71
Date: Tue,  1 Dec 2026 12:13:40 +0530
Message-ID: <20261201064402.3934788-24-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Proofpoint-ORIG-GUID: ALxecMWXfwNqZ99GuVHjB76SDiRBXNDk
X-Proofpoint-GUID: ALxecMWXfwNqZ99GuVHjB76SDiRBXNDk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX0jk+eENCcHhC
 qfh+OsKCVZ5e+VZBaupfem+PZyIzQVZRthO6H52Ub+WW1tJsSxTLK27TrWeveQgYJ74v02CZRnH
 Q/EFEQ3scN4Zq9XUUPjPthtLDcvtkew=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX2U8+d1LeY9Kc
 lroX2seM+3fGvs40qVWkMywM4hJv18b33rsi5J6u7ZXcLt5F4EPH3bvatSrGVpXxJJaLKMQjwqS
 zH5YXABb4D3Rlyl5a9g5o4TYyW6CrZo6qKx2FYJt7ubuH/UN0j1khFKBjNlsS4MerKcjfPlEopu
 5ZZhgwXZ9d6pwVyOXsnXPIpjcF3r5TI/Uz3VYaKpPs0cHBJXRyX8C7XWEYMN6m+gxw8Gi1HiUys
 /FxnnD9+anhowOE1Bdd2uMwZC8bWUJ/UQOD37RHOEkrmrOam6qYvwmwKSc6gZn52DNG1HvVxPrm
 VWcOpfCn0IwLery3sFcd9MlZfeDy/69BntQqq5PnjGmdnUjwMSpzOXHdGNrdovKVKu6/mhcO6hi
 48iwFfsQYHL67JAbouNSkk2HxXKjjzGinqqJsInJBdtvsXkn8SSwFR9YUbSWffHj5NjzCelHLK5
 P0o1oc85US02/dksRgw==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e6ce3 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=sMBj6sIwAAAA:8 a=6Q1iBYKiAAAA:8 a=mV9VRH-2AAAA:8
 a=EUspDBNiAAAA:8 a=lRnE2RJdlnYLUBV3jWYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=GlCOrFihfEn5QBknV7nP:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0031df01.pphosted.com id 6B157huJ3936333
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133718

From: Jason Schonberg <schonm@gmail.com>

Fix [buildpaths] qa issue in config_vars.mk
  ERROR: apache2-2.4.71-r0 do_package_qa: QA Issue:
  File /usr/libexec/apache2/build/config_vars.mk in package
  apache2-dev contains a reference to the build host HOME directory.

Changes with Apache 2.4.71

  *) SECURITY: CVE-2026-119618: mod_http2: heap corruption and RCE in
     assign_headers (cve.mitre.org)
     Concurrent Execution using Shared Resource with Improper
     Synchronization vulnerability in Apache HTTP Server's mod_http2
     in assign_headers() can lead to RCE.
     This issue affects Apache HTTP Server: from 2.4.55 through
     2.4.70.
     Affected releases of mod_h2 from GitHub: from 2.0.8 through
     2.0.42.
     Credits: Anthropic's OSS Scanner, as vulnerability
     ANT-2026-MAPKT6MZ

  *) SECURITY: CVE-2026-109163: mod_vhost_alias 1 byte stack buffer
     overwrite (after CVE-2026-63292) (cve.mitre.org)
     Stack-based buffer overflow vulnerability in Apache HTTP
     Server's mod_vhost_alias (after=C3=82 CVE-2026-63292)
     This issue affects Apache HTTP Server: 2.4.69 and 2.4.70.
     Credits: Gustavo Aiello

  *) SECURITY: CVE-2026-106023: mod_md NULL pointer dereference leads
     to child process crash (cve.mitre.org)
     NULL pointer dereference vulnerability in Apache HTTP Server's
     mod_md during HTTP request processing.
     This issue affects Apache HTTP Server: from 2.4.30 through
     2.4.70.
     Credits: hexb1n, Yang Song, and JiaSheng He of 360 Vulnerability
     Research Institute, working with 360 TuLongFeng.

  *) mod_md: MDHttpProxy and MDCACertificateFile can now be set per MDoma=
in.
     New directive MDHttpProxyCACertificateFile sets the CA certificates
     used to verify an HTTPS proxy.
     [Michael Kaufmann <mail michael-kaufmann.ch>]

  *) mod_deflate: Read the gzip extra-field (FEXTRA) length as unsigned s=
o a
     length byte with the high bit set is no longer sign-extended, fixing
     inflation of gzip streams that carry an extra field.
     [arshiya tabasum <arshi bugqore.com>]

  *) mod_remoteip: Apply RemoteIP{Trusted,Internal}ProxyList to the virtu=
al host
     they are configured in, and merge the proxy entries of the main serv=
er
     and of the virtual host, logging a warning when both have some.
     PR 70207.  [Arturo Bernal]

  *) mod_dav: Fix handling of invalid or overflowing "Timeout:"
     request headers, which could silently grant a lock with an
     already-expired timeout instead of the RFC 4918 maximum.
     PR 65788 [Arturo Bernal]

  *) mod_http2: Correctly handle the asterisk-form of OPTIONS requests
     instead of rejecting them as malformed.  PR 70195.
     [Arturo Bernal <abernal apache.org>]

  *) mod_http2: Fix duplicate logging of header limit violations.
     [Michael Kaufmann <mail michael-kaufmann.ch>]

  *) mod_http2: Fix a crash creating an HTTP/2 session with
     "H2PushDiarySize 0" and debug logging enabled.  [Joe Orton]

  *) mod_dav_lock: Fix dav_generic_load_lock_record() reading the
     indirect-lock key length with the wrong width, which could read
     back a wrong length on big-endian platforms. PR 70299
     [Arturo Bernal]

  *) mod_remoteip: Log a connection closed before a complete PROXY protoc=
ol
     header was received at info level rather than as an error.  PR 63893.
     [Joe Orton]

Signed-off-by: Jason Schonberg <schonm@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 73ad47df724ac6d4ea7f6fb9d6fe2e40ccb0ddab)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../apache2/{apache2_2.4.70.bb =3D> apache2_2.4.71.bb}           | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.70.bb =3D> apac=
he2_2.4.71.bb} (99%)

diff --git a/meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb b/met=
a-webserver/recipes-httpd/apache2/apache2_2.4.71.bb
similarity index 99%
rename from meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb
rename to meta-webserver/recipes-httpd/apache2/apache2_2.4.71.bb
index f34d622495..35c4b2f8b9 100644
--- a/meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb
+++ b/meta-webserver/recipes-httpd/apache2/apache2_2.4.71.bb
@@ -27,7 +27,7 @@ SRC_URI:append:class-target =3D " \
            "
=20
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Dbddeddfac80b2c9a882241d008bb4=
1c3"
-SRC_URI[sha256sum] =3D "1eefd7dc95836c5872894ce8e6a37f773d5a6764f0766869=
d39b8bcf0b1bafc3"
+SRC_URI[sha256sum] =3D "2bc5da5a33c247341de082717d4ebcb5cb49e8b73a05b7fd=
df7d5d6dc2f8de62"
=20
 S =3D "${UNPACKDIR}/httpd-${PV}"
=20
@@ -134,6 +134,7 @@ do_install:append:class-target() {
            -e 's,-fdebug-prefix-map[^ ]*,,g; s,-fmacro-prefix-map[^ ]*,,=
g; s,-ffile-prefix-map[^ ]*,,g' \
            -e 's,${HOSTTOOLS_DIR}/,,g' \
            -e 's,APU_INCLUDEDIR =3D .*,APU_INCLUDEDIR =3D ,g' \
+           -e 's,${HOME},,g' \
            -e 's,APU_CONFIG =3D .*,APU_CONFIG =3D ,g' ${D}${libexecdir}/=
${PN}/build/config_vars.mk
=20
     sed -i -e 's,--sysroot=3D${STAGING_DIR_TARGET},,g' \
--=20
2.55.0

