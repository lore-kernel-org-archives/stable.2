Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798472818;
	b=yr5ZIJb+NsCnGH3GJkYgncQHwPQsynXqcn0sVETUNvO5c7zUIuCPTVPSDvO2gHIft973
	 kwQ/wKeDoX61XaqNoKok2Dph3IWJgUoK2ltbSXvYYV5ErswOg+SVsbugwgchsHFVfO3Bh
	 nMQ2Al/mLB0bzWHqvtIlh+QKtmSEgWf2T1TEkAblGiFKIq0CW9/FbwU4Mrl9/piPr6Vmw
	 0jhIVNPOhivn4WOE7KU0ZrMINZmKn83gxfZDixGN4OYw4rLojKaVbA6JoH2FDhqsMHlLF
	 dd2HyRDdoiCm/bTZjORx4qgA15OCl4Vd7faNdBaSaOUexoZV+IC4C5sHOCQFsoGRo8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472818;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F146r+ACeAn0VijFKAnSXrL7yDJue+g0ySBH/jz7UBE=;
	b=bNoS7EW51QdBhUj2WC/zNGWWigEiRB/eQ9qyv9nSxwtbcU/jbvG07sNJj38B3oEMyMoi
	 1eGXMU7pCn9OOqwgmIwkyxelTBgSt5rHK3VXbKVQZz9GgGB6Y0jAn7iamsdMgNz0NLtTQ
	 yvbVRawph87xrX7lxEv5SrnF8F7BCAD57abFjW6D2DcFhgMVqNfWrgHctuTesEEQGrk3L
	 I5hkNN/1rju5lvFWx+wRHo3ArI2f9366vzBw+5iZ2fXBk6a0zzyRvOyPbj3aiYFFeOs8F
	 zuBsFQh1CshNMTTZc4Rpoj+IrcGXGJlkG0MWY7vweQzxP6bPz9uX+9SdlwWQ0JeAgjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=boS8HJcG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFD7606A31F;
	Mon, 28 Dec 2026 15:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=boS8HJcG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798472818;
	b=vM2vSB9AqexjcTM4SAiW59juYuyVJ3dROGetuz6eGqnEesnsjH12HJA2i3IsInjJQlff
	 s82e1FOpqLaUJ9Tjh6WkdSMPpymaHj9hDnk+ZNkRaRWSzzD2uCntFeoQ8f3cL/CEH1uoZ
	 VW07K6oo26DhZ+eYeVFX300pYzwnAVFV/Wub7CQCOefH+EpEvRQkN3bVnST0xwiw468xA
	 yis4i9CqpE9FArfCockOuJVaoMiPdNzHWY5RKtmb8rqEudD6oDDpPROzr+4UASnW6xjOx
	 jFazzxt9PQkk9nzWXwlLYUNchIEb2ZVZ1w/zOfyiRnqNiEOuQYnbnLGLIGAIl1QdmkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472818;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F146r+ACeAn0VijFKAnSXrL7yDJue+g0ySBH/jz7UBE=;
	b=0vyTjXvLk8PmMoNacvNvbTrUOL7Ldi7pPoPn8BexTpj9qfqL21W7mleezvlB49ME8zJ/
	 VF1iTTURi+e9gdaPO1KaXDnwNt5WSeomOHvzeSkyzpFE/BBMp08Fc0bfV8iLxUV9i7sd+
	 PS5dmWnZkaUQ2FPvCRytbC+FMGvnLEN1vM+NAjRtRiK+WqbESFm8BePJqYsGBdf1YMDiz
	 E4jWeDMz8YeQ0L54+DPqorXIKoYbRsO/C05CdeszbXy4PYPO4HOZPgSdpkVewle6d1bqB
	 Sv9DAwnl2wFmGpXFpHxwpbQ8HK3qSo69+Kk//7DKaNW9xo+lSP+sw3nAE89J8TRgAgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6EDEB1F000DA;
	Mon, 28 Dec 2026 15:46:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472818;
	bh=F146r+ACeAn0VijFKAnSXrL7yDJue+g0ySBH/jz7UBE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=boS8HJcGExVS1C79sr7x4IEYQ4DaD45IkW4Qz/WZTSxybQ9hjh6I8Gp4frxVyF46V
	 V6ggXsSM1Fg2hsYxs2TDvlUE4zyvdaBlY8Pdrnz9zWKBUP0BOtNm55iKujDHVXhXny
	 301GIXHL/y0bXrzE8wM5gxkVjOg6rZivzwu32fN/HO6zpLBnPcTqYoNQHxKPf6e5Wl
	 3IJgYepwNlNfczclwy7MYj1fO7o33WLj1VbuxXCJx5xuhXERX8173NcnfXfSk8Jsr1
	 vjz1OUe2EtGchCQPHYXciegQ4NL9rIR1RaPYcaij/GJNUvACozJiTa4P/HYcFmuIuV
	 eg3y0TJJHBxkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF102583AC;
	Mon, 28 Dec 2026 15:46:56 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 09:46:56 -0600
Subject: [PATCH net 1/4] net: ipa: Reset the right slots of the filter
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
Message-Id: <20261228-ipa-four-fixes-v1-1-644f89377e7d@gmail.com>
References: <20261228-ipa-four-fixes-v1-0-644f89377e7d@gmail.com>
In-Reply-To: <20261228-ipa-four-fixes-v1-0-644f89377e7d@gmail.com>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798472816; l=2301;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=g79Rzp8Kk+83bAGBA7gvHFOU+lBvd9dTGgu1Qa4/Oo0=;
 b=bsaEmbxCu3KMNKmYujvtKyyjuZe13rbP4LqXa6KibeLsJ8GjTpzIuxUZX03oGwRcC0RRpEgl4
 lImht12TCAcDTe0rrwNiFcEYnaZaFC8NCFfusL+hBWFIidWRx7lsIfD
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


