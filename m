Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340455;
	b=DJI1c7BjKdPE3zYr0B6R4MXMbuTb6jW6gQocBjx8vEI3TsuSsINJBVC7H3t7KeZTFJYJ
	 ZvVxjFb5Ooq5i3hWZhzUD4b0Wg+tGxViMfi0epwg/+tp6gTQ1LdFv+y8l4c+wZSmfl7EU
	 4V0PP5hV8cOqwVtfEdQwKb8h8jLqRc8RTONBZZnUHR/DWerRGrlnLveQlysAruuG6kmZI
	 acfkbRJo3O3qo5OvBFORJqOCCQNyO/V7LdFfL39IFgswloIbnPnUk59l9ntrGxCYNGRut
	 54hlTZ3pdUukO36PeUqJLAr6jikaiYzwqfW2oGTyPNYspFn6mayk/hFyv1gh4nVAjTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340455;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ug2iWNz7TKoJjHq/QAKYiWLq0caOXg/ElMgYDL3PQfY=;
	b=OkPTIlH5kxXYCCqv4Wfvek8FQZd+8Jw73Lu3oX5t/J84NYJE8Xf3Txuzj/ya4Zd+e4TU
	 UuzfJcrc/s7cn1ghs2CszhMq3rA71ADUBIncKM0ZPmb0APczKxyKAdJjBTIzKvcq1EzEf
	 jscAr4eLUBx4htG1mHYLiu6r7bM4eqriVu1Zww6Zb/Oz09cMdkmmjWaCdan3fQ1qfmXdv
	 UYD8wJUDZsMlEWFflaMg1h83hhIVdPdBmd3n9WPO0QZ1b3XkOrLsJsqGDqPZnvLhZP7sX
	 r/dH49j347sM9BL+Ay/7P+FaG1vZutNyyVPjxL+gM/2Vr2/zMBsiRPfqKzkHgp49Osw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xe+ENzT5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A98D606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xe+ENzT5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941421F00936;
	Tue, 15 Dec 2026 13:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340455;
	bh=ug2iWNz7TKoJjHq/QAKYiWLq0caOXg/ElMgYDL3PQfY=;
	h=Subject:To:Cc:From:Date;
	b=xe+ENzT5z8PEk/qPtaOb4XToZmgFzN9O4T/PDYSHP9SD6DOitXak+1VGIPVuBZT7w
	 JspcSSupcM9IRzqpWsfUS+vwO8Cf1m8bRLMPSEvYrGfAieP9AqRaROYWlMYM4Y66w9
	 GgWkThx8YLH4RvPAHyoJXJySQFTJm0Fw5vDQjmxw=
Subject: FAILED: patch "[PATCH] psp: don't encapsulate ipv6 packets with extension headers" failed to apply to 6.18-stable tree
To: toddfreed@meta.com,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:09:10 +0100
Message-ID: <2026121510-unsent-humility-01c3@gregkh>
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
git cherry-pick -x ad1ce01d218acbf1fea40c8d5e4abf6f2f57c452
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121510-unsent-humility-01c3@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ad1ce01d218acbf1fea40c8d5e4abf6f2f57c452 Mon Sep 17 00:00:00 2001
From: Todd Freed <toddfreed@meta.com>
Date: Mon, 23 Nov 2026 17:05:54 -0800
Subject: [PATCH] psp: don't encapsulate ipv6 packets with extension headers

psp_dev_encapsulate() inserts the UDP+PSP headers at the transport
header, rewrites the protocol of the fixed IP header to UDP, and writes
TCP as the PSP next header. So TCP must directly follow the fixed
header.

If the packet is an IPv6 packet with extension headers, UDP+PSP is
placed after them, but the next header indicating the L4 protocol is on
the last extension header in the chain, not in the fixed header.
Therefore this produces a malformed packet.

In addition to being malformed, with mlx5 this kind of packet goes out
unencrypted. Since the Tx association encodes intent to send encrypted
packets, drop such packets instead.

A PSP TCP socket emits such packets if certain socket options are set on
it (e.g. IPV6_DSTOPTS). Refusing the combination of such socket options
with a PSP association would be helpful but is not implemented here.
Since extension headers can also come from a route, the datapath check
is needed anyway.

The check also covers IPv4: the L4 protocol must be TCP, and the
transport header must follow the IP header and its options. Packets of
a PSP TCP socket always pass it.

Fixes: fc724515741a ("psp: provide encapsulation helper for drivers")
Cc: stable@vger.kernel.org
Signed-off-by: Todd Freed <toddfreed@meta.com>
Link: https://patch.msgid.link/20261124010601.3995693-3-toddfreed@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>

diff --git a/net/psp/psp_main.c b/net/psp/psp_main.c
index 273b010d2355..c071f507261b 100644
--- a/net/psp/psp_main.c
+++ b/net/psp/psp_main.c
@@ -245,6 +245,24 @@ static void psp_write_headers(struct net *net, struct sk_buff *skb, __be32 spi,
 	memset(&psph->iv, 0, sizeof(psph->iv));
 }
 
+/* UDP+PSP goes in at the transport header, the protocol of the fixed IP
+ * header becomes UDP, and TCP the PSP next header: TCP must directly follow
+ * the fixed header. It doesn't with IPv6 extension headers, whose last one
+ * holds the L4 protocol.
+ */
+static bool psp_dev_encap_ok(const struct sk_buff *skb)
+{
+	u32 network_len = skb_network_header_len(skb);
+
+	if (skb->protocol == htons(ETH_P_IP))
+		return ip_hdr(skb)->protocol == IPPROTO_TCP &&
+		       network_len == ip_hdrlen(skb);
+	if (skb->protocol == htons(ETH_P_IPV6))
+		return ipv6_hdr(skb)->nexthdr == IPPROTO_TCP &&
+		       network_len == sizeof(struct ipv6hdr);
+	return false;
+}
+
 /* Encapsulate a TCP packet with PSP by adding the UDP+PSP headers and filling
  * them in.
  */
@@ -255,8 +273,7 @@ bool psp_dev_encapsulate(struct net *net, struct sk_buff *skb, __be32 spi,
 	u32 ethr_len = skb_mac_header_len(skb);
 	u32 bufflen = ethr_len + network_len;
 
-	if (skb->protocol != htons(ETH_P_IP) &&
-	    skb->protocol != htons(ETH_P_IPV6))
+	if (!psp_dev_encap_ok(skb))
 		return false;
 
 	if (skb_cow_head(skb, PSP_ENCAP_HLEN))

