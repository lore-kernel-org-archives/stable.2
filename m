Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.212.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668441;
	b=YgaxOekIbBc0a0aZFAiHzyLHKxO8w1z8XF/4OGbTwyZZAnJ+nUa6dzqVZoI4qVFNlJDI
	 njHEuH8usvXAHGCg7rwFevjQMjgctx+XRWasKqmmlWSn03yO45Y4Kwca7oYToK4Wgi7lp
	 ifVeClPfetWdUwpyqKcpw71hsPIbXeEMaAuDdxXwVOBMG1jADuWU8/2+WhIr32Dwd7plN
	 sfWUbOY0nzOVNKgqB9OhXR8QKqOyOCnt6erqhHYbp2vwai86szHo4o3ov/2V/HGFzHLJ2
	 BT0Marq5FCayeLwqpxLRVyIhUAkrXv0vRvYFXFlPTjwv5MamXYCEFbexi7yO9v0LEQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668441;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Thoughtful-Cold:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-CM-Envelope:
	 X-CM-Analysis:X-AuthUser:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LOy2fkAmtf370kDhVaWZjbC4iDxL26PcW/DwFO0n4Vw=;
	b=W5Ozzn5Vfj+UYSSLsA9nr71BhGKz3qdguGQY/t/hgYfuiDL/kgftKcAnm8aG+qqOsMe1
	 yTYnseWCdCtDl/1oGDtrTDX6UkgW2lPwfkZCzwXVAY/uJXpP2UdA2EnJGnPwL8gbFiPT5
	 RQALCZlTD10biZNxyRzbt18o/LdBN4FhmGj5tIznB89CkgFXGKQjfcDkaZBwc3ikgVysp
	 og04UFiAJWHwJoKJqExCPjCZ47woFip6dOwdCxY/i6SuVkYhXkAh5x7pWYO9WnroLT2zX
	 N3QWwL2DEzcnU7AnkwCaEbNAXfof9ipnduGmt9eEDJdIXsF2vlby8d0SCJHoOt+Ji0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ioarx.com;
	spf=pass smtp.mailfrom=ioarx.com;
	dkim=pass header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=JFxoCZjW;
	arc=none smtp.remote-ip=23.83.212.56
Received: from egyptian.elm.relay.mailchannels.net (egyptian.elm.relay.mailchannels.net [23.83.212.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DB2606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06DB2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ioarx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ioarx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=JFxoCZjW
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 4BC324E22FD
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:07:14 +0000 (UTC)
Received: from fir3.relay.mail.hostinger.com (trex-green-7.trex.outbound.svc.cluster.local [100.103.71.239])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id A35614E3565
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:07:09 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
X-MC-Relay: Good
X-MailChannels-SenderId: hostingeremail|x-authuser|security@ioarx.com
X-MailChannels-Auth-Id: hostingeremail
X-Thoughtful-Cold: 453db5de1af26cb6_1798668434215_830111646
X-MC-Loop-Signature: 1798668434215:3684117806
X-MC-Ingress-Time: 1798668434214
Received: from fir3.relay.mail.hostinger.com (fir3.relay.mail.hostinger.com
 [148.222.54.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.103.71.239 (trex/8.0.2);
	Wed, 30 Dec 2026 22:07:14 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50Ijoic3RhYmxlQHZnZXIua2VybmVsLm9yZyIsInRlbmF
	udCI6InNlY3VyaXR5PWlvYXJ4LmNvbSIsInhfY3VzdG9tZXIiOiJzZWN1cml0eUBpb2FyeC5jb2
	0ifQ==
X-Hostinger-Mail-Id: 5b6fa3a2049d11f298e5bc2411963110
Received: from smtp.hostinger.com (136.159.30.183)
  by smtp.hostinger.com (KumoMTA 172.65.255.143) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id 5b6fa3a2049d11f298e5bc2411963110 for <stable@vger.kernel.org>;
  Wed, 30 Dec 2026 22:07:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ioarx.com; s=hostingermail-a;
	t=1798668429;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LOy2fkAmtf370kDhVaWZjbC4iDxL26PcW/DwFO0n4Vw=;
	b=JFxoCZjWmKoAqZxwCLKfBPiQm5fnOZKUPvTxxBQvP8NfauI0eou2Kmoxpe/uyxmq4YOZyp
	qb+1HvOR2EPPgaa9G5gCplRCGmSaOSDNG3DZe3MQQz6YVxtsVsDvTd71J4mQPLJbKoa7oh
	3ylBP/k4R1qM7h5Yj9A2j9LwUttDPw451DhYbxIbR+Lb1OjN9u5C6YWaeyXNMT3hHBBmi5
	zQ7q9hrZVFLsebr+KMvQUh4N3EyxCTJTwB1LUqOL8VaIPBOWErXIxuO9ne9sBs5gifF0IA
	3Ats5cv3nSmbr08RDSrTWYAUQpv0GRA3wrTJc/Zzrfj6jM20+nEKa0oFI5ezog==
X-CM-Envelope: MS4xfFoX5WCO+Pu+C1O+wMoiuKWXmP3lc9LDxiNIBPHHNxFXYb3QsyYQZACeB4OI8Y845LX/SDqVEXlDl0m6jzoXzh76yvXju+lRm3DFaa/ocevag5hSMCcE eA2pUaFTAZku/0eil1oNn25sUTUpaxb60Rlec1ruENDx59oUr81eAyz3uAXJjk9WbNSX3C+subC2k5X6hxxFx7yZckxQDGHhhSl0fOBQXw7UY1b25qkXsuB3 EMJTexhUKHCpZWzbJ5dwE7aYt4CSLiYTdMyjDJdMCwWLgmL4TojjVxMvDXXsZYgzTf+HYBpAs/AR7hQPUGZSbQzT/7JphQ/q+DvsNiRFG3ADzY9n0zjzxven 3JP/oa9yeqT44JGOeF1ZeRC0QUXO21WlvF6dfA7IJ9H+fK1cYCzVAZ6soD5zNxbZGe4Qebmo
X-CM-Analysis: v=2.4 cv=ZJmFmm7b c=1 sm=1 tr=0 ts=6b35808d a=E0bnLSsyYiZzMZiXWNkdgA==:117 a=E0bnLSsyYiZzMZiXWNkdgA==:17 a=pUM-KoujPXoA:10 a=3HDBlxybAAAA:8 a=YyWad-C4AAAA:8 a=QjBL81h1gtit5-heOHgA:9 a=laEoCiVfU_Unz3mSdgXN:22 a=axF2gdSAH91XkHQ5xmYM:22
X-AuthUser: security@ioarx.com
Received: from Ruzbahani.ucalgary.ca ([136.159.30.183])
	by smtp.hostinger.com with ESMTPSA
	id kCChMIWANWugDToA1MgVLw:T3
	(envelope-from <security@ioarx.com>); Wed, 30 Dec 2026 22:07:07 +0000
From: Ali Mohammadi Ruzbahani <security@ioarx.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Weiming Shi <bestswngs@gmail.com>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH 6.18.y 2/5] netfilter: nf_tables: call set ops .commit when building new ruleset blob
Date: Wed, 30 Dec 2026 17:06:04 -0500
Message-ID: <20261230220608.3513-3-security@ioarx.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230220608.3513-1-security@ioarx.com>
References: <2026123035-synopses-famine-8586@gregkh>
 <20261230220608.3513-1-security@ioarx.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Pablo Neira Ayuso <pablo@netfilter.org>

commit 1e3b9e1c77fe262c6999c50f6f23c20f96faf5ce upstream.

The rbtree set only builds the b-search array after the new ruleset has
been published through set ops .commit.

This exposes an empty set for a short time span which results in a bogus
mismatch for the following batch:

 destroy table ip x
 table ip x {
	...
 }

The same problem also affects the pipapo set backend which also provides
a set ops .commit interface too.

This patch moves the set ops .commit call right before building and
publishing the chain blob. The commit path now performs an early
handling of the DELSETELEM command to remove stale elements from the
clone before it is published via rcu. Note that DELSETELEM notifications
are still delivered in order. NEWSETELEM commands are handled after the
set is published, since this clears the previous genbit to 1 to prepare
the element for the next control plane transaction. This comes at the
cost of one extra iteration over the transaction list.

Suggested-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Ali Mohammadi Ruzbahani <security@ioarx.com>
---
 net/netfilter/nf_tables_api.c | 56 ++++++++++++++++++++++++++++++-----
 1 file changed, 48 insertions(+), 8 deletions(-)

diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index 4f1bad311644..0d0d291d9e6f 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -7168,16 +7168,19 @@ static void nft_setelem_remove(const struct net *net,
 }
 
 static void nft_trans_elems_remove(const struct nft_ctx *ctx,
-				   const struct nft_trans_elem *te)
+				   const struct nft_trans_elem *te,
+				   bool notify)
 {
 	int i;
 
 	for (i = 0; i < te->nelems; i++) {
 		WARN_ON_ONCE(te->elems[i].update);
 
-		nf_tables_setelem_notify(ctx, te->set,
-					 te->elems[i].priv,
-					 te->nft_trans.msg_type);
+		if (notify) {
+			nf_tables_setelem_notify(ctx, te->set,
+						 te->elems[i].priv,
+						 te->nft_trans.msg_type);
+		}
 
 		nft_setelem_remove(ctx->net, te->set, te->elems[i].priv);
 		if (!nft_setelem_is_catchall(te->set, te->elems[i].priv)) {
@@ -7187,6 +7190,20 @@ static void nft_trans_elems_remove(const struct nft_ctx *ctx,
 	}
 }
 
+static void nft_trans_elems_remove_notify(const struct nft_ctx *ctx,
+					  const struct nft_trans_elem *te)
+{
+	int i;
+
+	for (i = 0; i < te->nelems; i++) {
+		WARN_ON_ONCE(te->elems[i].update);
+
+		nf_tables_setelem_notify(ctx, te->set,
+					 te->elems[i].priv,
+					 te->nft_trans.msg_type);
+	}
+}
+
 static bool nft_setelem_valid_key_end(const struct nft_set *set,
 				      struct nlattr **nla, u32 flags)
 {
@@ -10836,9 +10853,29 @@ static void nf_tables_commit_audit_log(struct list_head *adl, u32 generation)
 	}
 }
 
-static void nft_set_commit_update(struct nftables_pernet *nft_net)
+static void nft_set_commit_update(struct nft_ctx *ctx,
+				  struct nftables_pernet *nft_net)
 {
 	struct nft_set *set, *next;
+	struct nft_trans_elem *te;
+	struct nft_trans *trans;
+
+	if (list_empty(&nft_net->set_update_list))
+		return;
+
+	list_for_each_entry(trans, &nft_net->commit_list, list) {
+		nft_ctx_update(ctx, trans);
+
+		switch (trans->msg_type) {
+		case NFT_MSG_DELSETELEM:
+			te = nft_trans_container_elem(trans);
+			if (!te->set->ops->commit)
+				break;
+
+			nft_trans_elems_remove(ctx, te, false);
+			break;
+		}
+	}
 
 	list_for_each_entry_safe(set, next, &nft_net->set_update_list, pending_update) {
 		list_del_init(&set->pending_update);
@@ -10953,6 +10990,8 @@ static int nf_tables_commit(struct net *net, struct sk_buff *skb)
 	}
 
 	/* step 2.  Make rules_gen_X visible to packet path */
+	nft_set_commit_update(&ctx, nft_net);
+
 	list_for_each_entry(table, &nft_net->tables, list) {
 		list_for_each_entry(chain, &table->chains, list)
 			nf_tables_commit_chain(net, chain);
@@ -11090,7 +11129,10 @@ static int nf_tables_commit(struct net *net, struct sk_buff *skb)
 		case NFT_MSG_DELSETELEM:
 		case NFT_MSG_DESTROYSETELEM:
 			te = nft_trans_container_elem(trans);
-			nft_trans_elems_remove(&ctx, te);
+			if (te->set->ops->commit)
+				nft_trans_elems_remove_notify(&ctx, te);
+			else
+				nft_trans_elems_remove(&ctx, te, true);
 			break;
 		case NFT_MSG_NEWOBJ:
 			if (nft_trans_obj_update(trans)) {
@@ -11159,8 +11201,6 @@ static int nf_tables_commit(struct net *net, struct sk_buff *skb)
 		}
 	}
 
-	nft_set_commit_update(nft_net);
-
 	nft_commit_notify(net, NETLINK_CB(skb).portid);
 	nf_tables_gen_notify(net, skb, NFT_MSG_NEWGEN);
 	nf_tables_commit_audit_log(&adl, nft_base_seq(net));
-- 
2.53.0

