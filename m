Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340448;
	b=Ws8zEmP2XEWiIJ3PLIZJV+M3A22cJOXT0lKFQ02v7SgKIkYPBinH+NBeBGb3f9WOBlnP
	 egOxvv3AHWTjBTRhNEhyIu5OkYfXCJSDwmQr9c11gETbJKE55p2VNcZGZ7Hmuu10doC6r
	 4hyovax255YzaN28IxFjBEGwOqKTLyQSh2v99Az+ZzAA6yvN/Kv+8p7qtj/v3eL8bTiwP
	 +qyxgfIniQT0bwEid2apo4O3LmoglJC0ilyd8FqVhyb+m2moHeDBYksunK7gEH2OhlsAb
	 VaEgK27kJATOYqQrXjJXcwD4a+Jsys0+f5DBQxPWfrzmXJfKlmR+QRBhyryljUIMNkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340448;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QvaDmhGzhoJyOYQ8wdkEgz+KAIKmPHQs253Mi/g6RuI=;
	b=fH6ZvlULc60VmEN2ukqeUrFAA19/R43ZMqRWqr9ByvH1SYj5YVk2ufqObetneWJRkHrj
	 Qcyg1uor9E0P9sCy0F0RWM61zXAZLqpSA9o0qJOilo+siD5Mv6hYxySGqamkd7HRFxkHE
	 MrVlqxxvmxRmi/CFi0epy6Fe3EzmKC68tITCOIyUsGS43Z+DlOBQmEagJHcd0BKjVuuhj
	 eTXuzoh9hWM/3qE2aZG8DXHsOA4lvQug6eLfhfeLd77VFQtyYGuEp9fzBF+/WelYjxejG
	 oM92jEEZkv2wEervknKPVEIYlXRt7SoO01Tsaacr4ep9PMk0jZNHQ0IUfzhI7B+yxjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="OqNkNx/k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B583A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OqNkNx/k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F00121F01565;
	Tue, 15 Dec 2026 13:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340448;
	bh=QvaDmhGzhoJyOYQ8wdkEgz+KAIKmPHQs253Mi/g6RuI=;
	h=Subject:To:Cc:From:Date;
	b=OqNkNx/kdIdBEgMUs0PFLogKngIq0WWcI5lLy37H0R2CnadVsydlO3V1oUq0oUC3r
	 a8msDb1h2ksFAVwU/r51zH5rvxz18RAz/l2jcqKFfPWXapV70oAjhp+sl62T33OcWI
	 A2yIiaPFLWLf+E0ar/QUZE1bdxXrOChY2vcDcyEA=
Subject: FAILED: patch "[PATCH] ipv6: don't send redirects for decrypted skbs" failed to apply to 6.6-stable tree
To: toddfreed@meta.com,sashiko-bot@kernel.org,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:08:54 +0100
Message-ID: <2026121554-motor-dreamboat-5a77@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 2cca0ee2bc1fab31f3bdc4f949660440ac044efc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121554-motor-dreamboat-5a77@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

