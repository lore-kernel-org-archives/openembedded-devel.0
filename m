Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3061.1796092555615391979
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:35:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ne0b/Onn;
 spf=pass (domain: konsulko.com, ip: 209.85.210.176, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so6642573b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092555; x=1796697355; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3QG5Wh5W/BMoSScA3y0tE3B9JE6ykBAPxShBPqCLJ3A=;
        b=ne0b/OnnZ1he7EaRHufHwq7brtQCJmF9qo8wuLuHoqg2u8yLteQAhs55eGfZkx5YTT
         /5niy+Tks8mTcg8KnxvHEgFN0VEEdQrsh4hXXrEYGDC6EFQCq7daztFrgCr40Tdh+S+j
         Dgo1jtZRD0Le1zgjlQAwVMxietwBDohP3lD0c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092555; x=1796697355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3QG5Wh5W/BMoSScA3y0tE3B9JE6ykBAPxShBPqCLJ3A=;
        b=n7EXID62EAvtYLOfdmVXTBz8zfB41jIuJ1HqwHH6iDYEHVwcistArFUQXa/QeL4FFC
         1VpseQ7j0kMYClSHl1zeNQKyMWR4eOar6qhQdr0lt6RkIUf4ydd/oB6DquYemof53G2u
         pUFIMQ8IQlLiOqk5BAvnCzfxXHcVLyIrYA6lWRoS8UXbQawznx/ALlaQeUT8kMvxyY8k
         ErKRLM0tia8mAbCYSNqx4mw3KmyiCoK0mliSphdysbEYKzuIsNz9a1dzO8LtK5JJ25jK
         lyKx/RRS8yJ/lgWvkIQK6ZqIb9rR7DCI//xLJRJ7hdN9IczSotLxoiuvYorreiNG0zaY
         dxOg==
X-Gm-Message-State: APuU4Z+jIJpnR4Y1yRAL8BqoQqb/wjEZ0OboMMt2T71qM1GedUoiBzD0
	cGK5ladyQMeUtydP9bKAcwqycSymHuXahUjsM5Cl83+yhDNBjeXzXp5lfH/00sUaIeBOh8oFwVm
	qYlvh
X-Gm-Gg: AZFdTZff2fygEUc+Su6gewwYKbFQNdeCwGnhRS1/756UvguhT0kXd/kqmJ6iJ+RjRWS
	kQO4iKtet3ASWhqL3C8DtJuuNkiwwywaXrlBpFmuGu7QQeI7XcmEAK9EffUjbhOYJYC5itUp0x+
	EKWEM6apBzZlmUnZqgNDlxGB3xcPw2/SrIDvYChfQdZKO+uERVOhSpnJ9GajRYI8PFnXQz5pZa/
	18jnv63c4LpABD0PMV8xmUTvuM4cDjcn/lSWxdMalPJ702cb5nTXInc3Jnf9vVvCE5xziLjQv+p
	AvFL77K75HUORhxoVABaxiVDHOixsKFFPsLy2rTFLRrF/GEXzzhGGm/q9XdXNLnwA51bg8o7dd2
	kAG52dZDfld3dhkFcfLEtlDLqMk9oviroXfK9aVAFIEZHDKeI9gI6fgJ//fhaWbLurViW+4iFld
	Ynw2Blf0ttn1eCx4F1oHnfRCtP0lTrJICKG2cgg1WVP2prl/C8StcGQrZhEhD7razDFQbW1Db+7
	ERLuRFrTEQ6IDi0cjJhF0HwcOrlxCqg2Pl+NQeQPXiGVEa9T345m/aa1I4YVqbx97A6H3b5dbpB
	GLfnFCd0A3qJpnwVr0PHn3pFaHGltk3Wjm8SB8/KKEfyk67wQYZqquqBxofGYkaBLgCXTDlY+IG
	WUJQU/09qwKiQAjejUkOJ9JweckM=
X-Received: by 2002:a05:6a00:1892:b0:8b9:a5ee:cf05 with SMTP id d2e1a72fcca58-8c7dd3075c0mr26316190b3a.17.1796092554948;
        Mon, 30 Nov 2026 18:35:54 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:35:54 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 10/31] libcrypt-urandom-perl: add perl-module-errno to RDEPENDS
Date: Mon, 30 Nov 2026 18:34:10 -0800
Message-ID: <20261201023529.2821291-11-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:35:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133662
Content-Type: text/plain; charset="utf-8"

The modules in libcrypt-urandom-perl need perl-module-errno, but nothing
in RDEPENDS pulls it in, so they fail to load unless something else
installs it. This was the case before "perl: generate perl-rdepends.txt
with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libcrypt/libcrypt-urandom-perl_0.55.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-perl/recipes-perl/libcrypt/libcrypt-urandom-perl_0.55.bb b/meta-perl/recipes-perl/libcrypt/libcrypt-urandom-perl_0.55.bb
index 9f7a91a954..337f3aa476 100644
--- a/meta-perl/recipes-perl/libcrypt/libcrypt-urandom-perl_0.55.bb
+++ b/meta-perl/recipes-perl/libcrypt/libcrypt-urandom-perl_0.55.bb
@@ -18,6 +18,7 @@ RDEPENDS:${PN} += "\
     perl-module-carp \
     perl-module-constant \
     perl-module-english \
+    perl-module-errno \
     perl-module-exporter \
     perl-module-filehandle \
     perl-module-xsloader \
-- 
2.47.3

