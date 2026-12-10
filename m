Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896519;
	b=JwmOOG52VMRSfECZbN5BdvmIYuv4J5zPGd6kEqG59t9l1hbVc5B3kJ0emVgnK9lFJtif
	 0fC5eTpE1gNQUkQZcFV9Ek/ZLKnuSH/N3s8fEbbMsKuqe0GmL82H8kLDVi/Ekmft/uHaZ
	 BGMXA4YMnm0EVmK0+fP+rBnYKU4DBzrRmQHrTJl4ewRBJiUdFAMPxXvYA6BffdIz7WYER
	 FSGztaogoz0Wh8E34WI0A0Byq+UYdzSyyUYx7DfLY3lV0fecj03MNKfOXzq82FvIQ7vJu
	 4qdZ5ZzBn1oMh5NdnMtVgLMwaGJIcjvqaMiPzxTbilX6DKLE5fvxtZmVzNbLW7bx3fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896519;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qW614tQKQu1nyu0WOyTQ0dmSWC0MaDPpTrVgimohdMk=;
	b=fokLASb/gK9VU6CTZTkpQb03BXaS4Cpb0QOAQF7FoARdAtptiRtEQBaiMW/HFqu65vtp
	 B48hoU7N4mCx4vLKmm8jCj/Vf3k4Zyt5KJRd0EfpKBpmpjFZS4byvueJGgbxwnPkZlV4n
	 84o8VcABEQXfNDhvasslj8mSTdoW4CSLUXGtMrmJyKd0le9PTB8xSl323p8Fdoh07fCsZ
	 v7UEayc5op4uVSFs7W9Zqi/cPJ1Pjt1kSTnjy3ynuFPAx5h9J2jJxqlBR2IbT1m7WVqhO
	 ibDarxgAvIjwTHM4nixJVshYczt5iJwpOpztx55E+NM5wTnhF7YJ1IGbh1qWfMSzBNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fIsiwmMF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF8B606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fIsiwmMF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B0E31F0092B;
	Thu, 10 Dec 2026 09:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896519;
	bh=qW614tQKQu1nyu0WOyTQ0dmSWC0MaDPpTrVgimohdMk=;
	h=Subject:To:Cc:From:Date;
	b=fIsiwmMF8a6fhqPG99Ggqekk4BFYdJBxHsXtKrcgyIIxHRsKs11/4yEp7Jqpvr97t
	 lt3DokAaMLt1Fe1mvI/M8ac0E1hME2gBaSNzc59RIYXkLWt2q4pwT8pU36/KIThbrE
	 nkhkudXk2hVsx/jSr4T9SiRiIy1LLdoOf+MM1XUw=
Subject: FAILED: patch "[PATCH] xfrm: espintcp: select receive path by skb protocol" failed to apply to 6.1-stable tree
To: zihanx@nebusec.ai,steffen.klassert@secunet.com,vega@nebusec.ai
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:55:06 +0100
Message-ID: <2026121006-revocable-serrated-f9ca@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 2803867cf3defa294710088a4663b434e12b5e93
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121006-revocable-serrated-f9ca@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 2803867cf3defa294710088a4663b434e12b5e93 Mon Sep 17 00:00:00 2001
From: Zihan Xi <zihanx@nebusec.ai>
Date: Mon, 16 Nov 2026 15:52:29 +0000
Subject: [PATCH] xfrm: espintcp: select receive path by skb protocol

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

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index 3e23900d6446..8412dc8eeed7 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -48,7 +48,7 @@ static void handle_esp(struct sk_buff *skb, struct sock *sk)
 	}
 	local_bh_disable();
 #if IS_ENABLED(CONFIG_IPV6)
-	if (sk->sk_family == AF_INET6)
+	if (skb->protocol == htons(ETH_P_IPV6))
 		xfrm6_rcv_encap(skb, IPPROTO_ESP, 0, TCP_ENCAP_ESPINTCP);
 	else
 #endif

