Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365643;
	b=TsjOj8AUVJRSh61+WtBb+C8TNwkJrDCeB51Sypu26RXoOwunY07E7SYdvSmceOpyAk2A
	 lny35Hg0QSUVtx3uOOJgBPFDnXlBvnW1iZ30mEM766Eglu9z7quU3p7+iD41ENxyOXlDF
	 SwS7IeNq+r58kKAbcgcNlFV5zw+PfnxqxZwzu0UbICrzvFPBAxM2y9BIngeFDlNtWslCt
	 h582B014kI4JxO9HFrBjdN9aY27zq/cc0rLFHo7DgiPy8nMmh7iE63OinfoH0ba2G5nQy
	 QvOg1p5OlqEi31+5c2s6S0ttWC1kXbf19VLmnPB7H6CQfSFpYGrCmJUB/vABQGB/FMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gUf61M6w5fjiJUlDtT2VrBTr1bLtz/fD1iZAMp2MXZk=;
	b=XCun8HE470qbYUELukxPnLahPSRdGm+q0aqZVRnP74ZeG1b3DLNMec/TUOx/63ekSz4P
	 XX91DBrVrFrBDPIHR5WUUoMmb6F7M39rFET7aL6CtP5VpIAUk/rr8QzI+5/uIY039t86m
	 7V2pCZF1bbmO4C/2tUHTmcj3ayaDXxjs/b8QMcslrdxdpAchsBPy1LuVNh/2Y5gXLjxxZ
	 zHUxVtjICVkYGeyM1okb7soudGfRueQsE7zS+FN7u4IxjS2IPOU8X9/3mcnGtLRoj2k1t
	 ijC+citRI2Rs19qRXOEnkqfsSb5KoqeRXtoyjeO6GYwfSHWZR2j+3xut6X7MsqJ2ARA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/eg9vZ5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55780606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/eg9vZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F46B1F00936;
	Tue, 15 Dec 2026 20:14:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365643;
	bh=gUf61M6w5fjiJUlDtT2VrBTr1bLtz/fD1iZAMp2MXZk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N/eg9vZ57Baprix2fkTtHFhoE5K93fEqNNyYIE5GgaVALdDiXOJUfkwQP/mXikcan
	 SSTwTJv9c8tBkQTuSpnv79dh4I4g6GCOWFDI1Yv72bLpc7pQqm1QeUZC9pU0g63q2f
	 x1oyUzduIVpMXZvlTSqVbp2ow4KItuoe4YpIJRjuTqdziNFGFw9UujJDX42RWdHnI4
	 g1zlRaK7BGBMQG8p8U/zxT3TMY/20pnl7ViabuArwuCfyKbYyg+OINgDCue4kt704Z
	 tirzmWnqelDyABAMAZXTQ5EJZboyn1hJsWjrgqluFhfR6zsrQiL+2OwgjLi8mRVZ4Y
	 ykLblv6EwFzsg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Todd Freed <toddfreed@meta.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] ipv6: icmpv6: don't quote decrypted payload in icmpv6 errors
Date: Tue, 15 Dec 2026 15:14:01 -0500
Message-ID: <20261215201249.1796283-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121534-width-java-7d6c@gregkh>
References: <2026121534-width-java-7d6c@gregkh>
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

[ Upstream commit b9fe7a5d3164330caa2b43a12bb59771b147d1fb ]

An ICMPv6 error quotes as much of the invoking packet as fits in the
minimum IPv6 MTU. If the device had decrypted the packet (as indicated
by skb->decrypted), then the ICMPv6 error is sending part of it back out
onto the network in cleartext.

As in the previous patch for ICMP, don't send an error about a received
decrypted skb at all: PSP also encrypts the L4 header, and telling it
apart from kTLS Rx device offload would rely on SKB_EXT_PSP not being
lost on the way. Linux receivers would drop an error whose quote stops
before the L4 header anyway (icmpv6_notify()). This covers ip6tables
REJECT and nft reject in the ip6 and inet families; the netdev and
bridge families are left to the nf patch, as for ICMP.

On Tx, skb->decrypted is also set. An error about a locally originated
skb (skb_iif is 0) is sent in full as before, if its route goes to a
local address (RTF_LOCAL), like RTCF_LOCAL in the previous patch.

An error about a received decrypted skb is dropped before the rate
limit, so that it doesn't use up the peer's and the global ICMPv6
credit. The check of a locally originated skb needs the route of the
error, which is looked up after the rate limit.

Like the other cases where icmp6_send() doesn't reply, log the drop with
net_dbg_ratelimited().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261023234640.1459291-1-toddfreed%40meta.com
Suggested-by: Jakub Kicinski <kuba@kernel.org>
Suggested-by: Björn Töpel <bjorn@kernel.org>
Fixes: 784abe24c903 ("net: Add decrypted field to skb")
Cc: stable@vger.kernel.org
Signed-off-by: Todd Freed <toddfreed@meta.com>
Link: https://patch.msgid.link/20261124010601.3995693-6-toddfreed@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Replaced skb_is_decrypted(skb) calls with skb->decrypted checks guarded by CONFIG_TLS_DEVICE. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/icmp.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/net/ipv6/icmp.c b/net/ipv6/icmp.c
index 40b582ac7bda6..49b487fcf5b4c 100644
--- a/net/ipv6/icmp.c
+++ b/net/ipv6/icmp.c
@@ -589,6 +589,20 @@ void icmp6_send(struct sk_buff *skb, u8 type, u8 code, __u32 info,
 
 	np = inet6_sk(sk);
 
+#ifdef CONFIG_TLS_DEVICE
+	/* Don't send parts of a decrypted skb onto the network, see
+	 * __icmp_send(): no error about a received skb. Before the rate
+	 * limit, so that such an error costs no credit. The check of a
+	 * locally originated skb below needs the route of the error, which
+	 * is looked up after the rate limit.
+	 */
+	if (unlikely(skb->decrypted && skb->skb_iif)) {
+		net_dbg_ratelimited("%s: no reply to received decrypted packet [%pI6c > %pI6c]\n",
+				    __func__, &hdr->saddr, &hdr->daddr);
+		goto out_unlock;
+	}
+#endif
+
 	if (!icmpv6_xrlim_allow(sk, type, &fl6, apply_ratelimit))
 		goto out_unlock;
 
@@ -610,6 +624,19 @@ void icmp6_send(struct sk_buff *skb, u8 type, u8 code, __u32 info,
 	if (IS_ERR(dst))
 		goto out_unlock;
 
+#ifdef CONFIG_TLS_DEVICE
+	/* An error about a locally originated decrypted skb is sent only if
+	 * it is routed to a local address.
+	 */
+	if (unlikely(skb->decrypted) &&
+	    !(dst_rt6_info(dst)->rt6i_flags & RTF_LOCAL)) {
+		net_dbg_ratelimited("%s: no reply to locally originated decrypted packet [%pI6c > %pI6c]\n",
+				    __func__, &hdr->saddr, &hdr->daddr);
+		dst_release(dst);
+		goto out_unlock;
+	}
+#endif
+
 	ipc6.hlimit = ip6_sk_dst_hoplimit(np, &fl6, dst);
 
 	msg.skb = skb;
-- 
2.53.0

