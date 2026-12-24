Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798108417;
	b=CRGrOIsZ4xT0YHz/Etjg/zn/AI93nyJNVhFDbbfFB3zAsxFqpXZXWltHWmU6DTyV3DtY
	 FV3N4q/7XdTeALGMvPSPqjytIb6JP1VK8VujQ7BGank7v+biw7GatHjtX4d1LPLjYRCh8
	 ocTmgcSxVc1ZANoG0eZC8dKJdrs5Q3ERWYJGKTVXBv6L2wcKXdVkYv9RPGil9D4vGc5ht
	 PycufsrNLaintr4ZhDWCCV3fkx0LLA6dFA4UtPh4zJE5uw0VRisdiqiKczVBnTaJjpZ9s
	 OKGXl6sU85gxllI7QWYxj+mpWd4BR5IX94t2KS/TvQcRyyso+h5TjbpzvHxoqCkol7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108417;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=yX3/M4ffj7hqfQZGeriNjRx4b0QbhoAIh80YBDg8Y7s=;
	b=M8jAHjX/PGbUnTI366A6cBRrfIOtGRK755zOKuxMpqBFANXPBTze8JY1gWKQi0mQvB1K
	 WEBoIP/tiQnaiy5SCCimM6dGX0v2d0dVJkqBXzppoZkdVoTVehQK629uduFPYt4hdmuMq
	 DDML2FOlFUWid22h49GaUM6kmGhvUI5LBtMBdMEwAwFwr2nyCwu5/JT7lPiYqTEg7X0Xv
	 VaJ975CqzNBeTL4kqe/m6HDZw1hpZRIM83YP766X6HhlfVHluE1UJAgw0lDvRF5rk+zOT
	 UyKAmKJndlhZjFPcTQbyLM7IrpOD4De2MtCzpyZDkbRoDwrDcp70VwrwLfJRZKSGzTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=R02HIyxC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A6B606A31F;
	Thu, 24 Dec 2026 10:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=R02HIyxC
ARC-Seal: i=1; a=rsa-sha256; t=1798108400; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=IQEB2GL3mqheEeKfDamodiwXJIDcJK8e8bqyV6RyKH828DDFt3wSrQgDI3EPvJpKQ1jxBTToiDIdPcur0R1iUW2tj3xaqnaanFh5KvdzCJTzdUFnPmoZJH//3ujoMO/dxWWRGVkV34t401WJS6qLhCobpt3oUI2c1or3rcKO5P8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798108400; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=yX3/M4ffj7hqfQZGeriNjRx4b0QbhoAIh80YBDg8Y7s=; 
	b=jd4hC171qxppupNKjihz7YGHIapY7ajbZOuE5Qtg8qMTc5oqV4ujZAZ2OqbasQkpPxGLIx7BIqttB0Z91J5vZgMQCbRJSfjeec9/ZZh/ujqX3Foc2C15geTCXuV6Le8HvgL8uCzeqR2cbXVeCLZWKpxvbDi2Zm05FIE29rvgxUo=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=R02HIyxC18ZcLBXKc5hU/kVaxno5GI0UNGiFTfaqWyrcgwpQANY2vyoeVOsrCCVS438N23+qoomsg60YSKhDvDORYSRouLCyutOsBW8sZH+dLAcrGp8lRuAqMhFOFUxdBZ+d6SZMJOHUXPp1xEeiIZKtR4eWlxS/LoIWHP1q5f4=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=yX3/M4ffj7hqfQZGeriNjRx4b0QbhoAIh80YBDg8Y7s=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798108398410538.1248393966462;
	Thu, 24 Dec 2026 11:33:18 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: justin.iurman@gmail.com,
	andrea.mayer@uniroma2.it,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net 1/2] ipv6: ioam6: fix entries missing from namespace and schema dumps
Date: Thu, 24 Dec 2026 10:33:15 +0000
Message-ID: <20261224103316.1996102-2-luciano@lucianonery.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224103316.1996102-1-luciano@lucianonery.dev>
References: <20261224103316.1996102-1-luciano@lucianonery.dev>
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
X-ZohoMailClient: External

ioam6_genl_dumpns() and ioam6_genl_dumpsc() take the next entry from the
hash table walk before they know that it fits in the skb. When it does
not fit, the walk has already moved past it, so the next call continues
with the entry after it. One entry is lost at every skb boundary, and the
dump still reports success.

Peek at the entry instead, and only advance the walk once the entry is in
the skb.

Also return -EMSGSIZE when genlmsg_put() fails, as that only means that
the skb is full. The current -ENOMEM ends the whole dump with an error.

The bug was found with the help of an AI coding assistant, which also
helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
Mythos 5.2 subagents.

It was validated on an unmodified kernel in QEMU, with a script that
adds entries over generic netlink in a new network namespace, dumps them
and compares the IDs:

  entries                 receive buffer   dumped before   after
  1500 namespaces         32 KB            1499            1500
  1500 namespaces         4 KB             146, -ENOMEM    1500
  100 1020-byte schemas   32 KB            97              100
  100 1020-byte schemas   8 KB             88              100

Fixes: 8c6f6fa67726 ("ipv6: ioam: IOAM Generic Netlink API")
Cc: stable@vger.kernel.org
Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
---
pls dont judge me for the AI, I already got another model, but I didn't
want to throw away the limits we got for Christmas and already had

 net/ipv6/ioam6.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/net/ipv6/ioam6.c b/net/ipv6/ioam6.c
index 943861a5581e..5151eb6ee619 100644
--- a/net/ipv6/ioam6.c
+++ b/net/ipv6/ioam6.c
@@ -208,7 +208,7 @@ static int __ioam6_genl_dumpns_element(struct ioam6_namespace *ns,
 
 	hdr = genlmsg_put(skb, portid, seq, &ioam6_genl_family, flags, cmd);
 	if (!hdr)
-		return -ENOMEM;
+		return -EMSGSIZE;
 
 	data32 = be32_to_cpu(ns->data);
 	data64 = be64_to_cpu(ns->data_wide);
@@ -277,7 +277,7 @@ static int ioam6_genl_dumpns(struct sk_buff *skb, struct netlink_callback *cb)
 	rhashtable_walk_start(iter);
 
 	for (;;) {
-		ns = rhashtable_walk_next(iter);
+		ns = rhashtable_walk_peek(iter);
 
 		if (IS_ERR(ns)) {
 			if (PTR_ERR(ns) == -EAGAIN)
@@ -296,6 +296,9 @@ static int ioam6_genl_dumpns(struct sk_buff *skb, struct netlink_callback *cb)
 						  IOAM6_CMD_DUMP_NAMESPACES);
 		if (err)
 			goto done;
+
+		/* Only move on once the entry is in the skb */
+		rhashtable_walk_next(iter);
 	}
 
 	err = skb->len;
@@ -401,7 +404,7 @@ static int __ioam6_genl_dumpsc_element(struct ioam6_schema *sc,
 
 	hdr = genlmsg_put(skb, portid, seq, &ioam6_genl_family, flags, cmd);
 	if (!hdr)
-		return -ENOMEM;
+		return -EMSGSIZE;
 
 	if (nla_put_u32(skb, IOAM6_ATTR_SC_ID, sc->id) ||
 	    nla_put(skb, IOAM6_ATTR_SC_DATA, sc->len, sc->data))
@@ -463,7 +466,7 @@ static int ioam6_genl_dumpsc(struct sk_buff *skb, struct netlink_callback *cb)
 	rhashtable_walk_start(iter);
 
 	for (;;) {
-		sc = rhashtable_walk_next(iter);
+		sc = rhashtable_walk_peek(iter);
 
 		if (IS_ERR(sc)) {
 			if (PTR_ERR(sc) == -EAGAIN)
@@ -482,6 +485,9 @@ static int ioam6_genl_dumpsc(struct sk_buff *skb, struct netlink_callback *cb)
 						  IOAM6_CMD_DUMP_SCHEMAS);
 		if (err)
 			goto done;
+
+		/* Only move on once the entry is in the skb */
+		rhashtable_walk_next(iter);
 	}
 
 	err = skb->len;
-- 
2.47.3

