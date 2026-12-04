Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386457;
	b=3ElQAKr7mfPshVpRx6Rvr+1u/pAf507D6lhHO48ix/qFrc2G7EJ64V9ezTCATL538g9z
	 YSCKUl9emTg8zYoQIP5FYI20AUAiV8G7PePq5vMjB6ggBQ39ZgKLB3C0cmj8fx/rQET7Y
	 3mhD4wbOXiCCZhRvrC0GhX/7RrRYochk/U2gFLCs5mq9TwILc86Y7KL1A+4y5mlN8qKLM
	 YWM6Hd9KgXlQaEliU/m0bIb4EuwOhA9+TE2Z5fUYtQpzPllquwy1Cn7s4CROS0w8sNIc4
	 6K83cAPJZopm/Zp12wwFnxpZ3TNPMCAecSQBKmF3SVV1bP/VjkydNSug/Ad5yTZH3PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rXxupfNduyu/66kTrYIiDsDqAxOpVJA+oEwlGOenKgw=;
	b=mHt8ytP/XqdG7ejpB2XzSu7H0cM1hiEsjEin6HNEsjfkENys2Y3tEq+C0J9GPeN2Za50
	 v1s8RHxNicctbBhjZjDER3QTaxvcsaqzh9Amhl5wrCoBpiYkSFjuXX/W4MK9AGqwLDG3D
	 CREwF3VUb+Cvilc7/p2bR0nMDKMZsAw72+kSPg1G9FnElPEOvn2uG57eNaQO6M6bD7V8I
	 6qwlBZdfMjY2Ba/NeChy4F8CbqK2A/j/WIRTxm4BNNHsAq10tUzBbPkLgSeeybeQo+VSW
	 ynB78KuthAiezrqYPBerBa7CgufQC0LxW+t//kdsc5IQONMTAY56D1yKNxyodpG7uhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRMn741e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA10606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRMn741e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605111F000C2;
	Fri,  4 Dec 2026 12:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796386457;
	bh=rXxupfNduyu/66kTrYIiDsDqAxOpVJA+oEwlGOenKgw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jRMn741en9oCGxzOmi2GK5ETrDV/FcKiEqysXeVwDRLJKlqCY/Qviq9brntSmALgp
	 rS/3A1nXHm8FqdeiL7xiw/lrPQ689S5PQmPcRjl2/UJJrFG7ziFLJfjnZyWedgSZ9t
	 yAkWFhXJZ7KzreoAICpBlsJ6Xt/SD4foboiPxacYa8g8y4UTiifQxJz3GpTo8Qa+53
	 MqE2sDREgzc+HwQUUy577Jzt0gjIamVDvlH6ffK1nlKSxbgP/7tTUqpR2Mv7qyEQFB
	 CSPPySHB1peNBQ9aiEujgBHN0R6Uw5KlJICz9wWBj9vVm1i2OXpYiWNldOIkoNpvyQ
	 O5Vh/wzHql4mg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Kyle Zeng <kylebot@openai.com>,
	David Lee <david.lee@trailofbits.com>,
	Sven Eckelmann <sven@narfation.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] batman-adv: reject unrepresentable multicast TVLV offsets
Date: Fri,  4 Dec 2026 07:14:14 -0500
Message-ID: <20261204121248.2994078-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120222-lilly-relight-c1c4@gregkh>
References: <2026120222-lilly-relight-c1c4@gregkh>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit f12c2de4f542e3220e17e0606f492110064f04cb ]

The network and transport header fields in struct sk_buff are 16-bit
offsets from skb->head, and U16_MAX is reserved as the unset transport
header value. batadv_tvlv_call_handler() sets both fields from a received
multicast TVLV without checking whether the TVLV end is representable.

If the end offset exceeds the field's range, skb_set_transport_header()
truncates it so that the transport header precedes the network header.
The negative difference is then returned by skb_network_header_len() as
a large u32. batadv_mcast_forw_packet() consequently accepts an oversized
multicast tracker and accesses memory beyond the skb data.

Add skb_set_transport_header_careful(), an offset-aware counterpart to
skb_reset_transport_header_careful(), which validates the final
head-relative offset before assigning it. Use the new helper in
batadv_tvlv_call_handler() and reject unrepresentable TVLVs before
setting the network header.

Fixes: 07afe1ba288c ("batman-adv: mcast: implement multicast packet reception and forwarding")
Cc: stable@vger.kernel.org
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Co-developed-by: David Lee <david.lee@trailofbits.com>
Signed-off-by: David Lee <david.lee@trailofbits.com>
Acked-by: Sven Eckelmann <sven@narfation.org>
Link: https://patch.msgid.link/20260817084955.944189-1-david.lee@trailofbits.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 425b1fe50b71 ("ipv6: mcast: use skb_set_transport_header_careful() in ipv6_mc_check_exthdrs()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/skbuff.h | 24 ++++++++++++++++++++++++
 net/batman-adv/tvlv.c  |  5 ++++-
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index 8e61f86133c0c..dc8d0ab5fd1e4 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -2931,6 +2931,30 @@ static inline void skb_set_transport_header(struct sk_buff *skb,
 	skb->transport_header += offset;
 }
 
+/**
+ * skb_set_transport_header_careful - conditionally set transport header
+ * @skb: buffer to alter
+ * @offset: offset to add to skb->data
+ *
+ * Hardened version of skb_set_transport_header().
+ *
+ * Returns: true if the operation was a success.
+ */
+static inline bool __must_check
+skb_set_transport_header_careful(struct sk_buff *skb, const int offset)
+{
+	long thoff = skb->data - skb->head + offset;
+
+	if (unlikely(thoff != (typeof(skb->transport_header))thoff))
+		return false;
+
+	if (unlikely(thoff == (typeof(skb->transport_header))~0U))
+		return false;
+
+	skb->transport_header = thoff;
+	return true;
+}
+
 static inline unsigned char *skb_network_header(const struct sk_buff *skb)
 {
 	return skb->head + skb->network_header;
diff --git a/net/batman-adv/tvlv.c b/net/batman-adv/tvlv.c
index cc66e231ccb8a..0af30c7653773 100644
--- a/net/batman-adv/tvlv.c
+++ b/net/batman-adv/tvlv.c
@@ -420,8 +420,11 @@ static int batadv_tvlv_call_handler(struct batadv_priv *bat_priv,
 			return NET_RX_SUCCESS;
 
 		tvlv_offset = (unsigned char *)tvlv_value - skb->data;
+		if (!skb_set_transport_header_careful(skb,
+						      tvlv_offset + tvlv_value_len))
+			return -EINVAL;
+
 		skb_set_network_header(skb, tvlv_offset);
-		skb_set_transport_header(skb, tvlv_offset + tvlv_value_len);
 
 		return tvlv_handler->mcast_handler(bat_priv, skb);
 	}
-- 
2.53.0

