Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798555388;
	b=wEJ28tpoTTotiWot7hEOp/tw+BDGGX4w+hIiENi5HluathMpd2h1bA2deJ5uaQn/bn8z
	 +0Qwa1cIg6Dwg/jxbu/DuqShubHDL/GQwYE6YJz0t4XhDSEtNcakgkEo+edvi5gz1rMYq
	 lYyLrFwSO0d2N32aaa924TWWumAnBfIC6ak9m3ZVMsGvZeq/60IgA5QA+BT27LRBQlaX7
	 8Ohc2oE9eP8gdJufwEvel0wRc/VgXlVKCXl1EfU9dukVqQ4/+N9UYMukQxVhYXiATKZoA
	 KvhpwJ4oxOh0iJOgmA06bj/mDhvKj0NPZsfHtqu2NEbji505DYdUpMSph+NmeTU1FYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555388;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bTgGPk5kXuIaIONlQLXpgYusXZX7/2pVTH/xV/TAyyA=;
	b=uKqgb9mOHqk/pPn7VM/wHQjpW54z0SamS2tfH/juo2SfeJ6Gw7/8hH9V5bb6FBQCjoFE
	 sLDKxAkNkv/9tUnpEVdbAUKMhlCGwmoLPMoevsvApUgjYTSbLneZdQgOqj25bkkGyiKYH
	 59gQyfgrzbNWswjTNsF3T7YGKXJ34vpbBgXiQWnewCZx5+RBDEcUo8IB+B9DYBrZtlpX5
	 +E/SG9uS17MfnIIyhzz+NaIS0NsF7/Y2mq5Vzz45qG9UaZsO6DRP88uEkWtvoDhOC0j5P
	 qhD6V6UpE+R6Cs95KOUkTenMoTPwfSTSnalgA1Lymjg4Cleax0wrBqnXjUISxgMw4fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E/RCkwiM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E425606A683;
	Tue, 29 Dec 2026 14:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E/RCkwiM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798555388;
	b=F93FqCGIHOJCsJUdepax6IM6N6WmiydgICx8B4dGUMM57Ytj5iXI3EOz/s9LrLo8EQ14
	 mSutzl/N3Ns8I3p4xiFGRqMZ6da7JFIhaQfeIfdBZLGybP4T6N8yf4oUcyZiXqrVDzQ3S
	 OmO4xfHNUyZXCAKqkrJ6U33cOlE7ejBe8h82irHziVagYiWs6POobJG/rav5kaSKKi5OU
	 WbA7nu9/QeiY398QSIY5aFRXjBBxOgcfWV7TbcQ+2Q9BbHNxcmM6AXt2VgswzQIs0mqf1
	 jNXKzMTU1KooCscQEq0HUHym8QxkGUjU+dtxwZ3ch/MTliJZo+QGc3XmFYeRFgs8P+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798555388;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bTgGPk5kXuIaIONlQLXpgYusXZX7/2pVTH/xV/TAyyA=;
	b=KIqffciNKWoQl2lC5tlcgb6ybxQdBO6asAGBlSyrhiJfU3P+XJqIojT1dcIRLGhfxOk1
	 na0oD+lf4DUioiS8Pe8pcRRjcn0868l8NkkHdFqlYihX8wwbw9+WfRsB5/axuk/3CRUVX
	 cNReMXmNm6C1vgKQqC3zDspLoMxvpTIWG2ojtcza8c7cnYCCJq4htJ7UC1SIi9FYuYPwj
	 oHvazkE0iIXTMNUX0noNcMi+CgS19KQf/XaWxPVKe4WYca4YnL+Z9dOXAwMhSZNI1fhmC
	 CU7HMhuTVCSThTWu0CZGBOX3ddcbU/I/dqG2cxXmGEdocOfJTbOL/DEAWa50b6UV5PA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9E49B1F000D9;
	Tue, 29 Dec 2026 14:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555388;
	bh=bTgGPk5kXuIaIONlQLXpgYusXZX7/2pVTH/xV/TAyyA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E/RCkwiMgq8OYeBDO1bN3bcz3xiRv3BcBzv5weeNcc6uFQVJiboL3YZqg6dVqZgDg
	 xyO27w0ThQ7i5Jx88Kl3c3MJYz8UEo7cNB9pq9qj0MaNdM/za5oaSe3sz8u7JDczJV
	 Ky01aVWENZkF+CLb9KKf1+mjVALK4fE6FrTiutRO6l+4vAeKJCY2JhrpavASyjUhqm
	 6mbIctNDPs2BbOXs8wkfrVzgqv+6lmd7Bc9XoMewbqr3mp9ln8WmE8THrysg9PQeJs
	 6s+GZNBACP4vmgb4RV8mXMsLmSo+5b7IGn2rG/Q9pe983S88FuvW2D1CBtEAmsvetX
	 G2oble7TBdulA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29A8D586D9;
	Tue, 29 Dec 2026 14:43:07 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Tue, 29 Dec 2026 14:43:01 +0000
Subject: [PATCH net v2 1/2] ppp: do not overwrite the frag_list of
 multilink fragments
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-ppp-mp-v2-1-1c8347fdf5d7@jamessawyer.co.uk>
References: <20261229-ppp-mp-v2-0-1c8347fdf5d7@jamessawyer.co.uk>
In-Reply-To: <20261229-ppp-mp-v2-0-1c8347fdf5d7@jamessawyer.co.uk>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Paul Mackerras <paulus@ozlabs.org>
Cc: Qingfang Deng <qingfang.deng@linux.dev>, linux-ppp@vger.kernel.org, 
 netdev@vger.kernel.org, stable@vger.kernel.org, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798555385; l=2660;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=SjnaGthNm70NMF6KTlBc8At4gS+tsh86LGvfhI1qag8=;
 b=ZwKd/nWtWB0VzeWNmG1EpLVwLFmfhnhBBtaTjy+tKV9nHfggTf4/LzA8D/uaJKadUWj/PAuen
 msK6U/jmFWkDoRP10mBpfNbGUf4lcYNycLwwZoa6gcr5H7N//K1RbPr
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

ppp_mp_reconstruct() rebuilds a packet by storing the second and later
fragments in the frag_list of the first one. It assumes that this list is
empty. It is not when the first fragment arrived in an outer packet that
was itself reassembled by IP defragmentation, for example with L2TP over
UDP: its own data is then on the frag_list.

The old list is overwritten, but skb->len still counts its bytes. When the
packet is forwarded to a device without NETIF_F_FRAGLIST, skb_linearize()
runs out of data and the kernel panics:

  kernel BUG at net/core/skbuff.c:3058!
  RIP: 0010:__pskb_pull_tail+0xe3/0x550
  Call Trace:
   __skb_linearize
   validate_xmit_skb
   ip_forward
  Kernel panic - not syncing: Fatal exception in interrupt

The PPP peer controls the fragmentation of the outer packets, so an
authenticated peer can trigger this when multilink is enabled and was
negotiated.

Linearize such fragments when they are received. Unclone other first
fragments, because ppp_mp_reconstruct() writes to their shared info.
Frames that hold a complete packet are not chained and need neither.

Reproduced over L2TPv2 in a VM on mainline as of 22 December 2026, also
with a CHAP-authenticated pppd session, and on a distribution 7.0 kernel.
With this patch the same packets are delivered intact. A reproducer is
available to maintainers on request.

This issue was found and the fix written with AI assistance (Claude).

Fixes: 212bfb9e94e8 ("ppp: Reconstruct fragmented packets using frag lists instead of copying.")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 drivers/net/ppp/ppp_generic.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index bf8885314465..5264bc6f17a7 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -2745,6 +2745,20 @@ ppp_receive_mp_frame(struct ppp *ppp, struct sk_buff *skb, struct channel *pch)
 		return;
 	}
 
+	/* ppp_mp_reconstruct() chains the following fragments on the frag_list
+	 * of the first one, which must be empty and not shared with a clone.
+	 * Linearize the others too, so that frag_lists do not nest.
+	 */
+	if ((PPP_MP_CB(skb)->BEbits & (B | E)) != (B | E)) {
+		if (skb_has_frag_list(skb)) {
+			if (skb_linearize(skb))
+				goto err;
+		} else if ((PPP_MP_CB(skb)->BEbits & B) &&
+			   skb_unclone(skb, GFP_ATOMIC)) {
+			goto err;
+		}
+	}
+
 	/*
 	 * Reevaluate minseq, the minimum over all channels of the
 	 * last sequence number received on each channel.  Because of

-- 
2.98.0


