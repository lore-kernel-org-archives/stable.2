Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917999;
	b=LoWggurWCWvx73TaRkSUE/y6Kea0lTlZzSEYn/0wZeGtPo9Ckt2Z/W9LUzsvPvpx7PJA
	 prjkP0EH/+x2OyDOeXd0GxCeB6UQxBBFQF/4gfApEIoT6/z6RLPWhlSBNpE6KGiOfMgnM
	 Rl0iNAaADaVglXDkg/cP6hAEcJDTx1e2bu0Ke454xgJclFopzVBMZyM+IKCLS6j7X+QIh
	 mYr7YQH2ENpuG6dND3xS+TEUA2M4fza11Z6d83MJj1dPHBnRXFUTZv0s5EcKc+Ck1NkgS
	 3ikL1dWN4cY5qbEB7COjkp+sWV5wFmQqZVOKJvijU+kusXf9W5HgMWqjuC9LyCnd2VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qL0TWHThMcBoIbnXwI8PppWD2ZrOLkkaCqLqSIAUaDU=;
	b=LKQn72K8McFoN491m6BeaRr8mSCtBaFijmyv5yBV8L8ok1WSQKbe0aeootTHKxHY/x5t
	 FOXaPqo91rtArzmsshpK6PgRP+BJD8bBVlEQyqSA8KRvgvEcEne3AOFkFejd5eFYw1q7N
	 cSiyJgmLZTH+bcOEewWRQTbEydaogJR7iASur/peoou3+CRYK4Rqr+3funfwLf9EaRwg1
	 yv3NzNbjvIwB5sf4oJ92zIc/E4YKVL8E8CUXCBfzYtmcv9IxXwC73zI4iuXhIA2Uc0Rv5
	 JzQaYe9hY8YlicT6x5iqWrYRxFu50uVOwwNUeHRzeZuJGNul3sIm85ALAvM/eFYXmWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mD7wbF6B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047FA606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mD7wbF6B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F00CC1F00936;
	Thu, 10 Dec 2026 15:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917998;
	bh=qL0TWHThMcBoIbnXwI8PppWD2ZrOLkkaCqLqSIAUaDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mD7wbF6BTFyBKb5Mpx8U87n2pCRgmSq4er3Sse46zD5euLyNDBaUkp5N66XqELiTs
	 Nbk0NqcAgHfgmbFzdmBWIOYMYmu7Q690WFp5girR9kn4GbqJvHzgcFPY+9sJ7BAX9r
	 jKq2FMMLver3yX3apAjmEW5Ss3AHWSlZEEeGUbYzMTI3xL9q6WMsk2SVVdAecR/bmk
	 FZCfcdyWiBsQcNl2huaQvVXFKxhUWk1dHmNboDZwu5AaWBdzUeu5wK/MpGuvDDtV/f
	 VwJagq1eCFtfpBmg+7ZWZIbM2bWfhHykkXaU39zXhUYsZ86cmWrlKoRi/e1ByyCVWl
	 eKEFDVI2rO/6w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zihan Xi <zihanx@nebusec.ai>,
	Vega <vega@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] xfrm: espintcp: select receive path by skb protocol
Date: Thu, 10 Dec 2026 10:53:16 -0500
Message-ID: <20261210155251.3516788-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121006-revocable-serrated-f9ca@gregkh>
References: <2026121006-revocable-serrated-f9ca@gregkh>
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
[ sashal: Adjusted context for the existing ipv6_stub->xfrm6_rcv_encap() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/espintcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index d8c3d3d6be7f6..5cefcf6441c63 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -49,7 +49,7 @@ static void handle_esp(struct sk_buff *skb, struct sock *sk)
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

