Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36343.1796056327101397682
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=tl7o4PiM;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5a2fca231so319666c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056326; x=1796661126; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+T/howXPg8rev4ASFVxTJHyOAfRAOMbtnKOIqmJSCNI=;
        b=tl7o4PiM2U2098P+9RsjeVZ6TziGgKwqZror+nITYvQXjwrrRHoUfIZULWsTbdt8Du
         n+fFhN5/fl8tBfNKRGPSGOdSwby++2DBUJ/+zb8Csmom8/Re+18yD6bB87VvrWRguqUb
         g3eRViDBrkBXAiAqj5n6noULZ9YA6UjggVg52uYvFEv9KDYiuLBKDyXdbJLRBlRNPFfH
         NMjV+FR0dd7BiM/X7iI9RNY4PU0Lvo3zIcmhVwTZk/TKyowyPEYw/KZWVyqPIITpIdZp
         n/T6TQBHgemX4k9+3e7qSSrQCmTR+h2P01Fl7YTFqaQbsF8yPW5WwoR+qKEl597uL4jJ
         wvJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056326; x=1796661126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+T/howXPg8rev4ASFVxTJHyOAfRAOMbtnKOIqmJSCNI=;
        b=P9EHB+UV7HkLOpJ2AI7s6RPG9nVJiOa9hkIrlXSVvqJ6FO7DHxnt2C5IV7JZGSMF6D
         JJuhdtri2z0/Gv8nfRuwL8os7n/9XxmhrRxRylYzpRIDkchmX+6+sjU+kSkXOkqKSs9C
         bqqClO6dmvPZbkspCFqvf8Vi6T+Ypb8VLM8BNp16j/ynlGwap62mVmuhVbWGmD+Ay0V1
         bFUZcO4C0Ev242ieq11ZiIgn4AIW4hK+I4lOHlbf2WpiG7nLhfygp1zBsS+G5Lmd56S6
         KKWH26tjN9yL2kFFEcTFOPZkPNVSz0vyvRseV0gQsSuTiV49UhxpC+/IhPjrRQEUblft
         jWRA==
X-Gm-Message-State: APuU4Z/TD2H/BIjfuERn52ePwiZrgffs5lPHc85BvXhAlwOvE9dwoRsk
	EvTKAyhAgtfXftIliC0K8IKLaSJ6HBZf+HPMd0UbTmyZoWXxPNGA2a1rA4pr8/GY
X-Gm-Gg: AZFdTZchqUjT6E+nbdoD3m6ijwqfPjmzP0j9qMSKmBhKEH6b1EjybTEMs7nPY9tTN4+
	HjPY6rQ5n8GBL+B1lagz3yQawd0yyirmNO0ylFlI6fJveQEkYs4YT8IHY9MINVn5vweoFx+zkgP
	vmw1KOELiDow0RgrxoMAPOMiu7U5vwOHsFSpGS8k1BPG2MwxEeEqJVoXwqhoaRwggnIkh+mwq7X
	tQgxEwcvlKYhGeQvJHMFqZWG5YQrh6I8ZgZaA1SLNf6fpSAQOlz7btd4Z/KX9WLEbBNnPQhjK/z
	mxzPHy9MCPOxGHuAT+/OBpCrzKjqxGRcp0LwQayBhxLihYHZUXOBI6+fyGdEQLPDoGkUntCAKKI
	MLqV4wtjDsgDIEt1YCQY7Bl8vokXa9cwmjQz1hpeUnoEk28s4HdZ1oc5S+8QKbNiiaTTFQ9WqKa
	5DbxrO1zinuREvJpeKA24xKovhMPVAWRJ43e9mA/P4cZMhfz73H3PCmfAW3IEvVmFScheUxFR+r
	tT57WvuvqCoTfanzv9zlHfIT03RAYssK5j/wjnRcTpeiR22CKeIn3XS3/fOoAyQWUtkNyyCCoH/
	KILcR0xSQglQ4+NDbizfEJ8Nmqynb1JkzqGDkiKccOyEiDHvJc8Fs3oqYZcxYlWNyKLfQaqo9pN
	rMz1XI/ASe8ko/d9meN1mG+TpMQIWJbeg+Q6QQkmtz9Ex3IYU2UIlVnhHiDKMNzY/xx4Pg2lN8k
	DkZeZItFr5ziyxIbaHX6YhLcBOYlSS2WUYCJJpepecpD2bVHfz5HyUpnAUB3evpZ/64vnDmVkEC
	5pguhD0h7QunI7DDnh5jPG9GUQ9K7F650cYlAJfZmDkveu7bjMj6ZLetcoSBaGtdQ==
X-Received: by 2002:a05:701b:4551:20b0:1a9:4d51:8c33 with SMTP id a92af1059eb24-1b5569167b4mr30788763c88.18.1796056326425;
        Mon, 30 Nov 2026 08:32:06 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm79143312c88.12.2026.11.30.08.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 09/15] usrsctp: Update to latest tip on master
Date: Mon, 30 Nov 2026 08:31:45 -0800
Message-ID: <20261130163151.1629071-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
References: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133549
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 848eca82f922 (2024-02-28) to c8aebc95f877 (2026-11-23), 32=
 commits.

Integrates FreeBSD SCTP changes (address change handling, data chunk
input validation, heartbeat timer and locking fixes), fixes a locking
issue when adding a remote address fails, and fixes the build with
CMake 4 and GCC 16.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-networking/recipes-protocols/usrsctp/usrsctp_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-networking/recipes-protocols/usrsctp/usrsctp_git.bb b/met=
a-networking/recipes-protocols/usrsctp/usrsctp_git.bb
index 8f21620584..ea7cd682ce 100644
--- a/meta-networking/recipes-protocols/usrsctp/usrsctp_git.bb
+++ b/meta-networking/recipes-protocols/usrsctp/usrsctp_git.bb
@@ -2,7 +2,7 @@ DESCRIPTION =3D "This is a userland SCTP stack supporting F=
reeBSD, Linux, Mac OS X
 LICENSE =3D "BSD-3-Clause"
 LIC_FILES_CHKSUM =3D "file://LICENSE.md;md5=3Dffcf846341f3856d79a483eafa18=
e2a5"
=20
-SRCREV =3D "848eca82f92273af9a79687a90343a2ebcf3481d"
+SRCREV =3D "c8aebc95f877c7d506942d84b40e3ae6e5cfc9c7"
 SRC_URI =3D "git://github.com/sctplab/usrsctp;protocol=3Dhttps;branch=3Dma=
ster \
           "
=20
