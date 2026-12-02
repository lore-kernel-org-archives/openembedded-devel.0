Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27166.1796175466393157089
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 17:37:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DgOAq0Sj;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15dd124bbe7so2035453c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 17:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175466; x=1796780266; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8E21UfE7Xk7sWE8mSrzdP+2XHDPt177UCVpgqi0JXpU=;
        b=DgOAq0SjSHzcxi4U1ePc+1MJqozJNneOGs5g0V9QqGWgkiuCNoiO35Lb+LO6WojK/U
         babMqAOKArn8PMn9xUKfuFogKJFeUVUwXFGPKsmMTDK2uzCqDk0A0KQeM8w9/df78dI8
         R85KJSFp6iT00czb6NHZU+23oevE+2kAVULq3KeEWSw+0eIZ2BysGuhHn930DpsGQk06
         UwfseKDDprZ7ci/Wq4zv3S+U7ihX8ZmoJMOwAWXbJp917JWC+pVDb8tmCf6vXpnWnVGv
         SuHbrhu0tfVjciUhCkZUkUSVqWNGnF+TNErrUvUFyfABOFOwrokha+b5MGzp3pGOtzq/
         pWng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175466; x=1796780266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8E21UfE7Xk7sWE8mSrzdP+2XHDPt177UCVpgqi0JXpU=;
        b=jQHznitJPPWlTVApND7xi8yCPXsfXwcokjBgWYCNbm9ZiVggyPfvCZJ6XkxjpTiH69
         M3keA2LKhIETpF7oGajgOZ9o5pC0QIjQsLvfAgbiYq5ZJo5DX9hUsw0zLJ1Fl8w7+p1Q
         5Wt92wyevpONGgz2708APU7qTjY6h95oUT/B/f8GzMN1/YLywvYOpj/Bie9T+bft6ZWJ
         WFBw7bXDF8MKemO62PEsAKXHYK3Lpeq7n/mnHfFnx53254M8b3zOxfTrZMctLy7DkIRG
         5Gm5z3LrCjAk0pvKSMYQyi4wfltHoZvwPSugiMEpNpEQj0f0JXcUv8M7BJTRaq7WOsqm
         FNFQ==
X-Gm-Message-State: APuU4Z/9KF4EtFllhEePxVMZDk8u9sQfKs1PyjwjeUSPuhPD9UIyWo5C
	Wt0SkLegDjkJCiR29ZS+hFqqRFwniAeswn5Et+SXTlsM/d7aAhKFJvUnWzDRVq9L
X-Gm-Gg: AZFdTZdYs3TPzRP+ckJf0p5l9CbJb8CmLg8paOS9Kxis6ACztsCVBtVcCM+fB744ht3
	fAtIY4+7OBMloYxqpNgolKhl2oKqMAT72aTp1+G0CcXlUZRroKRdgmZGKCnt/fl1Hb9u2yKjsW2
	f0GBOVPVsX0TlPQ+JWnGk9khg6d1RZW7JSwg/sOobBsabDbe2gyvrjB3cpEbfCN/bxd/TSqU4RR
	C9DHl4KLLF/FFRfIlKtA7yzIw2QSwobMVJWJzS6NmWzVO35PhHlmxlPXmugrGcHMplwtWUlq9hf
	lj2v1YrvVPGvS7tvezvWDUKW6w+I9kgsHhkuEI87p28ZbmITGR75Tx+Sa7xL22InLzOHEd0PlWN
	B/CmQoRh7S42gQjwlayHQYq83wV1PkMTmATCJ86tbbOI66d1Wj06jYOkEDv+J6kWEulnycE8eaF
	jdpasbiYiU3tAB5ryQINXRo8kjMbnzz82OHYGdnKkGIlXVNP+aTg7GIN2/WR/kclxntPZ8+N2nL
	oCMPdDP7t6uczV622o7HYgjTigQfVcq5VBNHIpnseGrV4F8ol4u5dRa3KK/o4cI/QNMWpp5zoWv
	sUOLWJHT4BvFsAlQ5osQZwwcJPlKurG5se49xinlec939Vjgypl2CCgBFaPMogFkcxc1iYjymHk
	ogYkXSXBFBX6eDD3u1AWjp6y5na5ucF0aQo8GS8MOo/f9yWukcPJwUrk8eor9TJUuB1D9Bvu2wj
	gKI3wEsv8Wero/nDQ4TlovugBN/dxE9FQZKgGTiwluHqZeKukRor30/M0pk28Ezu3Up2+ydyxij
	J/qSGF3NXmDlKVaEnBIGU/HcEKxQQ1tF4ZOp7SeBIabSa2rXRtVZLi4QGAxF+PRXLkrZRXT9vYh
	PA6R
X-Received: by 2002:a05:7022:1586:b0:1b2:559b:67ed with SMTP id a92af1059eb24-1b5568fa3e4mr41426933c88.26.1796175465543;
        Tue, 01 Dec 2026 17:37:45 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm91277491c88.10.2026.12.01.17.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:37:44 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org,
	Ann Leelu George <annleelu.george@windriver.com>
Subject: Re: [meta-oe][PATCH] cjson: fix CVE-2026-67216
Date: Tue,  1 Dec 2026 17:37:43 -0800
Message-ID: <20261202013743.1713389-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201171153.2060050-1-annleelu.george@windriver.com>
References: <20261201171153.2060050-1-annleelu.george@windriver.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 01:37:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133794
Content-Type: text/plain; charset="utf-8"

On Tue, Dec 1, 2026 at 9:11 AM Ann Leelu George <annleelu.george@windriver.com> wrote:
> Backport the fix submitted upstream

The patch is upstream PR #1146, which is still open, so "Backport" in
the commit message is misleading (Upstream-Status: Submitted is right).

More importantly, the change to the second loop in compare() only checks
that each key of b exists in a, no longer that the values match. With a
case-insensitive compare that changes results:

  a = {"a":1}, b = {"a":1,"A":2}
  cJSON_Compare(a, b, 0)   before: 0   with this patch: 1

(cJSON_Compare(b, a, 0) still returns 0.) That is easy to trigger from
untrusted JSON, which is the input this CVE is about. The reverse loop
should also check that the key it finds maps back to the same element,
or compare member counts. This probably belongs on the upstream PR as
well.

The upstream PR also adds a regression test to tests/compare_tests.c
(cjson_compare_should_not_be_exponential_on_deep_objects); please carry
it so the ptest covers the fix.
