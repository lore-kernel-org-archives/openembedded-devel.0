Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17967.1797503794351263153
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fDxJfDN+;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3282db206d3so1535696eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503794; x=1798108594; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/PLUKSPZEoR+HNi2AhiB43mntfCzcGMbKh9df1ivEac=;
        b=fDxJfDN+cH31P8xiVK5LnjHJj/wPjq9pTky2ChViat2vTYbu1Q7TBEV049fokNgMGA
         uf0yZdej4H4DnFpwnnTTwHKWQ8NTbtNQuXlEmCpN6O5n3gf+k6pXgiJOdgw57I3FujRm
         nocsqAVz91PWI+JM1zuowxGtT3wEZmI70w4YzmzQXWmPPwyThiu8XmqqKa0VlPVoFM8o
         w+HkeSQfuJ3ac8H9KkFDLN7oDA3Mp2oZQBHUXqx9aSKUBR9Rr1AowmDom/27Boky+gAw
         F7weJMZSy5Ff09Qodt+2udGtZv9HmzY7OwN1KJci5BlHDc74GnN2djWTl9X7ih0INtcz
         7TGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503794; x=1798108594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/PLUKSPZEoR+HNi2AhiB43mntfCzcGMbKh9df1ivEac=;
        b=n9lS8ks7zYZ/ZbBzLq93C4yLQz2upRfMsYcWMRn71RLafJ3LIKbwqz4in4L7jodQJE
         2sF15Ruon6nbqLl9DoxKlgkF33RXdl6AeAH2JZlytrZ2pIFLTECDwpGr0v6edEmT9zFG
         P+kG11FfJCxous4+ACIEOQ90rCjQlV1+x68yK0mJq4F+Pyn4FwFeND+rTg6jrGt2xApV
         LmbHnVUu/1MCP0TYE2OesxxcA7PMGQWdFBzno5eV23KaWb6lEotQahy5THy8eNJWLPHb
         LWNlX/2XKG6TtOy2E3JYputqci8DSWzSSdxP9UpF0YLBfAdOFAAp6Y6tk64FVlqovt23
         OMvw==
X-Gm-Message-State: AB4q+uHWCwkxAUQZ6KLJHH8GBW8kJOmCZekEmEEizA+gLpbw60fY+xMt
	3zXxuI5rOkYyBdHjTZBIMdCS1KG+MdrC5/a69T9ZQJ3dIS1GSkJs2tpR9XYItxVN3n8=
X-Gm-Gg: AZFdTZfaoLk1bo4/bwSJ4g1a4jPUZdVqGCtTNhO8BfG8p9vRlnwg8V2zlOpDu1Dl7oN
	f1lxfQpa82X5CTe8A6IK1KcpBs4ZRNiv8ChWJ6VgikA2GuRrWPmXPXuF9AeRMpE+Lw1HiQnNIyQ
	/4GKhpRrETcVqUt2fnVjR9M/cnXl+0stMtpE5xSZ+Bf8OUAecXHpiLA1EpAwg4rPT3ljMIbICSF
	D/6xuXsnnGBPl5kjy432ZhA3EW49Dy8BvSMVBlKqeFjiDXY3OaRYLcd2dBbH8Ii0M4v896bK81y
	pE87h/emVvSTXELbNKSOJvX/eW4qd0kEFliaRn4xxesYXMe3tUoK4VLoBfLHiFJeL0PqSTPRubg
	JZWNXx0NtuOxI7NlE08T/ffGn9WPRfG9yn6LFm1uEp64AySjWkr/RUd5mWvqY/cld9DT+15/gdu
	P4rCv1ShtW7toFvYryGOYs0gBPYXVKelVlagnZ/yaWxm4SR6sNGik43HvEujh54cKdLkfmLMH7y
	eKvqZJrRaV2XaTN7m+WpSfKP9SbVKMZqs9Fts1jiYckNSZH5fJDLBiOmx6CHpO5LdVW1Dj3rcVl
	JHrf/92PuvZ7YQvveZQ5MwQCipIRXKqcoh0t0JqsL49fcBNss8bDHY9ODiBKTdlBoBb6E7pbbMp
	woYg0dMt0s5VcWhVxQjMD6zseMgscf/0xcKHMTguHlg572s4GPdW6/RzcrT5raHpVgc++Z27lJ7
	W5B++fCSPD4jXygxzciAmYOD3aJ82aUA6SICBEtFJ6O6M5ghulKXCyZ/JhqhcaBuv8Kw4po7W3g
	Vwfd38XVOI3rfUFbkxHzOKROEIuSyknXPDrZWJ9isnBr84O3U/Bylrb4GWImEDpvYirWNZZNuoq
	9/0yMLDcYRqk+ozN/rA/UanJBQ==
X-Received: by 2002:a05:7300:6145:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38a721efa7cmr2028546eec.3.1797503793631;
        Thu, 17 Dec 2026 02:36:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:33 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 19/30] python3-semver: Upgrade 3.2.1 -> 3.2.2
Date: Thu, 17 Dec 2026 02:35:59 -0800
Message-ID: <20261217103610.603544-20-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134585
Content-Type: text/plain; charset="utf-8"

Drops Python 3.10. Decodes bytes prerelease and build parts, raises
IndexError for slices of undefined parts, handles overflowing parts in
collection comparisons and attributes deprecation warnings to the
caller.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-semver_3.2.1.bb => python3-semver_3.2.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-semver_3.2.1.bb => python3-semver_3.2.2.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-semver_3.2.1.bb b/meta-python/recipes-devtools/python/python3-semver_3.2.2.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-semver_3.2.1.bb
rename to meta-python/recipes-devtools/python/python3-semver_3.2.2.bb
index 1ecdb47c96..de341e73b8 100644
--- a/meta-python/recipes-devtools/python/python3-semver_3.2.1.bb
+++ b/meta-python/recipes-devtools/python/python3-semver_3.2.2.bb
@@ -4,7 +4,7 @@ BUGTRACKER = "https://github.com/python-semver/python-semver"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3ce011bad2c5218ddd4973952a6db93a"
 
-SRC_URI[sha256sum] = "0758c6e930eaa92d1fa6522cdfaed9f1d7d960e969e690a9438bbcf87fbe8cde"
+SRC_URI[sha256sum] = "ac792a1e542488942e6f13c86a5357c32aa2563a7c5f40b05fd5ff6ef6049dc1"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
