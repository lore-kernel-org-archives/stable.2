Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197420;
	b=yNLKHjaDLxSDdHEYx4DPCLVzeh6s74Y0UrW//YnP0NDOSzn/MTeC0abcO9zJOitIHZmH
	 CypIVzuLo/XLkYg6chEzFnOwtOkk5Sql3mo0sqZYVbPycCRZqzybw6lOo54/diuaeUIrl
	 dogU+lHB4VOUgRfJ2jTxFcDiBUfSM39tlMEfTKuRYDLTOTR5KONC+DyS0ybJ2jqV6RwBi
	 RLKZpk+IMd2Hl8R5xjqJBwQuNQKaLgrmDXB0PwIA5O9gv+RykhZk1UHNgvg83pc2yR8Y3
	 Ip/Adh8l93XkZRMd2gu8nDe/E+WtVPEgMKY1RkWyZtUEVd3IxvRn52eh4VdIl90BCeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197420;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=Y58RPKPinqOXKXpW4v3UymdbYaiv8npk/ZTr/YkDmtc=;
	b=UezM0qPHaAddgLaO8yyEHVoju0OJTCqRncntu0ZBU4FD1Qh9DbXEM9FuKQnTDPOY2ZOc
	 o6hMMcFiXhLiaZSyCFC6GfUkq1iMUy4EmsoEjZ/tizATsIpd2PaNDt1adbrLWL7MsWVyj
	 lkBozQ/a40D2XqPKtur74wFvVwJ0E8tM2/GjWn/6hLqbh5GUSosdWVzD2rt/RjpQV/EUj
	 28VAyvvAPBYGRaH1Yf9ISxDTrBfwovqLFOolhvgsQw0jVv6CgBswpcmPKitE74OEc3tnk
	 MPN2jgs8nbjmAorrB+f82OI5w2eG/sfR4g7DdWgKYDLhI8GFp6GP7tN0sX/87qkIiAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cyber.gouv.fr;
	spf=pass smtp.mailfrom=oss.cyber.gouv.fr;
	dkim=pass header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=igBfq+dh;
	arc=none smtp.remote-ip=51.159.188.251
Received: from oss.cyber.gouv.fr (oss.cyber.gouv.fr [51.159.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443B960A2602;
	Sun, 13 Dec 2026 21:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443B960A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=igBfq+dh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=oss.cyber.gouv.fr; s=default; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Sender:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References;
	bh=Y58RPKPinqOXKXpW4v3UymdbYaiv8npk/ZTr/YkDmtc=; b=igBfq+dhbta4iSNDsscPjCcjLF
	fimYpre9a5GKXJ21wGCRaSldl9yCCCiL6dsF5IavD6TL6eZD0jgEPFAc0Q4agaPj0Xst1FaE7GakV
	WyR7J3AZXzEsqRhhNXfOr5yzlLV0sZCy3E0UtPLkkZCDkrUuYIg0N/8ortTb3Sth1gYBPWV2KdD/4
	zugKRNQsGoNB6jdA2ql1G1m9iPxAkKYF0uduklemdO2o7AoKLYR/ZuSy+ZQQ5B8axI+jPblADIZxa
	La7I7HbFzfap4kSNzWmgZk7JURsxBtze+l/+4phEagibA8o5+mQ8bhJIQU//d89+k24FXCukhuLRG
	U90ZzkvA==;
Received: from [151.115.150.205] (port=56822 helo=gepetto..)
	by pf-012.whm.fr-par.scw.cloud with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <Jeremy.Jean@oss.cyber.gouv.fr>)
	id 1xcr98-0000000CIXE-0ljS;
	Sun, 13 Dec 2026 22:30:18 +0100
From: =?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>
To: Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	stable@vger.kernel.org
Subject: [PATCH net] tipc: reject plaintext packets while crypto is active
Date: Sun, 13 Dec 2026 21:19:24 +0000
Message-ID: <20261213211923.160233-2-Jeremy.Jean@oss.cyber.gouv.fr>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - pf-012.whm.fr-par.scw.cloud
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - oss.cyber.gouv.fr
X-Get-Message-Sender-Via: pf-012.whm.fr-par.scw.cloud: authenticated_id: jeremy.jean@oss.cyber.gouv.fr
X-Authenticated-Sender: pf-012.whm.fr-par.scw.cloud: jeremy.jean@oss.cyber.gouv.fr
X-Source: 
X-Source-Args: 
X-Source-Dir: 

TIPC crypto accepts a packet as plaintext whenever it lacks a valid
encryption envelope. This lets an unauthenticated peer bypass an
installed cluster or master key.

Once a key activates TIPC crypto, reject every packet that did not
successfully enter the authenticated-decryption path. Keep the
working flag in struct tipc_crypto separate from the other flags so
concurrent updates cannot clear it. Add a call to synchronize_net()
to ensure packets already accepted as plaintext get processed before
key installation returns.

Fixes: fc1b6d6de220 ("tipc: introduce TIPC encryption & authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
---
 net/tipc/crypto.c | 31 +++++++++++++++++++------------
 net/tipc/crypto.h |  2 +-
 net/tipc/node.c   | 15 ++++++++++++++-
 3 files changed, 34 insertions(+), 14 deletions(-)

diff --git a/net/tipc/crypto.c b/net/tipc/crypto.c
index ef08524ce..52f20183e 100644
--- a/net/tipc/crypto.c
+++ b/net/tipc/crypto.c
@@ -220,9 +220,9 @@ struct tipc_crypto {
 
 	unsigned long timer1;
 	unsigned long timer2;
+	bool working;
 	union {
 		struct {
-			u8 working:1;
 			u8 key_master:1;
 			u8 legacy_user:1;
 			u8 nokey: 1;
@@ -999,29 +999,35 @@ static inline int tipc_ehdr_size(struct tipc_ehdr *ehdr)
 }
 
 /**
- * tipc_ehdr_validate - Validate an encryption message
+ * tipc_ehdr_validate - Check whether an incoming message needs decryption
+ * @net: receiving network namespace
  * @skb: the message buffer
  *
- * Return: "true" if this is a valid encryption message, otherwise "false"
+ * Return: The encryption header size, zero for permitted plaintext, or
+ * a negative error code if the packet must be dropped.
  */
-bool tipc_ehdr_validate(struct sk_buff *skb)
+int tipc_ehdr_validate(struct net *net, struct sk_buff *skb)
 {
 	struct tipc_ehdr *ehdr;
 	int ehsz;
 
 	if (unlikely(!pskb_may_pull(skb, EHDR_MIN_SIZE)))
-		return false;
+		return -EINVAL;
 
 	ehdr = (struct tipc_ehdr *)skb->data;
-	if (unlikely(ehdr->version != TIPC_EVERSION))
-		return false;
+	if (unlikely(ehdr->version != TIPC_EVERSION)) {
+		if (READ_ONCE(tipc_net(net)->crypto_tx->working))
+			return -EACCES;
+		return 0;
+	}
+
 	ehsz = tipc_ehdr_size(ehdr);
 	if (unlikely(!pskb_may_pull(skb, ehsz)))
-		return false;
+		return -EINVAL;
 	if (unlikely(skb->len <= ehsz + TIPC_AES_GCM_TAG_SIZE))
-		return false;
+		return -EINVAL;
 
-	return true;
+	return ehsz;
 }
 
 /**
@@ -1193,9 +1199,9 @@ static int tipc_crypto_key_attach(struct tipc_crypto *c,
 	if (likely(c->key.keys != key.keys))
 		tipc_crypto_key_set_state(c, key.passive, key.active,
 					  key.pending);
-	c->working = 1;
 	c->nokey = 0;
 	c->key_master |= master_key;
+	WRITE_ONCE(c->working, true);
 	rc = new_key;
 
 exit:
@@ -1228,6 +1234,7 @@ void tipc_crypto_key_flush(struct tipc_crypto *c)
 		}
 	}
 
+	WRITE_ONCE(c->working, false);
 	c->flags = 0;
 	tipc_crypto_key_set_state(c, 0, 0, 0);
 	for (k = KEY_MIN; k <= KEY_MAX; k++)
@@ -1692,7 +1699,7 @@ int tipc_crypto_xmit(struct net *net, struct sk_buff **skb,
 	u8 tx_key = 0;
 
 	/* No encryption? */
-	if (!tx->working)
+	if (!READ_ONCE(tx->working))
 		return 0;
 
 	/* Pending key if peer has active on it or probing time */
diff --git a/net/tipc/crypto.h b/net/tipc/crypto.h
index ce7d4cc8a..8ebb2606d 100644
--- a/net/tipc/crypto.h
+++ b/net/tipc/crypto.h
@@ -174,7 +174,7 @@ void tipc_crypto_msg_rcv(struct net *net, struct sk_buff *skb);
 void tipc_crypto_rekeying_sched(struct tipc_crypto *tx, bool changed,
 				u32 new_intv);
 int tipc_aead_key_validate(struct tipc_aead_key *ukey, struct genl_info *info);
-bool tipc_ehdr_validate(struct sk_buff *skb);
+int tipc_ehdr_validate(struct net *net, struct sk_buff *skb);
 
 static inline u32 msg_key_gen(struct tipc_msg *m)
 {
diff --git a/net/tipc/node.c b/net/tipc/node.c
index 53b0993c2..55bd6d20a 100644
--- a/net/tipc/node.c
+++ b/net/tipc/node.c
@@ -2102,9 +2102,16 @@ void tipc_rcv(struct net *net, struct sk_buff *skb, struct tipc_bearer *b)
 	u16 bc_ack;
 #ifdef CONFIG_TIPC_CRYPTO
 	struct tipc_ehdr *ehdr;
+	int ehsz;
 
 	/* Check if message must be decrypted first */
-	if (TIPC_SKB_CB(skb)->decrypted || !tipc_ehdr_validate(skb))
+	if (TIPC_SKB_CB(skb)->decrypted)
+		goto rcv;
+
+	ehsz = tipc_ehdr_validate(net, skb);
+	if (unlikely(ehsz < 0))
+		goto discard;
+	if (!ehsz)
 		goto rcv;
 
 	ehdr = (struct tipc_ehdr *)skb->data;
@@ -3057,6 +3064,7 @@ static int __tipc_nl_node_set_key(struct sk_buff *skb, struct genl_info *info)
 rekeying:
 		/* Schedule TX rekeying if needed */
 		tipc_crypto_rekeying_sched(tx, rekeying, intv);
+		return rc != -ENODATA;
 	}
 
 	return 0;
@@ -3069,6 +3077,11 @@ int tipc_nl_node_set_key(struct sk_buff *skb, struct genl_info *info)
 	rtnl_lock();
 	err = __tipc_nl_node_set_key(skb, info);
 	rtnl_unlock();
+	if (err > 0) {
+		/* Drain plaintext packets admitted before key activation */
+		synchronize_net();
+		err = 0;
+	}
 
 	return err;
 }
-- 
2.47.3

