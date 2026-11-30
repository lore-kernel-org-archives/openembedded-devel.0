Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28583.1796028510257051820
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gvNVkD7L;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b3b4944a0eso7308782c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028510; x=1796633310; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AFi37PImgr6dcl4GUzKSmXQJtPRHiAZ5EEWyVNaCSYQ=;
        b=gvNVkD7LhBbBmR9liVHc2sBAdkwwrssw3H3mifpZcPNRqhqpgg5hQO/nLpANKXqGZM
         x/GLN9rS6VeOiDZBmZzTM4vAtopEHzEpZqkLz2dVBpcH7tAhRJUGN2wN7F0j1ez4+5kQ
         i8rMnLIrNfLRytT1F/8u3dOiE/5C1Wcf9GIoS9BaZQdJfBXsyk6H1vO/MIe8+t15cpdy
         zdGo0TLESe7vnVjCH4ytAtutvosVmIC3V8OVVS8lSGNrPU5KFFrvN5oaeov3oUk06Zvt
         l8Fy+jytg84b9noKrF22p5NtCfyiNZdaotJUv4Oydc2Qv+j5WQNVklojwUMJjliwQWwy
         TNPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028510; x=1796633310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AFi37PImgr6dcl4GUzKSmXQJtPRHiAZ5EEWyVNaCSYQ=;
        b=joZg4UsAYmvtOJYfZEr9j8IAuC6lVxhqgxYC20qD3FBG1j9s6JlH4nIJwg3F5tOVvK
         dunyBPT5Ze4v6PIrpYn2tIVUprm1XQs+A7+AC7bprCL2Hs9NcDy06Dh/LXKGUPCHlhzp
         CWArQfUWhbSRulrAL63Dp68KJkX12S5yrEm5FHnnU7GVYqpXhJI1i78EypGbMoapeDev
         84drOzYqRdGjaRQ5HcbfBm33v1R8wYPcVmn34kknZlkE6y3ef2B1I6TmgVQEq5dDjjDM
         xtfwRaOihVPSRP4U+0KI2cti1/AUud/1RT/pHhGqj4nEmL0pktOH2MuS5SLVdV0v9dNM
         zakw==
X-Gm-Message-State: APuU4Z96jzuXsVFFi6Vo/wCwISDAoPBVkrgOeH06JYGZwqL3uMofg6Jp
	hqjHYATe24XKlGSPOUIMsgGKLAK0AdE3WCM7Lm9lfgWJcaCn+iG8O4mcOmmX+wUw
X-Gm-Gg: AZFdTZdkh3LOSai5cw+Gbkjndruv6z9QpEOeMM7xsvq0DzuJF/ux69EvzHySeNfmYJb
	6Pmqy8HX09dsWpC7IWfkAOCHFeLJGMkcl21a2IL3XWC7XUw14/3pVV5vZiy8vmfAgZMtwdq4CeY
	fT9UABISzRbmstp+PRUlzB1oQf4dDXJHYNn2IWqr6pBJo7gDWPrIs4J5BweEeynIch2xBfxjV2x
	vGa9zC1hva7NRICPmVpjLknde2uw+TYmqIxZtdt1CtvWs7uAVUeIHi3J+x0Fj3Ufk0CfstvQkuy
	dZMia825rwxgp0+7f/xCE/ZpfVPSv/Qn+POT2mh3RLeD0DDv6NzWlRfKSpgLmY8ttZgXkHA42TL
	CImyS5IJFpSmxKLwyJvmax3RfP2KEqRe1JCh15NcDtc5GQV+VbzSdop+vRwiYHUaSqr9rR28Bo+
	13iJ4sGSYev5uh36Vew8xWGrIRhsDyGhuOiXC4Ktw286rCYjmxyYPg79x7tx5kG1iJHqYQgIPNn
	Id4nU7JbEw+8FSIGF8/A38jLvKjaeTskKRDGetn1e4gVZFX1dAjn8nVDgy7NXWE8CYybZmqAtJw
	4iteRU/ZXVOxnumEuD2FOEJ+XHdtzIHXL0w0aDSB9wK1OOzRgtY/RycGXt9YVib5GbGIepU8sk1
	99mpFeb9LVeTBGhbh4tc/BpBgowx308FK5HBhQ5EONbVy/Tzgpuc+rvBaDRZzoImVOLvqrQcc1R
	Ehoe6pABRvxq6u5/Z2QgN7zZUexikxL56NKxVx9E+J8Eoj/thK2WdA1KunUbqyBy4QSzcIpogeS
	DpLiALlbNRdVjZBO+UjXWWiB5YrtpnnB+u9JVixvLokKYhQhrJypZfErsSKGHpDLQ81x33s0+oA
	qxmA
X-Received: by 2002:a05:7300:50c4:b0:386:121c:c275 with SMTP id 5a478bee46e88-386121cc3c8mr31469723eec.10.1796028509452;
        Mon, 30 Nov 2026 00:48:29 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 03/22] python3-imgtool: upgrade 2.5.0 -> 2.5.1
Date: Mon, 30 Nov 2026 00:48:02 -0800
Message-ID: <20261130084821.1501209-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133513
Content-Type: text/plain; charset="utf-8"

- Support AES key wrap (AES-KW) key encryption keys for encrypted images.
- Allow write sizes of 64 and 128 bytes.
- Loading an encrypted private key without a password reports the
  error instead of a traceback.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-imgtool_2.5.0.bb =3D> python3-imgtool_2.5.1.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-imgtool_2.5.0.bb =3D> =
python3-imgtool_2.5.1.bb} (79%)

diff --git a/meta-python/recipes-devtools/python/python3-imgtool_2.5.0.bb b=
/meta-python/recipes-devtools/python/python3-imgtool_2.5.1.bb
similarity index 79%
rename from meta-python/recipes-devtools/python/python3-imgtool_2.5.0.bb
rename to meta-python/recipes-devtools/python/python3-imgtool_2.5.1.bb
index 6ba236e89a..9e91584bcf 100644
--- a/meta-python/recipes-devtools/python/python3-imgtool_2.5.0.bb
+++ b/meta-python/recipes-devtools/python/python3-imgtool_2.5.1.bb
@@ -3,7 +3,7 @@ SUMMARY =3D "MCUboot's image signing and key management too=
l"
 LICENSE =3D "Apache-2.0"
 LIC_FILES_CHKSUM =3D "file://imgtool/main.py;beginline=3D3;endline=3D18;md=
5=3D0645fb61e2f961a110302fbfdb227446"
=20
-SRC_URI[sha256sum] =3D "226b5029beb0cdb490095edd59ccfa32edfa7b31450c2683b4=
4b1abb772e80d9"
+SRC_URI[sha256sum] =3D "1bf05d3ffbc547c5cb8ea73244f9cdd0b18816eced95a3c44c=
adbec37ca3bcd2"
=20
 inherit pypi setuptools3
=20
