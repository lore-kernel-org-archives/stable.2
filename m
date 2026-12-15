Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366345;
	b=tM2m02EOuMnad2puKyUz5DACruUxXYbaHGZmD5icZTIVVJPXJn6VfmemgwcdxKldHuxJ
	 15Gq1UF2t7/5DnSNi7GNLoxHCDm1NLazgUkyQiEcW3+9BBDGJ1gNUkWJfcDoToFvM+WAn
	 VhomX+dv+U90kxNT2VwO0um/Sq+1e3xXDJxoZtO8AobXRxHMx9d9Q6hLUoWthoLzq/PRJ
	 PUJrCktXWK4HfM7gteWP0U7gAixoaPh2rlcMj7huSHa2tSbiYXa9N6PRWdIOqe7otzWJg
	 OJwodpG7BYLwncgeughptU7aFoYRE0G+sz8fU3SLQKO+K+0gTlnsBIb8zflrDOtJqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366345;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3mUaPf7AeI7/sPgo4ouNAIUdWe5ACHPIEQ9xOPLnsgw=;
	b=TBtao1MvrN0kyXPldcWMfI4ECdB9gz0qSSP1Rf4roREzqZEQ7i76Fg5KmunDQRxD0l1j
	 LpV9kbTBEAkK3kS1+UFyftwlyqS/oTGBmdU9vW9uyBwdPLf2gBtmVe5Fy0vNBHvVEUEDi
	 dqNdEPDnFiywVB21q7KO6jtX4L157Cjga7ECQYUBm0CsKqqjgAOOYT442Q4rIHnVgFRFO
	 vGlgUvScu2dbCqLLU+2rH1p1Hgbam6DKhVWB02u8jS6arxSzbcMyLEAAs2jPM5Guu1STn
	 WASSnTV2DStc+FyLLfukrp6hUXNyPoroKwKrCJcO/vqaY8eXET2FsVJWjFLfMRaXLjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuXenSQy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83291606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuXenSQy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 905AF1F01565;
	Tue, 15 Dec 2026 20:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366345;
	bh=3mUaPf7AeI7/sPgo4ouNAIUdWe5ACHPIEQ9xOPLnsgw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PuXenSQyHU48ZwSYH9ftrALMujhnYZMSGhK87ZObc+o3Spel3DCwxAzXs2Cq/xmbK
	 5ewe7/mcyBw3A4nTlhJ3+NFI2hy4TspNlxt7Hk0M6UeRHlBADuzHCWZrRPS1Bfw0Ts
	 bWUSU+0a9oH0NE5kqnDIf5Axk+CyRDcsBaJpLA8D4EvZUK7XfRMytP1PiGrUS30wJc
	 OZPwPhXNL66Fl80GtszaqiC0bZh22MNPQjPOkIRgVlokr/T2Kd6VEwyhyRjRLupnRH
	 wmsaF/f3VOUBggXhG/fdwL1c/yikUeOBA+IKnHpsY+tl3qmqzoFmQAYyPPkp1wQ8/1
	 jmr6+XikyjaCg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Todd Freed <toddfreed@meta.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ipv6: icmpv6: don't quote decrypted payload in icmpv6 errors
Date: Tue, 15 Dec 2026 15:25:43 -0500
Message-ID: <20261215202504.1893712-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121534-sniff-cross-de92@gregkh>
References: <2026121534-sniff-cross-de92@gregkh>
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
[ sashal: Replaced skb_is_decrypted() with skb->decrypted under CONFIG_TLS_DEVICE and redirected out_unlock jumps to out or out_dst_release. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/icmp.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/net/ipv6/icmp.c b/net/ipv6/icmp.c
index f0aecbaeadd2e..d37c0b20e2589 100644
--- a/net/ipv6/icmp.c
+++ b/net/ipv6/icmp.c
@@ -585,6 +585,19 @@ void icmp6_send(struct sk_buff *skb, u8 type, u8 code, __u32 info,
 
 	np = inet6_sk(sk);
 
+#ifdef CONFIG_TLS_DEVICE
+	/* Don't send parts of a decrypted skb onto the network. Drop errors
+	 * about received skbs before the rate limit so they cost no credit.
+	 * The check of a locally originated skb below needs the route of the
+	 * error, which is looked up after the rate limit.
+	 */
+	if (unlikely(skb->decrypted && skb->skb_iif)) {
+		net_dbg_ratelimited("%s: no reply to received decrypted packet [%pI6c > %pI6c]\n",
+				    __func__, &hdr->saddr, &hdr->daddr);
+		goto out;
+	}
+#endif
+
 	if (!icmpv6_xrlim_allow(sk, type, &fl6, apply_ratelimit))
 		goto out;
 
@@ -606,6 +619,18 @@ void icmp6_send(struct sk_buff *skb, u8 type, u8 code, __u32 info,
 	if (IS_ERR(dst))
 		goto out;
 
+#ifdef CONFIG_TLS_DEVICE
+	/* An error about a locally originated decrypted skb is sent only if
+	 * it is routed to a local address.
+	 */
+	if (unlikely(skb->decrypted) &&
+	    !(dst_rt6_info(dst)->rt6i_flags & RTF_LOCAL)) {
+		net_dbg_ratelimited("%s: no reply to locally originated decrypted packet [%pI6c > %pI6c]\n",
+				    __func__, &hdr->saddr, &hdr->daddr);
+		goto out_dst_release;
+	}
+#endif
+
 	ipc6.hlimit = ip6_sk_dst_hoplimit(np, &fl6, dst);
 
 	msg.skb = skb;
-- 
2.53.0

