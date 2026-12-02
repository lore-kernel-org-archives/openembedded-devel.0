Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.37219.1796222624013708463
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 06:43:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=XPx99tkj;
 spf=pass (domain: konsulko.com, ip: 209.85.221.42, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a358881793so7035340f8f.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796222622; x=1796827422; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KnJLBiR6sb3mqTGypwvVkT5rfL9r+uwNGWuUGFs8/GQ=;
        b=XPx99tkjU98wk6pikIG5D71BtrWOQcWP+WSB/oBonyb7YytTIr3FabrCZ3Ix49eBKo
         nQKVpZ+UKkJvKnWjR39jBZk3Q/CPKoeiKBum2Aux6+PyP/HtACNWBBAIlJ8iK3UezfW+
         zE8ylfGQgVl5PjF0efVV1Uyai9zzWw3v5jouc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222622; x=1796827422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KnJLBiR6sb3mqTGypwvVkT5rfL9r+uwNGWuUGFs8/GQ=;
        b=Fjw5SC8Hu2wsbTxYlbmqA7st8oQHk2KUE/KMHjT4fOEzUy+56xRbKJgqqvYazPm+JU
         t4f9GBfvudJ1Sj2oBXd3qZPyCLod3grxPGnHd+T6ey2CKjZWriON/6zLKsmS6E69I3KP
         g90ID2Mdl13LhEfuUSjWIH/FfX0PgdIKuoiqi+cDBVRmAuGhlMlTjCt8J5UkEWQLpDWF
         Z2qC/hSt57ofhla5OYuLEYGojQbCd8i2Has6hqO4lP3e84rDJ7ZNk4F3yOu8yavV7mjb
         PJoPpixKQdrM6HIMVWCMxWQutih100W6q1iDnRDiXFNrUqRyncxHsQf900/27J5U5Nq6
         gbVA==
X-Gm-Message-State: APuU4Z84HAv1ljwzM/2Y2AiaT8WLlMEtS1GTQ4mnz1gLYF++ypB76X6V
	TC9Ltmf+Ju7Z3LhgjTP4zyfisoi2UqihfDEDEcF7JwHt0hZSgV8nzKzg3iQp1RHK7mhZM2jbSb7
	FjkjR
X-Gm-Gg: AZFdTZdSTfZWuBNaLlVZEOoToqp581GR1h4w1wmffkEhXaTTUdze3+6ASFjNKvAqV54
	cx0BUJ5ldVJ0YLWrxKoDQAS9pegQEGnouEHXnpTDtNyFAsPU+InGYLgdrBbDaWvKTdAko4NxA+4
	zBFzqWHuTj206FHRYlgD94w9xBg1r9RZmMEnzoCp4uQiFoZ+OlucTuzHKjCxAQLvsWCpLN1m07L
	R2Fzhw419p7TLRvU5F+5FGVYxn+QJUU0amX2vO5jTlbfe1pIY1k0AlErxMCGFn12KKteCU6QG1c
	UaDOHFuJBBhN8uMvk0fqsbdoA5vDYuwULbFg5NoTPdF5yVd6PTQ7UweFyDcuKXyoMtBpqdHDRKU
	tn++6/EOAGY++D/FJOgrXsVwA9h3A5vPTW07lWFAIpRB9lz5Hhtok7vU72Kjxa/Whc+Gfu3Xf3k
	xsinnmIPd9Mlm6TCOGFdRfyOLSmG5K7JQr9N3rHkhGtc4A5wGyEzrXtxnGmNfwxK0qkIIzBEuR7
	JmVjVUpelgPUJ/aSAqciQEi0BJIWDUs4xBEZMgpA8qN6Rh0orUoRmaZj0p9ks7AJkZWpomxPe+8
	8J5K9446JNh68nGl3Mi7PkR8IaKC2In8jiCiAiJUKt58TamA0VCoLIQO2ZYWN26kq5VHfu+NdOH
	MoT7Uzk4zw+DAzzWv+SJxdCYFuZo+/sri4dD/hdOvDg5UWf5BE3BD7Q==
X-Received: by 2002:a05:6000:230a:b0:4bc:9b4e:62a0 with SMTP id ffacd0b85a97d-4bf8359bdc9mr36019568f8f.32.1796222622673;
        Wed, 02 Dec 2026 06:43:42 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a680355sm64523786f8f.27.2026.12.02.06.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:43:42 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-networking][PATCH 2/2] meta-networking: README.md: Contributing
Date: Wed,  2 Dec 2026 16:43:38 +0200
Message-ID: <20261202144338.440539-2-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202144338.440539-1-leon.anavi@konsulko.com>
References: <20261202144338.440539-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 14:43:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133849
Content-Type: text/plain; charset="utf-8"

Add a section for contributing to meta-networking.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 meta-networking/README.md | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/meta-networking/README.md b/meta-networking/README.md
index f8337b0c5b..09d4a8da78 100644
--- a/meta-networking/README.md
+++ b/meta-networking/README.md
@@ -30,6 +30,21 @@
 subdirectory: meta-python
 branch: master
 
+Contributing
+-------------------------
+
+The meta-openembedded mailinglist
+(openembedded-devel@lists.openembedded.org) is used for questions,
+comments and patch review. It is subscriber only, so please register
+before posting.
+
+Send pull requests to openembedded-devel@lists.openembedded.org with
+'[meta-networking]' in the subject.
+
+When sending single patches, please use something like:
+git send-email -M30% -C --find-copies-harder -1 --to=openembedded-devel@lists.openembedded.org --subject-prefix='meta-networking][PATCH'
+
+
 Maintenance
 -----------
 Layer maintainers: Khem Raj <raj.khem@gmail.com>
-- 
2.47.3

