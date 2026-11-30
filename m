Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36151.1796056360119712280
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pntsrYab;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so2655608eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056359; x=1796661159; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yfy4c/pomGishe/c7HQ4mkUwgqJmZg0E1iHgDgUEA88=;
        b=pntsrYabn5wppmwcxfWriG+0FM4SCeBNXu7mX/DPGhKGU0NvqZcmYUUWolszod9VCU
         8GwmnejtLI8qAYKGQwqTv9F0pHWcM36PP1MYARMQ7yLzToxUO2kZqp4Xy7qYItnK8q9O
         bQRgyA8Vwb/t5tXKukHKZCCqQUcGvM/T5Aw5D70mDdN1KEev0Ol1yS6L1sQI3UKdt2Zw
         cWKB73Bbom0Q9JYgP3zAVEI2HisMfO7/1hdzh4ZCA1xsTVDW8f3nbq0Ajw5AIi2dhy3a
         HeStz6EZGRuirFwyx0cSps6Fjp9jH+0P0nOuZW15UYghkXohNPKgZPbUaiHiGTjtFzUB
         p9Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056359; x=1796661159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yfy4c/pomGishe/c7HQ4mkUwgqJmZg0E1iHgDgUEA88=;
        b=Qf72IzmCpjf46XfCqp/e8Kpp+aYjXRWkWhMFStWEq/mQPkGI7fQmIG6gXMgI6fHiCV
         Lpmf1kcewxyMlPhEqxXejUiiEuqz3ksLS1Z8m4i+cNUYPZjEvWHc053mugobK5qI2A+1
         GGmUba6l8Kon+46MlPCAO9hbrVdoJ6OZOPg8v8x+qrnXnjEav0I+snGbI6ZmTqsQo8Do
         oZRA+lwDT35UYuzEUy66mGLemceVKRYeorMBueVWrxbbPJ57MVHhM3atpIkzrDNDphmM
         WO65p7M5Oo/Vng/4d6dAxg/DrYP0nPQ0bLzpL8z43A1QR/SY61hwGGfEDaHhDUMOqFRS
         dsVg==
X-Gm-Message-State: APuU4Z8jGAmcNT1KdPsTfn1QgnB782w2wfzb60+tIs4WWn6ecrrc1/Gb
	5ebfzUdkO+B/JLF2lk3TDZ69F/cvWdq2J3IeKqjDLWbyvdvLF6aOVJ6fnLCw4wh7
X-Gm-Gg: AZFdTZdvDyWee8pDmA0xY+2GbSc9d7tzhBSS3kBbn4vVkrDYQ+zWUWoPOakEkktGl4g
	5tueAexBdzV+DO5tW94J+UpR0szlpxXAgQYuucJ+yA7SxmMvCak5B44reWloQS/CDQeyBkfwpqK
	R+FIcznWo3iTVTlhkdoGEQOPNaEi2xqVMYcEfDmw4F4fehDWnzNMk2v+RnY+lOG9A6mz0nfm6Wh
	Qmx2yNwAiB/bEe67nfBWjO4YagspDtLmyCdLjJs+7+WnoTH+h8qsUp9cKWADs3hnQBXAdJOW/6L
	DcR707aycxPs/sHkwTlSmX7uRczbLmiB4CnbIb8yGWIjgPo754aWqXt6QaSb5XpoyE6qtvPkKP6
	tFMsQPR0FjwBzUN2rlK7ZzWmXzZC3b8s6nHESPwnHxXrkx26yQwhxDBOwvsK6ZBozfTB//raaV6
	gTbMN2uiSRsD0Gaju3sHc22QaP2owrwBo8P0nBBYZZE2KxVKt4G+kwpyLh0TnuQbrWj5cfdh7C4
	ozxrQEQGo41PkNTBz65bw6vaFM12JRnlh22k67k+lMg81vYpp2uGxBCsZ2Ib0GDJdVYPJXr8Vyd
	bdPWVtKNrF7hpoBQAeLmUClU6C4l+3Gw7crs3y9UZx4fzUOu8xpSw2FT/WUkQa6AyPDbqc1Nxq3
	xqyEqz1SmPViik+mKUhYPZvQWGSn6NFGkHAfpAyxTTPIMFqZUT74fD7X04ylbREtGjteh7RJKHM
	q1tzDySqpO/H77t6gHCZL6AYqDhBV2HYPALh1HvN2jcdJqT/6eIMQ78n4yNXpQeeaT0oxSXu5C5
	D3g2MaIraYonUT5FstdklPZoOoNDuXpdMJW2GM5vM8/fBP9OBosCFoUnSKXTb3bS1H1zsDIVp/Z
	tOSk
X-Received: by 2002:a05:693c:87d3:20b0:382:8358:9e03 with SMTP id 5a478bee46e88-3856ef457c4mr36936404eec.17.1796056359433;
        Mon, 30 Nov 2026 08:32:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm100921455eec.23.2026.11.30.08.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH 3/4] evolution-data-server: Upgrade 3.62.1 -> 3.62.2
Date: Mon, 30 Nov 2026 08:32:32 -0800
Message-ID: <20261130163233.1629471-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163233.1629471-1-khem.raj@oss.qualcomm.com>
References: <20261130163233.1629471-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133566
Content-Type: text/plain; charset="utf-8"

Bug fixes:
- Calendar: limit which local files are inlined in components (I#672).
- Camel: locale-independent case conversion for protocol data, and CRLF
  in MIME part data.
- Maildir: support the 'P' (passed/forwarded) flag.
- Address book: notify views about every bulk-modified contact.
- ECache: fix a double free in an error path; ECalBackendFile: fix a
  possible use-after-free in the file monitor handler.
- WebDAV: option to not use the sync-collection extension.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../evolution-data-server/evolution-data-server.inc           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-gnome/recipes-gnome/evolution-data-server/evolution-data-=
server.inc b/meta-gnome/recipes-gnome/evolution-data-server/evolution-data-=
server.inc
index 5f27b97acd..dc74c4cb44 100644
--- a/meta-gnome/recipes-gnome/evolution-data-server/evolution-data-server.=
inc
+++ b/meta-gnome/recipes-gnome/evolution-data-server/evolution-data-server.=
inc
@@ -11,5 +11,5 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D6a6e689d19255c=
f0557f3fe7d7068212 \
 GNOMEBASEBUILDCLASS =3D "cmake"
 inherit gnomebase upstream-version-is-even
=20
-SRC_URI[archive.sha256sum] =3D "b75c823445d7d30bca797eee929809e8d389abbb8d=
471f68ae2af60972779f26"
-PV =3D "3.62.1"
+SRC_URI[archive.sha256sum] =3D "7872fc206b682e8fd8899bb251ad8790704f7b84f3=
bade48700051333573253d"
+PV =3D "3.62.2"
