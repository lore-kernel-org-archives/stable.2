Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341816;
	b=DBwd3tPfn+avunY2ObhoYWPaoauy24h7VOe/moKFK8kKtDCiycsqWgqyLCjKinV+Z6Y7
	 RvIiuxkpSZFpbsxCEUV2XLtczp1khVz3DgOoaojca5ypWW6PX6AwDeUFH4H5xDALXSHzz
	 0wPDeQHg9pzZgFC4aeRsKPvqj1oD/foIG8wSxf40/3ZaT/d7snz9juEjuYMHn7YBzrSED
	 iCSe+sjB7IO2jCP9znh72N+v4uS/ga17LD4nykkXWGU3dxAOxIblzMoeb/X4Foez4kBhF
	 ajJkWiyq9ZjmW4Tclwd8VPwFEr9nz0KchzpmZWmNZbHhVUtq0tRdrbtqcp9Z8hzk8hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341816;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ltaTdZUGx+VNGkdHbSR3F/69AMCiHp24IzJZ0j6h5Co=;
	b=y5SN30fq7xlvMv7e1ZGOMKGPMyqGGk7wnQIrMazC/SDYv4jzZyF9CuXWec5nd4Q6b4ah
	 qyWMNIHiLT60XrJ8g6WXfmJtQO1IRNGAbHcarFBayMR7x4UW1ei2MC6gwT1jm0FIOPu/+
	 FOnIImDq0fFg3ypJAqvkCI05ZHfTr6ADZipCCjg10+Zsx+LZXdfgfjxSjERqHMRCgD8Ej
	 BikampKIgCofSZz4/f/y5snOc/3mYTfcz+Wg9vkqm8D2sqenrVPvEmTpy6pQc48MtJYWy
	 HtisY4DA+FbSOALH+lMRh113TOOkkyWrfSAvFe6ynrcAtHv8Z8OufRqLMSkpewCDQjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Rf/qTTQ8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002D9606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rf/qTTQ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 552961F00936;
	Tue, 15 Dec 2026 13:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797341815;
	bh=ltaTdZUGx+VNGkdHbSR3F/69AMCiHp24IzJZ0j6h5Co=;
	h=Subject:To:Cc:From:Date;
	b=Rf/qTTQ8AKg3wyaDN36ug8zjRhp8jlgC74MgQ8eFdFbJ7F/CV/OqIVV9Vkxy1nz39
	 e3Gfx+Qr+56wmxZsB2Xk4OjK8WvXAaorTp07R5oz4gogJct0QiamOKUea3dmYIxmK/
	 L6J5TtD8t4zEBvnoAAG+CyMC6SkNj8ZmcOly5Tbw=
Subject: FAILED: patch "[PATCH] ipv4: icmp: don't quote decrypted payload in icmp errors" failed to apply to 6.1-stable tree
To: toddfreed@meta.com,bjorn@kernel.org,kuba@kernel.org,sashiko-bot@kernel.org,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:31:28 +0100
Message-ID: <2026121528-agnostic-washhouse-6db3@gregkh>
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
git cherry-pick -x 098c4ae912cd1e6fcb10d3df4cfd685272ffad6a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121528-agnostic-washhouse-6db3@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 098c4ae912cd1e6fcb10d3df4cfd685272ffad6a Mon Sep 17 00:00:00 2001
From: Todd Freed <toddfreed@meta.com>
Date: Mon, 23 Nov 2026 17:05:56 -0800
Subject: [PATCH] ipv4: icmp: don't quote decrypted payload in icmp errors
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

diff --git a/net/ipv4/icmp.c b/net/ipv4/icmp.c
index 90c0e22c29be..e11008aa4cec 100644
--- a/net/ipv4/icmp.c
+++ b/net/ipv4/icmp.c
@@ -979,6 +979,18 @@ void __icmp_send(struct sk_buff *skb_in, int type, int code, __be32 info,
 	if (rt->rt_flags & (RTCF_BROADCAST | RTCF_MULTICAST))
 		goto ende;
 
+	/* Don't send parts of a decrypted skb onto the network. A received skb
+	 * was decrypted by the device, and the transport header may have been
+	 * encrypted. The different offloads can't be distinguished in all cases
+	 * so simply don't send the error.
+	 *
+	 * A locally originated skb to be encrypted may be quoted if its source
+	 * address (target of the error) is local.
+	 */
+	if (unlikely(skb_is_decrypted(skb_in)) &&
+	    (skb_in->skb_iif || !(rt->rt_flags & RTCF_LOCAL)))
+		goto ende;
+
 	/* peer icmp_ratelimit */
 	if (!icmpv4_xrlim_allow(net, rt, &fl4, type, code, apply_ratelimit))
 		goto ende;

