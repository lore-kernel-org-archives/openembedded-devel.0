Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6338.1796110228893993442
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 23:30:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=cGSefPcE;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=U2srwSwu;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L0Tr2580285
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 07:30:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=3v9jHeSzm3rEmmMh1a+cFFVN+S9pfuGnPfj
	eExFVDXU=; b=cGSefPcE1YXcvGLy7RSHKl+0VQT++hNAqGR7ivaIrNT6Xxpon8d
	KS+B/QjIrFAC7tU3veJRiuABYrBtth4LRgHcYM6kuV8JsO5UHlOHvpTYz3lJHVpI
	vY8WfvLBMzBHey322/9HPbApgjE+1KVPd/4CgxZoUGM91pa5vmHf1Ff5Bh72d4Qe
	Ai2tq1WWKLJOxqnE1mmv2ndQioYzzSuqfN6wkBKubQk8AWi7n/ifK3dhRf9atHZ9
	/+MQtew+HCOa8+zlFfvNMWbsePrI0jES/0lgzKSKEfrcVnk7d2ZiTDW8jaP3HCdZ
	28PW/+bY0Y0FPbFDg4mIZByuyfgwjFXbKKw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3k6yb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 07:30:27 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso13338432eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 23:30:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796110226; x=1796715026; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3v9jHeSzm3rEmmMh1a+cFFVN+S9pfuGnPfjeExFVDXU=;
        b=U2srwSwuUdOz0eLra4rocccqHGnhmvFCWeGnqB8NqCeB4QZ5D77bIuH+7AXFxyruGx
         1On1HgMy+VJ1WnYRGBLdJZwTZOxP34+fzHygLEvelkp9tHrdKQskPTCZ6oMCV2lwsuEp
         hzZyxh/od56scnyC6eUCuf+X6RqrnIfeB9t+2DLa+cnGY5AAj5KsiAWo3Svu7AuJedMv
         Qb0AU/uJtSp6gjtZsaGy4wNNzPDe+nLTrcWKK9UYR6mJh4ZQJy3yuUbumFkQfNzFt/3p
         niFWOLjeOX3rXfcNvWmDkIs4dqmiDmm+GSCkC9TSbYI+VB1hERX5vwcNKMZfzgkmEUfq
         X3hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110226; x=1796715026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3v9jHeSzm3rEmmMh1a+cFFVN+S9pfuGnPfjeExFVDXU=;
        b=f0lP5mhwzs95h1qUeI5fknHI3YDLiE7tEVmmiC2Nue4BMv6JcmJubCtRnFwgjvyLDi
         60TJRF4QNu8x5Axs48zTPSeqBCy1FcoxPQkcNddxRpoqusEoIG8fhAo8t1WzUUI0BW3U
         2FoGZIQQ/vfrPSpA6M/wUHlF+dmW8CygUQJshWXg3KXVO0hIYPx2/A4nGL0zKW8eAxOA
         ca/8hCC/xab/52N1d++p6+XLtR/odC5GspAOZjDicmhwvsEv9bWEzdMx/1CBNMpxCVWt
         ITo6bIAYFRMmYxbsC45RYVqghrRXDrsZGy+ZOquWHaVIc7AQJIODjgq/Ph5+kVIVeHHi
         gD8w==
X-Gm-Message-State: APuU4Z+mmG/KRLtfqCQa2QjFFrbsb5y0KikxR+hk9KN4fPDXNL5nN17d
	oq4tn/C37FgWGnnIiB5neKH/mLgWfxa3o1mzsXVnHwTvHf26wl4Z2ffOW6LxMT+JyLcHvPRSXhE
	ir2APnTJmIlbxpzwO6F2gmTtDkkT7GKTuKpwxl0Wj60bAD/7eQcPsRjkm57AHRzxedTG31pd8/F
	XJbFRAwlLrlYQFuyQu9CDUow==
X-Gm-Gg: AZFdTZfUt8SPI5ro8X3MI1A1VV15G1pIwgL/mktqKXrBVZCB8A3h8T5WD6IIj1k6+dn
	LDjRFwlgTfaJjohVE0jwmYQJlZZcPLo/2oSHch+FLsY7r3+/dMtaUk4GAzxbhqXZfxmIH5eQHnP
	/XY67HF9dx5Ew2h7XW65bUyclpiy8a2zBMkUh1KDTLC6bDpKP+UQvzGLkuHoBypjnrBqmJfQkVU
	WnFmix2U9ExkkW/v4AhG3xO3f81KX1dStkT88mqDMAToEEdbfya9+Becml0NS3L/4/uSPzDyCsP
	Beo/o9guFlyt4L8cqytwNiBY/1UXZPlg9+8QX2EoRAhf0UK/zzavH+0tETqKJlJoOjKmrmkM91S
	t9mNu6DgEsXfNWT1qWhkc6dKf9rHTw5tWcTWx3anu7YTPVv4l5DuD9R1+5jWgKdGRHyoC4NoSY+
	xyo74c
X-Received: by 2002:a05:7300:ce11:b0:385:4608:5679 with SMTP id 5a478bee46e88-3857141ad51mr37412224eec.40.1796110225775;
        Mon, 30 Nov 2026 23:30:25 -0800 (PST)
X-Received: by 2002:a05:7300:ce11:b0:385:4608:5679 with SMTP id 5a478bee46e88-3857141ad51mr37412175eec.40.1796110224597;
        Mon, 30 Nov 2026 23:30:24 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm72397616eec.18.2026.11.30.23.30.23
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:30:24 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH v2] php: fix build of the bundled xxHash with -Og
Date: Tue,  1 Dec 2026 13:00:18 +0530
Message-ID: <20261201073018.4053558-1-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 3z3adObJPoZkX8tElHK5duN8YIyNJ6BG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyOSBTYWx0ZWRfXzKbhzJGBkFn6
 KIh2MGFctGW4S0jnEw8G9UvsI0EEpXNRZXYl/km+xXMVLiRJ6IleXo04eeP/zBS1V9pT4gsTzHK
 PbDKrsSEs/giABU2zbyMZRL5/GDqvm0AHiW9HTNquEcrnNidwS6ieCs1AEGRiL6HAwqCuSaMjpI
 amqZWiohDjFJcmWc/bObn1Lbg6OB1c385RprmnHQ2OdYMKrV2nt8lz3j6F4FPCiRV8ICeqVACMT
 pH4Mk9OvIKD+ixiiSzKIM0yNNncsHubeHVqdxdt/MZGI9YiBirjC2NnDARaHYB6dwNABLPYBBVv
 PS99hFkZpUOkcMwBF/3z/6sYsgGKoecM79gavf3hJo9OpI0C9T14WbXctQ2KBbfADc75Vw4PMYD
 zPQWr/kea+qAy0TI+Cm12XdR/z5qR1/VSielCt6B7PonkHO4zlmEuNkwtpaXduioV2Ba78V33Ep
 Fd0IwDWULVTXq5YxsbQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyOSBTYWx0ZWRfX8tKb934LYVb+
 fynD3fabkubKX44tbNEHPb4xhDOdNmvvQwJYQX+e5nk0HPiHBETOXI6NbjtlzwWDyWftEnghgz5
 mLQuao/8qyvM92X99EhQ/yIc084uS8I=
X-Proofpoint-GUID: 3z3adObJPoZkX8tElHK5duN8YIyNJ6BG
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e7793 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=NEAV23lmAAAA:8
 a=67BIL_jfAAAA:8 a=EUspDBNiAAAA:8 a=NcCPJ4CwrdSMZPZY0cAA:9
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010029
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 07:30:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133743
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
---
 meta-oe/recipes-devtools/php/php_8.6.0.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta-oe/recipes-devtools/php/php_8.6.0.bb b/meta-oe/recipes-devtools/php/php_8.6.0.bb
index b6cbf02a2f..1fa897270e 100644
--- a/meta-oe/recipes-devtools/php/php_8.6.0.bb
+++ b/meta-oe/recipes-devtools/php/php_8.6.0.bb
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

