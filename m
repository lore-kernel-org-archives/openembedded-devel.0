Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10360.1797657142225102066
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GPdApwN2;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso5914910c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657142; x=1798261942; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EdcnmRcQfXVFuWOnh3qsuT0sc21XpmJWRzHHq5fm+2I=;
        b=GPdApwN2hgWLGMXPN1JSTBBocir4+49USjT92aNzLpa1/xGuVqufqvsP00J3ax/P/N
         OFqacymIQFAdHQWF/KEPoc+HsFV3SrzjEfvYxCE8u3qpdlh5TA176h1wrCWpEDCNtKEc
         U6OqKDQwlLXZXwv5PI1RDRyLkJqfpce7tTCwlDp76GEFgNaFX+cU04eWWLfNm390sCIB
         sNd3H6U7i8VU9tTb5gJ3SI5yegmkWBeJl6ri5ivNRXoZ4fjPgbBDCGEGOR03CJo8TNvJ
         Y8BdmzdsWWWCXG8xk60RXbb6jDxMNxZXZ7sMhGGPi1B+7y+L51oHXEmMsimck+vKSl++
         QrpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657142; x=1798261942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EdcnmRcQfXVFuWOnh3qsuT0sc21XpmJWRzHHq5fm+2I=;
        b=ye4ityuKCyzy3UZ6D0tdB2nRYhnv9+IAGVNEO19+4yTUsIT3tG8eQesXe1AzBBsSvx
         lHKeQOQeTkSosVZ4Mn9pWU/wdfPOvC6/nTO/O59sjLpxipFEanhzqbnnN8gn9aEWO73o
         c1n8CKYNxQra0T6An7wndkl043ZyItuR/YOw2zEBiO6DXMpbBgnZsMSrkCcC669PR5R9
         jhUxyMDkZwL7ipcFGmtEvNXPIzfj4AMIqnYBy7DvIdYfhDgtbJfoEdq9HegmOZePPB0R
         oyoCghAFU9avX72gk5Bx8rZ0+/X7u2qQPa7C+1wPyBd5mTKvFIVFDXbYg9Mb0/vmRk10
         GqEw==
X-Gm-Message-State: AB4q+uHE2NEAinHbqwZx8CIm4P35foYh24k6EDHLYCnOUeZBFQ4AeH+E
	cYHt8VPa65mNPTESSkZuN+skuoJrlT8+wOsF349TmWZKSoKlRAP5wjUM0xX8I/XU1xk=
X-Gm-Gg: AZFdTZfvdNsDwJzGVABspOo4utS5unh8ucSN2Lopxktj1Jpc5Hd1m8eLUkt5I0NMSsP
	Q3HSyFTsoVdP2XxIp+urHN66eqgG74mEU2WfjouHJk6NC47Is5TU+DI2vr9VnB5eWa8mrOMcOIR
	Y4QezzXXOV9hWitv9HDHUazOlAf1LeZkeJjn/hdadeVP+XAOyUSoyr9rVrbKxe9sxsbcXfzSnEL
	u582Kd3TqU/U+ibilmhwpGy4n4wmDKTI2JbgqKsyfQFGsCgedLS7HDZsGtjc9mB4/egfJQEmOG5
	74fxEk/J8cN/qXhROgrWGdgQ3a1e+aSJpNzi9XwcrBUb9gOX+7ejQPDh6rMpyuE+O2XWY+SSuO/
	kxG3eh2p9cFX/D3V78xUbHCZzHCCcvkDxN3JSNJ4t1zeg+ffzy7V0uG4eedUmHv3CZPXdQk06rh
	sUbqEPrkuVTFYowhDXUJIYCKYdvaRQC5eVNIdsZjWi5nTJkXG/T/QtknltqqRlF7+WDgtCoyvFl
	BBG76dF6FHJnSzJXpZxbbueq6Vb/3mYaNmmxWvFejhNNpFvGuPQtRMIEGb+cLXLT5UOfQKgYDFC
	FXFJeByX9ZjisD3Dgdf9aV9rQ3Jh+Jzbt2LxkR1JdFqODejOnNSETS42mOYp+WyGM6sFdT9Zwj6
	4fFmu/ImjA5ZiMeeODRgCHFun6CgKb2OMYS7mTzrZ9kJSXfAlmUZ9DbRINzR48epCnrknEYJcGS
	aPIMAp1UF+jqcuYAO8Z++aDdhXjk/O/1TESZN6uJ9L8sCuM1yU8VhFMXbueAHHT/VVRP2pPuCse
	N3xHNd31dq/KJdwghYXAgb3HZx5CbVnBNow5dfgxFk+pwlmEie88HkDk7Ep3mIcrw1kY2pNzGzB
	MWPqtk12wiKT4tETgTavIaGbZQ==
X-Received: by 2002:a05:7022:b153:10b0:15a:2b63:a0cb with SMTP id a92af1059eb24-1c14ef989b9mr1005470c88.13.1797657141406;
        Fri, 18 Dec 2026 21:12:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm3252244c88.11.2026.12.18.21.12.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:20 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Derek Straka <derek@asterius.io>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-webserver][PATCH 1/2] fcgi: Upgrade 2.4.7 -> 2.4.11
Date: Fri, 18 Dec 2026 21:12:17 -0800
Message-ID: <20261219051218.75248-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051218.75248-1-khem.raj@oss.qualcomm.com>
References: <20261219051218.75248-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134701
Content-Type: text/plain; charset="utf-8"

2.4.8 - 2.4.11:
- FCGX_VFPrintF: fix a one byte buffer overflow when the width is not
  smaller than the output; support C99 length modifiers.
- libfcgi no longer aborts on allocation failure, adds
  FCGI_MAX_PARAMS_SIZE.
- FCGX_Finish_r discards the unread request body on persistent
  connections.
- Abstract socket addresses (names starting with "@") on Linux.
- cgi-fcgi no longer kills started applications in -start mode.
- Tests of the C library (make check), obsolete autoconf macros
  replaced, compiler warnings fixed.

LICENSE was renamed to LICENSE.md, its content is unchanged.
Add UPSTREAM_CHECK_GITTAGREGEX for the X.Y.Z tags.

License-Update: LICENSE renamed to LICENSE.md, content unchanged
AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-support/fcgi/{fcgi_2.4.7.bb => fcgi_2.4.11.bb}   | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
 rename meta-webserver/recipes-support/fcgi/{fcgi_2.4.7.bb => fcgi_2.4.11.bb} (61%)

diff --git a/meta-webserver/recipes-support/fcgi/fcgi_2.4.7.bb b/meta-webserver/recipes-support/fcgi/fcgi_2.4.11.bb
similarity index 61%
rename from meta-webserver/recipes-support/fcgi/fcgi_2.4.7.bb
rename to meta-webserver/recipes-support/fcgi/fcgi_2.4.11.bb
index 1e8ad9e496..40ccd6ca5a 100644
--- a/meta-webserver/recipes-support/fcgi/fcgi_2.4.7.bb
+++ b/meta-webserver/recipes-support/fcgi/fcgi_2.4.11.bb
@@ -1,13 +1,14 @@
 DESCRIPTION = "FastCGI is a protocol for interfacing interactive programs with a web server."
 HOMEPAGE = "http://www.fastcgi.com"
 LICENSE = "OML"
-LIC_FILES_CHKSUM = "file://LICENSE;md5=e3aacac3a647af6e7e31f181cda0a06a"
+LIC_FILES_CHKSUM = "file://LICENSE.md;md5=e3aacac3a647af6e7e31f181cda0a06a"
 
-SRCREV = "47f2c03b7771f0ef61d887734ef91e6fa747f837"
+SRCREV = "a4cf5424e9b27e61050f87a7871774ae6f115c1a"
 
 SRC_URI = "git://github.com/FastCGI-Archives/fcgi2.git;protocol=https;branch=master;tag=${PV} \
           "
 
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 inherit autotools
 
