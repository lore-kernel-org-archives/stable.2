Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386383;
	b=iyQ7RZuukAY/b/Q2xKdvz4vPC3Q6jJCwRwpu1tVK+Fo0HtriZLqRIiDR6b5ZySI8UU5H
	 YnzUDN31knpmQJ1mwnTYBG2Nj5EWGfK8XL84ain4iNSSuaZveONLKxnB5ZhS47gIOqF85
	 27rgHAaY8i+vTJLCWS4/Zd+oa688Gq95IXaAaccbQbahi5WmiHfS2wvYz+iGgO3ox/1jB
	 IcTqAnpxWKFP9lllzqnT5Ba+/Bu7jqX4MwoVCRXU3GaN9tVn0uXOHiEjxVIgJN4pfOW9V
	 ckSr7kyq13O7rEDlCJIt6BpO3kt46RYZqfouWVZvqSLOYV3x2xthvmBXiGr3wPkgrxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386383;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tW63P/B6XA4H8q9Zc7duBtDapjqTqMKOMCrC/ujsFsw=;
	b=Mxc5zMfdtXKgT/LA7omZK8sX5Gevgz4o/N91vY5prWwRRD8hfcJ7qG0GcG/f7T+4TkhR
	 4Y1gYVOnZgip2/pUoFMvXkrqEORObh4ZDNne9AsVmxa7xLkE1Wu/7dX8X5Ed0cwlkTPAG
	 AhE5YQSbRY2l7I2uOGXRK62PWJ+nHyql+40DZGme9sAVi3SEkk3Sz/Dwlrkq+73z/Hu+K
	 TcTTtNBFzwIc+mW91E0k3t9rH7jbOjVq0+VOAZG3Q7dc9Xgy4UFQI8QAhiUVuwuOU7Rho
	 tS4Ux/C6OVhoHocG6c9vMeuLwX9xgMRN+xIJEgqs7l60rCv1h9zFKdOoe72KdAGEg6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xq/iIwbY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62EA1606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xq/iIwbY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302EF1F00A0E;
	Fri,  4 Dec 2026 12:13:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796386382;
	bh=tW63P/B6XA4H8q9Zc7duBtDapjqTqMKOMCrC/ujsFsw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xq/iIwbYncncXbqv/o3AaCfDSNQwJhO7RFKL0J97iGBzf6Cvvo7yHHjwnm5xgONtR
	 jlkgX6nQkIKQX2VmvuSUWRk+aTyvkBXaji17kv3xeOwsQxn/2B0GTvWJoTCsZoG8jX
	 c9sWimptfYzuzzqh/bbHXg0wXVCQ1ifS+9QbglfxT85qmAMjNFEh+QpbuwDQrBnsIr
	 0KYLo0aS0KFjQBTlGkuLfX1+/NDXjRZ1j2aC7jWECShUvpJ39mwATIB45Zw7ZbES36
	 iaN1A4hUazdcX7HdmgDGaly15CcU2qO4fM+cgh6nFMmrPMeiKIJMOSlg7XKAhfRh0B
	 7fJq5jBbe3glg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Kyle Zeng <kylebot@openai.com>,
	David Lee <david.lee@trailofbits.com>,
	Sven Eckelmann <sven@narfation.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] batman-adv: reject unrepresentable multicast TVLV offsets
Date: Fri,  4 Dec 2026 07:12:59 -0500
Message-ID: <20261204121247.2991699-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120255-scrawny-canola-7dcb@gregkh>
References: <2026120255-scrawny-canola-7dcb@gregkh>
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
Stable-dep-of: 13391f1a8c58 ("sctp: use skb_set_transport_header_careful() in sctp_v6_err()")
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

