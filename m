Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228157;
	b=0NmZArrTJ5M0D4sCOfIzHLhi3QmRvbSt55uP7N2aAfV/liVeXsr1sg86971lnhys7ZuK
	 +LarWP7L9d1c/EzSqeyEnrZXobNRyVavT3tb8e68WuFGWAHobY/F1JrMJnTrNGEVUpphT
	 lAxBi/tldYy575QFVez9dcNC5hJSe4H8BdgrpBBwJ+cg/H6j14S/QJSa0FgYlNq1jt7dA
	 dzGdmbfndUrmOtgvwqvqGqDiFv+OaSWj32DyTgHYsqI9H3ZPTzPvX4E8qyeIc1R10S6JX
	 aP5cUtRhiMBSLU6tW31HUREhqNXdLP5N5GYYE7FgfAJ3Fquw1wRq2+YWHWqnvkfWHlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228157;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QmaRZ6tVvFLVJti1xXEs/f0IfUFBs0VSH7nkkJ8FBfk=;
	b=O1OlfS8W47RqAWYzJJQSWNTZEdXP/iMl0VgdQRo+nqEVnMT+vHyQewvZIo2zzGA84WBT
	 6ZXTay01NCC1xIUKpr0gcy2fTu5lKSzN96B8NfGWZMluvUR7MXiZ2zcXkHwJxCWsLzKwQ
	 BjLoDtuErZkzB81xTmVOua1Ijzj4p9lNiuZFUxWNXqpkruFA5FSzuO+A6/IDpQeErbja/
	 mvBSH1UXUVNz0jew35JFNhPY4TVZRmKxG53slYb4kj1QWkJtmYDKItk8qpV0NY8ZuzzLl
	 QNWKgcxPgsfj2AuKDo/oe0bvoTT0R8lQBBxuk/0TUMdWwDB2Qvcjr1Mag+YVQQ5Bitw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S0nahstt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97838606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S0nahstt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D75621F00896;
	Wed,  2 Dec 2026 16:15:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796228157;
	bh=QmaRZ6tVvFLVJti1xXEs/f0IfUFBs0VSH7nkkJ8FBfk=;
	h=Subject:To:Cc:From:Date;
	b=S0nahstthPpJug+cuGn7Lji0tJ0us6Z3asWo1xPBv0w4FvPMo1kybZeLUA6AIAXZ6
	 txFwNXZknuo3P89HnkLc+MOvyM1ETfilkKliIiBbu98Ym+rX4nm120IFoXPm6E0TdF
	 tp4MuKqPiFTb7urUDpxE+NfS66XezuYRv02mWqcw=
Subject: FAILED: patch "[PATCH] udp: use skb_set_transport_header_careful() in" failed to apply to 6.1-stable tree
To: edumazet@kernel.org,justin.iurman@gmail.com,pabeni@redhat.com,sbrivio@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 16:15:04 +0100
Message-ID: <2026120204-gullible-drank-ea34@gregkh>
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
git cherry-pick -x 02f578b736f1524ed73ef879fb1cf1ba4a875aa4
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120204-gullible-drank-ea34@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 02f578b736f1524ed73ef879fb1cf1ba4a875aa4 Mon Sep 17 00:00:00 2001
From: Eric Dumazet <edumazet@kernel.org>
Date: Fri, 13 Nov 2026 13:46:25 +0100
Subject: [PATCH] udp: use skb_set_transport_header_careful() in
 __udp6_lib_err_encap()

skb->transport_header is a 16-bit offset from skb->head, and U16_MAX is
reserved as the "not set" value. skb_set_transport_header() silently
truncates an offset that does not fit.

__udp6_lib_err_encap() stores @offset, computed by icmpv6_notify() from
the extension headers of the packet embedded in an ICMPv6 error. Should
the value be truncated, the tunnel encap_err_lookup() and err_handler()
callbacks would read the UDP header at the wrong place.

Since commit 3744b0964d52 ("ipv6: Implement limits on extension header
parsing") a single chain is bounded to IP6_MAX_EXT_HDRS_CNT headers
(24576 bytes), so this needs a large skb->data - skb->head on top of it,
for instance after several nested decapsulations, each of them possibly
pulling its own extension header chain, since @offset is relative to
the IPv6 header embedded in the ICMPv6 error. No reproducer was written,
this is hardening.

Use skb_set_transport_header_careful() and return an error if the
offset can not be stored, in which case udpv6_err() ignores the
ICMPv6 error. Do this before changing the network header, so that
nothing has to be restored on failure.

Fixes: a36e185e8c85 ("udp: Handle ICMP errors for tunnels with same destination port on both endpoints")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Stefano Brivio <sbrivio@redhat.com>
Link: https://patch.msgid.link/20261113124625.4010206-6-edumazet@kernel.org
Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

diff --git a/net/ipv6/udp.c b/net/ipv6/udp.c
index 9dcefa162522..a6886a0432f9 100644
--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -651,12 +651,13 @@ static struct sock *__udp6_lib_err_encap(struct net *net,
 	network_offset = skb_network_offset(skb);
 	transport_offset = skb_transport_offset(skb);
 
+	/* Transport header needs to point to the UDP header */
+	if (unlikely(!skb_set_transport_header_careful(skb, offset)))
+		return ERR_PTR(-EINVAL);
+
 	/* Network header needs to point to the outer IPv6 header inside ICMP */
 	skb_reset_network_header(skb);
 
-	/* Transport header needs to point to the UDP header */
-	skb_set_transport_header(skb, offset);
-
 	if (sk) {
 		up = udp_sk(sk);
 

