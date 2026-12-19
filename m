Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10290.1797657119998035261
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lrOxR2/2;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so4492800eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657119; x=1798261919; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zf62g8DIRi6+BIScnxyW+M6+u06XERsEXtEAZjAUlT8=;
        b=lrOxR2/2s6Qi6s+65EV7OTVZovqoRr4wGIzZTDhseFo/+tZUXlfkAHy0tz/pyiZmXv
         8p8RRtQieUkR2FBL8oot2ga8LJSUfpFE34wfe7Lqj2caXm/ZqlJduU7ZOZXJuR9rtXBP
         DAYQI0UVFf8e/Uq3MCT2OuAlmJ9dyFoTBQOvfwviJPEqgR9gI0cs+faGcOIwSI8uH/q0
         gaqvsF+ZP45YZpse7xajWRzpK7WLcvOz7BdpHZ2Mi7YHy4y6tlVbRqv0cOm4WwQKxtys
         2kwh4uNgThD8lR4JXTluixL/sRqNbYxHNB+hG9QB08rCiaYokXwltbV5HgEizyLQSJeo
         yPPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657119; x=1798261919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zf62g8DIRi6+BIScnxyW+M6+u06XERsEXtEAZjAUlT8=;
        b=ZA9ZNyOSUcJWkUMD5HERsvPc/OFMkrwHMQ+rRk4eW+20KUaca0uzORkGJrOvwLQBD5
         V4wx2PZ5e3+LW59AFbRP0iLPC4kunghbLI0Xmnv3PPoWrmUecKWWoHgkSnVfLPunjiU1
         EBRYjgmB6a7t34s1yerzos2B0NNdo8MXVI5nUsyi2PNoQfFTmNbJpLJT5uGv1WyfV36j
         VJtXQ6sgjkJThbEF8BTge0Fzi4xEoR2Cc2VgyEwlpvmBJrn9ANC5olnCO7tVPpSAvPqk
         SyckPKqe0r6P96cyNORXiEKOvPE6N/PJSMklTHMR2G/oJteChvF1O5f+vtdkb4+cMoor
         VqCA==
X-Gm-Message-State: AB4q+uHei+WWMOdtK6MdSnQQboPpX6oPxz7HXYX1g2XEZvxV+EHIH+KL
	1LpzGc67cQ1Mtg3mTv2n3+xiCNVoikecph6xpkiFU7tKTTP77dfU8Lsrckv0ny1dOKY=
X-Gm-Gg: AZFdTZepn98R0or4CRFWFZEv+2VC1cgYSrRnH2DCTBTN2huTHx98yxrGL8Eaw6aUElM
	y4voq5WyBy+FcsHGEBjprtPVERqQpHsywjjnbuAD4owzpO/2quaLmGFlwo62bfwVrX9Rtb1cwGD
	4SyKsWl+jup+hyfyDb+y6Xk7adm3tkvZvmC+y6zqiFphJNsUCI3sPbM1wj7GRJBLpIiWYmO8tsz
	mlZ44lNgCqV7sm9ezkmPzujTaBQ9LZa4Wx/yEwrewEafwIGIhp3SDGzMm0Odl6JCHOHsWjEAA7Z
	zMoMjgWLeWGw+/0kDFxmiT6yLGLRek6IY3ZFtaxhnYd8q6FvS+xcLEfVHYW5E9dRyKGJf+o44kF
	pYphkOp4CpG7ue+p2aV5drBmPhNg5RlYyTchdmdKKAQb2jduwE/6f8vl88+C95qwUWtpJAX10pv
	4RHuH7DX+BE9NDqtGSSFZISzXt8x6nwffmO4YAmI/2kVANXwsQMFcQwuahQE3Yp32Onh9RmqpOy
	hDpN4nTmGlRVQYNPhTGVGUnETw6iApzmaYUUrnuNHiM8bvLE+eFCOdv7vcjMMMm3Shw0k8wtkNY
	iQQJfxojnlCJmUMKw38MCk1qNvUqv+O1H7DZHIeit1ODNyfyg098EKSPfoguGsXshMELWKfubmk
	AvLHE/xthWZK2B5sE/eZ2nkWdE2fdAGMtjs5cCXuNf3IsXi3iWqG6akIhdUjty1+WZ2xVY+V/Vf
	PEsTL/0Qpp8IJkb5PyVSfHIhN2yGDXycPupQ6UsUgW1vda1c7JNzmX8q8pGmFhSYslJzER2C3Qo
	4lom6Raznu7wwMMsLfwrnp5Qe+cb503OR5BNJx9saHBrM5pX7tk5hddYJb26g4kkHUAvsmiiF2q
	a5TVj8pLPxdeuBi2Mkfue1NtFQ==
X-Received: by 2002:a05:7301:e06:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38a9a3721b6mr1180206eec.14.1797657119377;
        Fri, 18 Dec 2026 21:11:59 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.11.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 13/32] python3-svglib: Upgrade 2.5.0 -> 2.6.0
Date: Fri, 18 Dec 2026 21:11:25 -0800
Message-ID: <20261219051144.75146-14-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134680
Content-Type: text/plain; charset="utf-8"

- Security (CVE-2026-155794): bound inputs that made svg2rlg() take quadratic time or
  gigabytes of memory (clipPath, subpaths, <use>, <textPath>;
  GHSA-vf8v-v7rp-6qj3, GHSA-v93r-jpv6-vqj6, GHSA-66fq-8vj6-gw99,
  GHSA-w5f3-g525-956m); gzip input is limited to MAX_SVGZ_BYTES.
- svg2rlg() survives invalid input that used to fail the whole file.
- About sixty rendering details are closer to browser behaviour.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-svglib_2.5.0.bb => python3-svglib_2.6.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-svglib_2.5.0.bb => python3-svglib_2.6.0.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-svglib_2.5.0.bb b/meta-python/recipes-devtools/python/python3-svglib_2.6.0.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-svglib_2.5.0.bb
rename to meta-python/recipes-devtools/python/python3-svglib_2.6.0.bb
index b101f23f02..e24278ff39 100644
--- a/meta-python/recipes-devtools/python/python3-svglib_2.5.0.bb
+++ b/meta-python/recipes-devtools/python/python3-svglib_2.6.0.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=b52f2d57d10c4f7ee67a7eb9615d5d24"
 
 CVE_PRODUCT = "svglib"
 
-SRC_URI[sha256sum] = "d7c908f6c942ba0b60f494939a80a6f5db35d28f73dffcfbc4ecabc58a2c6394"
+SRC_URI[sha256sum] = "5b8cb5ccde74b19eb5879dafe26e0046a71bef64571f4665618009fdf3757a29"
 
 inherit pypi python_hatchling
 
