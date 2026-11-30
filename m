Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28720.1796028421116144166
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fJsRexnS;
 spf=pass (domain: gmail.com, ip: 209.85.210.171, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so3756408b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028420; x=1796633220; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mXkelWRfxD1JGUk/lOD30HnjfaL0JQjbmw4/X1WU6g0=;
        b=fJsRexnSjGL6OWnhowgF6TRjqefM6pmaiHNad8ZGK+2ZxTAcSfsxScCUwDRKx8sRVw
         KQXw+0OOqnzUIkFpGwmmQRu6nuvfnhl4l3uirGdBK7TQPoeTUzVApsdgOX6L/CXrHnx/
         P4gkWs1Rxprs7eMUPzX9XMNZEucbmGFCsIOvhv0f0j50ZDHb1TD9p1gbqhO3fhByqwQx
         vs5wyqHvsFdjZ5noqFOCDDfrp6GRbDJhvKMJeGeD8242GtdlrSd6d8vC7bxJeVGVSeKK
         zIbEsfD7ZaWx3F3No10wuchrzIPwAt9uqlNKvwp6ri4UKDljjg3+j9WVCXHWIF3SWnrq
         pFCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028420; x=1796633220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mXkelWRfxD1JGUk/lOD30HnjfaL0JQjbmw4/X1WU6g0=;
        b=ZKgatIm2aLc8qUkHFzq+e8pkU5eDAOdtT0HTa22TedOAcHXMQMCWLrM/WYKD9b2MvU
         uEK6QSJIltqTUxfn8xuZK4LCO3i2816GeQYwkQIXsh0R06hv40k2bFVM5Y+75DVdoVrh
         EfSPHkFWz/Yp6IB2yRALTHW386YbMNB54rxDqYRAHz/ZIkfLOvUzr1ua0aZo8DGUe0SE
         tZQIdLgOevn/oJt+7OYMOZA+dtO5nSVqSQNFPBPEhFltksIEXnbuRKVy+pNHR8huBHEm
         H3EGh0sZd/4L/QDwyHpuXYG0S+DjY1jPEx8is/Z9+84DMPJsIQUmcL+Fk3ZmbaWNeEDT
         DWbQ==
X-Gm-Message-State: APuU4Z/IkpOe6wlwEEHktMBNa/OE/cuG72fx5KQX7Bh3QeGyXMSfWH1B
	UHrpSx3q9bkPv1K11zKZzO4tdeGAngKdpF3Dj6GrejFdiN/xg4oxPFpPH7mgZA==
X-Gm-Gg: AZFdTZerA6jpyvNCzb9R/Ugx+2BYmrDCMiMG4bWgT9XT2kKVeDAfnA8O9b3cHouBQ2W
	aSzpBoasj4VFf6vxWh36wcyH+LV9qVjbvYqbjeOPbGCBay7vliQCIG5yfsaeU6ujrpzXcZQFOJR
	UvGXncwsWmZTXD1xfCHdnXA50bME82uMI4y7l802QrLZ7b8fDjtd4OKsamzzVYSIjBaD9Cmf87z
	TnvQdbZajKuqXB8S2lZbXvqBF6YfJLYmzTGhtGxDZWDewTtV923n3/LRlSV6bxvW+EUjdd+lFpI
	BmmFzTHtz1/DP9Jh9LqG076O4Y0aaO1H2iehuWXL9Irq+ApMjKadJRfyXr2MJtssSVSoSFUO9J+
	mAUT+9UZwt5AVcupSU274fJal4DkpOvKL77X6DDZHYot+e07Ak3DcxKuc8D7erMTllNfu+REvcE
	75gYnu3H22fym2T17DnrBmqEM5k/6EDqTgbijuZ72N+54ZJFZ+0L75wLpHx/twJtK2Kx6/xs5pR
	265FgDb62+ZvsMRpVFa1glbS/NtzGZlRZVf8UjkW4XIdk9RbrdNiZAjnUZX0J4eiBNLLkVgWcW5
	SpnMmtOdA+w+MqB+DJ4tbVfi7PcIcQeLO5odRJ3vgs/SZZnKWE/phWV90zHuoMRqa3dM0JV2s/L
	G+DthQfq2eo4LFs5LU0BgXq3Kq+n9lTSZ2SR3AFFI1AHjXBF3b+Di649A9mqnsy1rgQKQ/Xu/2C
	82R2dEqPIRV+HPcDhy4s/mV5+R4G51b7xpQ4i07DqUdUfnc0qnz3f2R8pVznJZrm93EqUmBsi+O
	L819rKmgPTQR5DbGBSU3VYfAJbXvjwuV3JoK+WZwiaggNimojx7mGAtxINaLzvapqkBs4hymKo+
	GTyf
X-Received: by 2002:a05:6a00:928c:b0:8a0:20e0:b131 with SMTP id d2e1a72fcca58-8c87bac50eamr29945907b3a.19.1796028419834;
        Mon, 30 Nov 2026 00:46:59 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:46:59 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 13/72] libtorrent: upgrade 0.16.28 -> 0.16.29
Date: Mon, 30 Nov 2026 00:45:44 -0800
Message-ID: <20261130084643.1500716-14-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133450
Content-Type: text/plain; charset="utf-8"

- Restrict metadata placeholders to trusted sessions.
- Reject overlong, surrogate and out-of-range sequences in
  is_valid_utf8().
- Handle curl zombie sockets and fix CurlSocket::open_socket().
- Support tracker warning messages and fix several tracker timeouts.
- Keep listeners when changing to an unavailable port, and reject
  4in6-mapped addresses on bind.
- Refactor peer request scheduling and connection state.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libtorrent/{libtorrent_0.16.28.bb =3D> libtorrent_0.16.29.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/libtorrent/{libtorrent_0.16.28.bb =3D>=
 libtorrent_0.16.29.bb} (93%)

diff --git a/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.28.bb =
b/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.29.bb
similarity index 93%
rename from meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.28.bb
rename to meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.29.bb
index 2c171cf61a..8993bb68c3 100644
--- a/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.28.bb
+++ b/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.29.bb
@@ -8,7 +8,7 @@ DEPENDS =3D "zlib curl libsigc++-2.0 openssl cppunit"
=20
 SRC_URI =3D "git://github.com/rakshasa/libtorrent;branch=3Dmaster;protocol=
=3Dhttps;tag=3Dv${PV} \
            "
-SRCREV =3D "392030e0fddbe4e423d059d9322382cf44aaaaf6"
+SRCREV =3D "d23f5ef5d4b91c7592e16f9a72c13e7d537a9ca6"
=20
 UPSTREAM_CHECK_GITTAGREGEX =3D "v(?P<pver>\d+(\.\d+)+)"
=20
