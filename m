Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896508;
	b=QtEZ10XuM8Bugopwrq1QLHSfQ/QrMxJt0FSXoM4v7ZT9qNN3xw3Z/bl8LbrNKTTaRBFR
	 kdCjjNpGnfN/0xpvm7K9sv2Ey+de2JjbkyTosFh6fQ4bWlkpEzCDP6Yyeg91ghf4m1sFI
	 NK+iBoAFjznmA1Wi4RSjjF9fj5H3NKtniAj0bWmHfFTSweS87H6i52AH0EyxF+6N6G29K
	 +2d7JaNoDdRgH92Ajp7iXsG+Rx32IDRuFv0vpx4ZBjUwkNkKF702B77QBgqrH3ap+VFIa
	 E47lmtWazFQhRSOvsNwvkz+IyKumOt6w72jSO8GmGYsaGX8L2KjBAE2c5MAvN9ABgNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896508;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rEmkU7LWt1TDooge5AXB1FMPxQDnKp3a2oWVpayUCTQ=;
	b=lKfWvSh8ctzZxBGDod/xPNytdcaVaDLSODzch5YhS0t1d5HB+IMt+8gg2BqIAO2HdtTq
	 jDykdnEUDrlAIxdGayijKnlrZqPY405zO7/A/cI2X7oHRFEFpbXg0pzYjYp9/AEJgOQ0g
	 TKOr0nEFF7L00QAkvM94DZ3RpJtJfLdN+hC66EAsfSUOWSecG0/p5zYS+FodyFyHoV5dB
	 ZR/lGDzGDsIeOShn317XWagyc40ZiFHHqVyk8hmFVPpcLxOcDXSNcw1TpdPbERM9alLzK
	 O+ld9VEmgEwqK6g7TPXNLvSIXz4qhCUPXdCGtvhNwd8JuAcXBpgx59Eg6q41uCoj29Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r50OpUVh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1C5606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r50OpUVh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07F31F0092B;
	Thu, 10 Dec 2026 09:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896508;
	bh=rEmkU7LWt1TDooge5AXB1FMPxQDnKp3a2oWVpayUCTQ=;
	h=Subject:To:Cc:From:Date;
	b=r50OpUVheFtb4KwZw4rT2s5t6WvjM5Z1N1QHtkGuaSgGS/IthU/iKnkKTxsB45e/W
	 EOxXRQ0jinXAJr+psSYktjjBdm5vty2wtGcKJ7p8rr1BAnUWmAf+/U0CF8U79R9NAL
	 bUIZZUg6e9MYOq8IdLWnV3gIjtMJLUwqpHYqHF0w=
Subject: FAILED: patch "[PATCH] xfrm: espintcp: select receive path by skb protocol" failed to apply to 6.18-stable tree
To: zihanx@nebusec.ai,steffen.klassert@secunet.com,vega@nebusec.ai
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:55:05 +0100
Message-ID: <2026121005-remover-enunciate-01e0@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 2803867cf3defa294710088a4663b434e12b5e93
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121005-remover-enunciate-01e0@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

