Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4029.1796096712833772583
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 19:45:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XRiZd+SE;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so18511581c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 19:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796096712; x=1796701512; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7mjI6v3DhzHHSZAm8YcIIwocNNdR97zQvDV2fKgrSGU=;
        b=XRiZd+SEIc0Z51/7sRlGw3GbJO6m8YtBRcxzgZZFVp8T1wR9v9UKi+obbSUO5dszTy
         MpjGKB6PIxtB/W6fNIKz/+q/8JI1CbISamIp7Yel8YHlM9VSdRdkFhoe+w8+8ADxTmJj
         pRo5AyLFOyeuLLeZCgbORO0LearaaNyTaJvxTyI2NsxU2aWbDREx1gfiSIW/tuH57DtM
         eo0UnwP7JqOOwjDnShFHVeIltAWJiGXmw5mZ4Qi2R7CZmQB5A0OMNju25NYQRrimIIiN
         B9Tu6qz7mLS28gwRO3/7/Sd2t/jbEa7nMH0NZ6XN22ixGfNUYYJwVVNPQOFMgRV1TNYK
         sRNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796096712; x=1796701512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7mjI6v3DhzHHSZAm8YcIIwocNNdR97zQvDV2fKgrSGU=;
        b=06oHJlnAG2gAUurZrZpaGjXewERJ+/rBN2HrkuqYRggUImUZ3YUBcYRItG9IioSGX2
         WuHrq0lmuJWlWnwxS5wkxvRWYmxBXHV0UIEnrWlFMBxcPt47S/TeNbRj5oYVhyT3qfS1
         PwaidigEtTHyO1x0m3OPTP+TakyG3O69QLn4a+dWHw0+tw1R2kpJ4tlWE3DweQ/I134h
         JfntAWqEVeozUYPD+NI6VG4+upHe+S3n+4978bfC82yCImUhmFgJKDQK1y1EGlBacCqr
         t3y3fv0juadTumpOAw+PGOY/Wa7GEOOV/QYdZqaqMN3lwRFxoDgvJ8D6GdB4q2c9qUPX
         sP4g==
X-Gm-Message-State: APuU4Z95gJV7r9pAMAOqnsL64Uf/a0nxgZ3bKWTfiVMtHOpqUFIem6R7
	UO0dFcpF+Y5WNCQ7nq0qYkYY32Exi0kNEESQUnmy+lc5SHf93hk4olnrvy4ZJoZ1
X-Gm-Gg: AZFdTZfXBwMkstyo1beuxejSI90VhtXfFNbDe0RJN3bNEJVuNkwoW1a69CDokW8i5/P
	2N4J1uOq++SnMkZ1OuwvJUM6rFoycTbIzmxMtOGusdPlQkmwHuZwadxGuLnHSWU3yeagnDtgg5w
	7T0pc8IMtVHlcO7nOdktp/4BdXnLcqkkCHLWh45VhYKeTxZqLz6LgfnDzZa+zDpyo+m9SWOLZTv
	aBuKPus2dj/EJHDyJEllck5vBFXJoGqGR0Bcl/hk0pp95N2cgl8jPL3pxEFPCfGrG6xaj5Mrdc7
	JwAloAG88MbmXSysMqGXIqL/M0JmYGf2jNxxjYYofqGEvFlKkScOmgwtGKbBdlz5cVmmqdJAEqE
	8Qy25dGVgzVxLeUOQwARwVfEX+72bB9avgprqcREUyWP1wnWPcnxJsKlP5DN5J+Ott4dzxHGbkp
	gvcyIA5hxuTVVVL5OWs0mnQiLRKY+HDB5LyQjuVAKAJCVrlB4AmH1z8Wv2r0BBFixCaX2z04y/m
	HNK0eaSpnEHqNSe7LGoopojpoEKLtARo0bvkdWuNT6buVyYS4jg5zRnRAT2xxjy0MZt8IBNn4/d
	yArgil1dBVSdYjJvpO8Ly/CigWzd7buCdYd09Ysf5cuNgMZEf2eiFAHy+f3B6Kev+FklQGKu0LK
	7meRumCSVCWgiFsNaXCy5odF4v8LCSF/mSIc0nbR5gzv0xjl/0gAHYl8+R/ZYVFWfcvAzeOUjfr
	3/vxMMohKnS1fojZW1ZtWIFGp+iARB9Rd22HFPoSxaFuJcyDMMSSEvf1bQtgWl/0XRoW6DAwT6L
	ALoodI1szpTuwWBpLKGWFBZRgO+R96zB40QjKA9PLOqM6etECtqI9m/dl+RhkYXoE55i2IeOPop
	JxD3
X-Received: by 2002:a05:7301:714:b0:386:ff69:eb0a with SMTP id 5a478bee46e88-386ff69ef8bmr8325699eec.34.1796096712085;
        Mon, 30 Nov 2026 19:45:12 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm94051483eec.29.2026.11.30.19.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:45:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [meta-perl][PATCH 25/31] libnet-telnet-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 19:45:05 -0800
Message-ID: <20261201034505.936445-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201023529.2821291-26-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com> <20261201023529.2821291-26-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 03:45:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133693
Content-Type: text/plain; charset="utf-8"

On Mon, Nov 30, 2026 at 6:35 PM Tim Orling <tim.orling@konsulko.com> wrote:
> +RDEPENDS:${PN} += "\
> +    perl-module-exporter \
> +    perl-module-filehandle \
> +    perl-module-socket \
> +    perl-module-symbol \
> +"

Net::Telnet does eval "require IO::Socket" and inherits from
IO::Socket::INET; FileHandle is only its fallback for perl < 5.004.
Without IO::Socket it silently switches its base class:

  IO::Socket hidden:  @ISA = Exporter FileHandle
  normal:             @ISA = Exporter IO::Socket::INET

It still connects through the fallback, but that is the legacy path.
Please RDEPEND on perl-module-io-socket and perl-module-io-socket-inet
instead of perl-module-filehandle; neither is pulled in by the packages
above.

-Khem
