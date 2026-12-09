Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9207.1796820970962101917
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 04:56:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HOx8VDNs;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so1972876eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 04:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820970; x=1797425770; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gP9tpzLhMhDBoJWNsWGVbHXg4VsQPpl+axD4Q9n5VRQ=;
        b=HOx8VDNs+G3toTF4UFg5L1o/DrHoLM5GRyZkRmdQyIvMuhVlOegLcDfMCkTouK5CCp
         ZbfKjqL9meqsXcsPswI2dUfvE6KjO4Al7DbaUoxfzVX914N4Qcixux/9icaCWxIoD+sN
         0zC8mvYPNBxH4Nzn+1XG7uYxoqw36Q6eTdMIckmKBXu59Aj6JXvTGznVl6ZC1KaE3O1Z
         oYRub8H1mobqVaI/KqZJsYun3i7iLhBnKuqlMBW8mzJssMX20YPH3yl2WuaN0Sb4gXSk
         x0fhRkgv+Yq7xS2rXtIYpSha66ittWxBBO5DAk/pNu77WtyMDyPKsIaYKHuwkfaMguRA
         z+ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820970; x=1797425770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gP9tpzLhMhDBoJWNsWGVbHXg4VsQPpl+axD4Q9n5VRQ=;
        b=NxsUM6Hibu6raPjblKGf1kkop3XH468776Or1EdjjmLHVmo9vVCemuWzYKlCLNdtbX
         an51FBwCET9KIgo36Q8Jc64kVZjQTsJcufXLboq1aet3PKf441amWNgNqLNoN3jHzDnT
         jNL3oPK5XsraCIDW780v7PfJ5rIx8kJdSgDIQPck/YpfzeJYYHau0S7jeVbEP8J8tmeA
         uevU4gndZMETNG2KOPF+MVWFO0V+eC5eWHZSEhL14r9BURc/GVdgrAoeBwYSrzu8AZ2t
         GxXMI6KS/wLDxAU5vUOIhewvXlHhfY19gyYhRtGeRe6jSgaukW4+vijmktI8o0vOBAh5
         63lA==
X-Gm-Message-State: AB4q+uFhyG4dPjE0FXwr/0RFfopQjp2t2SPVxbo+wLJ1/tKo2qqtTfCC
	Cv01RlqHQXOvySKxt2QOYTCTFlcVBBLra/ywf8z7NdT6OO2w5MBksCVYbZjKzEqQGSXo9Q==
X-Gm-Gg: AZFdTZcE5QjWD7SA3DwEQQ1NgwKSs+g2lx0mcenfTBhlNi6B8pQUzBDfGBVXYj+fYp7
	JnMJPZFBg3kat6wDr0il70q/+piDRWOPxMDF4CEr3IMYw7V2h6QIRom2N/UIgUA3kkmD/HurHPP
	qWmhg2UVrqH2FSpgHPftgDQUd0DNlYF8g1a1uwTPc541jGONVOkJoVgMI+tzkdGuWfXr0C2KUqQ
	FUl9eCdNeuVGbVaMJRRfkCBJDZssNUM0N8tlVbAcOYhSxxO/YzTJq/+uTMIdzY0rv5y0IV3f2Wr
	1moPGR5RVlwegtjELDPnsEI0JQY4CbfL0cYOEJ2JfYudPDLsxXKViqJOjkqyQhlfIsowVNW367n
	fEBzGTKgtUKOn6LXK6Af6IJ2lUcK1Rr7Vu24jD7OliRSQuLIgEpusv2QW/P013+0+u/QRHsjrxf
	5D5K+abuLjmwByPtzWlYq2ohvICrVEP/PaB2y82geL80sXfwahXm+S3pT88sdWeFMIyocpcUXZR
	0WYFM7ye/f2eQnLG2AMUEeKXVgMmjAcmaSWimkOwVTC5ClWY9nGbyD/cQZSi6g0l20kSZQ1ARxu
	itjFK5g8MPUAmIYGyZn4eOs3B+z/y0wHckY6F3Z0rS0cLROHOZcQCmj1OgP+YO5zSmz2YASHNYV
	lTjNp9XlL5cT74ArTKx13J1DPYziodInsTvDQsxY+unKtDpcUYhOEAZu5AkWIZV9Yz8Wit+kHUO
	hvfcc0uZ1eFl285x2K73dbBm01k7vObbjnFCRqDYEQhtCdCesgDe+c94z2k0Q99FgfKfbgbPWGs
	zv3GXXQiGZLmu5+EDdVB04OMn0H0EU0qq4Nson1DhEI1H4nM8Cso3YDVrla6mkRTtlBgmkmf7hX
	8mHR
X-Received: by 2002:a05:693c:8951:10b0:386:cf0c:8482 with SMTP id 5a478bee46e88-389bc36b2cdmr2533756eec.24.1796820969372;
        Wed, 09 Dec 2026 04:56:09 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm9059669eec.2.2026.12.09.04.56.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:08 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org,
	Kowshika <kowshika365@gmail.com>
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: Re: [meta-oe][PATCH] lirc: include lircd.conf.d configs in default config
Date: Wed,  9 Dec 2026 04:56:07 -0800
Message-ID: <20261209125607.1053013-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABLpS_4ZfQMHogM2MfE_qY-8na+ByA9+P5pFTg6bsASHB43oDg@mail.gmail.com>
References: <CABLpS_4ZfQMHogM2MfE_qY-8na+ByA9+P5pFTg6bsASHB43oDg@mail.gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 12:56:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134258
Content-Type: text/plain; charset="utf-8"

On Sat, Nov 14, 2026 at 13:24 Kowshika <kowshika365@gmail.com> wrote:
> Allow users to add remote configurations under lircd.conf.d without
> replacing the packaged lircd.conf.
[...]
> @@ -1,3 +1,4 @@
> +include "lircd.conf.d/*.conf"
>  # contributed by angelo castello

The change itself looks fine. lircd expands a relative include glob from the
directory of the including file, so this picks up
/etc/lirc/lircd.conf.d/*.conf, the same as upstream's own lircd.conf. The
recipe already packages /etc/lirc/lircd.conf.d/, and no *.conf is installed
there by default, so nothing changes until someone drops a config in.

However, the patch does not apply to master:

- lirc moved to meta-oe/dynamic-recipes/meta-oe-python/ with the layer format
  migration, so the dynamic-layers/meta-python/ path is stale.
- The "diff --git" header line is wrapped, so the mail client mangled the
  patch. Please send it with git send-email.

Nit: put the include after the header comment block, the way upstream's
lircd.conf does, so the attribution comment stays at the top.

Please send a v2 rebased on master.

-Khem
