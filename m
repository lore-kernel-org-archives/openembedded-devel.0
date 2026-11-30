Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28540.1796028428150504758
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=H7GhpjjN;
 spf=pass (domain: gmail.com, ip: 209.85.210.175, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a05b210703so4714941b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028427; x=1796633227; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lcR0wRpQgJ94hSxJZ5llaCwzxPOp1tfljsHgebvvm8Q=;
        b=H7GhpjjNedwAvfvs5C5HVCm8mGCOo2bpk4G26y3FDLy/pu/8IU9Izj9RsriaJm5FQ0
         XC5dTeajrsfjYcEV7Yq6Vc9m54kaVCJzBRGtSHaArT7AwlHX1vXb/emPrvMA943QVUXf
         kqavww8ZoCxhmBVvp3iK7dy/UtzVCGedngQ1UAXSmSYCZjtaInyc4L1v2HG+DI22pxmV
         aOEGkhJYK9I1a6QfgdMoBq2fVg/MrB1RSjq3aYkbSLnD7neSa6e0wV+YQ7DxiTeC6xGY
         jj85DXEN9H4tHe1HAGNOxQPZFweMgVWC8Zxl1HVlO2K+yFOnJa3nbjOHl9FvMI4elRfk
         hS0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028427; x=1796633227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lcR0wRpQgJ94hSxJZ5llaCwzxPOp1tfljsHgebvvm8Q=;
        b=UJEslZF18tZukWMeg4NM2YTdmLp7tFRCXAG0jtvn6M2F0t6vuCIRIvkycYZIwKJ6yV
         m5RsQsd/Gwm5yx7UKjGdxytWeNwlSv6ut3ExTe6Wmeuynup7aQa5dfxK2ob+ug8k+0Kn
         cFkF06Sutc4LOpz+WVwE+SfKz/sbGK/S/CO+1FnNiknyXQkjBDhP0r5V7YacHrrh6Txl
         bRbYzHvXIQ3wkxq+yNLk5PxYNb4YbTI7Mv7n4l1qd9HUel0wCUBSmxS4Ptz3JassdcQM
         wgvNrvS6nOq+XovKuLGGIIJa8jAZt1nj7wdPSfd5pJzJm8Nq6/Qc8TzklKg0STu1KDSx
         H0Hg==
X-Gm-Message-State: APuU4Z+pNSNkY0N4/NUkRni3vLGmm9Z+k4Y5A28rTEEVwKvwW3tk4PBu
	dIwe7XSNZiC/Cmepc5MykfnGO/Fm/J/+l2XwSPWBXwGOeSK+HRvAiLPzwdSgO1yl
X-Gm-Gg: AZFdTZerG+QeKDr9GueDeHOK3LBvRTXfml9wP+vKoigecM3A7KuewlvOgLvUy4SwWTl
	DC900BQTZ6OYMwAWZJ5Y6nsNJfO9YcgIf52+i0lq6fZzOOmjOyXQ6xS3hb2XtP07f+f0xkXsIzg
	B+iJTbT7Kg+FVPHv88OFghIftqjkoqiwNQvVQgRy7ONBOJo+DYyovx9Cdo+XLPX7tIJWPUCQMI4
	LbsAWGyuIKoKJSQzrmU/vFEXVwJaX/seUxK3DLdP5Bs//wczcbUWI1xg2c2K1QSJ9BpRCCNPVCV
	yXloQECzSf+Jr6zxbB3sNtvmdz+A0FKj9zRtcYsMuY3fBUoAI71J4HDAkLndPHKUfT8ddpgQw0G
	IFULGp4SOI0p0wXorgutpnz7CxY5nwtDAGvubSFElCYQSPvges7VOpt6DplqD9JOcU7y/C5qrsB
	2Mh70x5t2ba8T10j5d+Z3LKF7Y9CLzYR4mmTS+5cG0ChhPeseiZF5NeuZM3vc8aK2VHMYN2d2l/
	ngMSAIgHgWYXhqrkaDK69Q3Eb/EP45TjfUKvLYdON3Qd9wQUdH6GaeKnI107Jl/0lrHt90mA7dT
	kERvI6f6bwcg9M8QVL2TSLKy26XNTvMa3jCtYXUjylq1A6Jlan4H0b8ivWJUwtYaorX3Le/pZOQ
	Q1m5bewo0/2QGINXvNFwb7OGWfNGzDnh+dqqG2ZdaaG7n6xOduaaT5VytbHF2vM6Mfo4GN1Pv4Z
	yahO5PGNV9LR6BCGBQTEava9IuZrdBJL0Yr7n2KQjvQmU/7OYLOp3aQyYSO6XI3HrxqVBuXGeA4
	wGxlS8ZRYTb3JOKVtUwdDojGGRMZFUHl5H1+rgI/FKQBe810v/nmAmg9tk/myA+LEBeM8v3wpqj
	o3gh
X-Received: by 2002:a05:6a00:a01:b0:893:4980:630e with SMTP id d2e1a72fcca58-8c87c38b5d7mr28071675b3a.31.1796028427441;
        Mon, 30 Nov 2026 00:47:07 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 21/72] tesseract: upgrade 5.5.4 -> 5.5.5
Date: Mon, 30 Nov 2026 00:45:52 -0800
Message-ID: <20261130084643.1500716-22-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133458
Content-Type: text/plain; charset="utf-8"

- Fixes nine security advisories and many crashes, endless loops and
  timeouts with crafted images or model files.
- Layout analysis finds more text, PDF output gets a valid ToUnicode
  CMap, and invalid PAGE XML output is fixed.
- Faster LSTM code with more ARM64 and x86_64 SIMD functions.
- New, off by default: column by column recognition of multi-column
  pages and font attribute estimation for the LSTM engine.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../tesseract/{tesseract_5.5.4.bb =3D> tesseract_5.5.5.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/tesseract/{tesseract_5.5.4.bb =3D> tessera=
ct_5.5.5.bb} (91%)

diff --git a/meta-oe/recipes-graphics/tesseract/tesseract_5.5.4.bb b/meta-o=
e/recipes-graphics/tesseract/tesseract_5.5.5.bb
similarity index 91%
rename from meta-oe/recipes-graphics/tesseract/tesseract_5.5.4.bb
rename to meta-oe/recipes-graphics/tesseract/tesseract_5.5.5.bb
index 069282d510..0f17b35f9d 100644
--- a/meta-oe/recipes-graphics/tesseract/tesseract_5.5.4.bb
+++ b/meta-oe/recipes-graphics/tesseract/tesseract_5.5.5.bb
@@ -5,7 +5,7 @@ BUGTRACKER =3D "https://github.com/tesseract-ocr/tesseract/=
issues"
 LICENSE =3D "Apache-2.0"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd5=
7"
=20
-SRCREV =3D "7e548e6eff172f38f97664afe7f7ce40db36c8d6"
+SRCREV =3D "4292f6890aa86ef64eba32090358f40f69dd6d28"
 SRC_URI =3D "git://github.com/${BPN}-ocr/${BPN}.git;branch=3Dmain;protocol=
=3Dhttps;tag=3D${PV} \
 "
=20
