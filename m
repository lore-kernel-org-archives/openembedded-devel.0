Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10343.1797657116809467627
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wUDB7s3b;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so4492739eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657116; x=1798261916; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gHIDRFJmF5PeQq/G5yBMO7WgedQvXWAjXIF8NuVYp+I=;
        b=wUDB7s3ba5NQbqVWKY5qBR/pexiE8g4sI6D8MsMO1z4I2Jb4PdQ5VekoWbqJfsP3tW
         rtqE+9FnXjCAP1bh8V6ckqGjiNFRAYlWLpn6IjYSNoVZxTJB0Qxgm03J1G0N9QIgvHLK
         8HIjBAw98LbD+VzID4n8P4UeXikaulTGObu4X2TMI0XyACNs4W05mcz+cXRsTaK4Agc9
         tvvTDgCvZsIxXHRwFyxrV/oJPPLYXM8HRVrLHD7gCptFmaoX1JExL/PE2SIhcCwHnZfZ
         njuM8+N0GM6isnggPTzNTnBKEAT1I6aUoQ8kH4vDEv0Dp88UATPSR7pwU4xtpPxjwrZo
         ZYag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657116; x=1798261916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gHIDRFJmF5PeQq/G5yBMO7WgedQvXWAjXIF8NuVYp+I=;
        b=KBNDVDlh8lIlI+fgUYPkUENRrc9gJ7OPPdZjfUDe4XyVPYSHGKUhk0tYsSAWFHGAez
         icVC6/eSdzRzlL5a9M1WX7VUnXa/0U0tDRQO08gPWTAa6qedaUOD9jHWQJQfqf3NO+3i
         BemKTLu5BG6sXIaRU2QEodGuB1+Cbtt+BFQsjy6FKvFJaKrigJ7b/KiZUvnf25lIpIKd
         p2S2Ah0AdBpHteN64WAun/Ag7OEWdivX1Ggg6/lgr7JCemRFsfodcP8Qy+WuVn6F11Cn
         N/Bw7PyYFBVkucX+KhC814XjHv6oHokZ1TY/lefkZ5kZPPBwdf/aoLyDrY7ssZvjcUng
         n38w==
X-Gm-Message-State: AB4q+uEW5fdOealFQsUhEOFeK1VWV0bmwsspHcfvuFUemqGlrZTrhC8v
	/hNEeq+WyQ9k8eSQ5acWxA417eqPQqm32idc1NL5CHsanq0uyzVVSXpt/qPOuZZAl14=
X-Gm-Gg: AZFdTZcVq6S9RCx1As+fIZlZuEnUhjE6gi/Z9bWWlnrT0xgodXxtpjLJQXSzXgGE9sI
	wxmRKwUIWHqIwGj9ySJQpCda4jg6e2cmxXxELTKGorJkDM3B4t+SS5KmLfEmcSRXZBqOeCr/WhQ
	pf0JMSZtcm9ET/KnvEbKUgGyViMFV/gGya+NRSZHvxzPQCHBoICM/qmYWDH8EH4Gvp9JfCPvrjC
	5P9+s5n60m49SaG+m1hCPfoxC8KmrsvkMB4VeZ+75jsFFan3iMjEwQsREj3en+J7oKpm2roQp8w
	soK6zmHUj/Xp0YDP+izX+PuNXZpEQyaNS92e9M4tNO3sLz6IYe8cfa4yVuIXXfyFwDy5j0n5V14
	W890B2vF/0677JEUDx9q3El1i17pw+nFLEWdZosEdbgtaSdlVnrC/Sa+fCHIBtAeX8mZTbaAp2C
	tfHUrBs3uLreLXG6M53sJR+ZQCATtgZkT9G/qf5x2d6ciMbT6OZ8pRgCw84csAnSFn/aJ7coqfa
	lSnfQ5dRrF/wtzmjLPoqKBi5O1hHvlYhN4H6eDjcAtEYpVjXXpgKuOk8UMdf9dDnqOqmeqyvuUM
	2DMy2ckPBNdTQF+SvLNOXcDS0S1uLdNGFsiAzO1zp0CewBP+FuYzuPCC64Anm13bEuQWDLKU2pW
	m/l+wqAY5CKOZ/NUaKZr7oQ/44a2CtidzylFDAsxRM5Uj0G8EiGec8WHvcNSALxVoSFMyiskulV
	m0LF1QtWC/lwyu/MAOvsADL/7towFzPG5uHSxHx8w+7sbLYD1temOpnbql0is68F9s/n3x5SXGi
	JM8OdyV5ypif+kR+mseMmAlZi11TcqmWOtBXxU0UN/PBQr+UgZRNex2/4D8x3IduITUQAkm5m86
	/HbMdeVJE4lGWpKA+U5AoGNr8A==
X-Received: by 2002:a05:7301:9c95:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38a99ff7f9amr1198478eec.3.1797657116217;
        Fri, 18 Dec 2026 21:11:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 10/32] python3-pypdf: Upgrade 7.4.0 -> 7.4.1
Date: Fri, 18 Dec 2026 21:11:22 -0800
Message-ID: <20261219051144.75146-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134677
Content-Type: text/plain; charset="utf-8"

- Security: limit memory for the ASCII85 filter; do not retain
  decoded_self for XObject images and XMP streams.
- Look up generation numbers once when cloning in incremental mode.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-pypdf_7.4.0.bb => python3-pypdf_7.4.1.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pypdf_7.4.0.bb => python3-pypdf_7.4.1.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-pypdf_7.4.0.bb b/meta-python/recipes-devtools/python/python3-pypdf_7.4.1.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-pypdf_7.4.0.bb
rename to meta-python/recipes-devtools/python/python3-pypdf_7.4.1.bb
index 38f2d01d65..23ed3ccbe1 100644
--- a/meta-python/recipes-devtools/python/python3-pypdf_7.4.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pypdf_7.4.1.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://github.com/py-pdf/pypdf"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=15692a75ec5daafc92ff9e5505a17cc5"
 
-SRC_URI[sha256sum] = "dc7965d25055a11ede1fc1ea5c2a737505c46eb747f702f45b2c696eeaa524ec"
+SRC_URI[sha256sum] = "b4bea2fabd23f45eb2857fa96260314b8303e65d9d2e616b73f7ab81147724b8"
 
 inherit pypi python_flit_core
 
