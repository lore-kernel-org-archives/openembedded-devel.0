Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17756.1797503743516392144
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Xt6IZjbP;
 spf=pass (domain: gmail.com, ip: 74.125.82.46, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f9938cso612949c88.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503743; x=1798108543; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BNA2LQnzOhvYNxus1E7xzTETNoK0LFM0JT+pexj4iH4=;
        b=Xt6IZjbPahMQKvdGvHHYtmYpRV1m4szTe5p746Y3leVMwSFpKQccIn96iPtDQ6Xwme
         a+jJaYzqcmccEND1jZ3i9PrOEy2CApaN2N3ckhbt/h4dpG2RiSiP9Aoz3hbZfs6Z0nFH
         +YM+CdFAXzyWRKw27q+S9/ZQUAq2nFE2Gz1ROfnSX7zMa+W371gY6zKVwzvKg7IwO6Ar
         nc4jXlbrG75m2gdCladnUMKtz8/S/iii6dTbDU7Fy0B182FD2tUATB8Hf6Ymuf+E3Ifp
         A/poDKGZDSmnKgc49eSxY43APRi8mHtA9uyECrb/RSPhv4t5LrPs6tvrz3fOpp0YY9RL
         Pkvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503743; x=1798108543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BNA2LQnzOhvYNxus1E7xzTETNoK0LFM0JT+pexj4iH4=;
        b=EaYayIciLqSFqnwUCGsJE0rxFaPQGEa/k1QdMw3zMmJMVlQ1FNJYCjrq+jOKPlnwdE
         q0vTO81ISYim1dsh50kt+5sswJiS3EhGnwqZFpHbv+pr41HDpn5x1W9hZk01+JOiCkin
         Fyj91j54Sh4cAI1tDwrfwuOqVMJnd0Qou7MytJEddZkAm7CUE3ZDXpgw7vb7M+IbmRbY
         btEA0zvMysTNoN2JSWAh+6io5fquLBd6VK80OM9DoT2pxCaHeGpINO+5MeL38Ek+9pz+
         m4HxCP3i4CTYYy/5X2arOoU+KEH1B2mU8twOCPmLEicb9XqUyG/URlkpBm8J7zwzj4RY
         q/eA==
X-Gm-Message-State: AB4q+uGBTEZq/UyNxi2ZDrWQreh+s55cNttn27q5IdBDA7gxxhanEyrg
	Pd6YClSPuD0Eti5d5i51apKuij24ErzXfx/M8ErByMgYQsHofIzDtRU7xtNBtlUzw4M=
X-Gm-Gg: AZFdTZc+X60bgJxpK0ECz2CgqnJbY9CVIw6a/5psC/b7Dba7rts66HaMjYUiueqAR1z
	mz6+/otoFX2KDdrjSy1rhlANLu/Ie9cpk9tg4MYZDPwPHsD1re78Bv12slL/+iR1HvmLAVFfKEZ
	l4FEJWiL9Wn6SydAH/pIHDrStj8OtISRUe6tJONLmulbpzaq+Ewpk9/1dwzM9sqIQxIHv7WqZun
	yq1xYyJHCAzuF9g3JhtoK+UFKoPgy2R016fB5t34Hgr5JPJVI4ofhBaCDj09QkSTSLir64hABuM
	QqUsFxQUhBdt//CMsXjSEkQ81lE8MYypm1AKYjW75CsXkn6xsud0K+nNGE2jhiKu0VMLWN6FLcN
	N5XX+aD5cCbWma//y5zO823u/gG99vsY3iLzrmYnSCBqWPz5vDnbTxcTLbllIbmSBwVFOZa7wN1
	5Bs79IZZG9e0OS9/5yQY32MmsiKoyc04NBFjR99Xu2d8coxmPRrh4DFpLYoUZnmZbqqPJ9kJTjp
	elIJBeqs/f+B0eqCr9z2Vo9KXIIKcQcAPgfueLCPqxIYdBKDiinASAQB0jk6TScLGOm6GW9nZeK
	q/KNP/GY+9FFu1qSpYIYR/2/6fOe3n7gLWQuAaxxiqjDVQqMM7h+j7hNAlrHLmSl+FTrGZbW557
	E35f0DM91jm+JoCOQRqFWdMHmyzz1P+wzYEUCDqW5yRL+6LUhleJmBsFgO7sfvQZPQj+l3tkz2c
	xoKzvT9qzI+DcfK9Xn8WM4Tk/vxastjhRcyu4ufugsaBbY/UpmEyxb7mCtnMRrWc9tpbg4LHnxo
	NIaJJqj3OYvu2Gxn09aj5DuFSRU22ZnmxPIzs3GIyQXC8y1i0SSFZWZxL+e2xmHcA+SOIq9u17N
	iSrY82Fet1Zfx5mhd+S2Xp0tXQ==
X-Received: by 2002:a05:7300:1143:10b0:385:5b47:8aad with SMTP id 5a478bee46e88-38a725fbe25mr1123624eec.19.1797503742817;
        Thu, 17 Dec 2026 02:35:42 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 01/21] bpftool-native: Upgrade 7.3.8 -> 7.3.9
Date: Thu, 17 Dec 2026 02:35:19 -0800
Message-ID: <20261217103539.603366-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134544
Content-Type: text/plain; charset="utf-8"

Follow the Linux 7.3.9 stable release.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{bpftool-native_7.3.8.bb => bpftool-native_7.3.9.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-kernel/bpftool/{bpftool-native_7.3.8.bb => bpftool-native_7.3.9.bb} (92%)

diff --git a/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.8.bb b/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.9.bb
similarity index 92%
rename from meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.8.bb
rename to meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.9.bb
index b0bb9ab8ae..cdcadf4356 100644
--- a/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.8.bb
+++ b/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.9.bb
@@ -11,7 +11,7 @@ DEPENDS = "binutils-native elfutils-native"
 inherit native bash-completion
 
 SRC_URI = "${KERNELORG_MIRROR}/linux/kernel/v${@d.getVar('PV').split('.')[0]}.x/linux-${PV}.tar.xz"
-SRC_URI[sha256sum] = "92e118f37ec9971bb20f91144cc5907fac4af7899f60109681ce2462e0e22eec"
+SRC_URI[sha256sum] = "0b4e36affa68dcfe85fee4575e1760060fbf5d47b1794d63f9509c1a5dcc34ae"
 
 S = "${UNPACKDIR}/linux-${PV}"
 
