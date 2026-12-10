Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917353;
	b=I++1V+atzYhQcuF+jgG2uH8S6CQeYvHkKJ+sBdXopJ7vvEenc3IkDinPhN03Gh/awLMO
	 h3QV5yHslrxpxse50abyZTlRO/q6dCQZDRf4+hnVVh2hHjCgiFSmuyW+1S6ZdRo28doid
	 7q4Zqzswrb89xLkpg9Pfrmue/f2MOBZ9/glIKZloV6JvP9pXBk3/zLU6G2bXUyrd5z2VF
	 XhLZp60CJW1qrNjcuWdWMN1LpW1qGqIRHO6YnzTYgpDGhBcHXB6wUqvV0KEdGJvWtoXE7
	 XSGNOifmlUNfz3MM3gWnuheuJ/AhK7EdYTgUawQjUtKYmbSwlfDiWAX0XqcXwTUfbEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1reaTOg1qTrXjZ9CgLnvTI0kZL9XcY8yvOxBg67cCvw=;
	b=VoLDr1hOjits6LJf/uwJa32sfAPSROP5qWVz7/sqRow0fFzxGNc8EQFAFOK13QYjkQdi
	 SRd5cRV0t4HCWp2WRJQxM+GySSpJzZk8hFN/Cg4X01IzfaRU6Ptr2YLYUGSMGNeGfdYPo
	 Pkmogj+2tglKCL9ixlJZFkdqjWAgbOUU5bRApsw1L8fNua6cObK2XJyak1FD2cFf3K9In
	 n6D18+W0I+Dbh7U2sy8W79STeZx4o6IC5MKVDT6dO6A9vE/1VV2zyOBHzJwz4nnOOWGtJ
	 vmpvo5Gh9Uhh9BIJ8kw2POPleYAcfR19hWBngYSNQzd8Sly8+KvGStvfM8b8umU1wvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YanMiKzS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6DB606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YanMiKzS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AC601F0092B;
	Thu, 10 Dec 2026 15:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917353;
	bh=1reaTOg1qTrXjZ9CgLnvTI0kZL9XcY8yvOxBg67cCvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YanMiKzSCDYnJdiR/mowmNVqNHwUE8abxPgp6yzUjl/BSoWN/uAhyVD2IolFAbhCP
	 itoE2Bo0f0qOefT06wUaj+JC2rwvLRO+UGnlhe6q/vt8DxH4f1rt7jny3f4zNvTgh1
	 TS1rSsR/sxKcfpcbrJd/rmUBQUN+qskW/3ILrloY/YhX/xQ2rfy7UwEjO+UKEAzQCm
	 Vcxl8qekncYCuZmeYKJqsHNObzROvYw1ko/TkOzv3+xZlsRnfx8KA9zjP4xbVqU0jj
	 XdcYwPWMPScQb6nBBMAQLTVZaARmg0n28e83BArJqg3X+6HNLsvPwZA3c8bnzkTVv0
	 N3hkDyErGFi7Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zihan Xi <zihanx@nebusec.ai>,
	Vega <vega@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] xfrm: espintcp: select receive path by skb protocol
Date: Thu, 10 Dec 2026 10:42:31 -0500
Message-ID: <20261210154207.3499547-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121006-drainpipe-wizard-93aa@gregkh>
References: <2026121006-drainpipe-wizard-93aa@gregkh>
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
[ sashal: Adjusted context for the existing call to xfrm6_rcv_encap() through ipv6_stub. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/espintcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index 67254678180e8..f12c119a02f89 100644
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

