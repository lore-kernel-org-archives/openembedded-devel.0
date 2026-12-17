Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17762.1797503752434055204
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VTyMrtMO;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-389abda70cbso785964eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503752; x=1798108552; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fkfbiFU5Qg2BBMTjj75jcg/aQBjjqrmDEBU5HS+sfnU=;
        b=VTyMrtMObw1fRwRe9uRMCQ5nRK/izVfZGRYRl6byRn9Xr3y/ce0uIhMApjTBr5oqI4
         9udkAH7dNxkl/RPk6P4t6gFo0+DjJyuKF9ky+k2zJ/gzJgOJxUbfpL1JKq48ZfpItDB7
         IzhA3YAfkRmyYbQDhGDypKpxVnfgYBC7YXdEHUDVwJgU6+LeoNOr7UbxFMlOvHXImjJI
         KWXV5uz1AI4o7zNk3dLdC5io7zhmmW+rMbOTEypzVlan5/GuoV9GIaXT6PfXlczTu7Ls
         eQo1ZxHaQ7jBph9DbZAxQOb90SMHDEpHDSc9HtiGzqRs9ySYqRoip8ELsbEBnEpopxLL
         1hHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503752; x=1798108552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fkfbiFU5Qg2BBMTjj75jcg/aQBjjqrmDEBU5HS+sfnU=;
        b=o/UQY7ccoBYM8JqcQ4Xk9d1l9V6YL2XscgWyD5OsyG+/rtyJ8WDMD1UQJRe1Ko1LZ1
         h2//5HlW3RjfPLrXpliz2YDWGLB59AX7fU4Dzb9OE50ZHu1Yi+C5M0eXmLva8gPmdz6B
         R5kfNVk4ri8S/4MefuK+5oFRcyn3aipm7MEfHsz76EHUj6xBmmmhETkPw71mbi3WQKKM
         ZDLEoTvoC+5CZVmxufkC6HoGQrsJg3/dnrSr5ez/CFhJzCMubg/OwE0RkgWZG2Eh/8oT
         qccqfxhisoWvCw7zPcgY4Z821QwbPgl90MJZrlDhCIMRLAtBttee7l+U3O3vS1CMnTww
         Oc2Q==
X-Gm-Message-State: AB4q+uEIOhOWkJcJOw7d0AoQavkd3JNbToaZsssm9c2boiOZhDN+j2dU
	XVt3HbX7hwOp8pjX99tAWi715i77yCXup2g0ALSodsEncnOvaoVBWdraS6LtXhCBdao=
X-Gm-Gg: AZFdTZfnFXkKTtzkqbIOwmgv+xrhbpFRdiTmyoEqrn1BZeMO0Mq0p+LxX/SL3XXNzut
	tzZjYj09ylvxBnMIR7QU5UTrI4NSHzSVvbFsJRO5Bc0LfBRkIM48p9rP5jQT4x8GRZXryG8n/jD
	ohMlcUGn6DBjeyFhnmjzTHm79USirCt8SZ8Y7fx79u1ti7nMWlqmPqTqZy1WQKwihJMt1ss6pL4
	wo2QZY3aYH1Vp2+EFPo6p+LFYCFdR9VJryE9rPURV/lW9L9I4lT9q5Ic88rJVB1yTVCcWbyDhDO
	XIH9SetnoGj3WgyMgajNgl9/JJfHeIcc6JJT+gIatZshu1obTqBq64R1SM/dz57FsAPuBIjAVY8
	6FUZRL1dOXYDG+tUt6FNYOC3F0sB5W3zw6QU2HXFGwLyDQCBdUsyVeXdkPBArs4vApx5EeDxFYp
	E8xZw6D0kDDc6b0B1v0Y/CQnZapXSvAOLPBPomc2mP97YQLYAFqf1OeQ5wXUSUdzJ/yKqb5T1q5
	MFb0jLajKfks4LC5s2rky3Sp69YO+QYCvx9/nNM5plI8cm8xHdD9/6y8f23Q8lk2FQpnZO9KGt2
	Zedk7lSM4vtvcLaRKalsd7PecJLt24PXDBd2jvDiihkrRYaOfAnqFrzgan7rgAEJgnEAzJkwckI
	7RyY+b0WOGLrW7PMarIfKUjxhAdna4+QBsqy4TjRXI1rlp8gkGq0DIB4RM3vWNcnO69IoGov9Xz
	+Hujc29+sfrP0BJPLle8KzoMYTJLI7zVq/y3Ilgi42ZxPm5lEYlpsDV7Ak0jyazNAo1V8ERiW3b
	tBQ2EU7BopjwV3Tmq1JzbptlkPkN42Vf9gIFhwUQIrY97cs+NzM+YI84pjS0dznYkRxrEKLdI9t
	IgRNDTHOW6a4S0p3/Tn+XR5GHQ==
X-Received: by 2002:a05:7300:2306:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a725a51bamr1495227eec.6.1797503751615;
        Thu, 17 Dec 2026 02:35:51 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 08/21] vboxguestdrivers: Upgrade 7.2.22 -> 7.2.24
Date: Thu, 17 Dec 2026 02:35:26 -0800
Message-ID: <20261217103539.603366-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134551
Content-Type: text/plain; charset="utf-8"

Maintenance release with security fixes.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{vboxguestdrivers_7.2.22.bb => vboxguestdrivers_7.2.24.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/vboxguestdrivers/{vboxguestdrivers_7.2.22.bb => vboxguestdrivers_7.2.24.bb} (98%)

diff --git a/meta-oe/recipes-support/vboxguestdrivers/vboxguestdrivers_7.2.22.bb b/meta-oe/recipes-support/vboxguestdrivers/vboxguestdrivers_7.2.24.bb
similarity index 98%
rename from meta-oe/recipes-support/vboxguestdrivers/vboxguestdrivers_7.2.22.bb
rename to meta-oe/recipes-support/vboxguestdrivers/vboxguestdrivers_7.2.24.bb
index 7c11f560eb..eeed9ccc3a 100644
--- a/meta-oe/recipes-support/vboxguestdrivers/vboxguestdrivers_7.2.22.bb
+++ b/meta-oe/recipes-support/vboxguestdrivers/vboxguestdrivers_7.2.24.bb
@@ -24,7 +24,7 @@ SRC_URI = "https://download.virtualbox.org/virtualbox/${PV}/${VBOX_NAME}.tar.bz2
     file://Makefile.utils \
     file://0001-vboxvideo-let-the-build-decide-if-drm_fb_helper_alloc.patch \
 "
-SRC_URI[sha256sum] = "440a2b3eeb46e7e992961b70ef24f43e95b3c99fa2ab30aac20b963ef9e91ad7"
+SRC_URI[sha256sum] = "5edaf2571f419052470d2884ec38896867300b6314b2acf752591854c07c82d8"
 
 S ?= "${UNPACKDIR}/vbox_module"
 S:task-unpack = "${UNPACKDIR}/${VBOX_NAME}"
