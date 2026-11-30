Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28532.1796028415265555130
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:46:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=J0vlRXdO;
 spf=pass (domain: gmail.com, ip: 209.85.210.171, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so4975192b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028415; x=1796633215; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B14RWjcLAgsLEuEvSG/9/IOFTH4Y27yPgxLg8IERfm0=;
        b=J0vlRXdO7ZQ4qOsyjgE8NCSnDSh0p4Ev281MqYUorCZBsZQ22XDvsD7KjOd4cpfFvD
         wSU8fHtr4cBLCuGZrwwOb/Gcf5imrKSJRG43scBfN2mB0LjFIldl/hpa1qajaHiM42fJ
         LUOG6pssyC/O2CbI607ET3CPDsO0BpKBIxAlwV8H/CMgOdWPPl1NvbMXwb9pMe0oSuqc
         8/BNZoceH82DriDBtufvKU/VwIdI2urGu15CXWH3ccrM7ogy2gqYwNUUpZQVG5Tw2Xlq
         Y5qahiSdObToFmQy3TX1GXE2VKWuY6X8zT/bBSjLJoMsc2AOD/ug2tUwMR9TUAEgXVMw
         6oMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028415; x=1796633215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B14RWjcLAgsLEuEvSG/9/IOFTH4Y27yPgxLg8IERfm0=;
        b=BKLaoFVCNLV0ND4KMDthqlqBMEy7JieP/Ju5xoTtXfz+TtWu0SGx2itbLRcptgwWzm
         20j5IYsQDB3pmZ6TV0FILiOZqeBwuPjovKNHE4qjG9vW/zaikve6HnSJ1PEX38/TH1Dz
         i+r7tRfgJVDekYeoJrtr0+O3DEQidSC6vz4b6ea+qgiIQTTVOJRIjVlWyZq5y49AeUXS
         z/05FPIllgJv5AF6yuoR2i+HZMizAz1wqoJmXhISSukmYATBZJv6LZkheR/QD+OZhv0w
         Kps9dxVUnF0MLEbulCqUsUMWNMozWCRULJMtmHyaZNGxyfR6rejtj3v/7Hv7AHzjH/ZZ
         PGTA==
X-Gm-Message-State: APuU4Z/QUqQwJJWDRIqMtwQarf7oxkeCWIO7rWiHW/qVuksaMbPwsxYI
	AUPdPZ26SKGtN+IJiZ2i9aqXp543P6ExurCLutB7udvYMjyTzph3n0uLPwPl4Wm/
X-Gm-Gg: AZFdTZeDOv+eX7hWhoE74BSEgiK3RQ3/71w+WiYIQ8RH3hFhuMprBrxwBYeVd/n4LDL
	Sr2W4bPzEoM/dAHP3AK1UjAejaVXvkn4VHwjTImoKjaD9Krn5m9Vp3JbXQy42DaZCe8dKQwbUuR
	b6dMeRXjLZuFKCQi10I2/xeyqbLt55KkBmYvIIvPkECJrmU1OajZg/2JxZX9lZ77tWoToEtRexB
	Gemf71zSlk49BSmBadZSdAJ3Dyvna9vhQQ2TKbUDsjY77AjUyt/7eA8GwKTokg0dWeIDJ5/uiyX
	R1VU0v3VN4ywRhEEwFaraSQi5EmP6CiuuQ1QvLvVBB1l6eRrMvI+hBHUh3imVJX+4LYAU+7lois
	45mR+/S1UjWjZL5kJZiBAjLy2HnCKAAU4GXR5E7QPJotETqhtvaITBOxFWnO5406/sFslwtxbnk
	uEICFT8VyWhdUiTSQDXag8W+BZIG7mjyhicJNjZQUOCQe5L5pGteFhtHMupiigHLBkwlGg/PVog
	03ZttJ+PQlrw65Uvf7y2iiKJKx8D4xo64qa5dOYud+cPR46y8hSc6NHmfzfb481PADEk/NXOtF2
	+fq7Td8+GwWTApG0berhPbBJC+IxfnKRoxZGS9ySCeLeeS/lthPClpDw8c1oFJRKQ/PdlGPqfjf
	pA7sl/ie4tPz6tzKvYHZkg6D92lXxp5whTDrmvxZJsWGe1u2jLiCKZVidPkTl8b88FdjBLA+rej
	lXyyDNmbaMpm8SUTVaOvPHrW3LYF365Vcz3wTBhsF/7KzYDiHiE/SdJx7HKdZB2Des/X42HQWrW
	ogm0ijMhqIpZi+tDojLeoTqE1EgKgE1azc6RzqynSAXPPgRlc+P+3XKJuQtaf71Iwuy2RmDe8Wq
	ocmk
X-Received: by 2002:a05:6a00:3c92:b0:89f:c156:d211 with SMTP id d2e1a72fcca58-8c87c485878mr32300831b3a.31.1796028414582;
        Mon, 30 Nov 2026 00:46:54 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.46.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:46:54 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 08/72] bpftool-native: upgrade 7.3.5 -> 7.3.6
Date: Mon, 30 Nov 2026 00:45:39 -0800
Message-ID: <20261130084643.1500716-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:46:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133445
Content-Type: text/plain; charset="utf-8"

Linux 7.3.6 stable update. bpftool and libbpf fixes in it include:
- prog profile: sparse CPU IDs, events grouped by CPU, scaled counters
  and cycles per run, zero perf counter snapshots accepted
- correct CPU IDs in per-CPU map output
- light skeletons compute map sizes at runtime
- an out-of-bounds read in the kprobe_multi link info dump
- inverted tracefs validation when scanning /proc/mounts
- libbpf: BTF.ext bounds check overflow and BTF dedup array comparison

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{bpftool-native_7.3.5.bb =3D> bpftool-native_7.3.6.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-kernel/bpftool/{bpftool-native_7.3.5.bb =3D> bpftoo=
l-native_7.3.6.bb} (92%)

diff --git a/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.5.bb b/meta-=
oe/recipes-kernel/bpftool/bpftool-native_7.3.6.bb
similarity index 92%
rename from meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.5.bb
rename to meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.6.bb
index db07e217a0..b03db77111 100644
--- a/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.5.bb
+++ b/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.6.bb
@@ -10,7 +10,7 @@ DEPENDS =3D "binutils-native elfutils-native"
 inherit native bash-completion
=20
 SRC_URI =3D "${KERNELORG_MIRROR}/linux/kernel/v${@d.getVar('PV').split('.'=
)[0]}.x/linux-${PV}.tar.xz"
-SRC_URI[sha256sum] =3D "8f293f83d54f0b7b9be56863ebc5e4ea79d73e530b4ae55c57=
2be97ef39f0990"
+SRC_URI[sha256sum] =3D "8183d475a76a0faffa92d6cd500af421f589dfd0300a0f1060=
bb875e11d45723"
=20
 S =3D "${UNPACKDIR}/linux-${PV}"
=20
