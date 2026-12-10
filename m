Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916188;
	b=xa0JK4SXP1H68BMAb6WFpKXI/LESatFY0EfrKKut6hBO5t+/hjjyx8zuEa5xzulluzvi
	 LsvpiBQ3Njxq4voTGPmb0HMjWvwofdUkj/egTDEJf5Lr7st2OZSrV7T/ubSIyfM/aKoP6
	 sUZrWBnGrZ1Xu4CPPENlW19OymwuHCksJVpW1ZaKx1UIqlABTZwAjDTUVW0aCJlnZdxey
	 AncJc7DbzWh1Qn2Dq2NK60U6illj3ppLgDeac37QPtXzJV41GRUwre8Mh86yf+QFXCsNv
	 +T0ejWzucBDNpHu97FKRxECfEO5eU3mZxoOjK1kcKYXQurR6G2ZsMZpsN4uHd4CyBRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916188;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gbF7emsT/xEfpnEMmVH1PRHCNpcoMEW0Kio0n8zOj9A=;
	b=S4SuKQXpyalDNLUakm06bbpbjdcW4VZTeZdOWGR/kjtcM9SV1mERavyZsGzitiDMUXl4
	 noPj4noLiKLHkHvndIWyCX6F6W4TsP29LONB/Mg8gF0MtptpSqe0I7P2H/Y/q1nxS8Wvi
	 GwCU6uIPUlb/IHlnbf5eFFrRBJ3WD0poIwqALz5iM87hKSNC1ev92F8oFhEfxFSes9w2I
	 mo1DJ6A4um5QR6PwXa9zDcVHb7BWYJP25W5f6InXRJYnM5uJ/+tza1W/LUbTuKZ4niP3D
	 IyRzuRbw/ngC+jIa1tSkrsEY/3AI6NVpFLEyYSYdH4AWfKmKH4ibshdo3NtULBd6iLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkQs5WJ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC98F606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkQs5WJ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 100B31F0092B;
	Thu, 10 Dec 2026 15:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916187;
	bh=gbF7emsT/xEfpnEMmVH1PRHCNpcoMEW0Kio0n8zOj9A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RkQs5WJ6B1r5NQ4o6cy3kfw/WKTDJuSpsx1VacWzu/l5K1b2sQLRAdWNRIb3YIKwi
	 CzeU/wGS0ro6YvioIRKn+7GM0l+akDNaMiyvDuOgEji+cPFAFvi5QYU9mb7x4A6FI7
	 nxSb5rkk4H5iiFGXKzqZzjDA1HJf7XRmAMYHL8K1ZB+zd0ocwHzryu3uXsmiYxN/ux
	 L4btEdAE3p95vDTDZXL3Vsku0xz18kEQrya8qPP7KhqcdOmI1GCRd+b3tN/iUnPQhs
	 ZeiCt60v4dog2OFR+QAf/yWFG/SwmwSW2w86Chf3aVa0DDCSCYzirozCy944sbOZQZ
	 6AL7Rt4XorluQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jason Xing <kernelxing@tencent.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/3] xsk: prevent CQ desync when freeing half-built skbs in xsk_build_skb()
Date: Thu, 10 Dec 2026 10:23:03 -0500
Message-ID: <20261210152224.3390827-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121030-siesta-vagabond-1491@gregkh>
References: <2026121030-siesta-vagabond-1491@gregkh>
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

From: Jason Xing <kernelxing@tencent.com>

[ Upstream commit 3dec153ae484e3b2ddac841156e197ba54c8df94 ]

Once xsk_skb_init_misc() has been called on an skb, its destructor is
set to xsk_destruct_skb(), which submits the descriptor address(es) to
the completion queue and advances the CQ producer. If such an skb is
subsequently freed via kfree_skb() along an error path - before the
skb has ever been handed to the driver - the destructor still runs and
submits a bogus, half-initialized address to the CQ.

Postpone the init phase when we believe the allocation of first frag is
successfully completed. Before this init, skb can be safely freed by
kfree_skb().

Closes: https://lore.kernel.org/all/20260419045822.843BFC2BCAF@smtp.kernel.org/
Fixes: c30d084960cf ("xsk: avoid overwriting skb fields for multi-buffer traffic")
Acked-by: Stanislav Fomichev <sdf@fomichev.me>
Signed-off-by: Jason Xing <kernelxing@tencent.com>
Reviewed-by: Alexander Lobakin <aleksander.lobakin@intel.com>
Link: https://patch.msgid.link/20260502200722.53960-6-kerneljasonxing@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: ef7bf0628915 ("xsk: set network header on skb at generic transmit")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xdp/xsk.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index d56bb195aa515..a131a43f6cb68 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -928,8 +928,6 @@ static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
 			return ERR_PTR(err);
 
 		skb_reserve(skb, hr);
-
-		xsk_skb_init_misc(skb, xs, desc->addr);
 		if (desc->options & XDP_TX_METADATA) {
 			err = xsk_skb_metadata(skb, buffer, desc, pool, hr);
 			if (unlikely(err))
@@ -1023,7 +1021,6 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 			if (unlikely(err))
 				goto free_err;
 
-			xsk_skb_init_misc(skb, xs, desc->addr);
 			if (desc->options & XDP_TX_METADATA) {
 				err = xsk_skb_metadata(skb, buffer, desc,
 						       xs->pool, hr);
@@ -1073,6 +1070,8 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 		}
 	}
 
+	if (!xs->skb)
+		xsk_skb_init_misc(skb, xs, desc->addr);
 	xsk_inc_num_desc(skb);
 
 	return skb;
-- 
2.53.0

