Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3955.1796096708236710961
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 19:45:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dQDvZC9C;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-380c28f9e35so12126149eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 19:45:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796096707; x=1796701507; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfWiWWolVpDh1IPF+7qOjPNxrB4rs81+uh+JiKL9BQ8=;
        b=dQDvZC9C0qmiE2gZvWDCev7JAH/1V/DFDtEBOOTHmjE3jaGTHw8x1XUsYkAkGQEORd
         g9AOsXu7SCTGdENwHlSF+abXd6kSKPVEYSBnaztj1pvqbX1c22PQJKOi2O4TmJgVUbM+
         OlVKYiSL5mJQIZSdeB1q8rqaYrjQR7XKBBbnHiGU6EUrcwiTgk8TswHbmTDzeIeNlPwX
         0NtU2DUHka322f2PJgTgRk1NFF3R5TFi15xq+FpYOl/4wlA1DzuZOTVzzkiP8BwD2KBK
         6GGXvBMlRv0NgQR8QmA5JNJ6AUSzj1PBeTO1GBkpi5kQGSZ5nfEmYzxbVLbXr9n6Fa1S
         yJYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796096707; x=1796701507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sfWiWWolVpDh1IPF+7qOjPNxrB4rs81+uh+JiKL9BQ8=;
        b=x69Vp9PH8HbzD4QofX50D1THDfZhOTO09ZL0+w9prQeFwERLTzl9vA+ZYDhAIwLDoH
         pLV8BLzZSaeIxwpTfeCPfvzvMKKd6sStwChEPdwIR/UJLS4M8yRaQYtyuL/dSY97mONy
         KQqruAUGfXDGIlHN+fJtzc+GW2vKK/9b6HZ9fhGPdx+5qCK/V0Feracm/tXwkw0LAzSZ
         ZDYQyOoCQTztJHn3mrSRJRCm7drdnkR111pVb6eNs78wqbbuo4BgyKRgtF/3VejRECvc
         Bxv3wxZXCWMeePv3P142IwdHMbUT/LgrAGKyqZYLLvQ9E6Rqb/DE4uvf4KtHuWcVYf4e
         uv/Q==
X-Gm-Message-State: APuU4Z8yJ0MbSBELbOtt0DGeEwiuy2gv+1v/whMVLdVUOxiZsQ5Q7q3g
	hSK9prQ7EDPBLGjW8kNTrspTUv67xOEPNJ1zCvzG5/yCfj1Ne2GJL/kb
X-Gm-Gg: AZFdTZdO7w6ttFwt4zT9KqWGsusow6z0Q/v6PvTDTN3ZYjKeBezstzo/bqeXFqGF9wY
	R73p9jqlAk2+NWc/1Gyld4rmoloyIe/Q65C62jlvss9EXaOcEN+0fTWWj8c+/891Aht3q59U7Iq
	gp6zPpJdGwEwlL5wEe4UyF+0YsRHTUBicBRPyF68+oJIJDNALMFzUfSetX3ACWJ9o2GfXTPTPpe
	/gIm5ijLAHdk92cD5FgE4uREC+cK6rMHOYINtLzoICjZ1PcQfjoaW9jIXbr2anlbua8wCv7VFc9
	5zyD2YBtp+Hos1NFCi1ujRfOC7x5s78X4+GSUi2eXbYcVUsIjgqIPHeVrDZM51kaDJHoKrWucLg
	TgRTZSyQ0elGtlAT+cRQDHqLv1Z9upEe/VyYXnn/ihs4Y6qHV9fKA45bACZT0ablcGrAK6yIeW1
	Do+1cYLHcYN6t70V0xPT3QjuGKyR3h56+HRO0+wDhhrFbiHllNlQfPJ9yyvUWp3xr1MfQRhUfcr
	bajepvtQiDPJKhv2YMxyTLxmoZ7wziCtXt5vBYd9Sw62rrLa8+RqI8fOZQHnqVzDekpq3oGLnuK
	m/Bnhl5gUO8uItLAwkgvyiolXRzKaqn7QAIBJnXGlolqvUD8e7mbteKATbKNyPafXk3EWKucXfd
	GskUsG6gBsWLDeEMaVrhQRfZbNZb2InYN33jcSiqAN64wGE110AT/LARKwbvP8t1HC7NVi7hlqT
	I1gubSE1f/AuI2PazAEp9GSjMlJyNfh9jeGPGO98Wy1O4MLxbg/jJXxO4imobwyHpNU3PLgvLyO
	7MidU7k6uFaybSH0jmtEYNPNjVjh3hkir/IffpCUxm7nHVVNDP4Iqpwm3RwpVRJIgJpAKZDTtv9
	R98p
X-Received: by 2002:a05:7301:7309:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-384b3e788a3mr35179015eec.13.1796096707358;
        Mon, 30 Nov 2026 19:45:07 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm94051483eec.29.2026.11.30.19.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:45:06 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [meta-perl][PATCH 01/31] cpan-requirements-dynamic: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 19:45:00 -0800
Message-ID: <20261201034505.936445-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201023529.2821291-2-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com> <20261201023529.2821291-2-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 03:45:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133688
Content-Type: text/plain; charset="utf-8"

On Mon, Nov 30, 2026 at 6:35 PM Tim Orling <tim.orling@konsulko.com> wrote:
> +RDEPENDS:${PN} += "perl-module-carp perl-module-parse-cpan-meta"

CPAN::Requirements::Dynamic requires IPC::Cmd, Perl::OSType and
CPAN::Meta::Requirements::Range

  require CPAN::Meta::Requirements::Range;   (version ranges)
  require IPC::Cmd;                          (can_run)
  require Perl::OSType;                      (is_os_type)

so please add perl-module-ipc-cmd, perl-module-perl-ostype and the package
that ships CPAN/Meta/Requirements/Range.pm.

Loading each module on target does not catch require-at-call-time
dependencies like these

-Khem
