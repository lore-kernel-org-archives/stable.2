Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341810;
	b=UELge+By1hZPcuaw7WGMKHl/KiWgJV6QNi1Ercw1XCIPmbEIkmhFFgJ8Y80LJzrfqsYy
	 SOal5vZEUV2UfAXNeMwJUqJ1U9EPo6vaqD6XQEOmn7ro3D3Ezjo8v1o5eR6X9QKx2+RSe
	 dFZheU9y393LukQQV9WBx2KxA906ZFs7ABD4Xi5RAZaDkfvH7nwP0j3J4fsjXhNIvOGYd
	 qLgIE3sdh4egw2SpaOGSpV8nW47zpCFeGgUuRUKnVMNyYQK+gbUgWkQheX0qccRu7rb4q
	 SWdtiZB+73pZ/OpP2oZLZ0iseVswpe/8qB++AkZ8848seD2ZZmfIZCPFlCgopf5Dn4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341810;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zkdYkr438LhkW3C9pZYxJl26xxz635m5q6pvUZIhSOo=;
	b=26VodNr+dFwNN89U+TYydeYHm6Xcs/YXuS1XTi3BOBPSdtR5Vv+itTUKb0S9F/WlY1yO
	 lGE+5Bm7FpRpszyPYtq9GXDkKyMiHsMsq0D0IrqneYA9zuNszRK/ctW1pdxRHRqbuD9y3
	 qxrdYejIzGP56wmNkX62fGzs3sRpTOu3fHfZzObWzmwan2koIipF4BRLxxqKmRK40y9oE
	 A7HLsL2gJ8Ncvm1Ic8caDqHWug4DULspAL39RT1aNMlWrMZiIjDSVo+SzL++sItkU23Cu
	 3g2iwA1FoIEeNY9riwrfn+Mi3P1+NaXRJWFM1FjAMzOCy8rys4mWD90U8vBVKZuR+BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pVPXIsNZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACBC606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pVPXIsNZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0FAC1F00936;
	Tue, 15 Dec 2026 13:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797341810;
	bh=zkdYkr438LhkW3C9pZYxJl26xxz635m5q6pvUZIhSOo=;
	h=Subject:To:Cc:From:Date;
	b=pVPXIsNZ9A/tlHw8WqPDiSBwYSDyIR4IC8oGiaKph1FubrJwLlTSuA3WtPvwVfNUo
	 Mw6HtGk27GiRVGn/k9ythqC5Xs1UbS7ZYqyyuqnWkxFJjG+AVGYSXkPhsHFlOgzipD
	 DBK/u2SYRSsyu2/lKHMF3aAL4FAbMg9qnjRSy4YY=
Subject: FAILED: patch "[PATCH] ipv6: icmpv6: don't quote decrypted payload in icmpv6 errors" failed to apply to 6.1-stable tree
To: toddfreed@meta.com,bjorn@kernel.org,kuba@kernel.org,sashiko-bot@kernel.org,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:30:34 +0100
Message-ID: <2026121534-sniff-cross-de92@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x b9fe7a5d3164330caa2b43a12bb59771b147d1fb
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121534-sniff-cross-de92@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b9fe7a5d3164330caa2b43a12bb59771b147d1fb Mon Sep 17 00:00:00 2001
From: Todd Freed <toddfreed@meta.com>
Date: Mon, 23 Nov 2026 17:05:57 -0800
Subject: [PATCH] ipv6: icmpv6: don't quote decrypted payload in icmpv6 errors
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

diff --git a/net/ipv6/icmp.c b/net/ipv6/icmp.c
index d8203ebad882..9fe95a4774fc 100644
--- a/net/ipv6/icmp.c
+++ b/net/ipv6/icmp.c
@@ -778,6 +778,18 @@ void icmp6_send(struct sk_buff *skb, u8 type, u8 code, __u32 info,
 
 	np = inet6_sk(sk);
 
+	/* Don't send parts of a decrypted skb onto the network, see
+	 * __icmp_send(): no error about a received skb. Before the rate
+	 * limit, so that such an error costs no credit. The check of a
+	 * locally originated skb below needs the route of the error, which
+	 * is looked up after the rate limit.
+	 */
+	if (unlikely(skb_is_decrypted(skb) && skb->skb_iif)) {
+		net_dbg_ratelimited("%s: no reply to received decrypted packet [%pI6c > %pI6c]\n",
+				    __func__, &hdr->saddr, &hdr->daddr);
+		goto out_unlock;
+	}
+
 	if (!icmpv6_xrlim_allow(sk, type, &fl6, apply_ratelimit))
 		goto out_unlock;
 
@@ -799,6 +811,17 @@ void icmp6_send(struct sk_buff *skb, u8 type, u8 code, __u32 info,
 	if (IS_ERR(dst))
 		goto out_unlock;
 
+	/* An error about a locally originated decrypted skb is sent only if
+	 * it is routed to a local address.
+	 */
+	if (unlikely(skb_is_decrypted(skb)) &&
+	    !(dst_rt6_info(dst)->rt6i_flags & RTF_LOCAL)) {
+		net_dbg_ratelimited("%s: no reply to locally originated decrypted packet [%pI6c > %pI6c]\n",
+				    __func__, &hdr->saddr, &hdr->daddr);
+		dst_release(dst);
+		goto out_unlock;
+	}
+
 	ipc6.hlimit = ip6_sk_dst_hoplimit(np, &fl6, dst);
 
 	msg.skb = skb;

