Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7027.1796974402634342508
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jQXOfbEC;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386c336eab8so356928eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974402; x=1797579202; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fv01v2AMV1Mr0E3mqHouJbvUTuTaOtnTNgKLlrrJZJ4=;
        b=jQXOfbECnVk2N1Ov/O6TM49s4Ddvcrx9u7pkWvAHjTS7bI3gT8ATcVnKgMoSwNgahc
         94N6K9Bu43EyrhsKqYyGTFg57NiQpYMgQMsJJzMTBFGjxxzwzHaF1PWXoN80rdvKyjOh
         0g5pwiHt4bZRK/GWA5iLnscs0MMY+ErQZ0Qk9PSA7lxkhhyEaeH9UWy0w+BAPZZ+A6o9
         npoJzznSQU4XQ6co6YH8pyscb5VUGTGCRVNIIMDHNhBaJ2zdMz7GDNtLlmSs4dZkpgXg
         3PU9KulTUO8cJIm2KwyYWMxxhX6886DTm2NHYKgsWLzt5ULlKZIVFFMiIdBfA8XjogMt
         f3eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974402; x=1797579202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fv01v2AMV1Mr0E3mqHouJbvUTuTaOtnTNgKLlrrJZJ4=;
        b=J/EhSNl17R0DblHkexIhRHE46JFE7MVAKv72b6EOVBSoTnyHZLpIE7XzPCRzfnB066
         sCG7kfWTHyaZy6K9Fs5BzMdxDz8UmvrbZkYJFXBNvHzqGtm14EYDAGGvqlxUf58/V2JU
         wJFsN5GPD7sviM7CqqdrR0yJ/0qLZw3A3p8SAtUYo33rVxOy/poAFcSilLy1wwsNM/z9
         RR22fMQbZ2F9KxGFnp3DAzQ6TWemvaqiHNJqkI8GpYLPg2zOqF69FbDXrwslz2UCzVYu
         tGzUaVDfl+30A12awV7OHPBxT7puSg++VirqqLybUfWB1eFxed1aDNwp16SrU+saVre5
         PMXw==
X-Gm-Message-State: APuU4Z8W6uS0rVJFQCVAPQIyYnQE2hBf3g2ik24Cag3YACxr/XtQ6G7W
	UMyF+krWlzrJKGs3PZrUlWosEuqF1EGesGkh9a6fFRMPeGn0FyovqRiXdJnnOBkDQZZqxg==
X-Gm-Gg: AZFdTZdXzZTAbwLXQgBF6FBLpsMIdN4lA/Cy0HZD0BYEuo4vPXMnZ2sk+hCuGUZQHcY
	Tk5FfNoRKkdVivfsAlESTQVhw914vPL5s7I11VDYfFJ9l76e2Czr3qa+rUcSKdYZHEIcMOM+qWN
	14ZQwCjamyGQwUknCpfyXxjzwtRIIWIRW0Lg2HzHMRraLuaTd375L77V2gzkcSA6vwHJRR96TAC
	Igayegq8KWg7CPlrvRGAw0RgDCa+mdwxIbZcEEBYFGj6jfkTDuC1KCz1pxmyZk7Sspq7M2/3qk5
	BoUSrJEoS2ztupe4i0deJcuvUBDYAKCr8/yB8LVZRQLM+JmhcZrsWY3vjdRhTWhjBIwAgLqNNAr
	gjyYgaPEiFW4wpvEHOrvx5ofxMlHLj13qe9lTnOEx3hiHLPZXooC3lRIryBXiKBZvZBFZwl+yY8
	uckfjLKkd//hebkimk1qiL9UjeGFkhea98c35Y+Rwh2SN8tyCNEPnxqWyOXKPEIg+0/4OyvM7W+
	N89UOws/FHXIqHoiDzK02kmy213yiuvMGo6oF74soWrIpPCoyQ1yFj+9esHq71U+ZqTa2AiV3UY
	AxEUpcfdbZLkgJ822LJ+LxVr+fu+25EReGrwmeADl5yuEw6vdEileKzULAp51qPRglg+L+bXIyW
	6UZbEX64hxmuoN16OcaYgP8rq5Bn+DNWbWDO0uNFtyG/enHBngELJuZn02jdtyf/HZYBemaa94q
	sGSvvf01gKreuE1K66DXP+OpKNoZiXEgcRLoqVfSpv+gLKmRNBrCctIyQP0NF7TeCfZPfSh/3ye
	UbnHJ4pxogB7Q8XLRF8q9/YxmqFdDqdttgYYLzfRqptk0WcTVfktDiItnYRvFevkLAjgYzyRIUD
	1KUvGjjxYCwIbjmMCSZXZHErMA==
X-Received: by 2002:a05:701b:5d:10b0:1ae:d447:6c84 with SMTP id a92af1059eb24-1b618d04008mr685585c88.19.1796974401627;
        Thu, 10 Dec 2026 23:33:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c0931esm2909349c88.6.2026.12.10.23.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH] libupnp: Upgrade 22.3.0 -> 22.4.0
Date: Thu, 10 Dec 2026 23:33:19 -0800
Message-ID: <20261211073319.2955967-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134317
Content-Type: text/plain; charset="utf-8"

Security release:

- GHSA-7v3c-q4gp-jwcj: refuse a '?' or '#' encoded in the request path,
  which let dot segments reach virtual directory callbacks as they were
  (path traversal). Such requests now get 400.
- GHSA-pv75-55vc-46fr: UpnpResolveURL() no longer writes the terminating
  NUL past the documented buffer size; such a result now returns
  UPNP_E_BUFFER_TOO_SMALL, use UpnpResolveURL2() instead.
- make device GENA subscription IDs random
- limit the delivery URLs a GENA notification tries
- grow membuffer geometrically

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libupnp/{libupnp_22.3.0.bb => libupnp_22.4.0.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-connectivity/libupnp/{libupnp_22.3.0.bb => libupnp_22.4.0.bb} (98%)

diff --git a/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.3.0.bb b/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.0.bb
similarity index 98%
rename from meta-multimedia/recipes-connectivity/libupnp/libupnp_22.3.0.bb
rename to meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.0.bb
index b3cd49decb..c8fbae1a82 100644
--- a/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.3.0.bb
+++ b/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.0.bb
@@ -8,7 +8,7 @@ HOMEPAGE = "http://pupnp.sourceforge.net/"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://COPYING;md5=394a0f17b97f33426275571e15920434"
 
-SRCREV = "26e42158c6998ba11b382325a3eeb884e7b59ba8"
+SRCREV = "732b1b9a6887313ab9d0971fb28312e2ab9ac4c1"
 SRC_URI = "git://github.com/pupnp/pupnp.git;protocol=https;branch=main;tag=release-${PV} \
            file://run-ptest \
           "
