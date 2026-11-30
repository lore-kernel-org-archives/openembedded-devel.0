Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36160.1796056386496101451
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:33:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FLol+wNT;
 spf=pass (domain: gmail.com, ip: 74.125.82.54, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5786e099cso10420656c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056386; x=1796661186; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dHuLCpNUBhX7BwL3ZSatuGgMcFKXjdQy0ogU1eWYfKw=;
        b=FLol+wNTzVkMZsPRFO0lU1XLbVhHu8GlEVo94Qw67y135ufB/kSzAPfGYzW9FntRiw
         8u+2xAxvsYGhfhb4eGFFirLVEbSI7oUkuHLu3VydL1agazz6K9/UWjdIcemrc3c/n2To
         K66+nV/X0y/daDzk1q96rT2oPbZC8/dIS9wfGXTZNRzodksfwSPjIBiEoEvb5dYo3YmA
         0c9Kfylx/BMcyIuJIXJOEhe5cn3NJAUz/UcVDrGntDVSkh0pE7AOrVoKAGBNHHwGAurT
         zVZB7vVaifK8gLcJ/4C4N+qfwHeuy7xLQ0qToqwZneIVx9sywGeQEzzQKNwoEvUgTOCp
         5f4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056386; x=1796661186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dHuLCpNUBhX7BwL3ZSatuGgMcFKXjdQy0ogU1eWYfKw=;
        b=oKBpEQwT+au+unH7JCilZagO+rs4MOiasIcfzWbP/dQ05kbcnG3DGLA02m8Qg1x42k
         ASo43fjarwwGKZc4BtuU3r2aP9Bpda5TivEl2mO8Jt+fjMsGb4CcQQ8bseT/VZKOaxnW
         GORgnDvU4Hdax50BZvkbI1bVGeV7VkRKenPBTegPPee4BAVtr1iKDBjKY3pI38ADdxQH
         TSaWaNOrRHhZzhFQLFRmDFAV75sTTQGvZ/YmzgsohSG/imd46Q98wb4NLtF7zNAFQWJX
         RTRFYTd+TmO8EqBKsh3fDyBtbWCSXCcwA9Kldlc46c9bHGsad8tGwshPJez2Gcl9fJ60
         4Xaw==
X-Gm-Message-State: APuU4Z/1MOj2+aoBRn135YEzeNBrW98XkIZAPjZuSMDnu7ejiEUZ74Nl
	Kc59JPnQojNdyjyXDGHOmODowkgtxGqDe6kTZmzniMqEd/6NPUcy654+jf9jTzPv
X-Gm-Gg: AZFdTZeWY4noCPYq8WCayid4uYrE2hKoKKUrBrV7NJrFK8Pu6/oqf1cPmsSWnw3BP0D
	bM/Pv15ONPm2f/c89S1FESNgB0l7aabT8PkMEI1Oa6ojCYZZ/Fd75uBd89Kh4oO6EkzziJ4C6pW
	XQDFdHtuykpejcq6lx8+D2XzoYUXAlnt1+DmB6SgVTZ18LFrOYlUdTGq08sjfcIrX4wit/9sjpx
	Kv5BwYrZpXUAJqf3gY+QttdaazheyjbIahmeHXxQdWeCp+yxsMrqWz+Eqz00NKHt5GV8DHH1m4g
	gl/p6/ySVaCWv6KaCNZWn3A3KTA018ZrQ4nb/N0UTVouj/pRUnb6pHaTJjCYUla2D9eKc11lBNu
	BLG3MTbRG89Kwk2Cp3cz9XMX6Xnq7dzF0dodItzY41/EPrV+wY602u4BAqHsqasIOKVUX5y+/S+
	wDr4foKZ8e3wsb3ZNR8PaP6uaHzAw1A/EuIK/rbThio7/yJHakTYPMjN08EEkVHhlmXgXcfPYhm
	FFT5MtT94rFeBn0zHyw4wEtaWlpfXUoUqWnt5J98Znt7qj+Kdz6BjbcQR0wNQghuLDs0xh80CfS
	NJqTGu5rTYSQxcI2ozYQKDbH2DqIEaXcSoottjVUDY1FGf147Id3iYs74z0i/a7o9BRwFN3zLoQ
	mjUHMHHZ41wBU0LzDri4vb4aKgzmWTNOOoff2WrYs50wOdc9f4WSpELs73PqTNQVmTZyQQM82Sg
	N2mRYxs1sPcocKyjmpMQj5d0Cu6oRe5dvQdiLLHnHdRThfaq1hnqa1L842FkEDZk/eF9R208++4
	loTtVJcwaNEnQMpBOWf7z017gm7vakNw1+RCmKMokEdquTPXciEWlw/94N1sFT5rGyjQKN5jieR
	FLWb
X-Received: by 2002:a05:701a:8148:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1b55689eac0mr32187916c88.11.1796056385713;
        Mon, 30 Nov 2026 08:33:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm73850769c88.0.2026.11.30.08.33.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:33:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-webserver][PATCH 2/4] cockpit: upgrade 372 -> 373
Date: Mon, 30 Nov 2026 08:32:59 -0800
Message-ID: <20261130163301.1629894-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163301.1629894-1-khem.raj@oss.qualcomm.com>
References: <20261130163301.1629894-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:33:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133572
Content-Type: text/plain; charset="utf-8"

Fix a cockpit-bridge crash on a misconfigured manifest file, other bug
fixes, and translation, accessibility and dependency updates.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-webadmin/cockpit/{cockpit_372.bb =3D> cockpit_373.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-webserver/recipes-webadmin/cockpit/{cockpit_372.bb =3D> cockpi=
t_373.bb} (98%)

diff --git a/meta-webserver/recipes-webadmin/cockpit/cockpit_372.bb b/meta-=
webserver/recipes-webadmin/cockpit/cockpit_373.bb
similarity index 98%
rename from meta-webserver/recipes-webadmin/cockpit/cockpit_372.bb
rename to meta-webserver/recipes-webadmin/cockpit/cockpit_373.bb
index 2d0d31cd24..411290228a 100644
--- a/meta-webserver/recipes-webadmin/cockpit/cockpit_372.bb
+++ b/meta-webserver/recipes-webadmin/cockpit/cockpit_373.bb
@@ -9,7 +9,7 @@ SRC_URI +=3D " \
     file://0001-Warn-not-error-if-xsltproc-is-not-found.patch \
     file://cockpit.pam \
     "
-SRC_URI[sha256sum] =3D "a74d28489341e880f73224174dd21e0b48ce7e789998013698=
55f74d6df4a53b"
+SRC_URI[sha256sum] =3D "31a668a73691ec31adbaf4a8b35d54c9395446f613b9d19804=
b2eb3bdb6439f6"
=20
 UPSTREAM_CHECK_URI =3D "https://github.com/cockpit-project/cockpit/tags"
 UPSTREAM_CHECK_REGEX =3D "releases/tag/(?P<pver>\d+(\.\d+)*)"
