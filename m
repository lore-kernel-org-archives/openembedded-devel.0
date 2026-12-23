Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3894.1797998958749444652
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:09:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=o/usfxhs;
 spf=pass (domain: gmail.com, ip: 209.85.214.170, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f59f770a06so9018745ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998958; x=1798603758; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n+Vh1lcMS2Y/kPnmeby14Y1hHEidWUjOIfmyWIONbVU=;
        b=o/usfxhsVuzILVwPXAltQjhmFNWzAq+x1HLpeMgbbtw4Ef7dyJBpvNCjEBzGk+C4s+
         vgDo6T8IMsesVkwZ5x4h4MDOhfXEQCws6Vu/RswG8H31CM+p6bO5ggO1CIa7kbP2pwcJ
         Ro1oDlZkNbkDgOzUv+8VHFLilhfThKPWTEUkJWnazhEgZ8AWZYxM6XOz2GUNvIp+WuD/
         bXyoWsEk0SGXgKeNo5uA7IX14Y4CF2I/nd6QSk0JnRSzvID0pORUoliV/IwgNGd8j6KE
         +l+ea46dKakGYdvWymTFqilijdK6qr6SJojJdRkIereUVB4jNL7r7dLZZ48+HSgUgXTv
         f7Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998958; x=1798603758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n+Vh1lcMS2Y/kPnmeby14Y1hHEidWUjOIfmyWIONbVU=;
        b=Ir/J1ArNBhfJtHL2XtvNW35QwDbnZH6hQ+doIcaS/7C/TBvFhoGIQhJLISjKH68kMT
         +xu7zjZfCintGOouQHnv49CfTsZB57PsHylnBADtEPQSOM5QQXfvVRAoZY5W6NRfSWA1
         IFcy/7In3tQvEQVoX2O5QPLs56UxNASKy/zt/0N86kF1wEtMYdrRmyPGPL44bSftevHy
         Ap5MaAiaxEUnqP2EP/wBsMYb+2KSV+wK1ncw8l5xmlj9QXNbiJlHpuAtHTgfKtCUJ5Yv
         m/OdwnVrw1ptfR4BF4v1z5Rtm5wBzo8RINjYbsOZzYN398rvhGiJgdrgPqUyzarLRlcU
         R3jQ==
X-Gm-Message-State: AB4q+uGIBqZvCZZ71bOYMt8loUL7xGcYQtkba+JLkzU9MfBS9E58hpmo
	SPxOP1lqGmunCk0ss/w0Sf/R0SpwpukVuPQBQFaFU+9i39V8qAZ76vQ314ltgg==
X-Gm-Gg: AZFdTZcoadprYS3G4PLrYZVLszp8FNbdasiQ2JL0+q9iyIlIAeyiB1vbHBuTnDqlA/F
	Bf6Ic93fzArS0AtC3KQipkTKVKQZUOX/ascEyQYqNlDgIlLhdD0yc73SwpYB1qJiIsLwdasYBNU
	Fv2E4epJRvoZl1GmUPei/ZcBmBq+awTgD2/xjCMbu4gLKdlNTOzWN9oKZq/HY+IhfnbtD+itFPC
	hOn4XXIohnY96fYnAGUkO6PP2zzY8xKPBFdFcWDSFDBlT2ajfqVuriGlE27e9olarXdfvVTjNVQ
	3OZTZioZ8sNKqQ8QaRvv9+z0S43M/EcdhWdd8UbJSu36FW/u93z5mKFGPU5INjTP9Eg4qx0KrQJ
	S/4EcDMQ718PcLBQiZHsgw7XOrk0irZ5f05AgrM/QFnRxij6Yo9O5FRqj8hfcf6MJ3vawx07vyd
	0b6y/RdsybqJ6Icn1pVAwISh8KTpovJrkaco+Ylp/OUTn/Zd6XYgn8S3tZOM/9eBgl+Wc6YxjKv
	le1qbmgj7dmnLNNTEZdky+Q6O812UW5lAmL5rcBMITgmlfrlPA6nViD9dwxKVExBPt/BOm/hR/0
	40g4WrdOBSUSN50cKV0RILCys1dxM/C4CxsMlHzdB5utHcFsbx2OdQlKNTciw+kb8YdPtlSMlSe
	YmMIJdN19xH6DruimGtQcwk4owef2wTQVXotq1nsaXMlrGA==
X-Received: by 2002:a17:902:d2c5:b0:2f5:6772:bd8b with SMTP id d9443c01a7336-2f7721483d1mr34825875ad.43.1797998958106;
        Tue, 22 Dec 2026 20:09:18 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.09.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:09:17 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 34/39] hostapd: patch CVE-2026-156776
Date: Wed, 23 Dec 2026 17:07:28 +1300
Message-ID: <20261223040733.814184-34-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:09:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134927
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-156776

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../hostapd/hostapd/CVE-2026-156776.patch     | 193 ++++++++++++++++++
 .../hostapd/hostapd_2.12.2.bb                 |   1 +
 2 files changed, 194 insertions(+)
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156776.patch

diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156776.patch b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156776.patch
new file mode 100644
index 0000000000..c53515c1d1
--- /dev/null
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156776.patch
@@ -0,0 +1,193 @@
+From 4c78f380bd9b96a61bb39e6e7921ae04b53e8b76 Mon Sep 17 00:00:00 2001
+From: Laurenz Kruty <oss-security@proofnet.de>
+Date: Thu, 17 Dec 2026 16:33:47 +0000
+Subject: [PATCH] EAPOL auth: Fix use-after-free when a step frees the state
+ machine
+
+When the port of a STA is authorized on an AP MLD with an IEEE 802.1X
+AKM, sm_AUTH_PAE_AUTHENTICATED_Enter() calls setPortAuthorized(), which
+can reach hostapd_prune_associations() through
+ieee802_1x_set_sta_authorized(). The prune can disassociate the STA
+whose EAPOL authenticator state machine is running, e.g., a non-MLD STA
+on a link other than the first one, since the callbacks of the shared
+EAPOL authenticator get the hostapd_data of the first link.
+ap_sta_disconnect_common() then calls ieee802_1x_free_station(), which
+frees the state machine. Back in the state function, sm->reAuthCount = 0
+writes to the freed memory and the function goes on using it
+(use-after-free), including a call to sm->eapol->cb.finished() with
+pointers read from the freed block.
+
+The eapol_sm_sta_entry_alive() checks in eapol_sm_step_run() do not
+catch this: they run only after the state function has returned, and
+they look up a STA entry by address in the BSS of the callback context
+instead of checking whether this state machine still exists.
+
+Defer the free in the same way as wpa_auth_sta_deinit() and
+wpa_sm_step() do for the WPA authenticator state machine. While
+eapol_sm_step_run() is running, eapol_auth_free() cancels the
+registered timeouts and only marks the free pending. The step loop
+stops at the next check, the AUTHENTICATED and FORCE_AUTH states return
+right after setPortAuthorized() so that finished() and the canned
+EAP-Success are skipped for the STA that was disassociated, and
+eapol_sm_step_run() completes the free before it returns. The port timer
+tick is not registered again after that.
+
+This does not change why the STA is disassociated.
+
+Assisted-by: Claude:claude-mythos-5-2
+Signed-off-by: Laurenz Kruty <oss-security@proofnet.de>
+(cherry picked from commit c1e546930e1501bbe868929c26f3c3161e8ea64c)
+
+CVE: CVE-2026-156776
+Upstream-Status: Backport [https://git.w1.fi/cgit/hostap/commit/?id=c1e546930e1501bbe868929c26f3c3161e8ea64c]
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/eapol_auth/eapol_auth_sm.c   | 57 +++++++++++++++++++++++++++-----
+ src/eapol_auth/eapol_auth_sm_i.h |  2 ++
+ 2 files changed, 51 insertions(+), 8 deletions(-)
+
+diff --git a/src/eapol_auth/eapol_auth_sm.c b/src/eapol_auth/eapol_auth_sm.c
+index ea0c2eb88..998cae88f 100644
+--- a/src/eapol_auth/eapol_auth_sm.c
++++ b/src/eapol_auth/eapol_auth_sm.c
+@@ -40,7 +40,7 @@ sm->eapol->cb.set_port_authorized(sm->eapol->conf.ctx, sm->sta, 0)
+ #define processKey() do { } while (0)
+ 
+ 
+-static void eapol_sm_step_run(struct eapol_state_machine *sm);
++static int eapol_sm_step_run(struct eapol_state_machine *sm);
+ static void eapol_sm_step_cb(void *eloop_ctx, void *timeout_ctx);
+ static void eapol_auth_initialize(struct eapol_state_machine *sm);
+ static void eapol_auth_conf_free(struct eapol_auth_config *conf);
+@@ -196,7 +196,8 @@ static void eapol_port_timers_tick(void *eloop_ctx, void *timeout_ctx)
+ 		}
+ 	}
+ 
+-	eapol_sm_step_run(state);
++	if (eapol_sm_step_run(state))
++		return;
+ 
+ 	eloop_register_timeout(1, 0, eapol_port_timers_tick, eloop_ctx, state);
+ }
+@@ -323,6 +324,8 @@ SM_STATE(AUTH_PAE, AUTHENTICATED)
+ 
+ 	sm->authPortStatus = Authorized;
+ 	setPortAuthorized();
++	if (sm->pending_free)
++		return;
+ 	sm->reAuthCount = 0;
+ 	sm->reAuthenticate = false;
+ 	if (sm->flags & EAPOL_SM_PREAUTH)
+@@ -380,6 +383,8 @@ SM_STATE(AUTH_PAE, FORCE_AUTH)
+ 
+ 	sm->authPortStatus = Authorized;
+ 	setPortAuthorized();
++	if (sm->pending_free)
++		return;
+ 	sm->portMode = ForceAuthorized;
+ 	sm->eapolStart = false;
+ 	txCannedSuccess();
+@@ -893,6 +898,15 @@ void eapol_auth_free(struct eapol_state_machine *sm)
+ 
+ 	eloop_cancel_timeout(eapol_port_timers_tick, NULL, sm);
+ 	eloop_cancel_timeout(eapol_sm_step_cb, sm, NULL);
++	if (sm->in_step_loop) {
++		/* Must not free the state machine while eapol_sm_step_run() is
++		 * running. Freeing will be completed in the end of it. */
++		wpa_printf(MSG_DEBUG,
++			   "EAPOL: Registering pending state machine free for "
++			   MACSTR, MAC2STR(sm->addr));
++		sm->pending_free = true;
++		return;
++	}
+ 	if (sm->eap)
+ 		eap_server_sm_deinit(sm->eap);
+ 
+@@ -909,7 +923,7 @@ static int eapol_sm_sta_entry_alive(struct eapol_authenticator *eapol,
+ }
+ 
+ 
+-static void eapol_sm_step_run(struct eapol_state_machine *sm)
++static void eapol_sm_step_loop(struct eapol_state_machine *sm)
+ {
+ 	struct eapol_authenticator *eapol = sm->eapol;
+ 	u8 addr[ETH_ALEN];
+@@ -926,6 +940,8 @@ static void eapol_sm_step_run(struct eapol_state_machine *sm)
+ 	 * eloop callback.
+ 	 */
+ restart:
++	if (sm->pending_free)
++		return;
+ 	prev_auth_pae = sm->auth_pae_state;
+ 	prev_be_auth = sm->be_auth_state;
+ 	prev_reauth_timer = sm->reauth_timer_state;
+@@ -934,18 +950,25 @@ restart:
+ 	prev_ctrl_dir = sm->ctrl_dir_state;
+ 
+ 	SM_STEP_RUN(AUTH_PAE);
+-	if (sm->initializing || eapol_sm_sta_entry_alive(eapol, addr))
++	if (!sm->pending_free &&
++	    (sm->initializing || eapol_sm_sta_entry_alive(eapol, addr)))
+ 		SM_STEP_RUN(BE_AUTH);
+-	if (sm->initializing || eapol_sm_sta_entry_alive(eapol, addr))
++	if (!sm->pending_free &&
++	    (sm->initializing || eapol_sm_sta_entry_alive(eapol, addr)))
+ 		SM_STEP_RUN(REAUTH_TIMER);
+ #ifdef CONFIG_WEP
+-	if (sm->initializing || eapol_sm_sta_entry_alive(eapol, addr))
++	if (!sm->pending_free &&
++	    (sm->initializing || eapol_sm_sta_entry_alive(eapol, addr)))
+ 		SM_STEP_RUN(AUTH_KEY_TX);
+-	if (sm->initializing || eapol_sm_sta_entry_alive(eapol, addr))
++	if (!sm->pending_free &&
++	    (sm->initializing || eapol_sm_sta_entry_alive(eapol, addr)))
+ 		SM_STEP_RUN(KEY_RX);
+ #endif /* CONFIG_WEP */
+-	if (sm->initializing || eapol_sm_sta_entry_alive(eapol, addr))
++	if (!sm->pending_free &&
++	    (sm->initializing || eapol_sm_sta_entry_alive(eapol, addr)))
+ 		SM_STEP_RUN(CTRL_DIR);
++	if (sm->pending_free)
++		return;
+ 
+ 	if (prev_auth_pae != sm->auth_pae_state ||
+ 	    prev_be_auth != sm->be_auth_state ||
+@@ -990,6 +1013,24 @@ restart:
+ }
+ 
+ 
++/* Returns 1 if the state machine was freed, 0 otherwise */
++static int eapol_sm_step_run(struct eapol_state_machine *sm)
++{
++	sm->in_step_loop = true;
++	eapol_sm_step_loop(sm);
++	sm->in_step_loop = false;
++
++	if (sm->pending_free) {
++		wpa_printf(MSG_DEBUG,
++			   "EAPOL: Completing pending state machine free for "
++			   MACSTR, MAC2STR(sm->addr));
++		eapol_auth_free(sm);
++		return 1;
++	}
++	return 0;
++}
++
++
+ static void eapol_sm_step_cb(void *eloop_ctx, void *timeout_ctx)
+ {
+ 	struct eapol_state_machine *sm = eloop_ctx;
+diff --git a/src/eapol_auth/eapol_auth_sm_i.h b/src/eapol_auth/eapol_auth_sm_i.h
+index 8913498dd..6ad0e0611 100644
+--- a/src/eapol_auth/eapol_auth_sm_i.h
++++ b/src/eapol_auth/eapol_auth_sm_i.h
+@@ -163,6 +163,8 @@ struct eapol_state_machine {
+ 
+ 	bool initializing; /* in process of initializing state machines */
+ 	bool changed;
++	bool in_step_loop; /* eapol_sm_step_run() is running */
++	bool pending_free; /* free when eapol_sm_step_run() returns */
+ 
+ 	struct eapol_authenticator *eapol;
+ 
diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
index 89516d2f59..b76eef390d 100644
--- a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
@@ -19,6 +19,7 @@ SRC_URI = " \
     file://CVE-2026-156773_2.patch \
     file://CVE-2026-156774_1.patch \
     file://CVE-2026-156774_2.patch \
+    file://CVE-2026-156776.patch \
 "
 SRC_URI[sha256sum] = "f5288647328d761c618929a5b3f012ab534bbaaff597975f4f53332126e31f44"
 
