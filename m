Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24507.1798190953966604773
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 01:29:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FMoI7ZPP;
 spf=pass (domain: gmail.com, ip: 209.85.210.176, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1604074b3a.2
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 01:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190953; x=1798795753; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1lTIpK+tsCP/O6rcxwRil9cmiRTHZsqcMEkNJukpIdk=;
        b=FMoI7ZPP68hx7lRV63jwn1Ry4+bJ+yzrhk4AKur8KiQLN4I3GfX+wG+qW9IvHbiWFv
         qRx82ChTjo/rA9yRStaDEgoSBj3f5q/HriWws8uOWdmOwrXjXrrRI8YLggJMi2ttKgAy
         Q6UoZ9YR9mOdnaIVJhxPSWKyANzEr3YGBszfTS8dgsyUyAeH4Suly/d0IZz7GHkq+46R
         qX9JfBAc2Ng1yMOi2pRX8M1mBGa0M4CSQ5rFfcldTavOgdONO0asNF3RYMZ7vf4TKPu7
         rOvn65wc6+M/FvqACUsha8bgre3NsWxiKe/+gIsQ+I01iO/OnmC3YM4iraxZ2IJ0i4XH
         PvTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190953; x=1798795753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1lTIpK+tsCP/O6rcxwRil9cmiRTHZsqcMEkNJukpIdk=;
        b=cHxxnGBFrvjrQ7vIJ1fYvnktK9ko1T6SG/VJwn82+jVbV/bXx0zWco7wdg+sE/PVVI
         kIh/6hOxGlRUKMTmgso9jbApXrMrljOjn+/ankzEAv5w+ivtsZky8pDer4ZFtkpq1WRL
         KueweNDtP2PNdUL+RWxBcc2shnG6xit2O2GZRMsEEM/LZ8J2lor8170SkbVDRifMmamr
         05YoG7qLWSJJMd2TG3KODKdkMyZ7AQRg6E34OcKegg9IZClgbnQLrgU0S7Oi175kxK14
         9BZ0f5SXYfIYlIvcZQznPte62ymA1mWn7Ed7xWsxyG5LQMNVnqRRHAg9C4uvcS3vPQ73
         Dhug==
X-Gm-Message-State: AB4q+uFIzmC5egTb12CBNi1SWgxVnpkTYFP4FmS3IxpAlGiAJLoxXM5e
	sjUD2Tk1c2n8tJsYc8MPSq2d/I5xuc1R9DK/X/BBGfdEVBGi4jA6vztcDE1+Iw==
X-Gm-Gg: AZFdTZcSpRMOItTovbod6CBVTrN0er/kSK555jlNiorQ65K8XlWGZZOS6y1oVAwysxr
	f1sWDFD+vyh89TFjXFSep8sx497XxJMs2vPHzP3GgoMQ68t982sf++STO25XuguPnzXuMgPvbNY
	84rLTX0taXQmIyOOVu1j7G0tF+/3u/siNnawbF4Hv8HNQkTeVEChz9ghduWk53BPJqpEBuzzUU4
	bZFuCUlOPpALFil1MR4hrjhuPbcCw5lrm5P2WZu3/nfNW64k11+EvPUPdCahIIpKpF3NxckS4A9
	Ajjzq6uSs4nPwak2iuEEvUOVsa8t5JWuZo9dea0XKQ6dJUCz5N80Kh6YcMGGw4hrEChcbPy5pab
	VQqFEBoovsv65OBYeJPOP/q9GHiokt3QnOXyPT5yiwh/UKeGS+uGbrGFW+oG5TAAOnK+8JFKPd1
	mmePZmgMwZBl46YXObOteu+w0u6zHTwHgArak89/WzoRvm+iJGzE0MNaIBGrqkTv6WYxJwZpuvO
	Af7yU7Q+d03j0YjajISSSoYI1EmAUYVVBsMZXin9UjWn9QFXDrZjEMBvmP3dZcgrtr6N/1QFW+w
	B4KzHs+6JPfz5gJ/bDosi5er0K5/PWFKKcQuSwmToQkE6AblPEbMGIh2DZLnDgskXOLfw+s2gAR
	WN1F0zFuM/THWRGsHiNluh5oY8rFNR/4QkkIOSklq0eaF
X-Received: by 2002:a05:6a00:2291:b0:8e2:c9c5:32a8 with SMTP id d2e1a72fcca58-8f274e0386dmr8748416b3a.40.1798190953329;
        Fri, 25 Dec 2026 01:29:13 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm14563927b3a.49.2026.12.25.01.29.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:29:12 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 9/12] libmikmod: Upgrade 3.3.17 -> 3.3.18
Date: Fri, 25 Dec 2026 22:28:39 +1300
Message-ID: <20261225092842.1485070-9-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
References: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 09:29:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135031
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security fix release for crafted module files:
- dsm loader: fix out-of-bounds reads
- mmcmp depacker: fix out-of-bounds writes and unpacked block handling
- pp20 depacker: fix an invalid shift exponent

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 0a5705946693afab3667a9b0111bfbd1fecc3c6d)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../mikmod/{libmikmod_3.3.17.bb => libmikmod_3.3.18.bb}         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-multimedia/mikmod/{libmikmod_3.3.17.bb => libmikmod_3.3.18.bb} (90%)

diff --git a/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb b/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.18.bb
similarity index 90%
rename from meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb
rename to meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.18.bb
index 91e1c61434..b5b0f33404 100644
--- a/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb
+++ b/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.18.bb
@@ -8,7 +8,7 @@ DEPENDS = "alsa-lib texinfo"
 SRC_URI = "\
     ${SOURCEFORGE_MIRROR}/project/mikmod/${BPN}/${PV}/${BPN}-${PV}.tar.gz \
 "
-SRC_URI[sha256sum] = "5bc13934eea726d6a8d6494ddce76b5a56a0388c1439bc48b857e384b164726b"
+SRC_URI[sha256sum] = "5d875a9e15a5579bf35fbbda163f7dc5ac445d50afd67e6bb726e2c72d15439a"
 UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/mikmod/files/libmikmod/"
 UPSTREAM_CHECK_REGEX = "/(?P<pver>\d+(\.\d+)+)/"
 
