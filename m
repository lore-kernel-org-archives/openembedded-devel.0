Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36336.1796056320813563965
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=g+At0jI3;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38190551625so20178652eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056320; x=1796661120; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uf4Hb8o2ByRniVFXNhhu/fx9ijnm9rmMWQQc+qo4RfA=;
        b=g+At0jI36elCEtaFCFAvQSMJ2Y7TdOGXYsTC7tIZwZo/uNneVxjbbnW+luHSPRW4rg
         04/0GKgeyXEclvW74biUzL7A2GzxYNqCa0+1olZ+l+HbeT3G8blNRobUQNbdil13HgUe
         6fsfcFmgRG8mN73d1wqtrfdU6PTQjwwLScLpqzCzexpWxY4H6lNQ5kHwP1avVOUhUYCZ
         gCC+XuPOv8BsM02YhLmrqliwOxpAQAku6aDTpy2EMUlGpaz1ztOySewzfS9tJkpJdcaZ
         njcrgFi8Y9AXkIO5V1A0YLrMLzWnXme8mCd4HEZIXr5dExGZg4JtrUmAvemQA4BtxDVP
         JaaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056320; x=1796661120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uf4Hb8o2ByRniVFXNhhu/fx9ijnm9rmMWQQc+qo4RfA=;
        b=U2EMo0TLT/7Ldo6g/lPjSHf3p+55HjmqaIJ8VZ0SNgPakQ98AODrM9Oo+rMVAlXVqR
         eNBQb4+iarH60h11Y6WAcSuUB8IQlbQxoQuYCP1DB8Nr5fV+u12yC6G0u3oGEslyfPsf
         PTy9kO/sWwKPUV0aZgwqwQW+qwhzllwtBVmsSKE/7HxPwN2d97So4rQiNcXalYZfB67k
         DUCjtLKSOotaPo0lfjMMXgsqfiWQOySA+VMW2cto3iZ7fd9qQcBkN+aPb0xA2tKngl5R
         YaEybsJ5bcqG3NrwjepicXrGEKhG34dX5qMkaO3bOnl9TWD1+qo2NJlgY6hybK3d7Eq1
         CfDA==
X-Gm-Message-State: APuU4Z8kq7Z8YCY0mkn533+HkW10AGr0ljIedwrX5ShoQ2uI4pW4JyVs
	8zunMxG5UHLyF5bWSssHF8ImIRaXXi1fpivZe83jhfAtF1+XG5Synru2WPKVhrae
X-Gm-Gg: AZFdTZcGpNGUiTlLwX1u8iStKieKv97PvFj1bcKARpbO8CwV3uwFIFbw5isqqlg7Q8f
	YZcqtBM4rMq0qKx7GMaALMws8t7OA+H+pZiv0gXRNPprIBkZr2wYChm3NDyMi1qhEZ082p6EhAA
	aKhCu4Fkpp0RByacEERtR0cKl44nZ71ZpehBk8wlXQ2FJ1bFPjGUrhZgJ9IY+jeT27G5kz3aHpb
	K5Zeu6Iaty34rfsUeEVTDmCNKd/D8UlLqX8vPIRD7/gg/27sMZi4J5sQqXlBDNClBTHHbMp4nOc
	cmj/cDSbCdszgBgmT4zmkZ6kC8yZoOLQ0eGF//r/Oj5KA6RZpa0GfyQfACv94SiRwYoUcUI9ftK
	DAEu3L75PQYQqYRplBkeB4wfbZBTWlnZA/GdxPoHSKODUmYKzcv8FMgXI4y3aStuxOvthx32vfX
	mMcup33iBwJkOWlf18S09iak18rv0oC7VL/Lh4yWwn2gwdHeA/yKo0+8x9Ef9AZ3qExIQLWZWdZ
	GYA/1KDUwv5ypLNtPX0hcqPVcbkl8+72vaHdFq76Gju5UPFhku6VfKRbjX2YZ3sOFLAI1Rg2h/n
	uPvmvP9AWFUaDLZLomt/7S4n6ckuxHI7kxHmnxMmRUNTxvL4qJA+oMas5UkadxWiwqzAHLlyPcr
	JSDQ0I9vDoU3EWz8i0+TT5hblW30LiP81nSbw7xHkukQEZqzPfzxs51BlDVI+xGRH/RLe+rethc
	4cYJPJWlblLohYCOy2THybnl9H0liGEhRSYmpd//vTccrymMse+Cf8du6anUIQVCAtSZPaBe0Mo
	tL3U+OiMcFCpzwsLIPT/aj+BNhUrBzmF4GhJaqw2EPpbjZCYN6mAmKn/Hevr3WGnj2C4m6TkPOA
	OGhK
X-Received: by 2002:a05:701b:4516:20b0:1b5:5a87:5862 with SMTP id a92af1059eb24-1b55a8759a7mr31514666c88.21.1796056320048;
        Mon, 30 Nov 2026 08:32:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm79143312c88.12.2026.11.30.08.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:31:59 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 04/15] weechat: upgrade 4.10.4 -> 4.10.5
Date: Mon, 30 Nov 2026 08:31:40 -0800
Message-ID: <20261130163151.1629071-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
References: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133544
Content-Type: text/plain; charset="utf-8"

- Security: fix decoding of incomplete color codes, which could remove
  the sender of an IRC message with a crafted message tag, and open the
  socket of a passive DCC receive only when the transfer is accepted.
- Fix loss or deletion of secured data with /secure decrypt and on reload
  of sec.conf.
- Fix crashes when /plugin or /upgrade is run by a script, or a script
  is unloaded while one of its functions runs.
- IRC CTCP and xfer (DCC) fixes.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../weechat/{weechat_4.10.4.bb =3D> weechat_4.10.5.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-irc/weechat/{weechat_4.10.4.bb =3D> weechat=
_4.10.5.bb} (95%)

diff --git a/meta-networking/recipes-irc/weechat/weechat_4.10.4.bb b/meta-n=
etworking/recipes-irc/weechat/weechat_4.10.5.bb
similarity index 95%
rename from meta-networking/recipes-irc/weechat/weechat_4.10.4.bb
rename to meta-networking/recipes-irc/weechat/weechat_4.10.5.bb
index 9d2b314ddd..a0bdcd689d 100644
--- a/meta-networking/recipes-irc/weechat/weechat_4.10.4.bb
+++ b/meta-networking/recipes-irc/weechat/weechat_4.10.5.bb
@@ -8,7 +8,7 @@ DEPENDS =3D "zlib libgcrypt gnutls curl aspell zstd cjson g=
ettext-native"
=20
 SRC_URI =3D "https://weechat.org/files/src/weechat-${PV}.tar.xz"
=20
-SRC_URI[sha256sum] =3D "9b67a869330f34498f08dcab49edc1c54e9a8af136188d30d5=
ed1fb8257106da"
+SRC_URI[sha256sum] =3D "1ad22c0ede147d952cf9eaa35a61c2327b05fb3d90b2952343=
92559cb2f866ad"
=20
 inherit cmake pkgconfig python3targetconfig
=20
