Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17413.1797695886072459474
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:58:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fTm/3ZUr;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso3939374eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695885; x=1798300685; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Em5XNcP+22zdiCBzHCtDSpO+jNxI90ivQZh6FczGgE=;
        b=fTm/3ZUrDFS3NKVLhnx4B6GFaiwtEfcGWcvh0Fl9zzJc+BCLrasQf8cg4ZIwwNHH+b
         T+CzRszWmtP3yupIsRXrDUYTDVTvDlUL+Nuwg3c1GZviT3sRWvyZre9LQr5sxqYKQKIy
         /E1h6I0txQKUjapbh0jcgI2sqL5jasa2x2CLyVqLnVqD/GS302/0qEdF8l/3B1dyqudi
         K9vYsoFC/M3k1iNCdwa8G8lUTBJz2K6BuV3q3/rQ0MH4Pay3CI4fBlcdH5+kiqTCP9Cj
         tck9QlYTNC5SKEdDoQBbhxAkt6g8EcwcdDqppSudrfSwjW7St7HTWa1sr6R2MOFUZmkM
         ylCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695885; x=1798300685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Em5XNcP+22zdiCBzHCtDSpO+jNxI90ivQZh6FczGgE=;
        b=g2kM1UMR9CBxaZt5Jf8nR2rpWyF4zXdnbuCg8bmUfZpNNd+x2pm9CAwqHWzqxg75be
         nHKGjLGalCasjV/wVURLunxXEiDXWt+AudtlR4pwwyGTYB8flYj79a88DVG0O4yGsqW3
         jp4tPxfmwG1oysRgeD29E4U4ookkdoIiOU0iuegGj3MHDFNMFsjohcNdxz2r230m5Zud
         ylIR/zqTikkDC4HCqb/X+6lIOmzBqPUCcFppmQdasplqLo4VfzGwDirNN26Msz52phwk
         PSTTD6nQ0atXVGHLe/1Iu/NY199qNl3jSMBEPpahcOOAY8Ajei1R0e8Vw+Erq7tAbHx4
         G0Ag==
X-Gm-Message-State: AB4q+uHkNaGwG0FJMIIYbOkE4/EfRXGXRTpvmz5kqJDdU/G3xHn9f0XJ
	mjwY9x6XXAk3v6+yvWlSYxZPxVdl9kSMk5mc4gcCG1SR/D37u7BAXz6XFcFgovBW88s=
X-Gm-Gg: AZFdTZdVCXN8CPVa0kIi+s7iPDIERRoCBwhbEYqG8uSsOeCObYI5ngo4a2W6JpsxQoi
	6T/+PEvHXHbwLeExpKBfFulJVhpTLjaMEuKUfPvZeviD/Nm9Ng9YDsZ4tDCatsl9yHs7mJit64n
	Vv9HUeL+oF3VBKdhCV4yoHgVVKeOJjQ1KnTOhhRB7dAsL3ds6d5sqY5dh779oH7Z3HKGBSERCmD
	tG5kGt5bEObCWwUhwEdlQxjZbtfocOBEnW6ey0YWNCKZwRw5pwU4wimuMJCLt9jvb0oLcY7vySG
	SxFPxwa6oVpq3RLd2PnIICv2SNYZ/on9s4XKId+aqAGHOiFtBU7PQnuIfYP+M5fRAPczuzj4hx0
	dHnxprBzZDDs+RuRWlKQe60rONQTnJrt13gUhIs6vkeguYbPOa4sway2uE2BPb3jVc6v0Gb2Cuh
	lV4eiOjz41KpLAsnhWQhepin/I8Ts2ss0kafEy9N+NQveYdKkUgHWueJ31VrdEZXDcifGjFugKG
	/FkoMiMlfmeS2H96xK3EPmUz3yt0ASaUS8WW5L70y+/TvUNOAeDyYFrbtoDSlmfnlf2apyyKY1m
	R1tRxdgOYyYYGwUflZHc/ez3dYh6MLsq34iSW/oLgDld822eNbVsmmpTRhqKWGJQ+qnBP0FVfec
	kZCHvQepj07WePwA0Qulzx0mOXUuOl6LU/hqvrTTAGh3Wwx3TN+tOEhXQcvsPUB24hDd8M3Ukm8
	DgY1XMh+f5WIDVnXezK8FIHLHPt4R4NPbl/92fU7nYtO2xxCQRIwKpS/4oHWpcfDTjX9HZgn1HX
	ftwuWDHSbo8NJNgLfI9rprTUUobMWj1T8PjYgOKdsfU3r/rlPDtw9Qs5OFZXoOsHWCEk+FhthKw
	w2PwSjC4C6XFOByulE1o+UZUFQ==
X-Received: by 2002:a05:7300:3243:b0:38a:500b:e0a7 with SMTP id 5a478bee46e88-38a9a32f110mr3375435eec.9.1797695885413;
        Sat, 19 Dec 2026 07:58:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm6904089eec.2.2026.12.19.07.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:58:04 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 06/13] python3-python-multipart: Upgrade 0.0.36 -> 0.0.37
Date: Sat, 19 Dec 2026 07:57:50 -0800
Message-ID: <20261219155757.423015-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
References: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134719
Content-Type: text/plain; charset="utf-8"

More RFC 2046 compliant parsing:
- Preamble before the first boundary and transport padding after
  boundaries are ignored.
- Header-only parts no longer swallow the following part.
- Bare LF bytes in part header values are rejected.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...n-multipart_0.0.36.bb => python3-python-multipart_0.0.37.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-python-multipart_0.0.36.bb => python3-python-multipart_0.0.37.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-python-multipart_0.0.36.bb b/meta-python/recipes-devtools/python/python3-python-multipart_0.0.37.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-python-multipart_0.0.36.bb
rename to meta-python/recipes-devtools/python/python3-python-multipart_0.0.37.bb
index b63993f288..594f91c498 100644
--- a/meta-python/recipes-devtools/python/python3-python-multipart_0.0.36.bb
+++ b/meta-python/recipes-devtools/python/python3-python-multipart_0.0.37.bb
@@ -2,7 +2,7 @@ SUMMARY = "A streaming multipart parser for Python"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
-SRC_URI[sha256sum] = "3468d7e9f2d72ccd7d649b99318df3253de0b4c67f2a6db83fd5f40a01d63dcd"
+SRC_URI[sha256sum] = "fb853e2f2e160cd6139a296c638bb656ab78c5fd37ae07b73e50801b7d936808"
 
 inherit pypi python_hatchling ptest-python-pytest
 
