Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30607.1796191581784266362
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pk5iyWLp;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-380c28f9e35so13303826eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191581; x=1796796381; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yjVtcJnMhFCA6gF2BqE033QCJH4CKDAIkb8+KradQR0=;
        b=pk5iyWLpFFnw1lZVS/gmh/VtuADQ2njr5eliO73Kv0uFKkxqx2kzBYCrSRlVzXzWro
         KL0PLx8LXXbUZ5WvO6GAZoKsd4l5ypMYQCI9TtOo/R9UFeTTzHAGB06E7oqrdTwme0Q7
         u7JZva4gNvNpMbpHMMKFsYaevsMWdeam/vdJupy1pSRrmXYonOuiTpUeLpKd5vqAbLTr
         eDAik+/wynqXjg64DJ7kmR9iEgx9pdxNGp0xrajQYfB432eHd2+jHmp5X6Fg0n8Cevhm
         6DcSqOxTYmfa568YM/tdKwhq1SqNN7l7HgrdIUhpMhoLXSZR4hnjWjtU+e2F8lXO24qY
         H4aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191581; x=1796796381;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yjVtcJnMhFCA6gF2BqE033QCJH4CKDAIkb8+KradQR0=;
        b=G6FLhoDzjJGRq/osSrKhNJfjV1SIbPktiMPnnR/Oac/KZKlgwuENBJiYHNXZBTZVVi
         XIm9zhy5MkGFBIZk438BjK3gcWuSHmOM0D8RC2nBty+szkVTlAjFuF+FW6sgwfAODfrr
         WOoQwjOP2GE0X9jFy0lzVvgSaupmOYsVd6iOlZEA5tKCrBHmU52RPRPij6QAt9b0oVy+
         /jPOVrEAQdN2v3Zdus5BeJvMxITk04jESGCMVDe3qujfUAUWjrvuKsKpDUhjzU9PZxJ2
         XhsLM3hcDG7DwXpwbp4TCyDM1GcbClW40Vnyk+PcgSjUH9D8TKPYRLZ+kN0BLRY3W993
         oHfA==
X-Gm-Message-State: APuU4Z/Uq3nLc7gVb0+4q5ipLQrxqFzb7LISM8BUCcgFU04IsD2g7UG1
	75PoEhZz/bvmJuus5EFCg6NHsro60tdVcyVT3oG3SP/jC/GZsB4JpIKdqtKef32I
X-Gm-Gg: AZFdTZdV/thihnQD5mgOsYi0tyrdy7MvtOUF7N2cR6qe2CnEjr53DajN+0oZz9Ni6DA
	vKLn3G0eY+BqlPp47NkLKmLo00kpobMS3KKOTq/CKoYkJ7dkvczv7HE0kdZ3I0Q2G5Fwpm8qdet
	WiU03CBSmVXqiCAvz8l7+B3Cv201NvhFiVGk96+FwRjCkxE/8iS2PBsac1xXlsX8Fb6Ws+rcZ4h
	vtvH336jUc6ut4gFtB83/jZ3XCYjWMA8lL+sKTx4r+aW3zvjQj3vQEaigy3sozc8xoR9OAAKxox
	uGsf7xlSkDzc5vREwq9Or7BA/kTTEXrcP0uo+zUds5CUtidN/8QWkxGGM3iAQQnTqBKpgoqmSHc
	qwg0baNr/E44Wv8M1+75AfeMS5oRJVihGJe8Q6Le/Io20PL0wE8VZ8MjmJ2zrCpHLA1jeL5/ZdY
	mOCj+ZI1IhdrS7AFCVkHsabtZocQu/Pf74os5fNjLGgSA1L1/s232FNLKkCFoE/HIv8YC7vqKtQ
	iHmXSCTRnAf26D8yjzoZNnHEX3HS2qa7FozUCjA6leoQ9gP5417Vg2+7IFlte+iqtv3rVoA3rdp
	xTY+7BCwd/gsr7XMdVjoAIOh0bQeI4lrB1VXST0gfHiJoEgJyiRj3P3OwSd6RhAttcDhsgq4nHA
	bZyjSl5dmvZ2scsNjgawMlZFAatPsOl3LPOvhPLUXYgDEmBW5e3EGhAD25I+nfnGywQgTSiURSA
	rWBhq9UT9Hus9si9Tv5J6rthXkh0iYS9zO0tvhpGeXUtW0sJ0HU49PMhpGG3jfv/WDo3tRozSSd
	Scbw3l50Z6uLLy4L627EIA2FX0+ppqhbH+i3LIC/5VNuB5IxOZadcAh+XiBpiSsOHSkdZ3fiiAL
	LhoP
X-Received: by 2002:a05:7022:299:20b0:1b5:aa3f:5eda with SMTP id a92af1059eb24-1b5aa3f5fc4mr10911039c88.13.1796191580970;
        Tue, 01 Dec 2026 22:06:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90498541c88.8.2026.12.01.22.06.20
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:20 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 08/12] live555: Upgrade 20260112 -> 2026.06.24
Date: Tue,  1 Dec 2026 22:06:08 -0800
Message-ID: <20261202060612.3378528-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
References: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133818
Content-Type: text/plain; charset="utf-8"

upstream no longer publishes a changelog; changes from the source diff:
- RTSP request parsing is stricter: CSeq must be non-empty and numeric,
  and NUL characters in requests are rejected
- extra sanity checks in the Ogg and Matroska file parsers
- RTSPServer requires authentication for SET_PARAMETER and handles
  DESCRIBE and SETUP asynchronously
- sockets can be bound to a given interface (SO_BINDTODEVICE)

Use upstream's dotted live.YYYY.MM.DD version as PV instead of the
compact YYYYMMDD form, which could not be compared with the release
tarball names and forced UPSTREAM_VERSION_UNKNOWN. PE = "1" since
2026.06.24 < 20260112 in vercmp. Check the videolan mirror listing
for new releases.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{live555_20260112.bb => live555_2026.06.24.bb}  | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)
 rename meta-oe/recipes-multimedia/live555/{live555_20260112.bb => live555_2026.06.24.bb} (89%)

diff --git a/meta-oe/recipes-multimedia/live555/live555_20260112.bb b/meta-oe/recipes-multimedia/live555/live555_2026.06.24.bb
similarity index 89%
rename from meta-oe/recipes-multimedia/live555/live555_20260112.bb
rename to meta-oe/recipes-multimedia/live555/live555_2026.06.24.bb
index b6d2283527..1fabd00ef5 100644
--- a/meta-oe/recipes-multimedia/live555/live555_20260112.bb
+++ b/meta-oe/recipes-multimedia/live555/live555_2026.06.24.bb
@@ -9,17 +9,18 @@ SECTION = "devel"
 
 DEPENDS = "openssl"
 
-URLV = "${@d.getVar('PV')[0:4]}.${@d.getVar('PV')[4:6]}.${@d.getVar('PV')[6:8]}"
-SRC_URI = "https://download.videolan.org/pub/contrib/live555/live.${URLV}.tar.gz \
+SRC_URI = "https://download.videolan.org/pub/contrib/live555/live.${PV}.tar.gz \
            file://config.linux-cross"
 
 # only latest live version stays on http://www.live555.com/liveMedia/public/, add mirror for older
 MIRRORS += "http://www.live555.com/liveMedia/public/ http://download.videolan.org/contrib/live555/ \n"
 
-SRC_URI[sha256sum] = "2c54c2e090065849d0ab8cc7b06942f4e66dde17f2a0c80ae20b907d562c937e"
-# PV is a compact date (YYYYMMDD) while upstream tarballs use live.YYYY.MM.DD,
-# which do not compare against PV; the check cannot map the two schemes.
-UPSTREAM_VERSION_UNKNOWN = "1"
+SRC_URI[sha256sum] = "b22182db20fe554be886f74c453f6b900e471de9585a401b0b60228aebc27ef7"
+# PV follows the upstream live.YYYY.MM.DD tarball names; PE covers the move
+# from the compact YYYYMMDD form, which sorted above them
+PE = "1"
+UPSTREAM_CHECK_URI = "https://download.videolan.org/pub/contrib/live555/"
+UPSTREAM_CHECK_REGEX = "live\.(?P<pver>\d+\.\d+\.\d+)\.tar\.gz"
 CVE_PRODUCT = "live555 live555_media_server live555:streaming_media live555:liblivemedia"
 
 S = "${UNPACKDIR}/live"
