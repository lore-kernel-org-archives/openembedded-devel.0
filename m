Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28585.1796028513016179343
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NELOKZGn;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386cf1041cdso9001016eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028512; x=1796633312; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALg1gaWpVTDWGlqpmZQ179pea4PwCNBBlj5W0Geqco0=;
        b=NELOKZGngCtVilarzFvyvqT53NMfqppYKqKUKMr5j5/7Fm0T3mPkPoCAQd2Oo9D9eW
         zQqVpGBpTkL/5TxuRh8fzRWYJyQxLFT7XW2PE2yDOHFB8fwS18oMuABpeeM70LoBqJPt
         r0j8rGgcnY4/ZGwFlYCtA6kwQNDWVXP6t+NfGcnbvXr/f8SMlRQDoguOlgRratUPCOXp
         lWeldehFFL1x68UOtKWKXpbgv5MDVUlvqI9a0USv/gJAg9Epc87OGj7B9D+5VZD/j/L6
         nmpIVafa2teoOgAC/8oDODu5bVwWrLYSF/+Dmvq8bC1TNQx32bT8srwJLbWnNDUaUeTe
         LQKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028512; x=1796633312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALg1gaWpVTDWGlqpmZQ179pea4PwCNBBlj5W0Geqco0=;
        b=FZcCb8Zttz+MBHpU9Kal/0UuaIJBnL3eDehZ8pt7Rg/ote++SbEBe1kTRGbjcst1Ud
         BGZVWcLzx94R2q9zTAjB/qEW1omOmcbfmFfUDu7FTdUvUplz3MqODqOO0bxiEpeUU+PF
         lH97OXMxtrcErObIqkuRyXwwfJl8x/tCVyq3bzqb7/wEAjejZKwYfWCSDw0ULNNXlBFM
         oMC/h+IRTUMuh8E3PgPchvnRpfh5KWgd+Zdo3Ws8NooWOmw+YkhjoRHNwp1VJvfC/puT
         SHeTKuOqWcjxVSVYC51uPyE7+4HCULtifu2eiUYCD+ap9jN+QywdDUHuHo1ywEQ6CYWY
         vngA==
X-Gm-Message-State: APuU4Z9aJ4aTH/IQOYzVDyQ+aS82ipMjnKfxP4MdFEBxRD79dbnf2Gjf
	OExpfCx6MhygrEfkVwSzjIWyDgIVs0LJzxBjrwvWLNfyqp3IGoF2iMAVFvkuqelM
X-Gm-Gg: AZFdTZda5CQhToMiO494PLAmMmVkBfLITQfroSfYGrzmkx9CUUc33+Wp6c7yckUxx3t
	tIkxDOqz+8P1nuyvV09GcT4I7nU8Wp6JwULsGGAQtOVnY90lLKEyAB4gw7w5kKjRtbZw4b1jpWs
	aU2NsHlH97C1pQBDit69UdBUbiJJvPKmFjv+abhkCbguphi/H098daf0cXTcSDFqkLwFa2QNuL5
	zydmTFIxZ5mhhLzxzDTSM9rG0F7KrQjiuRDx7b+zHTDM0R2kcqV+ghqAWNzgap6IAcEwPIa3wqv
	PeC17I6Z0Nx/x0Q1AjGYG/hqerVlYMXkXktox1KMGZ6/NgmAYfpl+IEE+tMKXr/ZVNOxe1yYNtO
	ROOMPQolJbt/r3M94wkvr0WFbvV7YwHdSLyVHlZswOHK7rbVNTRzEr+77EUBzdddPEzaHdmj2wM
	vjxz2OoC2XgoGfpstuTI/gsEwkSWMqNFx8P/W6faiCYhqokbabaGaEAG9O70+3/vAWHo3U4sKku
	Ay0OBLTuSVQRrg8TiHAnTfgqkwf7U4Fs3qurSyGVAxdRir3bwqhn46XRou+W3z+2Hryxkfy69GS
	xQI19po21w9ixAIbBR2vRL0w4jcQstYnrggdY+6yMA/wLAhIne/bsXvneXkRy5EAKoy32ZoICT3
	K+OusAN648zaPGReihorWDd0fMsAd1CH/qTrDMwUPeLyuyWwAitgYu1JVp13rsSiOFSg1m1ZZeX
	3cPSR0gQkXHuHVu6B14azsEcolljTcRaH9vIQ7czo7/Rkyf8wOZw1C89J+lvDdJKRxo/a/kqd8k
	tbBYmaqJJmfSuwmtKWR5sAr1nVAmcRP5h9WVrozwh2xTjtwzgKnICPm1n+ZvKkolmNOQUBKs/bS
	1K2o9xIvFueQ2DL2If1j7C5/DQ==
X-Received: by 2002:a05:7301:909:b0:386:a3fe:44f3 with SMTP id 5a478bee46e88-386a3fe48d9mr28413316eec.4.1796028512369;
        Mon, 30 Nov 2026 00:48:32 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 06/22] python3-texttable: upgrade 1.7.3 -> 1.7.4
Date: Mon, 30 Nov 2026 00:48:05 -0800
Message-ID: <20261130084821.1501209-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133516
Content-Type: text/plain; charset="utf-8"

Fall back to text for NaN, infinity and very large integers in numeric
columns.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-texttable_1.7.3.bb =3D> python3-texttable_1.7.4.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-texttable_1.7.3.bb =3D=
> python3-texttable_1.7.4.bb} (74%)

diff --git a/meta-python/recipes-devtools/python/python3-texttable_1.7.3.bb=
 b/meta-python/recipes-devtools/python/python3-texttable_1.7.4.bb
similarity index 74%
rename from meta-python/recipes-devtools/python/python3-texttable_1.7.3.bb
rename to meta-python/recipes-devtools/python/python3-texttable_1.7.4.bb
index b892ca6876..9de4bccd35 100644
--- a/meta-python/recipes-devtools/python/python3-texttable_1.7.3.bb
+++ b/meta-python/recipes-devtools/python/python3-texttable_1.7.4.bb
@@ -5,6 +5,6 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D7a97cdac2d9679ff=
dcfef3dc036d24f6"
=20
 inherit pypi setuptools3
=20
-SRC_URI[sha256sum] =3D "ff99aa7562c6cbcd0982cb6fae9145126b19878182496cdc46=
b8d6816721c5da"
+SRC_URI[sha256sum] =3D "b5191c88819aa3a6ef1ffdc22cf80cec773692aee9368a8f44=
f3471902cab9a0"
=20
 BBCLASSEXTEND =3D "native nativesdk"
