Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3752.1796409177033206399
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=EMzKK8LG;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2280074c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409176; x=1797013976; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQVg3uTcPXbXpg4UhjwTUvA9K6rB8tOigMhpUAdKJKU=;
        b=EMzKK8LGVWArhKrFWoXFDw+55VZvrH6+MTZgHDUB7+rvvFn+rOuBRiFIFrC0XIsBHl
         I7xT/zMC+NffMasW5io9Ad6h3DTTaVL+VX/PcsAh/d3N5QqMN8oUlrAABGSYvEd1qrgI
         1xhBcPIdR7NwwriIEKb9+jI61/iNz4SULYZLUTyw8PVDtgkUBbd7qpo3uF4DVcNZrY5+
         R8tWzcaqKoyaidjXPosEivizgYYuGZzPFsSzHgAwMOK5/GkhWZgMAHVn3NJSn76ip13V
         jmuoPLpSAZpAXNlePSsQqSyLOVi5kd+ALEOYY6UqNaCQQEUXdNH7Gj4v5ddCIWEZXFkR
         4tWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409176; x=1797013976;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQVg3uTcPXbXpg4UhjwTUvA9K6rB8tOigMhpUAdKJKU=;
        b=Uj2HoaQ5uDAHP+/DtbGksvbGN2xq0TLjZt1ZA+Z48U/M55m55Om0iHbGJ/GaauzxoZ
         v5WDFj2cp91zMFKw7PcbHQGN309nY/jzeBAbg4I3uioH1me8t/kBExdqB5OGsZFNJfIm
         cO4TjADmekswxg7gYgYQOolQiQY6oHBOsmG9cMzytup5UABuIK7dDkBE0s/OGXe2VAoq
         3MBqLz9+fWMveX1yqODJd0FohVIVmkJ4727ghkdORngJey1nugv/CEoISjTX8tbBrcDz
         pvtYjvRz3bYCQozEROKgV3lTUFfzvgLVQG2UPz5eYX2onikp1h/qfCKoefQDFYarAqlB
         TU5w==
X-Gm-Message-State: APuU4Z+yzT1X9hwOZqWw3iZ27ZxqzBKwX0Ib/HOdF8T/mqOlyRAtrA/8
	2wEtLkd0skgnqP4CwSUYYeJMqbU1MZYwpmqzFsOUDj4gt6b0SaRr7Ncg/w5XTveD
X-Gm-Gg: AZFdTZdayoVX88snJq8/h4QqLCCuK88pMS8Vsm8nIz20v9jAUAZkD61CqigdxKjWzqi
	bTM5DeHWk92fiW9tNCR4Tk6Xgmlzb5iLuXolxxCIkfoIbAQaxatYayI9JzmiznJBNRrxg18v0ei
	T2yPpz4WgN+AbmJJvrYLV1m+IhgbIk9lzbu8erxcr95YXAOIpjJAWOhyelKbkERxQPKxax12ppV
	cFMad+lZWKpp5ss+ksz07Xpn1ItmhUyr6SMMrSBVr+BI3MpxpP8/lvna1djhSRy5riCirwk3ZPP
	k470UwblMRMZO/P5/kXjXDpzqEkeEHBFxapOF52XTnP+FNFXToW58rEtzoEKtFepubcFpi35yFp
	fkTkbw9vz6VvHGb9H7wT9YDWdEZ5uIWnVqNMfNpx8RiUVFQ5gvG6Duw5cIzxGhWt0bkH1U7cloG
	llc4lIVRhdO3NIGcN+UPkKCD7aO9XrSgX+UMP06VfiQ6wIqCmVY+tlOO1fI0yVsXH5Qnny5slRi
	sNGTk/iSoQBFT1OgSwWZKip6aXvZXaS5HNgsyVyXriYI0OsFrwDAGWmZfxNKcXdv+/QD3EvXll+
	6waFDu66cEkgw4U3Y82+UoxVq43iyUw1ZjQxpUju16P3vSykAnieTESpc5B4XIzu8X30k7h+clO
	zRwsOLZ7YMLsX8yxzO3bM+lAvugwxPrAG7UfNXvEEErZm+9Bf5iwxxv9ks6+TU/kWGveR8Q4EiP
	p0xSrh9G6NocbbRPWvYQng4OAd5yNVFOeutrTgqwQ7D9115I3/SHSSza3NV7V1/gpLcfj4p7K8j
	HUsLIkN3UzUPWkLNKJP0S5ftdmVIEXD6o7HQuGzpUZhpd5a61Ub7u50pssmkEnh59KgeltGYBWD
	R0HmErX1E45v9yDrN7iRXiDRgw==
X-Received: by 2002:a05:701b:220b:b0:1b5:25e:9582 with SMTP id a92af1059eb24-1b5d7112d55mr2661460c88.37.1796409176316;
        Fri, 04 Dec 2026 10:32:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 10/18] python3-google-auth: Upgrade 2.63.1 -> 2.63.3
Date: Fri,  4 Dec 2026 10:32:38 -0800
Message-ID: <20261204183246.546189-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134076
Content-Type: text/plain; charset="utf-8"

Universe domain hardening: validate the service_account_impersonation_url
host, use iam_endpoint_override in sign_bytes and ID token refresh,
enforce self-signed JWT rules for non-default universes, and pass the
top-level universe_domain to impersonated credentials.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-google-auth_2.63.1.bb => python3-google-auth_2.63.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-google-auth_2.63.1.bb => python3-google-auth_2.63.3.bb} (92%)

diff --git a/meta-python/recipes-devtools/python/python3-google-auth_2.63.1.bb b/meta-python/recipes-devtools/python/python3-google-auth_2.63.3.bb
similarity index 92%
rename from meta-python/recipes-devtools/python/python3-google-auth_2.63.1.bb
rename to meta-python/recipes-devtools/python/python3-google-auth_2.63.3.bb
index 269ab8ac81..50ae867d58 100644
--- a/meta-python/recipes-devtools/python/python3-google-auth_2.63.1.bb
+++ b/meta-python/recipes-devtools/python/python3-google-auth_2.63.3.bb
@@ -9,7 +9,7 @@ SRC_URI += " \
         file://0001-python3-google-auth-Skip-mTLS-tests-in-ptest-environ.patch \
         file://run-ptest \
 "
-SRC_URI[sha256sum] = "f69f387dba9abe536fec87483a749485f2ef0c81bfa79f609d9873e57054a1a5"
+SRC_URI[sha256sum] = "88963208be0f9c55f54dd7901cbad9c99665be28ef8876a943a8fbaa4e540a4c"
 
 RDEPENDS:${PN}-ptest += " \
         python3-aioresponses \
