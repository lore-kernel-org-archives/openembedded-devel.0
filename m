Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.444.1797525063658648053
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:31:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=pZDkHaKM;
 spf=pass (domain: konsulko.com, ip: 209.85.128.41, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so5073355e9.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 08:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797525062; x=1798129862; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgjfG/vRDvbcRdWX6p096voZlujLWKVTIb7qCOuxdkc=;
        b=pZDkHaKMIoWZaK6BZyBBVc6OZrpUvilRWa3Db1tHPWuNspWuwPnpcXEeBXn/UD7C0I
         SZyxfWfPZW+/DDuJ5m39aILKL8FVQ/WqOYtAzah8H5Es7Y0RyPu6tGnDxzi/kvarYy5X
         4QL60sI4rM0ESdkKfQ+ikjGr12fZZU9aq1fWI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525062; x=1798129862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qgjfG/vRDvbcRdWX6p096voZlujLWKVTIb7qCOuxdkc=;
        b=nyYcGN39q7I8XdIYd0QrVksj/h62d5TJaEuK6x0rDs/O2MG6IzbxhjXoKjQdWfHAfq
         CH2+ZcH0UsM94Cj03G8Y8hhJz8letZhmvEP/AH8gmIsTydYu3g3UZUtFJJ6UDKQjr3Cw
         cXGATNI/cKKjW/xkQvf3o9Le5CMebCgZGGXQpFGOBMgp5F9vvLzwUnQtJrhjEMDzQp8m
         Ugv+7CUwxmEvK79Niltk+06hzWnm6c2sMr7qow9xW44cYmXSwiQaJZVXoLzHBAyscsrj
         ZZFgGpleG1I54ghkhskGuBeMx7lexPNdcIdbGdht0TTVZl8gZS3p05/KLpdeSJ1fdgOY
         w9FQ==
X-Gm-Message-State: AB4q+uE9DOCCfp09I+GNOWWSWONrmqJRyk+HyUC4qlVTWaf0w0I1RiPe
	GxRSbKn84iW52gJ5zEJaewBFOqGNuE52ZkBMyYIUzlS84j74HF1ZLMb3N4g+K6t5uW0niViii6l
	PTlbOi5M=
X-Gm-Gg: AZFdTZfXGYixhnu6Jfse5TEuRJm6KW1oM3Z7QpEaibsTWrLXNy8lk2n3BTd50vqCsdQ
	1FbRQm0YTFHAUdbzfVGkp7p+MOjCGyN5XuokBxmQEYFbX1O19qekb4TNwfhY3+hRgOT5RFKEiaw
	zmcqa5INq7JW/N4MzZ18GmTYvwPnvQQszwSHklkwg/3MsolDHR1M4Y2+eFf9w5iX8nCI+F9dNq5
	/Nau3DGKWJjNyjobYGlYGx+K6cRY9GfBwNCMeVnNw1sAFbwMwAP9jUqUA9a39t5ul3sKNt2MZmo
	DsYDGcBQSlcJ1oaPVY7uA/4SJttuimRevbw+dZrltZykbeSaCWEkaBkdTr3T568joRbBwqf3S2t
	yNIYfDKqCXYohzpWGNk3RdXfVo5cCicSwV5Esf20CkPXNy1oqb3s4qyqCmxGxszFUoD6RVhQvth
	IkaoCls7vdQvzLgpoC1tM6W0Nk9s6Flty563/MOd8db2UJLN2Y4RU/AjILcyIteBDhdRv8giSX9
	Y394ufJMOOeVC2sdcwCgrIS17VHH4UYf7FBq50fcxaLiqkKZyH4E9XEHAIB0LxLlNbVsVPCzDjM
	gH2ystXuyEzkUNI/NiTU2uZwKymn0niDcsfllDcRiqHm34ce41H32/P2GorbVo2OPIEhKxcO1O/
	wgaOEsi+xbehHth2UDokwylUvCjBmJ0lJgKKlisaNoPHPFchjM1rjOjDq2nqU7Zw42tolclvnQk
	Y=
X-Received: by 2002:a05:600c:6749:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bd9df4e1dcmr45646315e9.2.1797525062317;
        Thu, 17 Dec 2026 08:31:02 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm284809225e9.2.2026.12.17.08.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:31:01 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-perl][PATCH 2/2] meta-perl: README.md: Improve send-email
Date: Thu, 17 Dec 2026 18:30:59 +0200
Message-ID: <20261217163059.583085-2-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217163059.583085-1-leon.anavi@konsulko.com>
References: <20261217163059.583085-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 16:31:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134620
Content-Type: text/plain; charset="utf-8"

Add -M30% -C --find-copies-harder to the git send-email example in
README.md so that git format-patch detects renames and copies more
aggressively.

Patches that move or copy files then show only the changed lines
instead of full file deletions and additions, which makes them
smaller and easier to review.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 meta-perl/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-perl/README.md b/meta-perl/README.md
index 9d56dbe8c6..a0b3811de5 100644
--- a/meta-perl/README.md
+++ b/meta-perl/README.md
@@ -76,7 +76,7 @@
 '[meta-perl]' in the subject.
 
 When sending single patches, please use something like:
-git send-email -M -1 --to openembedded-devel@lists.openembedded.org --subject-prefix='meta-perl][PATCH'
+git send-email -M30% -C --find-copies-harder -1 --to openembedded-devel@lists.openembedded.org --subject-prefix='meta-perl][PATCH'
 
 Layer maintainers:
     Hongxu Jia <hongxu.jia@windriver.com>
-- 
2.47.3

