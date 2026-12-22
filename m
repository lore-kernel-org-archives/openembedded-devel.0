Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71931.1797931789347978760
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=OTyNwUNn;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=kTJp6kIf;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BoJ52187716
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=lMKiQjU6itp
	Tx277vnw+Nr/j3QzphEBfOr6JE2Ji+q8=; b=OTyNwUNnUKoiTD4ZvvxuW+v9NSS
	CREhKTh8Iq1+mxvDG+3PuiuYJfzZtjWTdpYw61ALZ9FV3IWHsHVqefQFp9XpgliJ
	zTJQFKPArvBxCU3TiN01Q14QP/JO0F+ylVMgODKi167XB81Qro5I2FBPqGqc+LyC
	ug/fVNm2CdWzjjMNMSeK5rK1xH+Ody3tXH2yQWNXKOVxvmQ/s8M6Sc7xXaJR1gg1
	HvppJ17dccogKd54kUgWeUZo0+i0f0wlR0B6fgWpDaXNmj2gqwGbzMPNKw8p8A4M
	1sB2W1Pf7bbI1Di8VxMwiS7l7BhuLSN031Zl1aGqNsRE7CCrOarOxBSqnLw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc4022k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:48 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1c04a487203so673945c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931787; x=1798536587; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lMKiQjU6itpTx277vnw+Nr/j3QzphEBfOr6JE2Ji+q8=;
        b=kTJp6kIfMry+8yozIaoOItv9VNDeP08aC5Dub6km4XEQlQwoH6e4VX3xo6QnCCXXB6
         lBAcz5l3NHCy9m44mZHCaIElHmgHAqj776RnkAUWWVuLotdoznoY7mzOk8LJMl/NMR5L
         25x6jn0x+j2eZaSv4QV6AG4AlpkIUF7Fp1arHrzloNTJBg8rklyiCF8xbLXP0hjyK5MF
         s42jfScXap77A6pUWqRXQ+K2rsc51Lepzqve3vZ0cu1go9UmYP7V7yyQAMDwa8PIUpYZ
         uUpu799OWzTta8j7Iel16uQAbHSp+jov1slF4xWXtWkeKdj10Em/ojKubSJBoR+UwUGZ
         erGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931787; x=1798536587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lMKiQjU6itpTx277vnw+Nr/j3QzphEBfOr6JE2Ji+q8=;
        b=Ej4S+Tck5ixfE9pcbJhG1EUEzUCB4hCeWBMR5AwcnVKswUCIlhAc0R1pvjwOoK+CiC
         WyhD3yJuPMNE0ET/huG2xV6a/qm/J5d8zPGZEjKivIZ8yrjGdqxeNJy5xHzjn7FH1v76
         vxO7T10zAEdj7G9c3xfcO49KkOu3ftKI4cFW74qoWDc253WmM+GQVB8ykXhvqgp93NbD
         L8wWOiK6P9pb2I7/8rYJs6kOSyvboCNejFWJoz00asGFzdJmeqwfablF9+kzG1yJzQ+w
         CmT5F6vnQ8//gLIk2op1jlnCH24rrAuawxd9GkTzoqFFH3kspUdvZ4G7l6SNA61bmWPM
         R82w==
X-Gm-Message-State: AB4q+uG6TeR7Dy+PXYrK3zPEs91aeiB+CUnf53GdqyLFAlDPGm41EZQI
	fqp584PR5CrtZajG4/Jj9HJiZBpx2HnyPqEoalEsAUldZzhWYH6RspjTBtc7z4hO9ywRRd2QcyE
	YK2YvMHwI+IdP9UuaYHhPU4hlMkqBKlohmXIWhx27+GTpICWbQMqH3D7m3rBJAwvpFKYDOmQN4L
	OgwJFAw2mC4rHHP6NSV56SUw==
X-Gm-Gg: AZFdTZfVvnOrHugrfTceJK5uNfAP0kpFfaGRgzD9136hiTcyD3ythcBGJXwFhxZ78aL
	jM505oOnTTjwt5nrGl9WGFay0DGOrzLRO9jGLjWycN5UjbPls73Ce4w4MN5azv3XXZKKSQrJds6
	wKi9ZLS5ph1LhSPrtL4nrqif1o88Au9ogyAp1XQuRhlMlqouSSMPjPf/lP9l5QF6DNwhWVADLza
	BNwmOK+z3EKZedR9k7u9QC3FfuSV61/vHL2MZarl8a9sbWMjPshufp5bqMOoAycQMAfq56OOcw/
	bls7P7uFl+BSV/tTcxGju2+chu2oDeXV/VAi/f1ZXwzqMqeVbXpI53PVNgbxo6BHewuxyvMCVVG
	KG9ccD8R24fqHScdXRV40n+A/ujeqtD00La6nmYw+PCbWUVSw5AhEr+PZgiAMAYHc8dI0NS88zz
	M/su/5D+GFI6B+KWM=
X-Received: by 2002:a05:701a:cb89:10b0:1b5:5699:6703 with SMTP id a92af1059eb24-1c9b7132df2mr1529364c88.17.1797931786639;
        Tue, 22 Dec 2026 01:29:46 -0800 (PST)
X-Received: by 2002:a05:701a:cb89:10b0:1b5:5699:6703 with SMTP id a92af1059eb24-1c9b7132df2mr1529336c88.17.1797931786062;
        Tue, 22 Dec 2026 01:29:46 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.45
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:45 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 33/56] php: fix build of the bundled xxHash with -Og
Date: Tue, 22 Dec 2026 14:58:29 +0530
Message-ID: <20261222092853.1254691-33-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Z5AnBx-DDSWclnsbwiRdU9JgMvtzFvdD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX+n6JyT0ltpuD
 elQ4vDAYdhGocvoQi4s+M/OmOUGV7juqe/0/Ajv4qy/Apt4iTIWkNd11ccmrdzU+dA978W8y/+1
 bY8zUyprQsrhoj+38lBnbXkshNm1RiwDAKGXTiTmUe+vR99L8E8StX1p9Qc3IoZ4F5Y+OlOybS8
 Ca1MoBimE6HLPt8pn5s1WjSgm5TbTrmxQjFoJHBBCfnxhl3uqnJlmCUxEz4W78oAUyxgb7f0VQH
 jHL77FWb++z+tavmSKiUl9c3U1+QwtUukeRSi2F2fT+lmjhurA3bN5pi8yPLIyzOrIvP2/4ZNaF
 aGQDEphIYVPlsf19Qjt2zC827knAaRBIHJtiimSwp2+VLavwFvzF6PuqHsSqkqZdVmiYP+qjQqC
 1ckNYAldOC2XDH6OO7+jxGZDYWa6686+UBwJ5NQ85myxK/5e0CXfbD0TlLPSJcP6db/CjHmUBUi
 9sXgPj+OUm8CIATcXsA==
X-Proofpoint-ORIG-GUID: Z5AnBx-DDSWclnsbwiRdU9JgMvtzFvdD
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a430c cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=NEAV23lmAAAA:8
 a=67BIL_jfAAAA:8 a=EUspDBNiAAAA:8 a=NcCPJ4CwrdSMZPZY0cAA:9
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXxUHJTDTu/gMf
 WEg2Ujbtu+l9vzoI37oBU65QQW6/njUe8Vmh/SephVGgaBKtaVbbM8EEnRnfOUD0VOE7upVJfKu
 UWB0eI8as+R2PQ1bC844XB4+K8AvHRk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134829
Content-Type: text/plain; charset="utf-8"

From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>

With DEBUG_BUILD enabled, php and php-native fail to compile
ext/hash/hash_xxhash.c with GCC 14 and newer:

  ext/hash/xxhash/xxhash.h:4786:1: error: inlining failed in call to
  'always_inline' 'XXH3_accumulate_512_sse2': function not considered
  for inlining

The bundled xxHash marks its XXH3 vector paths always_inline but only
reaches them through function pointers. It drops the inline hints when
__NO_INLINE__ is defined (-O0, -fno-inline) but not for -Og, which
can't be detected at compile time. Upstream xxHash closed this as not
fixable in code [1] and documents XXH_NO_INLINE_HINTS as the way to
compile with -Og [2].

Define XXH_NO_INLINE_HINTS when DEBUG_BUILD is selected.

[1] https://github.com/Cyan4973/xxHash/issues/943
[2] https://github.com/Cyan4973/xxHash#binary-size-control

Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 8214a11d320dff9121ec622b45b2d1fbeeb71473)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-devtools/php/php_8.5.14.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta-oe/recipes-devtools/php/php_8.5.14.bb b/meta-oe/recipes-devtools/php/php_8.5.14.bb
index 4459469875..b548819fa9 100644
--- a/meta-oe/recipes-devtools/php/php_8.5.14.bb
+++ b/meta-oe/recipes-devtools/php/php_8.5.14.bb
@@ -127,6 +127,9 @@ CFLAGS += " -D_GNU_SOURCE -D_LARGEFILE64_SOURCE -g -DPTYS_ARE_GETPT -DPTYS_ARE_S
 # default when cross compiling
 # See https://bugs.php.net/bug.php?id=60109
 CFLAGS += " -DHAVE_LIBDL "
+
+CFLAGS += "${@oe.utils.vartrue('DEBUG_BUILD', '-DXXH_NO_INLINE_HINTS=1', '', d)}"
+
 LDFLAGS += " -ldl "
 LDFLAGS:append:libc-musl = " -lucontext "
 LDFLAGS:append:riscv64 = " -latomic"
-- 
2.55.0

