Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3956.1796096709028190060
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 19:45:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wTQTU1Aq;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3282db206d3so4011959eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 19:45:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796096708; x=1796701508; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ugdgMVg23d2z18tScgekNyubipB/+AYlaExs2X/K7nM=;
        b=wTQTU1Aqb+NaweBiW3TPQj2/Ou0PWherqwrngQDeJffRHgjK1zVVglnPX5O1NnJljL
         AxXIFOjS7cn88ZVvWGqEpBcbHoTr+RA6sISmNmk+L4jKvKPATyckG8AgbrI8lm3afTKy
         Lq6An4QNPjLJ1HSHA+ImWFeynU1ULxWGCPB8oaSHh6JWbyaFpcyWuSY0cTLtHl/Xgiyf
         mpJ/55EDzNxmWaPmvIQFi4ICLhhQJ/iv+IHh4c9s1F3z1kXUXldrRiRLxTtKfTOa8k/+
         W64N+JfRnq/rgCduaA8r7vHxNRbt/V4UyOq02E39hxGSFTSa/L0NIrhWiXpFlPBhLdl3
         nM2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796096708; x=1796701508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ugdgMVg23d2z18tScgekNyubipB/+AYlaExs2X/K7nM=;
        b=Xe1aWExhcZoliU39DSYndlhRLKLfwPHFKSQcvGAfk6GRFuXstUItQCu8OZGEa0nUOw
         osM5fAXEjcLMV87ipmzGtjnQDFar5RdyP5K/hbhJjxuh6ABmpdBVOV3ll3Q4kJEz4qJu
         BUIwc0b7q+j5nsaLaQLmz+RS76QXa/8a5DfZcNnvRUakiyPCTdT2Th2+OHv5yTwvzOa3
         jBLnlxrgt380JFViNillQKtq1cW7NOUL7Pmhy3n83fwYN3DMrJm+PjgW4qHE1Q45vg3I
         YciJWjRUXPEb4AaM3TBFlEBIlAfb5pJysJmU10LOajzlawC/kL+lgIWdfi7Y4rIrouwh
         otOQ==
X-Gm-Message-State: APuU4Z+jLPGR/oDoV9agjklVmc79TLKu0jsZhhWs1gbUQQC+dvC8YZKT
	RDKLY4Koe+MovGPaeX9iMgnCaPmHjJWlx/iXFkRV36hrnBqEcpIBdETmMTFQ3KQp
X-Gm-Gg: AZFdTZdYC4+zOkjeYApmNe12tu6KtpOnWYPQauWg/BLaL/hni+/btl+9JpGkA3PYAlJ
	YzJ1PfqO3L1jlfjRtczLP96Z6dCAf6FPuZOU9H8p/4tYgZ8wnZV57aDBQFK0Ei2DKtA/8jrf6sQ
	HvL4BelLrP2mzspra+532EjiOlnOE5RjRJW2KrXwr2qxooLgI+dN9lHn2zt8OMA3+3in8FMZiKs
	04r3XR6Z2mLenuukBxJk5pVDWg2Fvo7Kv0QPcuM82+bAp+uPK0cJ2LF96lnOM7iXwtEpM3ci6ZK
	/1D/aVlOEI0ZcAlLJ/xtzbQteyszjjUKn8y8cz95f1GIl3gxwngR5VdJfFZzJf8A5xlE/enFVRj
	gDchRjCgtiiWv/sFMWSJQ6hdcYLB27WaUDJg0xCEy4ty81wvKT+daStA6MWY2Kt2SsApLTWUJjf
	ryRyWWAhhLkT46P9mpuyr7yYYa9zzJcZ+QnNdb7SP8p7mnjbknYRV3bR5rmaZY5vnnu5NN8T9Ci
	RLODifrzAti2Uob5Hz/GgY0OgPyMFlHJGlEiTSvxNJTnzBqOdbAM8cAyYKfmmwNII4JzQ82bqlu
	2SRczZtazR8IMqmBQIipa/aNDo69qqhtodE1NmlaR7fBjI7MucxK6OKXZKQqeVV2t/l14u7xB53
	Q57BcqK/A0IOoQI32ZZNPUuV6w4g13U3N9VZmW1t4h6/MJUpWdIh4XsB66oiA89+B4ZIwmRef8c
	7zwOU0fHCBrEvU21GvKFRR7ObUWxGT5bZlKTtIP134C/2nfxSgHccjAJe1DTRDaZ4tlPs0H69LO
	T9AAe3mCBAe52nBfBwNzCKUF0usnfmjjqCOdIqobT8+mfHn3/G+TbuSJlwRCggcXTyD+TGo7qoZ
	ftB3
X-Received: by 2002:a05:7301:4209:b0:369:fc93:eda5 with SMTP id 5a478bee46e88-3857054b988mr37954340eec.39.1796096708289;
        Mon, 30 Nov 2026 19:45:08 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm94051483eec.29.2026.11.30.19.45.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:45:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [meta-perl][PATCH 09/31] libcrypt-openssl-guess-perl: add perl-module-english to RDEPENDS
Date: Mon, 30 Nov 2026 19:45:01 -0800
Message-ID: <20261201034505.936445-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201023529.2821291-10-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com> <20261201023529.2821291-10-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 03:45:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133689
Content-Type: text/plain; charset="utf-8"

On Mon, Nov 30, 2026 at 6:35 PM Tim Orling <tim.orling@konsulko.com> wrote:
> +    perl-module-english \

English.pm aliases *OS_ERROR and *ERRNO to *!, which makes perl load
Errno:

  $ perl -e 'use English; print $INC{"Errno.pm"} ? "loaded\n" : "no\n"'
  loaded

So with only this change the package still misses Errno. See my reply
to 10/31; I think this belongs in perl-module-english itself.

-Khem
