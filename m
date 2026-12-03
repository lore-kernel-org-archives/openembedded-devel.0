Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9385.1796284326126021133
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JuLyjv6g;
 spf=pass (domain: gmail.com, ip: 209.85.214.173, mailfrom: raj.khem@gmail.com)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0414c1062so84566195ad.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284325; x=1796889125; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pYOFFzUievM2ocFrRVOX+Q6kWNmAckpK4ceJb3om7yI=;
        b=JuLyjv6geg8d7QkUy0vFWneO8dUlBiolo7EYUsxf8Mvw+owbKckInnwzap6HVRDc0k
         lkUC0EnJ1M82kiA4rBAQJqe5CwSccFA1jemDnYp0Jf7SLVFjnkz9sO2QvPwE2X2Z9ZGB
         LmyPfnqOi4VKnJViILh7YpoJ/ASDjBok4cRG239m29dQ3JTQV59ksbciZaukhz4iYT5f
         XE1wtWYStR7TduXUlv4lJ1w0YpLlVlcfFUeWO4RRQXPXJp1wpqK8UtdPR+EKGJkjUN7O
         urkK9hfUuUT6jvNget+i9L82egjOqOkuohYYxUoJI7iw52V8XRCy1dgAzotXuT2qVvDL
         cUFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284325; x=1796889125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pYOFFzUievM2ocFrRVOX+Q6kWNmAckpK4ceJb3om7yI=;
        b=yqXKQEbOvc36A9ygR4r+YL7wvUa7veW87QEUJPpBv2/OCBYrPhhZasgBlrrmqLqosq
         AL6S9DOn7Ryn0dQcZah+YjqTe0ltImNmBBLuObShZ6CogQUbRTtvUXST4VV8096p+x5L
         MVZFpCh8mK5swwRtbhAVRIyKxcwvcNUuBxM6eZIN2w62OKc5RcMHIzYEbJ0RRoEf7mKF
         1zP4zGzVUg37AP7Yqyf4hFHS9KoHF1GGu13skJkeFhJXgBKnwS0K8o7XnJ4kUtzWbaIN
         s9pB2uYs2yBw17cYThLSD2X+paJ2eM5IbBoejRaq9D+Hidp4D3wOt6bGrNv8QFRX2x9Z
         ROTQ==
X-Gm-Message-State: APuU4Z+rl15ydMcNaaa7U8C1epgXeyZIaGAkNRKUBvYxDI5mXKQWzrMC
	7nBaXyiyNhPFCbgP5Rvv5OWxRoav9zlWXLDc3f3QOBbQdcdcFntCYCZj3oW4uMx2
X-Gm-Gg: AZFdTZefXd6IApXMehiWff2prckNni7no88HO5XLrIQKf9wxrDx7Ex5hL9vzzT7blah
	N3VpXkp/OKH3BKru5PbBQ0hh30KDC3Knjgd4/z9JPlkOd9uKe2ALujfSoLZgba6I0NBYC/H673p
	eCfHIL8xZzsxVN9DNF/55xvItCrVCySsTyqe/4uyHsn7696O41D4TiQG77IqAjogVDkAKcQEFrV
	SUBmI6SKV5lGY1WakmNoX2m0+YxmTXvblzrVdBINgkRAoLMJYbKoeIPa3CnLqMTYsdKdTLS8WYy
	+/B/AcaxBfsT9uqutfLVpAxwXdpoWRws1Dzdc5u7trRhlcKK8BkWZdWmledmjYYCKS6Y4hHOsvs
	uh34ZrcaS6ISAvsvNN83oeeR0Hfc1qE3GZbKo2JQW4d0zdDnROkQJKxohcinQYRFpHpWMY25W7C
	ZjPJOEaWih0NWc2elcvaeH/PtsL+zPFLuJv0dQeCNyXs5JFN/TxGmEGDctsqpdqwfYIACKifOae
	oya6jM8hF6uiUgFeuJ3eToPkPirH46F8pVIkSROOBbt0kfgQOKdIchrD/QvAKM7mnLumub8q8zD
	DEITb6wK4Fy/7D0BF4tkeDwdjsDDCi+TsmLEHUHBoAl4MmCQLQaidUy+LJzWWOXWfA9pY7PssWG
	/9ZhVRKqZm7EfAIKUqkAM5OB+tGVz2x1b6el/Z7aDyGmeXI5DkM3umAvTRK4LZubh/kxI/Oe6m/
	/JCqE0awIC27Ic9pJIfMzSRpf0zbYP7lbHfZmSJLfG/0CbCQl0T0AYP7zKvT5fkOdZwaPwcycD4
	wl/MhR8MKGLHDDXhoulJhKt0Z9D4w9CQV/Nl/p3Q+2UNrq0qERaEgIo+eSMkjiesPexcgM4lao8
	Qe2D
X-Received: by 2002:a17:90a:ec88:b0:3b1:3e7a:6d8e with SMTP id 98e67ed59e1d1-3b41c8e0c73mr37932254a91.10.1796284325428;
        Wed, 02 Dec 2026 23:52:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm30558208a91.0.2026.12.02.23.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:04 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 01/13] bpftool-native: Upgrade 7.3.6 -> 7.3.7
Date: Wed,  2 Dec 2026 23:51:49 -0800
Message-ID: <20261203075202.3404502-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
References: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133865
Content-Type: text/plain; charset="utf-8"

Linux 7.3.7 stable update. It does not touch tools/bpf/bpftool,
tools/lib/bpf or tools/include; the BPF changes are kernel side
(verifier, hashtab, arena, stackmap and cgroup fixes), so bpftool
itself is unchanged.

Add UPSTREAM_CHECK_REGEX to match only the release tarballs on the
kernel.org front page, so the mainline -rc snapshot tarball listed
there is not picked up.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{bpftool-native_7.3.6.bb => bpftool-native_7.3.7.bb}       | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-kernel/bpftool/{bpftool-native_7.3.6.bb => bpftool-native_7.3.7.bb} (87%)

diff --git a/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.6.bb b/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.7.bb
similarity index 87%
rename from meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.6.bb
rename to meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.7.bb
index b03db77111..61a3b1207f 100644
--- a/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.6.bb
+++ b/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.7.bb
@@ -4,13 +4,14 @@ of eBPF programs and maps."
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"
 UPSTREAM_CHECK_URI = "https://www.kernel.org/"
+UPSTREAM_CHECK_REGEX = "linux-(?P<pver>\d+(\.\d+)+)\.tar\.xz"
 
 DEPENDS = "binutils-native elfutils-native"
 
 inherit native bash-completion
 
 SRC_URI = "${KERNELORG_MIRROR}/linux/kernel/v${@d.getVar('PV').split('.')[0]}.x/linux-${PV}.tar.xz"
-SRC_URI[sha256sum] = "8183d475a76a0faffa92d6cd500af421f589dfd0300a0f1060bb875e11d45723"
+SRC_URI[sha256sum] = "c4cbb90c12f90d59e49320b9ab0b5e7b7de0c15dd56ede5bc0c81ba16b30e59d"
 
 S = "${UNPACKDIR}/linux-${PV}"
 
