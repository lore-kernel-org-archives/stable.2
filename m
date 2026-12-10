Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917684;
	b=dnJGW6wzYHemQnIC7hVM/Jci9jVFbi9GCrpa7xtSHJ14yq2kgVKl5Ic+iOfH2yOCdKl3
	 7hu0jAHrC9cOpTQHKSl9wat0PsTWsukbzImIBynk4lEaQ5949uEsYFRwGrim5buxkeq+4
	 8oldX4wXBF8++HIhmRQ3j7Y37OZWxe1/eANhhIW8AA9qrQfXKw1REEaPSz9nxg+35RqsO
	 YwY9Pl78zhXH/YRiEgTBZeepXHRn1MJnXqZGU0aRYitcCRxC0rXC3hSjDv9IA98/8oHPO
	 fCsfV00PtbTB7ujH82Ybc7kUVcnNfOj4BIlvLmllQNAHICrdj4bYiSHUIk588VIPZ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917684;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IFw97WNrvMnp07ni60kT+nEB28gElBlA2O2N6xzsRME=;
	b=A9jq/OWae8j6WUWWTMOjV+Rebqhibclv0FzbkjD9FhdNZrqmXd1I8COOsdpvA/KLywGL
	 1SHcTc3Oj/eZOCICignWE5xDLkW0wAs5UiPBljLvVFtZbz9/3EbHSvfZR5ljIBiact3c9
	 gJYdBUlW09BFyHmo1K5U4xi3rb4LIfj06i1rxTn15EqRZydW0aKUgZ/MbQEhPSoVX7Kfp
	 f8i1dQ+77I9gA35RkKj3thw0Mgcwn6Q2Y8M6UEjWZTpxc9Te9eGtV/zA/vZ4a+vbWTOFi
	 /OMoMKHYZujSW2r7XdONaefXxwSiGbdf8OTeYTo9mu4P5JqN7s6ZdIpwkU71bUMI1rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PBVwZy/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD566606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBVwZy/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9EB81F0092B;
	Thu, 10 Dec 2026 15:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917684;
	bh=IFw97WNrvMnp07ni60kT+nEB28gElBlA2O2N6xzsRME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PBVwZy/Oy4shKKg1D99XO4rzMGDO1MOefJoPuwn9aWTS7qSSi/27Fe6Po+ieDtIwz
	 Daea+3Twdz0JwBR69y+k2x/dRclNiwK/aNqNqrDivI8hC4f2SmQMKQoMKLmRmfUGDS
	 2jXqhp4IJziJNW6dXk72kwjVpQwqc1XY4laDV8DzOlFDvZRtExb2+vmq7M/21GN1q4
	 5O5D4jUuVhBk/bQsZWsAlDPvb69Z2b10Vh4BfCuhQCXkTrarNpBsHb5ZDsXMaWr5m7
	 a+ppGzWa6zksmWw3Gvp92tPOcx3iXI1wB8fOA4Ktj6yAzM/C0mO+uTOq1ScpvHdcY/
	 a3G5mNJHsXH6w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zihan Xi <zihanx@nebusec.ai>,
	Vega <vega@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] xfrm: espintcp: select receive path by skb protocol
Date: Thu, 10 Dec 2026 10:48:02 -0500
Message-ID: <20261210154732.3505609-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121006-cider-request-32de@gregkh>
References: <2026121006-cider-request-32de@gregkh>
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

From: Zihan Xi <zihanx@nebusec.ai>

[ Upstream commit 2803867cf3defa294710088a4663b434e12b5e93 ]

An IPv6 socket can accept an IPv4 connection through a v4-mapped
address. Such a socket still receives IPv4 skbs, but espintcp selected
the XFRM receive path from the socket family.

Use the skb protocol when selecting the receive path so IPv4 packets are
not passed to the IPv6 XFRM parser.

Fixes: 26333c37fc28 ("xfrm: add IPv6 support for espintcp")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Zihan Xi <zihanx@nebusec.ai>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
[ sashal: Adjusted the context for the existing ipv6_stub->xfrm6_rcv_encap() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/espintcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index a5c8d630eed53..d6fc455465552 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -50,7 +50,7 @@ static void handle_esp(struct sk_buff *skb, struct sock *sk)
 	}
 	local_bh_disable();
 #if IS_ENABLED(CONFIG_IPV6)
-	if (sk->sk_family == AF_INET6)
+	if (skb->protocol == htons(ETH_P_IPV6))
 		ipv6_stub->xfrm6_rcv_encap(skb, IPPROTO_ESP, 0, TCP_ENCAP_ESPINTCP);
 	else
 #endif
-- 
2.53.0

