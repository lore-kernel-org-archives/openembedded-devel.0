Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.47241.1797848324973255782
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=S+BBy6iS;
 spf=pass (domain: gmail.com, ip: 209.85.215.172, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso2979348a12.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848324; x=1798453124; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kChyzGTjjQkDUe3VJdWNkRDwxZMaCHRYft9sCAvYHuk=;
        b=S+BBy6iSJivAf/TIKcV1udVNFkdbeiGhYRDEPiamyWalutkQdhj40Oi511et7MQ6/7
         7ZkTpn63JvgG95ltsciXbTKJk008zgYC+3FtAIFOCCvuGdzZc3t4c54vsQM8cniVh4Ln
         mqeEK/kvr94CdsvYUl3pMN8/M4avqanQ5X89Mnv7Ah053rsDBDrdwtFKvw677/nnn7w5
         PbqO+OltYjcx3v5eGaQ0EBop9KyDpRvs7/1SKtZdGJQXjhGfLirUx3phRO4dH9pJfLEU
         8n71pc1lWf0fZlmOwZJPrdhMHGBXXhcJrwmHPaDpLMVN0W/F2XXV9piMngTd9d8funA0
         FrDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848324; x=1798453124;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kChyzGTjjQkDUe3VJdWNkRDwxZMaCHRYft9sCAvYHuk=;
        b=KCjAIfPfN5cYdy0nTH/eUL2GFC3tOwYniwb5pbd4piLaCKZ7H9vi9OTgKX+qZkYK80
         D4SUFsaF1FVxl3nHV2qLexu1D2GoyszUjvY42mTxM4MDvEteMr0oi8/avvGC86ROUCFY
         spn7MLzv1f/UyN0AhkxNOb2IpKpWLJNLYxvkVuKP2KaSv5RISrWikuZO6rWQP7ILkUz2
         OxJx58A2nnHMlMIfNO1KoWVapt0t+wEwTqtlmAX2la4jU3zssFKmrw+Dt0n0eWv5wDP3
         v6/iSzrWJg3hvdIMucnNruvbCHncaU8XU76li0au4g+sDKViz04p5+Mgwfe8DgDPlaoL
         AI+Q==
X-Gm-Message-State: AB4q+uEAhMkItIeNAXwWU2IVxzepGuIDXyRbzyyUH9zk80eky2NRI607
	WJ13TxS8OnHAnlx8q1L852LsI60Bz1HeVmc1XTpcawA7djxTlp6LT89uoWgMZg==
X-Gm-Gg: AZFdTZemEaPtE0solAEJtQDTJSqcR6L2cy3HcJsohiSjsq2YrMao8x9AmNuQvsTtZWa
	uHFBRQvro/EGi4ff444N2bgxoX/1e5vbLxFzcK3nXS3ERA43tmD/3HrmIHwPTaCSfF76KQUWPAG
	OctIyILkiolK6Pu2cepwNNO4KCZzvv0CciL4eO8JTeLUpdjYfGsb03vWUlWo3XYygC9nUyxksrp
	8a6x7NqeANfuWEZ8Dhgy9d8nTLs772EUuKe5AX2+mHDz9mncxDAWQ6VAh6u9X/hhezfABq43asi
	l5U3CKon8v63i3BBubGHR0RbGSh3lfVqt+5wfkSy9/LlS/H8NevAdqr46HyUy9QAotalp1UVn45
	zg8nP8PeWE/aYIApkDkvesDWmlwziPp4134Tvh/Tpml38Exwznz540j8K/mNRIuoSFWugFVH5E9
	u7bzKKBzkBtzn3DCkx0arMen30bJmcQInzzkQZwtE5XmLTYzwAi5DkJz5unV7rbi6MJ34QNz5s7
	6L2ohMRscoedjBZSK7ZkP+6SDyXTviKgvWN22f167+rUeDVaoUUBbiXqZozlfHDr1XzJZpZqieE
	h1raQhNtGPCOEAFgcFZ1eJUk8zQY/LDbfMQflknslKLCNDgY34zGwtO42RUSjCFXsw4XRwQ8AV9
	3MGVFzZnQgnXGkiAFm4fUaDNsSW4NJS9vRyiSH4UEz+KW
X-Received: by 2002:a05:6a20:7d9c:b0:41d:6ec4:cfc8 with SMTP id adf61e73a8af0-42cd29731c4mr5744936637.60.1797848324220;
        Mon, 21 Dec 2026 02:18:44 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:43 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 23/25] freediameter: patch CVE-2026-154164
Date: Mon, 21 Dec 2026 23:17:33 +1300
Message-ID: <20261221101736.2032361-23-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134754
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-154164

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../freediameter/files/CVE-2026-154164.patch  | 207 ++++++++++++++++++
 .../freediameter/freediameter_1.6.0.bb        |   1 +
 2 files changed, 208 insertions(+)
 create mode 100644 meta-networking/recipes-protocols/freediameter/files/CVE-2026-154164.patch

diff --git a/meta-networking/recipes-protocols/freediameter/files/CVE-2026-154164.patch b/meta-networking/recipes-protocols/freediameter/files/CVE-2026-154164.patch
new file mode 100644
index 0000000000..e61aeb5a31
--- /dev/null
+++ b/meta-networking/recipes-protocols/freediameter/files/CVE-2026-154164.patch
@@ -0,0 +1,207 @@
+From bf7f5b69b11c77b0de344c3f188986fd644bf667 Mon Sep 17 00:00:00 2001
+From: Sebastien Decugis <sdecugis@freediameter.net>
+Date: Sun, 15 Nov 2026 20:23:26 +0900
+Subject: [PATCH] Limit recursion depth in grouped AVPs
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+This is a fix for denial-of-service vulnerability in grouped AVPs.
+The recursion depth is limited to 10 levels, which should be enough for
+any legitimate use case.
+
+CVE not yet assigned, disclosure and patch by Arda Boğa (thanks!)
+
+(cherry picked from commit dbf94ea90d5303730b633afb8c1784a379ec5526)
+
+CVE: CVE-2026-154164
+Upstream-Status: Backport [https://github.com/freeDiameter/freeDiameter/commit/dbf94ea90d5303730b633afb8c1784a379ec5526]
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ libfdproto/messages.c | 46 ++++++++++++++++++++++++++++++++-----------
+ tests/testmesg.c      | 40 +++++++++++++++++++++++++++++++++++++
+ 2 files changed, 74 insertions(+), 12 deletions(-)
+
+diff --git a/libfdproto/messages.c b/libfdproto/messages.c
+index cec44d9..00b1010 100644
+--- a/libfdproto/messages.c
++++ b/libfdproto/messages.c
+@@ -142,6 +142,12 @@ struct msg {
+ /* Macro to compute the message header size */
+ #define GETMSGHDRSZ() 	20
+ 
++/* Maximum grouped-AVP nesting depth accepted by the dictionary parser.
++ * Bounds the parsedict_do_avp <-> parsedict_do_chain recursion so a crafted
++ * deeply-nested message (e.g. nested Failed-AVP) cannot exhaust the thread
++ * stack. Far above any legitimate Diameter grouping. */
++#define FD_MSG_PARSE_MAXDEPTH 10
++
+ /* Macro to cast a msg_avp_t */
+ #define _M(_x) ((struct msg *)(_x))
+ /* Check the type and eyecatcher */
+@@ -312,7 +318,7 @@ int fd_msg_new ( struct dict_object * model, int flags, struct msg ** msg )
+ 
+ static int bufferize_avp(unsigned char * buffer, size_t buflen, size_t * offset,  struct avp * avp);
+ static int parsebuf_list(unsigned char * buf, size_t buflen, struct fd_list * head);
+-static int parsedict_do_chain(struct dictionary * dict, struct fd_list * head, int mandatory, struct fd_pei *error_info);
++static int parsedict_do_chain(struct dictionary * dict, struct fd_list * head, int mandatory, struct fd_pei *error_info, int depth);
+ 
+ 
+ /* Create answer from a request */
+@@ -401,7 +407,7 @@ int fd_msg_new_answer_from_req ( struct dictionary * dict, struct msg ** msg, in
+ 				CHECK_FCT_DO( parsebuf_list(buf, avp->avp_public.avp_len, &avpcpylist), { free(buf); free(ans); return __ret__; } );
+ 				
+ 				/* Parse dictionary objects now to remove the dependency on the buffer */
+-				CHECK_FCT_DO( parsedict_do_chain(dict, &avpcpylist, 0, &pei), { /* leaking the avpcpylist -- this should never happen anyway */ free(buf); free(ans); return __ret__; } );
++				CHECK_FCT_DO( parsedict_do_chain(dict, &avpcpylist, 0, &pei, 0), { /* leaking the avpcpylist -- this should never happen anyway */ free(buf); free(ans); return __ret__; } );
+ 
+ 				/* Done for this AVP */
+ 				free(buf);
+@@ -2085,7 +2091,7 @@ int fd_msg_parse_buffer ( unsigned char ** buffer, size_t buflen, struct msg **
+ static char error_message[256];
+ 
+ /* Process an AVP. If we are not in recheck, the avp_source must be set. */
+-static int parsedict_do_avp(struct dictionary * dict, struct avp * avp, int mandatory, struct fd_pei *error_info)
++static int parsedict_do_avp(struct dictionary * dict, struct avp * avp, int mandatory, struct fd_pei *error_info, int depth)
+ {
+ 	struct dict_avp_data dictdata;
+ 	struct dict_type_data derivedtypedata;
+@@ -2096,21 +2102,37 @@ static int parsedict_do_avp(struct dictionary * dict, struct avp * avp, int mand
+ 	
+ 	/* First check we received an AVP as input */
+ 	CHECK_PARAMS(  CHECK_AVP(avp) );
+-	
+-	if (avp->avp_model != NULL) {
++
++	/* Bound the grouped-AVP recursion depth to prevent stack exhaustion from a
++	 * crafted deeply-nested message (CWE-674, uncontrolled recursion). */
++	if (depth > FD_MSG_PARSE_MAXDEPTH)
++	{
++		TRACE_DEBUG(INFO, "AVP nesting depth exceeds maximum (%d), rejecting message", FD_MSG_PARSE_MAXDEPTH);
++		if (error_info)
++		{
++			error_info->pei_errcode = "DIAMETER_INVALID_AVP_VALUE";
++			error_info->pei_avp = avp;
++			snprintf(error_message, sizeof(error_message), "AVP nesting depth exceeds the maximum of %d", FD_MSG_PARSE_MAXDEPTH);
++			error_info->pei_message = error_message;
++		}
++		return EBADMSG;
++	}
++
++	if (avp->avp_model != NULL)
++	{
+ 		/* the model has already been resolved. we do check it is still valid */
+ 
+ 		CHECK_FCT(  fd_dict_getval(avp->avp_model, &dictdata)  );
+ 
+ 		if ( avp->avp_public.avp_code == dictdata.avp_code  ) {
+ 			/* Ok then just process the children if any */
+-			return parsedict_do_chain(dict, &avp->avp_chain.children, mandatory && (avp->avp_public.avp_flags & AVP_FLAG_MANDATORY), error_info);
++			return parsedict_do_chain(dict, &avp->avp_chain.children, mandatory && (avp->avp_public.avp_flags & AVP_FLAG_MANDATORY), error_info, depth + 1);
+ 		} else {
+ 			/* We just erase the old model */
+ 			avp->avp_model = NULL;
+ 		}
+ 	}
+-	
++
+ 	/* Check if we already searched for this model without success */
+ 	if ((avp->avp_model_not_found.mnf_code != avp->avp_public.avp_code)
+ 	||  (avp->avp_model_not_found.mnf_vendor != avp->avp_public.avp_vendor)) {
+@@ -2224,7 +2246,7 @@ static int parsedict_do_avp(struct dictionary * dict, struct avp * avp, int mand
+ 					return ret;
+ 				}  );
+ 			
+-			return parsedict_do_chain(dict, &avp->avp_chain.children, mandatory && (avp->avp_public.avp_flags & AVP_FLAG_MANDATORY), error_info);
++			return parsedict_do_chain(dict, &avp->avp_chain.children, mandatory && (avp->avp_public.avp_flags & AVP_FLAG_MANDATORY), error_info, depth + 1);
+ 		}
+ 			
+ 		case AVP_TYPE_OCTETSTRING:
+@@ -2305,7 +2327,7 @@ static int parsedict_do_avp(struct dictionary * dict, struct avp * avp, int mand
+ }
+ 
+ /* Process a list of AVPs */
+-static int parsedict_do_chain(struct dictionary * dict, struct fd_list * head, int mandatory, struct fd_pei *error_info)
++static int parsedict_do_chain(struct dictionary * dict, struct fd_list * head, int mandatory, struct fd_pei *error_info, int depth)
+ {
+ 	struct fd_list * avpch;
+ 	
+@@ -2316,7 +2338,7 @@ static int parsedict_do_chain(struct dictionary * dict, struct fd_list * head, i
+ 	
+ 	/* Now process the list */
+ 	for (avpch=head->next; avpch != head; avpch = avpch->next) {
+-		CHECK_FCT(  parsedict_do_avp(dict, _A(avpch->o), mandatory, error_info)  );
++		CHECK_FCT(  parsedict_do_avp(dict, _A(avpch->o), mandatory, error_info, depth)  );
+ 	}
+ 	
+ 	/* Done */
+@@ -2374,7 +2396,7 @@ static int parsedict_do_msg(struct dictionary * dict, struct msg * msg, int only
+ chain:	
+ 	if (!only_hdr) {
+ 		/* Then process the children */
+-		ret = parsedict_do_chain(dict, &msg->msg_chain.children, 1, error_info);
++		ret = parsedict_do_chain(dict, &msg->msg_chain.children, 1, error_info, 0);
+ 
+ 		/* Free the raw buffer if any */
+ 		if ((ret == 0) && (msg->msg_rawbuffer != NULL)) {
+@@ -2406,7 +2428,7 @@ int fd_msg_parse_dict ( msg_or_avp * object, struct dictionary * dict, struct fd
+ 			return parsedict_do_msg(dict, _M(object), 0, error_info);
+ 		
+ 		case MSG_AVP:
+-			return parsedict_do_avp(dict, _A(object), 0, error_info);
++			return parsedict_do_avp(dict, _A(object), 0, error_info, 0);
+ 		
+ 		default:
+ 			ASSERT(0);
+diff --git a/tests/testmesg.c b/tests/testmesg.c
+index f2abeaf..bceda97 100644
+--- a/tests/testmesg.c
++++ b/tests/testmesg.c
+@@ -678,6 +678,46 @@ int main(int argc, char *argv[])
+ 			CHECK( buf_cpy ? 1 : 0, 1);	\
+ 			memcpy(buf_cpy, buf, 344);	\
+ 		}
++
++		/* A deeply nested grouped AVP must be rejected by dictionary parsing. */
++		{
++			struct dict_object *cmd_model = NULL;
++			struct dict_object *grouped_model = NULL;
++			struct dict_avp_request grouped_req = { 73565, 0, "AVP Test - grouped" };
++			int recursion_depth;
++
++			CHECK( 0, fd_dict_search( fd_g_config->cnf_dict, DICT_COMMAND, CMD_BY_NAME,
++				"Test-Command-Request", &cmd_model, ENOENT ) );
++			CHECK( 0, fd_dict_search( fd_g_config->cnf_dict, DICT_AVP,
++				AVP_BY_NAME_AND_VENDOR, &grouped_req, &grouped_model, ENOENT ) );
++
++			for (recursion_depth = 8; recursion_depth <= 12; recursion_depth += 4) {
++				struct msg *nested_msg = NULL;
++				struct msg *parsed_msg = NULL;
++				struct avp *parent = NULL;
++				struct avp *nested = NULL;
++				unsigned char *nested_buf = NULL;
++				size_t nested_len = 0;
++				int level;
++
++				CHECK( 0, fd_msg_new( cmd_model, 0, &nested_msg ) );
++
++				/* Add grouped AVPs, each containing the next one. */
++				for (level = 0; level < recursion_depth; level++) {
++					CHECK( 0, fd_msg_avp_new( grouped_model, 0, &nested ) );
++					CHECK( 0, fd_msg_avp_add( parent ? (msg_or_avp *)parent : (msg_or_avp *)nested_msg,
++						MSG_BRW_LAST_CHILD, nested ) );
++					parent = nested;
++				}
++
++				CHECK( 0, fd_msg_bufferize( nested_msg, &nested_buf, &nested_len ) );
++				CHECK( 0, fd_msg_free( nested_msg ) );
++				CHECK( 0, fd_msg_parse_buffer( &nested_buf, nested_len, &parsed_msg ) );
++				CHECK( recursion_depth == 8 ? 0 : EBADMSG,
++					fd_msg_parse_dict( parsed_msg, fd_g_config->cnf_dict, NULL ) );
++				CHECK( 0, fd_msg_free( parsed_msg ) );
++			}
++		}
+ 		
+ 		/* Test the msg_parse_buffer function */
+ 		{
diff --git a/meta-networking/recipes-protocols/freediameter/freediameter_1.6.0.bb b/meta-networking/recipes-protocols/freediameter/freediameter_1.6.0.bb
index 37c8c6ac55..9f71d48d12 100644
--- a/meta-networking/recipes-protocols/freediameter/freediameter_1.6.0.bb
+++ b/meta-networking/recipes-protocols/freediameter/freediameter_1.6.0.bb
@@ -25,6 +25,7 @@ SRC_URI = "git://github.com/freeDiameter/freeDiameter;protocol=https;branch=mast
     file://0001-tests-use-EXTENSIONS_DIR.patch \
     file://0001-bison-flex-Add-flags-for-carrying-user-specified-par.patch \
     file://CVE-2026-139986.patch \
+    file://CVE-2026-154164.patch \
     "
 
 LICENSE = "BSD-3-Clause"
