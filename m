Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357932;
	b=M2hCSouhXcb+qI0fkoNoXqZ7VIP9i6RCA8HW1KWAVNFRhtbN+wfgUZRv2dwzfhz9FfgN
	 vSDWs2YcA2q+57Yak2zFK9GOd+qpl0owCJp31l9hpnTl0QoAaunWKqK/nUG+kYsAb4GjC
	 JW0Vra9a0OCBa5/HAnw3SG8xzv2HBuQQClovQm5NOxIpdZuCwGaYJl10hKvQ3/SCuE6q5
	 FRJshOBTe2cXViquOnIwRMCDPr895m83thw86R17ZauWpBjGenBplDrkfI0IBr/IKFH36
	 99W6a9oBH/W2UIO0J22AGLFHjuGCNkrMq6SGX+FmurHx69Kvm1PWWSL7kY4SA5EFO2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DA3WfZMbKQm/Psp6xfJtiQ2nHA/TWDPbVMHATgiVZu4=;
	b=Trfbp7KmI6KbH0S+oLJ/0tXgnj8a4I3uv3Iv0oD01DYTBI50z6QmrgKoZgW/7PPVujEy
	 tYATToudbTcsgDaUWaAg2uKnPuD/9gS/1/h66MpWQOLZhAhY2PYjwBH0QL8A38HqIlEz9
	 gjbnxLk3YGOpaKMVv3oNfDNtf8WJRHa5reDzGsYA7UjFY7D9Ic27Vsa5Qr9Ay1gvCiZbL
	 pms0MqvtX9SnhvU41nZvorrF0Fua8o0H3kEzbRcWlS94blwa7LlMC2swz+sSBnIAGTa6b
	 /YUHe7lF7XHUQGbHUc0hHOBjxa9Qqr3ssxTlc7LPTNxty3iEFjElc+N+aR7PSXHbHDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjYmOz3m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09EC7606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjYmOz3m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 159C61F00936;
	Tue, 15 Dec 2026 18:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357931;
	bh=DA3WfZMbKQm/Psp6xfJtiQ2nHA/TWDPbVMHATgiVZu4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MjYmOz3mTO904FW8kFyijnGLps5/zwlOixVi2klBaaWGZ3lhQK5p+z8FY2enWYik/
	 i+aa75OymY80GHi7nKjlASUqtM6Hw2uXScEw3O9MDI7piTJ9kbw6h+PxiyuCGf1ywe
	 KXbjIqqzMxuyvhStptymPrk0dS9bYxxykpig8/6Pgh7wgERecTNkP8CbQOJ4UAtJa4
	 GPO0eE8VVIdYRBx/gxXNsmwtiA9m4Sqru6a+ztnc419qpHhdiHs1LNWvXkTLcjsTDk
	 KfjnHmNYr23U22ekCTaYnBlFEHq01SiFcHFKIP/micXytwgJIR9vSpeX1BVyDGutYP
	 I9XPB6j3RNfBQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] psp: validate protocol before mutating skb in psp_dev_encapsulate()
Date: Tue, 15 Dec 2026 13:05:29 -0500
Message-ID: <20261215180451.1284357-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121510-unsent-humility-01c3@gregkh>
References: <2026121510-unsent-humility-01c3@gregkh>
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

From: Jakub Kicinski <kuba@kernel.org>

[ Upstream commit 28e71cb51cdfcbc0f37ef8011a5a1c7a49423faf ]

Code checkers / AI scans will complain that we have already modified
the packet by the time we realize that protocol is not IP.

Move the skb->protocol check to before skb_push()/memmove() so that
the skb is not left in a corrupted state when the function returns
false for an unsupported protocol. psp_dev_rcv() follows similar
pattern.

Today this path is unreachable because both in-tree callers (mlx5 and
netdevsim) only reach psp_dev_encapsulate() from TCP socket TX paths
where skb->protocol is always ETH_P_IP or ETH_P_IPV6, and both drop
the skb on a false return, anyway.

Reviewed-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20260428205352.1247325-2-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: ad1ce01d218a ("psp: don't encapsulate ipv6 packets with extension headers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/psp/psp_main.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/psp/psp_main.c b/net/psp/psp_main.c
index afda9cb660275..0fc4b10f220d6 100644
--- a/net/psp/psp_main.c
+++ b/net/psp/psp_main.c
@@ -227,6 +227,10 @@ bool psp_dev_encapsulate(struct net *net, struct sk_buff *skb, __be32 spi,
 	u32 ethr_len = skb_mac_header_len(skb);
 	u32 bufflen = ethr_len + network_len;
 
+	if (skb->protocol != htons(ETH_P_IP) &&
+	    skb->protocol != htons(ETH_P_IPV6))
+		return false;
+
 	if (skb_cow_head(skb, PSP_ENCAP_HLEN))
 		return false;
 
@@ -242,11 +246,9 @@ bool psp_dev_encapsulate(struct net *net, struct sk_buff *skb, __be32 spi,
 		ip_hdr(skb)->check = 0;
 		ip_hdr(skb)->check =
 			ip_fast_csum((u8 *)ip_hdr(skb), ip_hdr(skb)->ihl);
-	} else if (skb->protocol == htons(ETH_P_IPV6)) {
+	} else {
 		ipv6_hdr(skb)->nexthdr = IPPROTO_UDP;
 		be16_add_cpu(&ipv6_hdr(skb)->payload_len, PSP_ENCAP_HLEN);
-	} else {
-		return false;
 	}
 
 	skb_set_inner_ipproto(skb, IPPROTO_TCP);
-- 
2.53.0

