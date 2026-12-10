Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24266.1796918689953058842
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 08:04:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=WApvSkAp;
 spf=pass (domain: konsulko.com, ip: 209.85.128.47, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso17977905e9.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 08:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796918688; x=1797523488; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JjePLssmRckCZgoIT/U8TNIea6/cds2D1UQ9mfai0sQ=;
        b=WApvSkAprsXyUg4R4c3O1OSvTf3ntq65PBFULAsz1GWr8uR06BrgvdUPZOMzIyC0zE
         lv3yskVsbbZZ1WwDUEHZ/KVppkMHfgB1K2ZhPF2s+CIQ+mYvNPp24fk/F5I+lntreJOU
         fNoKdBT5E8K9LzD1fBnMhuytH6ut/sYvl3//E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918688; x=1797523488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JjePLssmRckCZgoIT/U8TNIea6/cds2D1UQ9mfai0sQ=;
        b=ax1N2lX8ESFQTnqFL20m8+gL+NZPqjsIwgBKd3A+Zloe8JJeMO5uXujPjh/7Bx0Z/k
         FPfqr9xZjlld0b70Dg11Y1drjs3ZLfmDRyjTIIBvnV+DsVZn+HUNLg31CAt2CtDyxR2i
         4SNnOHSsnWckARYE5cUmpi77is4SKnPZ9S/yElykQNLCghwfTEeNe71xgax+0MddWVgH
         lqLupnp0aRBkG2x8cDjKuTW2ZV5tV4cU/MRg/WEEYgRwCJ0Sy/QCc4VqSk4Ls+GUA+FO
         QZjSLu2t+5b7pbkD3LjzaRu29n0yC7Qwa7AdHQfzCBuJ5jpSvksRwm8pDClILKZluNKa
         8Q/A==
X-Gm-Message-State: APuU4Z8uKxqOvTJ8gS3biOtt+FNRqbYrYaYHJxJpCdl5CdVO1AUrtpiD
	DH3yUiURKGjMOiDbxyUbcShoQRUihzFlNSd6D8NRC9g/42IiHLRB9VyMCQOk9Orpa/526AQBOp4
	6vZlm
X-Gm-Gg: AZFdTZdxBFskLvkr7+iFgHIKgCd239wi8qWrrz6X0OmhhP7dOBihrjnJNg8zUMTvH57
	Y3NoufFM4FoO5SC8JvTEldOr3XaMIoderTfYBLKlMQ1iWJjS17XITuBwXfXV0kIrklcTdHnwleC
	/9547ZCLfc4D30O3IO3MXCS+CJsb3hWjTQYiIFeamCawWIEFmxChTY+9KW28RXltDjfAexFGrtQ
	EcWAhD/UMoJyXmgIMO+LW4Pgu/pCWyqCpOs1Q54iiGTl8W8wNzsMYJ+UOhop7l2Bh7KS05lPfYm
	RZ5Cc0/98IZhU39kgrP+4b6FgTY+M+/I3GLUcKVgH0p6U8HcZu6fJbpj9+Asv5aEQpuGNtdP2aM
	9ktxUOA/pN7qvanaGmK2MDKOzH/M0u/G6DGrzPtWiQvJsvo4TJef3+j6lrzI8OE0QmfZf7RiAuB
	M5t7snmCyUOuN/BWxQGNFSaNY6Nw5fc8/9ERxM/3PHDjp8vBB0uIio2BX0O69O34AaCA/NkhfoE
	713jrz5gT0jHpbcDvO6dOwG8be7WSLV8zTt/FlmN6IgN9jC+5PMjydGPxdbtPnO/6t84nSvQGAJ
	8lAQKod0y8fQod+Wmdxv35suOFkETvIVx9HjjP/1YJihDgI15ihae5plVDYu0wvR5fVAyuJw21z
	qbCJ2JEzoOSfLXDjHRVotAWYo8TsYGUNEHsDL2i7JqZNETesu+U3cSg==
X-Received: by 2002:a05:600c:a309:b0:4bb:a9f7:681 with SMTP id 5b1f17b1804b1-4bc0ecc7b29mr97480665e9.3.1796918688555;
        Thu, 10 Dec 2026 08:04:48 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b6dcbsm70465385e9.6.2026.12.10.08.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:04:48 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 6/6] tmux: Upgrade 3.8 -> 3.8a
Date: Thu, 10 Dec 2026 18:04:41 +0200
Message-ID: <20261210160441.1619112-6-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210160441.1619112-1-leon.anavi@konsulko.com>
References: <20261210160441.1619112-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 16:04:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134315
Content-Type: text/plain; charset="utf-8"

Upgrade to release 3.8a:

- Fix redraw of wide characters around popups
- Fix a crash when killing the session containing a tree mode pane
- Fix a crash when redrawing a menu after its target pane or
  session has been destroyed
- Fix inconsistent zoom state when creating floating panes,
  including with new-pane -Z
- Restore command prompt completion for option and layout names
- Swap the default black and white colours in the light theme
- Respect the ncv terminal capability when combining attributes and
  colours
- Prevent live pane output from overwriting open menus
- Stop delaying Escape when a terminal does not answer a window
  size query
- Preserve copy mode position and selection when displaying pane
  numbers
- Show status line menus for inactive windows in the visible window,
  while keeping menu actions targeted at the clicked window
- Fix select-layout -E pushing panes outside the window in layouts
  with nested splits
- Fix a crash when using a tree mode menu after the client that
  opened it disconnects
- Restore bright palette colours for bold text with pane-colours
- Keep a pane alive when respawn-pane -k -E replaces its process
  with an empty pane
- Deliver keys that arrive in the same input batch as the key that
  opens a prompt

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 meta-oe/recipes-extended/tmux/{tmux_3.8.bb => tmux_3.8a.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/tmux/{tmux_3.8.bb => tmux_3.8a.bb} (90%)

diff --git a/meta-oe/recipes-extended/tmux/tmux_3.8.bb b/meta-oe/recipes-extended/tmux/tmux_3.8a.bb
similarity index 90%
rename from meta-oe/recipes-extended/tmux/tmux_3.8.bb
rename to meta-oe/recipes-extended/tmux/tmux_3.8a.bb
index 963a452e3e..ea4b21bf0b 100644
--- a/meta-oe/recipes-extended/tmux/tmux_3.8.bb
+++ b/meta-oe/recipes-extended/tmux/tmux_3.8a.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://tmux.c;beginline=3;endline=17;md5=f256b76d52e7b4d02bf
 DEPENDS = "ncurses libevent bison-native"
 
 SRC_URI = "https://github.com/tmux/tmux/releases/download/${PV}/tmux-${PV}.tar.gz"
-SRC_URI[sha256sum] = "e79c699c7e949dccd0a4a125e17b8d1261e311b16979dbc8eb34542f3966d82e"
+SRC_URI[sha256sum] = "fabf29af2d69e2760f3d07aed912f281907290a25ec4459e31e4b8cff154d0c9"
 
 UPSTREAM_CHECK_URI = "https://github.com/tmux/tmux/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+[a-z]?)$"
-- 
2.47.3

