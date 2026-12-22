Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797976656;
	b=wl2eWm+A0LHeciouKlwLo3v1P9DyT6zpKye+HsSek6xR9u+u8TGrpfqIiFyTjDr/uklj
	 LBQJvYOOVDfIxLjpDB0+VcVYLTwm18qomcO6RLt1towcjn3lMMxX3FaTH5k9cNXnAhtHe
	 jHAm76dprB8l8kXFtcRXyPkyWgYb31hm1tpo5q/3kpHmDqRC0/fciIa9NRfjhrRXKtf+T
	 Omdu6dhP9E7idG4wOHUUEHFD1YIgbZxNhCq725JO6NpNQoWsE3GRKrp82Sace/qGu8/vS
	 5fCamPOHDLDlDzGHpJf6C3zYzLamHeukutWWSIx1K/3+aMB/pVIK3jfBHW25QBxun/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976656;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WkVGhu5wO9NrisqAZEuQvJw8PMcbF9TwZQQV7WrxbPw=;
	b=xs9qt6Zru8wjlSJ+0VTmqjmaZSetdDvnLzuYtOIT4JL5uYyLpWc875ZDWaOrCLjbnzY+
	 dD/4Drv8CazcHc/f8Oisw1g5uVSklYfGFpsTWTRmWuH3a5l4jB10sEJ99DG0okLxmNvAz
	 HGu5s22VlUApqxgr8wUupmMPn9r0ekOcZjI53OXMSa7qHlIWvctbwQiN8FrQhHP1FGFwJ
	 8cuQ6ac0QkMItdyg0h1zQ5rMF8xaxCQYN8GhI1efM7hyr1JO6CcloDyx0tT3WooFKKlcL
	 3EEErlwz3JUKm7Wz2BcHarxnn+PlVY9tUf5KTp/F+gqfRMoCmz1pBmGsfifK0LVbScg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOO7rkX7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44541606A31A;
	Tue, 22 Dec 2026 21:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOO7rkX7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797976655;
	b=HKHwDOCu6oTGqz2PDHy0bInfV2QZZNnmlnyvqJU0SZLxqqxG7/PoMs+Qo1kf4qewaMUV
	 Zr6V/zeYlLNs0t8ohy8fv/h2CejGnWSlTBZjYuC4m9jCcZ6h/BYa3rja7MjbgBq5d+GUc
	 GB7Yf6URZFNsDta9RTpIUNJRP464hxCnBi1kbiz0QlWuhBeAeRyOLvV5yxKUG+T2DLFaV
	 3iWffaDHZfaEG2WoJIzDkS0AQ2nZpcLKruwZHdykDtQSal/F4ddyiXiCaIuidCbtXwi7g
	 ANR/NNsV+7beWuyFArzjKwoDj0quD1wSzklyxo0rrjYxw/C4b22NLyKhPTYtHaMUZHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797976655;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WkVGhu5wO9NrisqAZEuQvJw8PMcbF9TwZQQV7WrxbPw=;
	b=aN/mV3brsns0G1aU+Y/nWz/I/iDIVpV/mF1d5xu8IsdcFjB9CVDf3sD+/L7/hn8gkfy3
	 YUig74gef5uqZyAbcmwlh9Fggk5cc8hf1ic9h7mALj9QmAEXw+xxilH71rdU0u7/UOMsN
	 n5/VgW89AwKRk0oPr80kNnJRopxarIv88lQWsZcsV40x0kMV+1i9wPz963Y0VLEXfvyj5
	 MBIL96/ghdCm4+PdfOAuI2xaS4+e7jcq5N8FvaRmgLq7/YJ0VSoRBlR8Wix8F4US3RNT8
	 ax7QwF81wgIvLXOU7yQIlBlE+bESpbjSkl+Ofr1nc1u4wVIz6ilgEWKJrkybNXv/tOQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C2E461F000D9;
	Tue, 22 Dec 2026 21:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797976655;
	bh=WkVGhu5wO9NrisqAZEuQvJw8PMcbF9TwZQQV7WrxbPw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=eOO7rkX7sL2X8+0CboLb2zDGcjGmWCPgHYhgrlk6I46sXqc97I8FySA5inkujeEuS
	 l/hlhHDc+UV20Mtg3jifge0dUE1NzkAUTrHlV3xIRb3mKBXSRIODOmPnp4qxmc3dTL
	 V7zJXCeKnV6V+EQ3bf5mmb5XKtL5axChqROr5oTjax07LIgs4ljilLfAnKkHXk+E4H
	 DS1ZWAGKGgaFkTDR1lnio6UGIkRq312AVeA4Wh33DVHQGxUpMM7bE7SGlz8fZilzFd
	 zpwecvgAZMPMfnVFGnm69dA4Ad3UvgWg3HsYS2bViDFBpgO7cvKlqFkLGAAdTfoiia
	 B7sMBYw9LdWew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 542E956B37;
	Tue, 22 Dec 2026 21:57:34 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Tue, 22 Dec 2026 21:57:32 +0000
Subject: [PATCH 5.10.y v2] tcp: ipv6: do not read ireq->pktopts from
 tcp_v6_send_synack()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-pktopts-5-10-y-v2-1-93531f46e8a5@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBREr0L+2jb9BSq48h6GBdSvFCIlbUEbw
 t0FXLucyZs3C3hyhjxckgUczcYbO2xBnhLQbT08iZn7lkEKqVCKko19sGPwLGcoWGQ6E6jPiI0
 qUthGo6OH+RzCG+QcBY9Q/Xo/NR3psNt2sjU+WBeP5xkP/t/JjAyZKlMSRY1KZHjt6hd5X78jO
 a4tn3qo1nX9Ajt3zLDOAAAA
X-Change-ID: 20261209-pktopts-5-10-y-c401c711b683
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, 
 Anvik Loitongbam <permissiontogallop@gmail.com>, 
 Yingjie Wang <x-professor@outlook.com>, 
 Jiayuan Chen <jiayuan.chen@linux.dev>, Neal Cardwell <ncardwell@google.com>, 
 Kuniyuki Iwashima <kuniyu@google.com>, Paolo Abeni <pabeni@redhat.com>, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797976654; l=6187;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=kIBvYPVq7yl1hKmH5gEgTLha0xgb2WjlCbZSUvC9hKE=;
 b=3S4olG69YGthQ/JBrC3OUmk0Nu9ueO4orktwx2ghf+yiAVu3GQcuUC5rUJ0yrYcID/h/IN2oj
 VgPPNw5YCT5CkcOxCn8qtyoaKFZWxPHcxPH4CDj6YLuoRCORTmYYTOP
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit 8e069fd3fd396b89af417e50b359bc9892dd41cd ]

When IPV6_FL_F_REFLECT is set on a listener, or the
net.ipv6.flowlabel_reflect sysctl has FLOWLABEL_REFLECT_ESTABLISHED,
tcp_v6_send_synack() reflects the flowlabel of the SYN packet,
reading it from the skb stored in ireq->pktopts.

Since commit 079096f103fa ("tcp/dccp: install syn_recv requests
into ehash table"), request sockets are processed without holding
the listener lock. A cpu can then process a retransmitted SYN for a
request socket, and send a SYNACK from tcp_check_req(), while another
cpu receives the ACK completing the 3WHS. tcp_v6_syn_recv_sock()
consumes ireq->pktopts when it wins the hashdance, and the first cpu
reads a freed skb:

  BUG: KASAN: slab-use-after-free in tcp_v6_send_synack (include/linux/skbuff.h:3152 include/linux/ipv6.h:110 net/ipv6/tcp_ipv6.c:582)
  Read of size 8 at addr ffff88802b08b608 by task poc-ipv6-pktopt/5076

  Call Trace:
   <IRQ>
   tcp_v6_send_synack (include/linux/skbuff.h:3152 include/linux/ipv6.h:110 net/ipv6/tcp_ipv6.c:582)
   tcp_rtx_synack (net/ipv4/tcp_output.c:4719)
   tcp_check_req (net/ipv4/tcp_minisocks.c:762)
   tcp_v6_rcv (net/ipv6/tcp_ipv6.c:1826)
   ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:479)
   ip6_input_finish (net/ipv6/ip6_input.c:534)
   ip6_input (include/linux/netfilter.h:325 include/linux/netfilter.h:319 net/ipv6/ip6_input.c:545)
   ipv6_rcv (include/net/dst.h:481 net/ipv6/ip6_input.c:119 include/linux/netfilter.h:325 include/linux/netfilter.h:319 net/ipv6/ip6_input.c:351)

  Freed by task 5074 on cpu 0 at 15.412249s:
   kmem_cache_free (include/linux/kasan.h:235 mm/slub.c:2780 mm/slub.c:6630 mm/slub.c:6757)
   tcp_v6_syn_recv_sock (net/ipv6/tcp_ipv6.c:1528)
   tcp_check_req (net/ipv4/tcp_minisocks.c:934)
   tcp_v6_rcv (net/ipv6/tcp_ipv6.c:1826)
   ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:479)
   ip6_input_finish (net/ipv6/ip6_input.c:534)

Request socket migration has the same issue: reqsk_migrate_reset()
transfers ireq->pktopts to the clone, which can be freed while
another cpu holding a reference on the old request socket is still
sending a SYNACK.

The SYNACK timer itself is not an issue, because
inet_csk_reqsk_queue_drop() calls timer_delete_sync().

Save the flowlabel of the SYN in the request socket instead, so that
tcp_v6_send_synack() no longer needs ireq->pktopts.

As a side effect, the flowlabel is also reflected for SYN packets
reusing a TIME_WAIT socket, as ireq->pktopts is not set in this case.

[ Adapted: 5.10.y tests np->repflow rather than
  inet6_test_bit(REPFLOW, sk), and struct tcp_request_sock has no TCP-AO
  members, so syn_flowlabel follows syn_tos. ]

Fixes: e994b2f0fb92 ("tcp: do not lock listener to process SYN packets")
Fixes: 079096f103fa ("tcp/dccp: install syn_recv requests into ehash table")
Fixes: c905dee62232 ("tcp: Migrate TCP_NEW_SYN_RECV requests at retransmitting SYN+ACKs.")
Reported-by: Anvik Loitongbam <permissiontogallop@gmail.com>
Reported-by: Yingjie Wang <x-professor@outlook.com>
Closes: https://lore.kernel.org/netdev/82c31e4d5043f3dbd11b44177cfba779d335aae3.1793599929.git.x-professor@outlook.com/
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Neal Cardwell <ncardwell@google.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261102075441.3771550-1-edumazet@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Notes for the stable maintainers (not for the commit):
- 8e069fd3fd39 has no Cc: stable. It is in 6.12.120, 6.18.66 and 7.3.7,
  but 5.10.y still reads ireq->pktopts in tcp_v6_send_synack(), and so
  do the other older stable trees. The change is the same as upstream; the
  only differences are np->repflow and the position of syn_flowlabel, as
  noted in the changelog.
- Compile-tested only on 5.10.276 (x86_64, W=1, no new warnings in the
  touched files). The same change was runtime-tested on 6.6.164, where an
  unpatched kernel hits the KASAN slab-use-after-free in
  tcp_v6_send_synack() and the patched one does not.
- Found and backported with AI assistance, per
  Documentation/process/coding-assistants.rst.
---
Changes in v2:
- Add the Signed-off-by of the submitter, which v1 was missing. No code changes.
- Link to v1: https://patch.msgid.link/20261209-pktopts-5-10-y-v1-1-693e08a16041@jamessawyer.co.uk
---
 include/linux/tcp.h | 3 +++
 net/ipv6/tcp_ipv6.c | 5 +++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/tcp.h b/include/linux/tcp.h
index 11a98144bda0..edecfc263ca6 100644
--- a/include/linux/tcp.h
+++ b/include/linux/tcp.h
@@ -135,6 +135,9 @@ struct tcp_request_sock {
 						  * after data-in-SYN.
 						  */
 	u8				syn_tos;
+#if IS_ENABLED(CONFIG_IPV6)
+	__be32				syn_flowlabel;
+#endif
 };
 
 static inline struct tcp_request_sock *tcp_rsk(const struct request_sock *req)
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 23310e6a0277..cef125993347 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -545,8 +545,8 @@ static int tcp_v6_send_synack(const struct sock *sk, struct dst_entry *dst,
 				    &ireq->ir_v6_rmt_addr);
 
 		fl6->daddr = ireq->ir_v6_rmt_addr;
-		if (np->repflow && ireq->pktopts)
-			fl6->flowlabel = ip6_flowlabel(ipv6_hdr(ireq->pktopts));
+		if (np->repflow)
+			fl6->flowlabel = tcp_rsk(req)->syn_flowlabel;
 
 		tclass = READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_reflect_tos) ?
 				(tcp_rsk(req)->syn_tos & ~INET_ECN_MASK) |
@@ -833,6 +833,7 @@ static void tcp_v6_init_req(struct request_sock *req,
 
 	ireq->ir_v6_rmt_addr = ipv6_hdr(skb)->saddr;
 	ireq->ir_v6_loc_addr = ipv6_hdr(skb)->daddr;
+	tcp_rsk(req)->syn_flowlabel = ip6_flowlabel(ipv6_hdr(skb));
 
 	/* So that link locals have meaning */
 	if ((!sk_listener->sk_bound_dev_if || l3_slave) &&

---
base-commit: 07cb8213d114e4f92a680fdc0c8466a7f4cb23e7
change-id: 20261209-pktopts-5-10-y-c401c711b683

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


