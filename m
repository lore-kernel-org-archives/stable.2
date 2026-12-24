Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798108416;
	b=w+Zo5jD2+V8bEI6R5WrYi+FPHG6BbQEfoyFPPjIIZ9jhTi4LGmHquNplPA+0WuCm+NcL
	 sKuU2U+mpQ4JvnZVbhQDCYmWXZnV+TlfkwBZodSkshZERaH5y0UA1mZNNZqvakBtS2O/L
	 ChV758v5PvLgbZzUX0NttihfE3Sl7iFqC143gXZ8o+TMpZIaL3yuj/UZnlvPaGdpTNzTQ
	 euXGCOIptKBWlmgwxnu9HPORlpoCwIQ6IOsrFWcoWjWwln1S4fsp/uUotJ4DWMGcZKkd8
	 yRukY/FApPf6k0sLprt+kA01x5mP+2MIaAE4JaSxdfe3u7LUETEhPouPX+lQ9bILYrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108416;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=INqHiIj7d6M6HWNVp2SasZKlygOym+rneuYVQrSFGjI=;
	b=HsHJ5WiJg1sJdKfB1xmtU/kgdp/UL606Wp6Jn8FoLaI9aHigjupfP/iTDX8fWikJr/5C
	 Ltk0XEBFlEdoq2IWih2Zpc0PiB6r+3mRlZZkudlRf/Eq9I0JWfM2d2k+AMzNLpDvWiBw3
	 NRBf9qK78bVw//1OWFbfIdLNligeiwtE6mgmJqmgF9lzu4gbZ9XoAPwABYqw/P34eAzyp
	 4tBTgRozA68rTyrACvIuaT1z7rsHhn93en6JOXqXHzRA/cTRVJEWV2MohwMiN1+4qQ08s
	 ZiaCSDA5Mr2r0e2ZpQEQXxQRVFLisfBxh2SK81xzyvVRh2qwah303WXexz61V8wCVdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=SXZekweM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A3B606A31A;
	Thu, 24 Dec 2026 10:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A3B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=SXZekweM
ARC-Seal: i=1; a=rsa-sha256; t=1798108400; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=HbsbCaW0XusmmwBRCbVyiC2xT0OoezyDm5xS7Y41l/qwhMoDhFWJ2foYi2/TDDuERTiwO9oOTeoqQZvQJgD/2P9fB2G5zPkIn3TAVdyQVDWt7KdF0wSJmW5Euyhljm7mAGBdpbkQ2uo8bQJMK/BtN6MNMJvGT808DJYcQaZ/sJo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798108400; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=INqHiIj7d6M6HWNVp2SasZKlygOym+rneuYVQrSFGjI=; 
	b=ZpCRp5Qg7ZM7UDPpxynd17v/mfqKLLTsB1BhdJSpxzkm8vKq+M8S6vXBYs9zI1Eap6vOGkV3mgb5/zaERB5+MzEK+ksYruOe1dP3C7y5X3pLcEHKvCJ0GA0tiLgCI55gUvyZhWsqVLU7M6l4Yzv3hio2UBFkX8H6n+zTgLQBUxg=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=SXZekweMvaW5IZClGMNKEpRvaN0YUEvnTAvX3vpkqlGhWmpkoWOCkuKamGFeB0x/om2odVx9/kR+EH0VoRAx9PrrXVF2btUIvY1YUlL9vSN98MQWIdVkxb5pV7l5XT6U2GsWHYqkhy3FX5c+FfZJhgTCz2S8abEy+2NFIbsYugs=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=INqHiIj7d6M6HWNVp2SasZKlygOym+rneuYVQrSFGjI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798108399517959.3608295927999;
	Thu, 24 Dec 2026 11:33:19 +0100 (CET)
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
Subject: [PATCH net 2/2] ipv6: sr: fix entries missing from HMAC dumps
Date: Thu, 24 Dec 2026 10:33:16 +0000
Message-ID: <20261224103316.1996102-3-luciano@lucianonery.dev>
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

seg6_genl_dumphmac() takes the next entry from the hash table walk before
it knows that it fits in the skb. When it does not fit, the walk has
already moved past it, so the next call continues with the entry after
it. One entry is lost at every skb boundary, and the dump still reports
success.

Peek at the entry instead, and only advance the walk once the entry is in
the skb.

Also return -EMSGSIZE when genlmsg_put() fails, as that only means that
the skb is full. The current -ENOMEM ends the whole dump with an error.

The bug was found with the help of an AI coding assistant, which also
helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
Mythos 5.2 subagents.

It was validated on an unmodified kernel in QEMU, with a script that
adds 400 HMAC keys over generic netlink in a new network namespace,
dumps them and compares the key IDs. With a 32 KB receive buffer 399
keys were dumped, with a 4 KB buffer 390. With this change all 400 are
dumped in both cases.

Fixes: 4f4853dc1c9c ("ipv6: sr: implement API to control SR HMAC structure")
Cc: stable@vger.kernel.org
Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
---
pls dont judge me for the AI, I already got another model, but I didn't
want to throw away the limits we got for Christmas and already had

 net/ipv6/seg6.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/seg6.c b/net/ipv6/seg6.c
index 8c2b156c227a..78e62732eb57 100644
--- a/net/ipv6/seg6.c
+++ b/net/ipv6/seg6.c
@@ -319,7 +319,7 @@ static int __seg6_genl_dumphmac_element(struct seg6_hmac_info *hinfo,
 
 	hdr = genlmsg_put(skb, portid, seq, &seg6_genl_family, flags, cmd);
 	if (!hdr)
-		return -ENOMEM;
+		return -EMSGSIZE;
 
 	if (__seg6_hmac_fill_info(hinfo, skb) < 0)
 		goto nla_put_failure;
@@ -374,7 +374,7 @@ static int seg6_genl_dumphmac(struct sk_buff *skb, struct netlink_callback *cb)
 	rhashtable_walk_start(iter);
 
 	for (;;) {
-		hinfo = rhashtable_walk_next(iter);
+		hinfo = rhashtable_walk_peek(iter);
 
 		if (IS_ERR(hinfo)) {
 			if (PTR_ERR(hinfo) == -EAGAIN)
@@ -392,6 +392,9 @@ static int seg6_genl_dumphmac(struct sk_buff *skb, struct netlink_callback *cb)
 						   skb, SEG6_CMD_DUMPHMAC);
 		if (ret)
 			goto done;
+
+		/* Only move on once the entry is in the skb */
+		rhashtable_walk_next(iter);
 	}
 
 	ret = skb->len;
-- 
2.47.3

