Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369488;
	b=XDNJgoq2JPB5yXTkf/fQMrjAnb7i53Vmw3l2gkTlPNJ0kA3VYJvaTBAx1masb1kBb0GI
	 VRLabkKK1e3taN/Lpv+J3SVleTi0bsZQS3l/TsH2ZpC2HF/rKBo3fO17U21oH+kqXH9zN
	 dxGUFIANY+JRpQdluuEbZFtLUS6WlTXQB8ZdiuuiHVIl7bjEgFS7/+lBsUF6OjValH1Q0
	 EAbcA/lyVTKHWkZ0Q7lIwTMvjt6UFsD27M5dztizULJDoC0yROtDrBEXGtU8rOBBld9N3
	 auepdA9xW3ls40RrEglpbq7Ur/osVEXckvB2MVTdp/8V1UBSR4VVxqIrPImPK3aQnxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vdmXJ/IQsQoueM45Fs2Zb/koTe2L0o9Se8DR8fPxCsU=;
	b=lZmiOhYH8K+lRHknvO97IA8Z+3pLjTM/Ian3kqC7VfKvoIc1b2sESKPEuPF7nu0qoGfP
	 B51V/CJ27gWwcc9ZFliorDSB1QV9KAhHTbzazyrrJ9TSomO7nnw+YpYDAlxfh1VidLpSV
	 TyKsBC8FA3BQPmtDUBzoKR3HGB8DjMnNwABGo2kyTm4n5caQydxnC9sV+n/II+FL/Xm4S
	 g5U52UmN6v0wrkPGi9aN43nBoSCwoPQMUwDAsWOmoOnT3Br8me3CfO7e30Cvk4iraqOdl
	 TUjXnZ9iqzQMkXGqqekIdCnpdyyPmm3iMILprHck6QyB3EBityFUkDOVtWv9lMDpDPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0mr2Q8N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B5A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0mr2Q8N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AD021F00936;
	Tue, 15 Dec 2026 21:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797369487;
	bh=vdmXJ/IQsQoueM45Fs2Zb/koTe2L0o9Se8DR8fPxCsU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b0mr2Q8NDXOjDY4odYRyg+xWPho9CIfKQDW8fGpxKDbQ5pa4lj7FYmD9JhW94Q43V
	 Rs3ame+xukhRBp4y6+o3Rd69ALcfoYYheHYU0gH/cYflijP5cAA+lLw0Uk33xkdumO
	 ssSVUztc6Uwasdl31y9V5pYRpr8Y5kWke+mLnQF8cb5FxL2qqxbs2Pycz8xaJyo1X3
	 86OqA9rr1OgVJNX/rXuy6aErRhLqWbu7CeWliO/6D5JBjtwrqNwAy22Wuswzq7OIVO
	 akEt54mQL07OYZsv3ugib5CZqP4bxdmQRsCNrb89QkW0F9jrFb9NKpxhAP7hH873Op
	 +A1NHtE1KPi8w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Todd Freed <toddfreed@meta.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ipv4: icmp: don't quote decrypted payload in icmp errors
Date: Tue, 15 Dec 2026 16:18:06 -0500
Message-ID: <20261215210611.2256959-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121528-agnostic-washhouse-6db3@gregkh>
References: <2026121528-agnostic-washhouse-6db3@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Todd Freed <toddfreed@meta.com>

[ Upstream commit 098c4ae912cd1e6fcb10d3df4cfd685272ffad6a ]

An ICMP error quotes as much of the invoking packet as fits in 576
bytes. If the device had decrypted the packet (as indicated by
skb->decrypted), then the ICMP error is sending part of it back out onto
the network in cleartext.

The two offloads encrypt different parts of the packet:

- kTLS encrypts the TCP payload. The TCP header is in the clear on the
  wire, so a quote of the IP header and the TCP header, without the
  payload, would be fine.

- PSP encryption also covers the TCP header. The quote could include
  just the IP header, but then that's not really useful. Linux receivers
  want to look at the L4 layer on the quoted packet to look up the
  related flow, so such a truncated ICMP error packet is just dropped
  (icmp_socket_deliver()).

A decrypted PSP skb carries SKB_EXT_PSP, so the two could be told apart,
and an error about a kTLS skb could still quote up to the TCP header.
But then whether the TCP header of a PSP packet goes out in cleartext
would depend on the extension not being lost anywhere between the
device and here, while skb->decrypted is what the device itself set. So
don't send an error about a received decrypted skb at all.

On Tx, skb->decrypted is also set. An error about a locally originated
skb (skb_iif is 0) is sent in full as before, if it is routed to a local
address (RTCF_LOCAL on the route to the packet's source address).

iptables REJECT, and nft reject in the ip and inet families, send their
ICMP error with icmp_send(), through nf_send_unreach(). So now, a
received packet which the device decrypted, and which hits such a reject
rule in the PREROUTING, INPUT or FORWARD chain, or in an inet ingress
chain, is dropped without a reply, like a drop rule. nft reject in the
netdev and bridge families builds its own error
(nf_reject_skb_v4_unreach()); a separate nf patch applies the same rule
there.

Packets which weren't decrypted are rejected as before, and so are
locally originated ones in the OUTPUT chain, if the error goes to a
local address as above.

The next patch does the same for ICMPv6.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261023234640.1459291-1-toddfreed%40meta.com
Suggested-by: Jakub Kicinski <kuba@kernel.org>
Suggested-by: Björn Töpel <bjorn@kernel.org>
Fixes: 784abe24c903 ("net: Add decrypted field to skb")
Cc: stable@vger.kernel.org
Signed-off-by: Todd Freed <toddfreed@meta.com>
Link: https://patch.msgid.link/20261124010601.3995693-5-toddfreed@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: replaced skb_is_decrypted(skb_in) with direct skb_in->decrypted access guarded by CONFIG_TLS_DEVICE ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/icmp.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/net/ipv4/icmp.c b/net/ipv4/icmp.c
index 28f0a10034e73..872fefee26494 100644
--- a/net/ipv4/icmp.c
+++ b/net/ipv4/icmp.c
@@ -784,6 +784,20 @@ void __icmp_send(struct sk_buff *skb_in, int type, int code, __be32 info,
 	if (IS_ERR(rt))
 		goto out_unlock;
 
+#ifdef CONFIG_TLS_DEVICE
+	/* Don't send parts of a decrypted skb onto the network. A received skb
+	 * was decrypted by the device, and the transport header may have been
+	 * encrypted. The different offloads can't be distinguished in all cases
+	 * so simply don't send the error.
+	 *
+	 * A locally originated skb to be encrypted may be quoted if its source
+	 * address (target of the error) is local.
+	 */
+	if (unlikely(skb_in->decrypted) &&
+	    (skb_in->skb_iif || !(rt->rt_flags & RTCF_LOCAL)))
+		goto ende;
+#endif
+
 	/* peer icmp_ratelimit */
 	if (!icmpv4_xrlim_allow(net, rt, &fl4, type, code, apply_ratelimit))
 		goto ende;
-- 
2.53.0

