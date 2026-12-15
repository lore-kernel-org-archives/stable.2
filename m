Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358412;
	b=ibk4Ma4opoX0hqch9BmTwgwW+RDGLAw0z26/tYEW6PkYnQGeKowgWJSXkpZ7dAv3fYMI
	 QSem0jEnM4f5xOtr8/AtZXFdRTs/JgPRqwJojhO1HgrsDG9W0aAYokrPn8mUE74ySr1vM
	 yTU5nKrW5o2qCQFD9h0VZCvYvBOlAZuxEAefZSdaH1pOXAcUfQgrQdAwl+JJqk+7Y5y8R
	 miMt0t1JwBUGNzhYNvZN88s/ewWNza9RpNgI1V8fFqk1hG7Bxh/N+TM0G8JHrdKFe4hQi
	 mTnCQQxOnWK1P6IM1j3oKvI4ESSD5klyG6CE6IsJ2qC+WlMa3a9elErsoXIbeg46k5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GGtjVlmlZE4ofLLxYh8/blfxVDGeefLGHpdeZUWuXbc=;
	b=XUczQ/Sdm1MTHJMZgsSjTiYtfmCbO6uS5N7nqkh5tDju3GpHiUDvrOGPDuM2ujo42NLF
	 SsH8tOd5SGuqWH3zgAbxpyZ6tM0e080TEgSPR4vo5E+cG9YReNvvOkXd0lJmyfnDnK2yo
	 mPuWq1voaZNbW1U3+pKUQ1c3EWrTZYTpQOXJdc60MsycRSbkGe+jfal4kVTzpECGmJwD9
	 +5ephJE2wBPfzKnLqKgnMNrNbs2wiDtYlhvPkCMrAf6snrolbcBZoernhyRZdqtw9FGTr
	 x8higuoanJDw1Eiz/sAxktQX4OZ+uoalODkYCfbISbjAM/quoA5DY5hhzJl1bqhaEfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkdVpomv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C69A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkdVpomv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 263151F01565;
	Tue, 15 Dec 2026 18:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358411;
	bh=GGtjVlmlZE4ofLLxYh8/blfxVDGeefLGHpdeZUWuXbc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jkdVpomvL6vfwvnJoIVwJbYdqAJqrNbcd59LYftvBLxF6Y8iZGD4cmButPcVb1EB6
	 NdHt560yCH+8sDLMso0l+LgVcSkWlrgAs96wqs3vMUSjXxhhkXxKk0GaW0OcMpsv7A
	 PSPlMAwE0BXd2aQS6W1RkmfQ8AqBgnbTkWzDEQHsqh3yO7tUWnBxgp+ev4Uo9eLXbS
	 6qWau+sTG/cVtES2UufhU66ehBv2phCnGIo4jiyxOjCDkKLQTkuA0zOwPTfyJxV/aZ
	 Z5xtfduvqu+qW4UJ3SO131sN5V4h5vr+BgLC73fyeozxBrTm2nPI8gMiYWkwi93SD4
	 bV/rUKjrB2w7w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ankit Garg <nktgrg@google.com>,
	Eric Dumazet <edumazet@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Joshua Washington <joshwash@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/3] gve: pull network headers into skb linear part
Date: Tue, 15 Dec 2026 13:13:27 -0500
Message-ID: <20261215181151.1305008-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215181151.1305008-1-sashal@kernel.org>
References: <2026121527-lego-unsubtly-f63f@gregkh>
 <20261215181151.1305008-1-sashal@kernel.org>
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

From: Ankit Garg <nktgrg@google.com>

[ Upstream commit 0c7025fd24db5b2f8cbd2e1f0050c033b923fd48 ]

Currently, in DQO mode with hw-gro enabled, entire received packet is
placed into skb fragments when header-split is disabled. This leaves
the skb linear part empty, forcing the networking stack to do multiple
small memory copies to access eth, IP and TCP headers.

This patch adds a single memcpy to put all headers into linear portion
before packet reaches the SW GRO stack; thus eliminating multiple
smaller memcpy calls.

Additionally, the criteria for calling napi_gro_frags() was updated.
Since skb->head is now populated, we instead check if the SKB is the
cached NAPI scratchpad to ensure we continue using the zero-allocation
path.

Signed-off-by: Ankit Garg <nktgrg@google.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Harshitha Ramamurthy <hramamurthy@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
Link: https://patch.msgid.link/20260303195549.2679070-4-joshwash@google.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Stable-dep-of: bda3c8381653 ("gve: fix checksum state and gso_segs of HW-GRO packets")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index 525f8d6f65680..dd4dae075e64a 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -971,6 +971,8 @@ static int gve_rx_complete_rsc(struct sk_buff *skb,
 {
 	struct skb_shared_info *shinfo = skb_shinfo(skb);
 	int rsc_segments, rsc_seg_len, hdr_len;
+	skb_frag_t *frag;
+	void *va;
 
 	/* HW-GRO only coalesces TCP. */
 	if (ptype.l4_type != GVE_L4_TYPE_TCP)
@@ -998,10 +1000,20 @@ static int gve_rx_complete_rsc(struct sk_buff *skb,
 		/* HW-GRO packets are guaranteed to have complete TCP/IP
 		 * headers in frag[0] when header-split is not enabled.
 		 */
-		hdr_len = eth_get_headlen(skb->dev,
-					  skb_frag_address(&shinfo->frags[0]),
-					  skb_frag_size(&shinfo->frags[0]));
+		frag = &skb_shinfo(skb)->frags[0];
+		va = skb_frag_address(frag);
+		hdr_len =
+			eth_get_headlen(skb->dev, va, skb_frag_size(frag));
 		rsc_segments = DIV_ROUND_UP(skb->len - hdr_len, rsc_seg_len);
+		skb_copy_to_linear_data(skb, va, hdr_len);
+		skb_frag_size_sub(frag, hdr_len);
+		/* Verify we didn't empty the fragment completely as that could
+		 * otherwise lead to page leaks.
+		 */
+		DEBUG_NET_WARN_ON_ONCE(!skb_frag_size(frag));
+		skb_frag_off_add(frag, hdr_len);
+		skb->data_len -= hdr_len;
+		skb->tail += hdr_len;
 	}
 	shinfo->gso_size = rsc_seg_len;
 	shinfo->gso_segs = rsc_segments;
@@ -1038,7 +1050,7 @@ static int gve_rx_complete_skb(struct gve_rx_ring *rx, struct napi_struct *napi,
 			return err;
 	}
 
-	if (skb_headlen(rx->ctx.skb_head) == 0)
+	if (rx->ctx.skb_head == napi->skb)
 		napi_gro_frags(napi);
 	else
 		napi_gro_receive(napi, rx->ctx.skb_head);
-- 
2.53.0

