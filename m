Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36340.1796056323297864481
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UMqlrTss;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b59dfe466bso3486069c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056323; x=1796661123; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0viQDH56eveuGxMGnXoeU+y/Qtzw3un17GD2rZVBrI=;
        b=UMqlrTssNGfV6I/J2Ci8X/z5qLzZdTBIVbEFQzOpdKWjEf5Y0dX3TxfSz/IqWguEIX
         aIlouIaE0wvGqEJD6QZ5yiLmpB8h9xgNWPvxHL90fNQoH9cEpEouRRpPmJZNK+6hX00b
         90YFBybEDVNBfe41Zi41CDfvl7ljWfddm9CraV14HsKk0z1MnBGkbCswnt54t5vVNBUA
         L6lXJjgU54mgADqqj/OJ5m7kwVjoczTy+gsLMyhru+53klVne8NS5uqKsydVPwt0Z++l
         EndBZ5nTcqXig00vS9gSGT2bKtAhdoT0Ec+xQkPAdbVcreS9RtQUaQ8lyjv1TKaYRpNW
         yvSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056323; x=1796661123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v0viQDH56eveuGxMGnXoeU+y/Qtzw3un17GD2rZVBrI=;
        b=xDhCUnpU8uh0aKgSR0UyJ/zqGFPg4M1Msk04ZgLE45nGRiVdFVYhk/8GE6uTp1lqLa
         uZgjt/wSN0/hsU72CxSZLPP2t038LF6Fjw5gxXD66Zegy9TdROyKB4TA79SYE5yZa3rL
         suewZKviKp3FI3GDrfup3YIi8BbHw2wVUuFK6VKMfdejKSnBJ8C1bApLwHVVIEm+GUIX
         8EqGdOP6WBShwKdZ/oRys7fvTSFtAhTtsx3aQ5ZO0mk4oRGnmurZAUhYVQU/89+H+M/5
         Qzk+YNfeRmUoC+JwYnvDC1+7jX3jYALEzl9M/PTOG4u5aqwFG6L/v3R7NTQe7ShRPZkk
         Lqlw==
X-Gm-Message-State: APuU4Z9dhfDIPIAiv6nUr43zwxou0wOwXfBOEuZK8ZaEun0mx5jqFR0S
	uPkysFLmK+sAnZapBr0wZ9+wArWtvYiFvqO0bysLvsrhaadBsQ7Fvg9sDT4gzW4+
X-Gm-Gg: AZFdTZdl0pjVmn06mI4+KRgolF/LUvegHZS1cOA83PsVmc3jvK9IbOwghtGlxClWAnJ
	l/AZ77yfMZxOJi4ebswOLGy+GYvTiEOvfVKTsfX+DrcfT3QYLM3cEWju4zV46PXYugCOURM2UtB
	8Q+Ait1SAIOTotEMn+VRxfoP172uRyx9D3NmJ5NkA/KgvQx6dfSVLt5UThg+aQdVnm2fEkkX95y
	wKOh2/nbF58sSPr2/VVXPaiJtvE+fx9zkTEchRVWklfi+tMJYP8ZPfpZUFLoFBSUXsg7K+AKplR
	GPE5ck57l4HIliE4haF4yjQGh90DK9ihM33ey8Ml39I54g9pGiIkKxsan/t5BjA1trRMzdW1nQ7
	2CFBRtVfHIs9G2wjKlFsjRfjqZKfbqv6zALEokXkd5GPOV00DO6V4e2b//E+VuiK72xGDdkjz4a
	2HVXKozI5EBN/tBeu0WpK5mVwC4ZEc05lYF4bAfC4kfwHAAd9S3SPq/F78iwQ18Qrg2754bXGOh
	wqEjcNb4KcZwyhy7uH/ln8bd3TuaqcogrORCDXrYSy09Jy8V8e7ZW9/JNznqmTC60ALWLRDY+H2
	jnBZbxR60BIjB/S0xSWX26CHo+3S3l3OTL6IaWDTb1Dx6B/gtWLG4MFpnpc7C/wwmeVrsVDn3Bg
	by2ZjYVJd9aO9PW6nRRYY9AEMIFIPQRsNi83Sb2GXReiaPTP9RWCXWuMcS6JJY3DnFyxD5nVcEQ
	VGUgRzIC3sqTl3G7tUYhY7nZXhHPhVmKlJuqyvjFNw8IUymsnpAyGfyBAZJgMBErpBfal1U9BPS
	v6TSFOTF2e3OdyaBbwS/SUfaCcV6Ujk5NSJ6AQlZwthkT2A57npzvmRpAGM2hLknDpNrlaGahk6
	i8VY
X-Received: by 2002:a05:7022:130d:b0:136:c443:80e5 with SMTP id a92af1059eb24-1b5568a15b7mr29065726c88.6.1796056322585;
        Mon, 30 Nov 2026 08:32:02 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm79143312c88.12.2026.11.30.08.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:02 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 06/15] openfortivpn: upgrade 1.24.1 -> 1.24.2
Date: Mon, 30 Nov 2026 08:31:42 -0800
Message-ID: <20261130163151.1629071-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
References: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133546
Content-Type: text/plain; charset="utf-8"

Hardening against malicious gateways:
- Fix a one-byte out-of-bounds write when logging a bad packet.
- Cap gateway responses at 8 MiB and bound the packet queues between the
  TLS and pppd threads.
- Keep only printable ASCII in the OTP prompt and refuse non-printable
  characters in XML values.
- Check the authentication result.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{openfortivpn_1.24.1.bb =3D> openfortivpn_1.24.2.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/openfortivpn/{openfortivpn_1.2=
4.1.bb =3D> openfortivpn_1.24.2.bb} (93%)

diff --git a/meta-networking/recipes-connectivity/openfortivpn/openfortivpn=
_1.24.1.bb b/meta-networking/recipes-connectivity/openfortivpn/openfortivpn=
_1.24.2.bb
similarity index 93%
rename from meta-networking/recipes-connectivity/openfortivpn/openfortivpn_=
1.24.1.bb
rename to meta-networking/recipes-connectivity/openfortivpn/openfortivpn_1.=
24.2.bb
index 0ff2a31f1a..824425a25c 100644
--- a/meta-networking/recipes-connectivity/openfortivpn/openfortivpn_1.24.1=
.bb
+++ b/meta-networking/recipes-connectivity/openfortivpn/openfortivpn_1.24.2=
.bb
@@ -3,7 +3,7 @@ LICENSE =3D "GPL-3.0-or-later"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D3d575262a651a6f1a17210ce41bf907=
d"
=20
 SRC_URI =3D "git://github.com/adrienverge/openfortivpn.git;protocol=3Dhttp=
s;branch=3Dmaster;tag=3Dv${PV}"
-SRCREV =3D "a40a2d588733d48534eb78cd17b90142e5ba039b"
+SRCREV =3D "decb38238e110bb144e866921f6c8245958aebae"
=20
 DEPENDS =3D "openssl"
=20
