Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25712.1798440288398019234
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:44:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=tSBFn9k3;
 spf=pass (domain: gmail.com, ip: 74.125.82.54, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso6709974c88.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440288; x=1799045088; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ftMkbHkumZefaLssV5l4BpRlCOsqGQFbccuiZIgznt4=;
        b=tSBFn9k3MA2t0mlJ/PHHJVFOHVoWmVylUcxZncDc1w2q+lt9iQvQPuqhOcnp1pJjf4
         yU5rjceutvExwfS/WK7ovbqTVl5DeqLDDgSmoCjfb62h4ndae/Z33cIK5uBzjwyFQJIe
         3OdpHFEXbNB23MfdaavwLeWhBixzolGnpgAg2dcCVdC8jXgP02tH60xf5VZmKk7sK1Kb
         1q6n9r/rUUH+rG/cbVYu/Kc30u/XruhNBrJw5052RylDhXJLhj3ESPWzvST68KgjP5I0
         85EbGmmq4HNAQ2SLejR0PMkwH94klfgOq/kGJQKSdxHABVtjLwM4RXBz66JKmcMBnnGT
         QgZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440288; x=1799045088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ftMkbHkumZefaLssV5l4BpRlCOsqGQFbccuiZIgznt4=;
        b=Nb+67ijnXNr5zkTPD4Bm61OMM++Env1vPLX2B1fjyEt7c2MEFJ+oXkt2CnYrj34wVY
         kbMmPhu8DkxdG/+befo2TrAnEH6IsAnyNl9mnuhk9c0MUE23PXkVpSZwCZKWHRnppTp6
         xNilHK+gcMULIgaGhO1IBkP8PLkr1gTQHV8O+I7qnHh/jCoh0iW62OY/U5tQ5mhnKkgt
         Ahz+KVqPvAKdt40awBcYAnotsEzSxiPTFcw/gqP59y/xOGsxd198dbTUpyNYk0J+JE2T
         qiWjscceZbQKjEUgzrLuqWtvfunVsvpIC9g33JZrwmcf/VucVcCr1t4gamRwDeOLi7mD
         jenQ==
X-Gm-Message-State: AB4q+uGq8Ua700JQgDW1XyRnFRmYVEwuNaW12xf5fgZJ2Nulz5NZaRQi
	RaHrSnrdeAiSv4MWvzvDhYlzLDEekhcCpZHtWx6n6hYeAe/TSpv6IkVkdHZt19dPkVk=
X-Gm-Gg: AZFdTZcCwSjg1KNZUgxqXxbyJAHVgHT57tkRllC/CKbKRlITxRIcyQmGjlG7mqknSDf
	XLRd4fu1OKe7R2jQA9A4wINr6o/EtJKiCgGV0wQGD+0ISBlROfac3fIdkDNeqSRdO08zWCtv7pV
	c5hkyio9CaclpNbAiQ7EpLi0OBm+lnuqF0Qob8AAdGqSuQaUYX9hq2U+XFmk/F+S1XghP2OaKDR
	D6xCoLWqJyPehOQBfd+LbNxpWGDvmzWT3FQqy2QYbxoJrNyq3VJT++GoHJopRwJCFsk1wjjg/+x
	VG/hH82deB6/+Rk9CEhVki0ymULyX0kBAXmTk/iNN/8wMgef5oFKKTmTmGvL1+lePZMPXvlrSeO
	wsQf7E7gf8IzxpqvSc0HD6NyiR1f8rNDLwrZubz+GF5vIxmMdNkw1wLoSuyysTve5pT3BsPVpLg
	8dTAIgCIIsKDY0thHLvPS/UoJuEVpLMRue6rFWqePc0ZYqfRHJdX67hZN/eXy9wVFNUOZOSlR+/
	Jr/rCdECwIYwIynjtPSlNEfYtnOlI5W4GzaRjs1HwpNni4YtTtyzFeoa//Y37iCwzsZJPYwvVuy
	EM6qUN/EGuozQEAfl70G6RRV2JZnzor7cPZaiaFKRTYp+un4+uuxXCEa3h78g/cbrLl6hgFlfwf
	jzdegZeaVFwewFrhRWG/VuoYevEKyDzemGfktvFesrAGzKw1uotLvh+dVPgsJGUVG/1GBeH72Vy
	vW102DdWSjFmS0QJMEm9KQS9nU30i/abDGxuGGhhbryWU+Huiz340EbBBz5hMxwuE3+Vm+cPjBK
	hVGrjPAJQlCMWHulofuiV07Cl8tXw4Au6NtfdJSWMvV301JnoCY0nA7ApbAQboWblbLYhEn94U1
	BYuoW5ICKTfN8SowLscsEa0IJQ==
X-Received: by 2002:a05:701a:694c:20b0:1b5:283:79c8 with SMTP id a92af1059eb24-1c9b3640253mr20068130c88.4.1798440287758;
        Sun, 27 Dec 2026 22:44:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm70205459c88.4.2026.12.27.22.44.47
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:44:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 2/2] openipmi: Upgrade 2.0.39 -> 2.0.40
Date: Sun, 27 Dec 2026 22:44:43 -0800
Message-ID: <20261228064443.1120111-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064443.1120111-1-khem.raj@oss.qualcomm.com>
References: <20261228064443.1120111-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:44:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135090
Content-Type: text/plain; charset="utf-8"

Security fixes in the lanserv IPMI LAN server: a replay attack, missing
checks of the user, channel and RMCP+ privilege levels and allowed
authentication types, an off-by-one access to the session array and a
missing offset check when reading FRU data. Serial over LAN connections
are now closed on a non-requested close.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../openipmi/{openipmi_2.0.39.bb => openipmi_2.0.40.bb}         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/openipmi/{openipmi_2.0.39.bb => openipmi_2.0.40.bb} (98%)

diff --git a/meta-networking/recipes-support/openipmi/openipmi_2.0.39.bb b/meta-networking/recipes-support/openipmi/openipmi_2.0.40.bb
similarity index 98%
rename from meta-networking/recipes-support/openipmi/openipmi_2.0.39.bb
rename to meta-networking/recipes-support/openipmi/openipmi_2.0.40.bb
index 6d11022529..13f56a9272 100644
--- a/meta-networking/recipes-support/openipmi/openipmi_2.0.39.bb
+++ b/meta-networking/recipes-support/openipmi/openipmi_2.0.40.bb
@@ -36,7 +36,7 @@ SRC_URI = "${SOURCEFORGE_MIRROR}/openipmi/OpenIPMI-${PV}.tar.gz \
 
 S = "${UNPACKDIR}/OpenIPMI-${PV}"
 
-SRC_URI[sha256sum] = "ad4565af2cf9e00601e405e867a15335c912e31d6ccbd3b6df041016456a9c8b"
+SRC_URI[sha256sum] = "d80ecf906321d88ede4cd4413085568bdf780719632f30fe894890d3224c5637"
 
 inherit autotools-brokensep pkgconfig perlnative update-rc.d systemd cpan-base python3targetconfig sourceforge-releases
 
