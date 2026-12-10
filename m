Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896522;
	b=h7mmSJnzSEmbyjnLqc9LniwCCOg2jKcncHDpTwHaJv9JSj1JXd6gIMa+qTAQor0V+oyq
	 L+7xETBGwMeudoG8JWBcsRVSjRCpLlaSQQnQqELcQJIB4E6kIqovQGn20WPmbmAKlVxOz
	 FzZbHGv73FCIL5ObtjskTNSVF/f7tuf17COUmAM1dkqrm3/L63NY000tZRBMLbEwrINnd
	 LWVy7CtShZrG4p+jF36oF5tHkY3iPSzm21aHGP+2nOqBMianld+kFVurRwnOnJ6DBhZAc
	 JEXAhD7QzActyTXGoYmxYt155IUD6EucELSURlkt49KRpsXeKO3HBUgGeefWsmxtf6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896522;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nsoHJao20Z91mDTsw25SVn1B1JDUmz4QIL+CsWRNUdo=;
	b=AGcbE9FAxyC6/8T9XQnoBKnaG0SiwSEm8PQHVsWFC+H3zYWhM2+EqlaticLrFt/JSJ6G
	 ZtuDpcfmlNl5CM+6P4l+WCsfG9bcLbtJniDHH0op3K2rTN4M5UZS/Sp5d7xAZ0Mj1tliG
	 3GaO1IE9+81U5nftBPD4h7fKjYznViTHPKYN6k84UpBIsGqhEyBhcVp6RgH1hJZssgvZx
	 3Iz/YR67SOaCD5FDOmeFsQqBzeugZSYs11Zg882yVMbSCYkS3Y4iWHihzc89bZTNBU/i4
	 LGj3Tbxy7njoI9M9x+8PD222V3njPx6aMib7KIo6u6Yq60WVn23M4okeRoxzxdLFMMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IWLz05ji;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68D5606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IWLz05ji
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE8B11F00936;
	Thu, 10 Dec 2026 09:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896522;
	bh=nsoHJao20Z91mDTsw25SVn1B1JDUmz4QIL+CsWRNUdo=;
	h=Subject:To:Cc:From:Date;
	b=IWLz05jiUupOsbEAsvmINY9XmJGhA1H93D3LaNAfTLMif/mDGxuuF0BvaIQmRrXOt
	 sRRJowDSbk5LgXqPhAfJQcF1yyxHtE8QumVqWOP92MLCUzzIgCPE5R/xlgZiyBk4i9
	 TJZKubdmGFPHu6r/eSpk/rKxSsPh2R/tnx1xok+M=
Subject: FAILED: patch "[PATCH] xfrm: espintcp: select receive path by skb protocol" failed to apply to 6.12-stable tree
To: zihanx@nebusec.ai,steffen.klassert@secunet.com,vega@nebusec.ai
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:55:06 +0100
Message-ID: <2026121006-drainpipe-wizard-93aa@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 2803867cf3defa294710088a4663b434e12b5e93
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121006-drainpipe-wizard-93aa@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

