Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798655871;
	b=bRKdKeo3PP9911CkBEEAe/78+roKrTW5l4c1DvmiCqTMgfq7vD6aWGNT+ULH0Ec+MfjW
	 MQ1Ip3oZDJRKBQLAKqvc4cVHkJVz3CpsUUUSiHgQ63nt3vJy2rARNSdJHjeEHUKxzfjpf
	 DRa7I3HiLAZlOWATiYpgetl3UrbqTwJFeheivnFYqtiDxvXsfJBWc8X1Etgj9Ack7phl/
	 NWs35KfQ2xJ7EhFU3DJUdSRYTWqmf+nCjU5JbFkumgXKCSvn121IJ7jA4l0wb6beS7U2v
	 Z2H9neBEb/YzErUgAehrg9NNXz3Lc432i9I4Ss8hpTGlnLnxW1MiW9yaO7gkYF6+8KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655871;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F146r+ACeAn0VijFKAnSXrL7yDJue+g0ySBH/jz7UBE=;
	b=qW4YO49N6MNUBCimg/A463kIRXOwBsiEXpMEijBqhH6+j/+3PO+8OGnfOKaBjFpEaCmz
	 mOpIN4/uCTBrkztGyuV2KezlyYICJ3XKPjMvfT0gDB951QSM16hprt+kDpc6Vh0gsMSaX
	 1DyScVdxnn5QKPD8ea6h/tMPw3ilCOFVQPcMVsSzdAqeYD3y6RrlCkkcXXX34VlHtfTbV
	 atN1z5Q9TV1/eoM5L4+TdKOu/ZjjFSJ4oFY4XkSkWaIes4jmRUqmWdPuvHiXTxq97sDVb
	 5/O3oVOprzEjuPk5dw+pkUciVSFa6/A2oLq+XVw5KdYpxZ9HTty7aDw2P1U1LFkRcqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZkmSh98l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D79606A683;
	Wed, 30 Dec 2026 18:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZkmSh98l
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798655871;
	b=ANk1NRRv4UOsdALcZdaT0cjq387iu+AB1vX7rInIulsnYNmn0vpaxe6bJU+wENJDGrl7
	 aGnZVR5UX6oOYkFoNum6geLrDSShvrHyjDukzK3HxkquvFLz+gJtxGcyBd5YrFD695jAy
	 T4dr4u60qW+mxHbI7mt3kV9jP4JqsjuVvNWQXbDxo+F17AnDfPm8YiBax1hyKpqx69FM5
	 BiBWVU01hJZr6SixgtZqOywOwiaKKEgm+Dz3FvHoC12XDwWDTNO8hutk89/xGEMaXhpu5
	 lQealueTVUtoCUsb4fg1z2Il5uh+ym/mbyNxmQzDdGOzyLAP7Gx32uDbYE0E9bE2HCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798655871;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F146r+ACeAn0VijFKAnSXrL7yDJue+g0ySBH/jz7UBE=;
	b=QkNivIlBCtRYpY2GR0t12eUnxoeW6CeinPhvTdF57fSeTcWxZk4Oh75WjY9POT3XLEuZ
	 EyJOOBV+kZ3H672+aM8qVbP3l2ViVFwAB9+PL2utHnjrZXZ7gvun+g3qfrJ5AAB0syG4f
	 dKEgWSfSxBoHDnvU1tnvw4jKsXMQujDYooe+GjKi6JCFSjV4y3h3QucweruIQLz5UxSZT
	 kdi09nTGuYqzxzgcxbdIbOwrjRXQNj0SHwZe2jftVjIjxwrHT+E2C0ldhrvUkWVOjo3gk
	 1Jx8sFdrHRY3FGxL8B0F2yZzgQmE5yuoVL9sXRfNtAwZwBucCQF3YsRJqf52ZC65jlg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 03AFD1F000CE;
	Wed, 30 Dec 2026 18:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655871;
	bh=F146r+ACeAn0VijFKAnSXrL7yDJue+g0ySBH/jz7UBE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZkmSh98lrezgVaDey5Zb1OrN73IACs8VKyi/kt/f6huORqrAShARAQzPqDNNAfp53
	 QquH2XPiu7aQ7ZBaL3mF8nktWAxMLJ8CqtwRSJoP1Lwd0nqmoLPnSRRFleMNKSFxkq
	 fvb2YtcDzw1wtSGxvQAvbRfGhiDWXHKytDBBM5Ltaz89WF3tHzdE3KeaG6LuvlmQoh
	 xmALhFmJl+Spi44crScEdIokDFCVEtK25eVOmQQ0G8pQ+7jhRAM2qn23DUqAR0GSpH
	 KelNxAUSTuDgCGiwXx4PsqIMi/3U3xocoRAF9grykw98JQWF7l8E+obX47LhPxN8/b
	 k8QQiyJ9ozrZg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8099E58C08;
	Wed, 30 Dec 2026 18:37:50 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 12:37:50 -0600
Subject: [PATCH net v2 1/4] net: ipa: Reset the right slots of the filter
 tables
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
Message-Id: <20261230-ipa-four-fixes-v2-1-b62d77b7ea6a@gmail.com>
References: <20261230-ipa-four-fixes-v2-0-b62d77b7ea6a@gmail.com>
In-Reply-To: <20261230-ipa-four-fixes-v2-0-b62d77b7ea6a@gmail.com>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, Philipp Weber <kernel@phwe.de>, 
 Amit Bashan <bsnmyt594@gmail.com>, netdev@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655869; l=2301;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=g79Rzp8Kk+83bAGBA7gvHFOU+lBvd9dTGgu1Qa4/Oo0=;
 b=DybWc1eKKOcmr5yE+x5Yn0zlIAc1kHg8KfQjK6+8JIU5rvBY2j1iMjaulDRlj4ktKAU9xH592
 7m/hEeT6r3QAmWTnzrmwkXlBCB0CS4dIOBP0DqZ9XwnfqyMMw53IB08
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

A filter table starts with a bitmap of the endpoints that support
filtering, followed by one slot for each bit set in it, in the order of
the endpoint IDs. ipa_filter_reset_table() passes the endpoint ID to
ipa_table_reset_add() where the index of the slot is needed. The two
differ unless the filtering endpoints are numbered from 0 without a gap,
which is not so for any supported version.

The function runs after the modem has crashed. The slots of the modem's
endpoints then keep pointing to rules in memory that the modem used to
manage, and unused entries are written instead. For IPA v5.0 and v5.5 the
write for endpoint 15 is past the end of the table: it replaces the
endpoint bitmap at the start of the next table, or the first entry of the
hashed IPv4 routing table, with the address of the zero rule.

Count the slots while walking the bitmap.

Found by reading the code.

Fixes: 2b9feef2b6c2 ("soc: qcom: ipa: filter and routing tables")
Cc: stable@vger.kernel.org
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/ipa/ipa_table.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ipa/ipa_table.c b/drivers/net/ipa/ipa_table.c
index 4e4a3f8aa..1d83c65e9 100644
--- a/drivers/net/ipa/ipa_table.c
+++ b/drivers/net/ipa/ipa_table.c
@@ -236,6 +236,7 @@ ipa_filter_reset_table(struct ipa *ipa, bool hashed, bool ipv6, bool modem)
 	u64 ep_mask = ipa->filtered;
 	struct gsi_trans *trans;
 	enum gsi_ee_id ee_id;
+	u16 slot = 0;
 
 	trans = ipa_cmd_trans_alloc(ipa, hweight64(ep_mask));
 	if (!trans) {
@@ -245,7 +246,8 @@ ipa_filter_reset_table(struct ipa *ipa, bool hashed, bool ipv6, bool modem)
 	}
 
 	ee_id = modem ? GSI_EE_MODEM : GSI_EE_AP;
-	while (ep_mask) {
+	/* The table has one slot for each bit set in the endpoint bitmap */
+	for (; ep_mask; slot++) {
 		u32 endpoint_id = __ffs(ep_mask);
 		struct ipa_endpoint *endpoint;
 
@@ -255,7 +257,7 @@ ipa_filter_reset_table(struct ipa *ipa, bool hashed, bool ipv6, bool modem)
 		if (endpoint->ee_id != ee_id)
 			continue;
 
-		ipa_table_reset_add(trans, true, hashed, ipv6, endpoint_id, 1);
+		ipa_table_reset_add(trans, true, hashed, ipv6, slot, 1);
 	}
 
 	gsi_trans_commit_wait(trans);

-- 
2.43.0


