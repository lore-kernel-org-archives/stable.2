Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917138;
	b=zZr415N/oTDUfbuOY6MU9JEiB0OtXA3zwS273JU2sCpU9TmiQm3tnrHIxcZMfmG3tJDu
	 fs3ONJtOmSLWi7I90DSNrzAaxR7xMgy6cSRDDShC60AyeO4LxkVfCzvHDMR/ezTEQFuv/
	 Xlca/eqN3Mits1bBjCJvn6HUEXymJsgJT5lO/rWbXyo4zUuc0j3O5TKD2qPZoamR9cszS
	 3ouWcZ7tyiA2yGksx6DbLQ499MtC1UMpFaaroLnnCWe5W8AXupnCUo0a/Up8YjF/I9gbj
	 eh3LnyVQBPO1dpeYw4itcclgM84DfVirUaNIbPepOcHkPYfV1NHR7OA9rs800kW3CDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917138;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JZa50PpRbcVT+wkEt2+ER77RBhveCRV/lO1VuSPf2FE=;
	b=EHWTjZtyFkKf94tZ0wdJUBqbAn2GO7zFmDXS3VGYfoSOIFeVk37kWyu1ZkFzJlRgvq7R
	 x/8EOF86pHJJkygt1S/04+PmfDyCX53PRUnkY3H7VPZBYHHl2wZ1cd+IZxmiXuu79eRbM
	 AKLDQPuxilPWth94D3vE56UZH6uAzlfNuFV07PICOlYCWToIN4TNYhbDJJTkElY4H7/MX
	 Bd/EAmgfqfIxrTrRvNKkjAnu6BYhWvswztnTg9F6+Ldr819CatMIMqqgzZ/pECvh1Bxtp
	 EiX+ryJT8k7luOiVq37/l0sOk2iYd0AQTvdaC5lZjWYMgBk/390H7srYcElqzXTD9qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bp7AOl7d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296A0606A696
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bp7AOl7d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A4AA1F00AC6;
	Thu, 10 Dec 2026 15:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917138;
	bh=JZa50PpRbcVT+wkEt2+ER77RBhveCRV/lO1VuSPf2FE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bp7AOl7dpO+g13JnOLTOY6wUw2zL7KgzIHunkSVEfOlNKlc62Rwg8AORU4tr2i1Dx
	 L3GcVGztjo4DLwoeKSjdqoW7IXc6TB2rXD4XLxIylCPGLCw5uI0S/Co/pqok7AOXX2
	 BNTFHl+3KEmcYrSZjmgUP9MsWFk0cS7kDZOpr4jVf9gggeWou84QrqvxBHRuqpXW3W
	 uOYsZMV59dOyoLzyeQUl9iV78Tm8jVlzl0doeq1i/N81gZqNhkwnhhCy5dA5f01N6G
	 iYodOSU0fOLXOqJ9aXmWZ3yFyqSP//bVCa7bEZrZPRKZDjP0FRVmoWS/FsJXE71w+k
	 Wq2vvDcJbIftA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zihan Xi <zihanx@nebusec.ai>,
	Vega <vega@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] xfrm: espintcp: select receive path by skb protocol
Date: Thu, 10 Dec 2026 10:38:56 -0500
Message-ID: <20261210153833.3484436-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121005-remover-enunciate-01e0@gregkh>
References: <2026121005-remover-enunciate-01e0@gregkh>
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
[ sashal: Adjusted the context in handle_esp() to preserve the existing ipv6_stub->xfrm6_rcv_encap() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/espintcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index 29bd555b0e5e4..e92f1467eeff7 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -51,7 +51,7 @@ static void handle_esp(struct sk_buff *skb, struct sock *sk)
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

