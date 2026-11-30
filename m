Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28709.1796028408840878967
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:46:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=h5outbTn;
 spf=pass (domain: gmail.com, ip: 209.85.210.182, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so5979429b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028408; x=1796633208; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGdFETAN+WZpwXZyyM1PYkDgCu4wzKMcTVRAy/eKh/Y=;
        b=h5outbTnYNqKnqckTMjtS7rM8hA2Kqu1FeH3ffxWrw3FO1oXf54ZpOtPX8goXaEFwt
         y6HBO3M7vdGRGtshCk0ohIjn3kgibbvm2SuDJgjgIQ69K1W4wSufBTLJI/uJ7QW7QqNo
         ZWXbu8UhIYxyJtSXSLrj/RAFDpMg5plinQb7JMdx1WrgJjDj8BS1Cb8woCa6LHndcRtU
         aCJZrUspd1QpyRGRUOrF23N//ySAwgNgJHaXd2mGq2yZQsJe729VyK80MLkt3JZzPfz6
         PVRLq35IZ5qJ5ZcmBwajekf7RcC7xEhqeyDCle385CHC4x2/yEzKtKcGvlv7Z5LJaPrz
         UD5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028408; x=1796633208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGdFETAN+WZpwXZyyM1PYkDgCu4wzKMcTVRAy/eKh/Y=;
        b=W6/OkjBV3NhVmUiYZMFQl0z+7jv2ZIQUHxi2hhDlWjEfw/9t6Su22Ixpso7XkblknK
         sNocK3mhHxGKSq6k3sMdkNqvzJKE/3Z6oo3QmuEOsSKG7y/RIrczsFoAQca5pzgJhJeU
         TaPvzQfWvw0uZA92vnRHtW5x25HxEoQbN2L+/OvV1iPzL5Ji/DZ++un7DoNhvkQgK3fW
         vc4e2WMgZY8uZHWLv/3KDnMr8AJmq5qHiu/LYhuqHl8m1UGL7Ss0Fv//TkZ7tR+F8D1q
         XP6i3H3pXl6dEfeVX5VRVhZClQ3MdtL8V9y7VaetQbezMfo+88VN7rIcKRuuAPSK0rYE
         +/Ag==
X-Gm-Message-State: APuU4Z+0MngyNfYflHug9R57lFTcz2HMpWlK2JGcqjjzU2qdPuWmzdEp
	i1iNkIApOLVZoy0l3mTuhWnxcll47hTjdSMHH9UleA0RfRIH2AO1dtGjNQh36w==
X-Gm-Gg: AZFdTZeE1yMyaw8JFRTIS2rT2VP2voykEls+dNgicAYBL+JPDv5vVDCizNcd7OR83rZ
	Qql6A4TVTIl//6t4zibCGneAlK1rKoEg3AhKQwZ56+eSDdqPFDu82AUkfenZ3BfpbyvAjxN6MH5
	MlqCTJU9W78oCVRGhYgs/r8RGDMhE117f3MESN2CLjbtflmxFMPcXTgWR4YQrhgTLR9kQpxbJh2
	Azaptk18MlcHzbUFhusitDtMJ5jQtBbloxm+OudqygbiViN+nGd/nDbK3RFhL4+WZS+Kyqms5Y1
	oQhPl6U2Kq5KYkz0o4NpDvJ4HzvRR/AVRaaXRhe78t7VRc0MQqfFQ5ehwz2FT6aAC6mTTRFvNOt
	kcRt39Ap03QnDi/G7kr4wFo+7G8pVZUmmTrtbbGEzhK98JcuF7JxXqQMRr8HTdqhyXhqUZiixzD
	jRFkxFNdrAPa6eg/SF7l+E+HAuS9LSzj0ZlueK6Aff6QCmZ3uFBsgosR77LvZHanVIGSGD+mKgl
	182kNVHsJDCxFc8CEe9HFqvEYuPBc14lahe//9BigNT5ArAJwx7BW++mwdM3nW7GGvAMq2sH7nP
	MOZ7Kpo89ec6k+2PwxklTnSPuL2S3FinF6yZTi2eIqzd+wxhVgKl+qtj43ZFXwmI7vIPZPpG1pN
	Ox6AFJE5n7luYaQPgUaoldw23Axk3TmTwqoMc8/1GoAPhLPCl9xA0sGYmdq97DYBqDOyxChe2g4
	ju6ms6wWiSO1A/4ageiHbLhkBrN/0p8R/Lk0bNhbjkLWiJmQ2wrg1EIc495lfR6qVDLFLJna2dw
	FgcN4MOiwfgC/r0MFQNuVTLvTw9XR0XiidSbcbUbyVyL/Qv+GkIhx2Mjj3he1cauzLq0Wb7NeYa
	2kpN
X-Received: by 2002:a05:6a00:9508:b0:89b:6041:2348 with SMTP id d2e1a72fcca58-8c87bcb7c4fmr22779653b3a.7.1796028408039;
        Mon, 30 Nov 2026 00:46:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.46.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:46:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 01/72] libperfetto-c: Add upstream version check
Date: Mon, 30 Nov 2026 00:45:32 -0800
Message-ID: <20261130084643.1500716-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:46:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133438
Content-Type: text/plain; charset="utf-8"

The source is a GitHub release asset, which the default check cannot
list. Check the GitHub releases page for vX.Y release tags instead.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-devtools/perfetto/libperfetto-c_59.1.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta-oe/recipes-devtools/perfetto/libperfetto-c_59.1.bb b/meta=
-oe/recipes-devtools/perfetto/libperfetto-c_59.1.bb
index b4ba9be850..7f558f15e7 100644
--- a/meta-oe/recipes-devtools/perfetto/libperfetto-c_59.1.bb
+++ b/meta-oe/recipes-devtools/perfetto/libperfetto-c_59.1.bb
@@ -13,6 +13,9 @@ SRC_URI =3D "\
=20
 SRC_URI[sha256sum] =3D "28d497a5b01c7517b2084c4b4768a1fdbbac587242775af50f=
5219936056361f"
=20
+UPSTREAM_CHECK_URI =3D "https://github.com/google/perfetto/releases"
+UPSTREAM_CHECK_REGEX =3D "releases/tag/v(?P<pver>\d+(\.\d+)+)$"
+
 S =3D "${UNPACKDIR}/${BP}"
=20
 inherit meson
