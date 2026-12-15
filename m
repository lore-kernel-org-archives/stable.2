Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340452;
	b=tSksRrrQZIvklZ7MdK+riYKVexeu0JqKgiGb4e13dJwqEl/r0hyraIp6Bhd0HFzDvjvo
	 Nxlqe6mteI0l2ouZOB8sgSDmdwp6dGmzW7P8jtq2HpH/QoZ3PJJApfyyq9kdm2gIYPHR4
	 9clCw4ivXfNoVQNhVOQcPlIWzAkr4HzCVnEbbzlXFlm59Ic1mKpWLOIuiPvTuqcsETcCK
	 1AVvgXhVI2t+9VyonWnG/FOSbpunp9qiSg6hIM2s/owtYhqIFwCK0zhTogPa9ZGUYmtSD
	 EKVtmC8tAbx3/qw+CQEgoSmFN3r/avNlNGPelfnuKC31kxa7onyB39ZyY4GRW40hH+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340452;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/JPea5JbUyCkIlOWBNcjVokMqA/3ITJ58wa6HK/c/8c=;
	b=j/RRmOS8qoFnGVkqrS4KZpxrwTAsMY6hbw/7bwbWo8ymxIvyedpjsJmzUg3oECsjEp28
	 INT36MClhmQxzIzQvoNq4RoTM/ysRG8qsLz6n6Yx9LebPoj9SWDqatlwYwbB34BKYm70m
	 TQOAAFfU6/w48v80EUtPdabZ69v7jy5KxQOFAHRbnlIzOf7yrFkI9r7/xVwBQKzs7e2AX
	 7s5wYbo/hXC+D7IYz6Ko3r5qDxhsv6CCyNzXoN6YRsWSYYLrBvNN46cFamBVdJDKjw6dT
	 lZ3SDZtas3IIBnsFPk/WqtE+70xybXn/pALV9rIp3i+go3M7tJ8k0CdAllnaBMzu5ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SjDbR7Vu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB62606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SjDbR7Vu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45E081F00936;
	Tue, 15 Dec 2026 13:14:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340451;
	bh=/JPea5JbUyCkIlOWBNcjVokMqA/3ITJ58wa6HK/c/8c=;
	h=Subject:To:Cc:From:Date;
	b=SjDbR7VuYyzmnfJMkziBUQGBBpqTl4bsLSAQI0wyRR7PLGPhfUPPgts8UL8VVFfCL
	 11kz1Sxs227f3pd3HF2iHYar4mfMnlEUlQWUOxUNQ0CWQJl9yqy6t8z/Zvt5IuB1E1
	 y/gnpcwa728U1Fii4nmjC/caegDIFZCKvCj/sPD0=
Subject: FAILED: patch "[PATCH] ipv6: don't send redirects for decrypted skbs" failed to apply to 6.1-stable tree
To: toddfreed@meta.com,sashiko-bot@kernel.org,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:08:55 +0100
Message-ID: <2026121555-backer-vest-ebf5@gregkh>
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
git cherry-pick -x 2cca0ee2bc1fab31f3bdc4f949660440ac044efc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121555-backer-vest-ebf5@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 2cca0ee2bc1fab31f3bdc4f949660440ac044efc Mon Sep 17 00:00:00 2001
From: Todd Freed <toddfreed@meta.com>
Date: Mon, 23 Nov 2026 17:05:58 -0800
Subject: [PATCH] ipv6: don't send redirects for decrypted skbs

When ip6_forward() forwards a packet back out of the interface it came
in on, it sends an NDISC Redirect to the packet's source. The Redirected
Header option quotes as much of the invoking packet as fits in the
minimum IPv6 MTU. If the device had decrypted the packet (as indicated
by skb->decrypted), the redirect sends part of it back out onto the
network in cleartext.

The redirect is built by ndisc_send_redirect(), not icmp6_send(), so the
previous patch for ICMPv6 errors doesn't cover it. On IPv4 the redirect
goes through __icmp_send(), which the patch for ICMP errors covers.

Both PSP and kTLS RX device offload can get a decrypted skb forwarded:

 - mlx5 decrypts PSP packets whatever their destination address. A PSP
   packet encrypted with the server's key but addressed to another host
   on the link, and routed via the server, is decrypted and forwarded.
 - kTLS RX device offload keeps decrypting a connection's packets after
   its local address is removed. With TCP early demux disabled
   (net.ipv4.ip_early_demux=0), they are then forwarded. With early
   demux, ip6_forward() drops them, as early demux attached the socket.

Note that the forwarded packet itself is dropped by
sk_validate_xmit_skb() because of skb->decrypted.

Reproduced with mlx5 (ConnectX-7), with a client C, a server S and a
peer P on the same link. On S, forwarding is enabled on the interface
only:

  sysctl -w net.ipv6.conf.eth0.force_forwarding=1

PSP:

 - C routes P's address via S:
     ip -6 route add P/128 via S dev eth0
 - C connects to a TCP server on P, with PSP on its socket using S's
   key.
 - S's device decrypts the segments C sends, and ip6_forward() routes
   them back out of eth0 towards P. S sends the redirect.

kTLS:

kTLS RX device offload only decrypts the flows of local kTLS sockets, so
the packets have to belong to a connection to S that is no longer
delivered locally:

 - S has a second address S2 on the prefix. C opens a kTLS connection
   to S2, with kTLS RX device offload on S.
 - S disables TCP early demux (net.ipv4.ip_early_demux=0), then removes
   S2 while C keeps sending.
 - S's device keeps decrypting the connection's records, S forwards them
   back out of eth0, and sends C redirects quoting them in cleartext.

With this patch, no redirect is sent for the decrypted packets (in both
cases), and packets which weren't decrypted still get one.

Don't send redirects for decrypted skbs, as for skbs decapsulated from
IPsec.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261117203137.804424-1-toddfreed%40meta.com
Fixes: 784abe24c903 ("net: Add decrypted field to skb")
Cc: stable@vger.kernel.org
Signed-off-by: Todd Freed <toddfreed@meta.com>
Link: https://patch.msgid.link/20261124010601.3995693-7-toddfreed@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>

diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 0236d9947eb7..55aacec894bd 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -619,9 +619,12 @@ int ip6_forward(struct sk_buff *skb)
 	/* IPv6 specs say nothing about it, but it is clear that we cannot
 	   send redirects to source routed frames.
 	   We don't send redirects to frames decapsulated from IPsec.
+	   Nor to frames decrypted by the device: the redirect would quote
+	   them in cleartext.
 	 */
 	if (IP6CB(skb)->iif == dev->ifindex &&
-	    opt->srcrt == 0 && !skb_sec_path(skb)) {
+	    opt->srcrt == 0 && !skb_sec_path(skb) &&
+	    !skb_is_decrypted(skb)) {
 		struct in6_addr *target = NULL;
 		struct inet_peer *peer;
 		struct rt6_info *rt;

