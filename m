Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796836948;
	b=mJOKiviX3o2liobY/G93x1fcKuz8UW2e36xmCEwtBz4+GAZHgmlftPmSJz6oT48LvZ/J
	 N6oYKdiE3acdqQ0EeWnqAm8xLMAuQCpw9S6ybU/j/CED5LKPQ0DQto8NFmBZv5+NItNQJ
	 gz81Y+oCGGBI4yxgkjrLTP098YrueTQINXtUcInd84a7eD/rA/XZEC/bVlmIOenlcjXVj
	 yYIBnq9y7UUP6s7ZvoKXHeUaXjAgqhX2giucUwv2InCW/X4U/wyuM+xNlBrEWyeuMyX9a
	 9ZQHyvgJKhHsOXWFEMzSfCtgVc6TRSgPPJzkR8yZuy4NQKFgaXajPJhHVQBO7xEhQ5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836948;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=TZ3SvF7Sbr8/G9a7b+qs76Nrbq8OispQSyayE2+ABQc=;
	b=XlFpwvTGa91Z5gHt8A3gkCslsNa99y/3GqJX51LhE5aUt7MMxkisX67HVU0uDY1Lqn+5
	 g6n1axBm4RpRGiK/OmknMGeKKIEUBFzn8N6SEWjJOXcC0bR4e9oNLINlIE3j2TL7d08ch
	 k9/U3Ci3HLX8POz8neqQkbz2BLMf3BpUEfCcVIM7x7QxGipKNxPWn2tZGZHYjrYCAKVLv
	 wV9J4vG9N724pgyRmov+4eSx2OEfHHXy1T44OYt1rQOJkqSiaKJowdhnbUwrJ4GsmhqP7
	 lPvkFxDwaVIkPCyMltvSUIehDc8uh65H+LgvbL2KC3dlGxlvaT/HJe2T2xxdvuFVDdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M435mbU7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9418D606A330;
	Wed,  9 Dec 2026 17:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M435mbU7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796836948;
	b=m8ogPrwhFJhAEQFrSPsCFCOij7Qpx/aV0UjEO7VO5OudcEj1xSxn0mdSeM4lV4FJuZun
	 C/mpjvPgYF2Bzk5Cho29EMscuP6jRFYlDXS5r0ipxro5AAZCJH5E/hz1CUTy4jtgYCzWK
	 CNjFYIJUFCOGQsQ4fgkb3cRYndU3sozcUYtRhLk2o0bcgKf4jwTLdi4m310eZT1ocdL5K
	 3rNd/iaCj0V9olJ+LKK0GYunVd8FwWfu9AjQkk55vIXQUAPwVprtSl91PZGApuZSyjjeK
	 Nvq0a0CnmYfKwuy9jkomNzunTMJIvPIlnevOb3+bPrUsuNeAvqysXr8rpmDpROArxOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796836948;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=TZ3SvF7Sbr8/G9a7b+qs76Nrbq8OispQSyayE2+ABQc=;
	b=UUfDn8Zc4COuWfUKOjzpYKyRkyTI8BIllH6dUMX2shCobF9HC1SGBqVzS/XJh9WpoRwB
	 yK2TgFCFASOiir+fXpkxk8b6i86MwPpoIWY7d0Z+DfcngHjJAYGqeAv3QqYIz9cB2YCdq
	 ecj2B0OONmZXFOrEac+j6pNeP+TsGCf32JWpT95YIN2vZaJWy+0ExZ7AkZ9z5snBzFfQL
	 g7pNnlBP+mjfssPsNMqiaES/8jU8ow5JtJWnfXC04DxhBd+wYTmyHREFg3bl86mTvuwX1
	 V/iNkikLEwrR/WanKDgikMGm4MOLF3cU0Eu4A056XTm7MXhhjDKXOFmmmnPIQu8oo7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 431FE1F0092B;
	Wed,  9 Dec 2026 17:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836948;
	bh=TZ3SvF7Sbr8/G9a7b+qs76Nrbq8OispQSyayE2+ABQc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=M435mbU7U0AXfiz0Oa84MYFWz0D9Q2mj/kVreLKoLarCaDLtAu19GLN3PP3n4NxXc
	 57Lp59QqGAZ/mjqgqk+UBjjd6EDtlJHVTmgr4eAk7Eh2g9QEQlUoYY7ieWsxU9J7O4
	 Oid7TChubf9n7IG0W+aKLCgugNCZl3pW43SX3rcZLJ/PhuGJoGXOVlrQzyLWKTiIUH
	 dd4MTKgQw/UtWMpnkthRWekOBfPqiZjxxQEJQnQH4scpdOchw14qfrgZKpKK+9tTGx
	 fCUdmM2pTsjj5fZZYDrDo1tkU5NOLg9DMQTdE2GmL0mgw+bNnW1nNeh87ArmnZ5IXg
	 apPAaE/QUoDnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E3D351A99;
	Wed,  9 Dec 2026 17:22:26 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 09 Dec 2026 17:22:24 +0000
Subject: [PATCH 6.6.y] tcp: ipv6: do not read ireq->pktopts from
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
Message-Id: <20261209-pktopts-6-6-y-v1-1-a638fd058863@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMBAEf6XssynpIQf1V8SHml70FNqQi2Ip/
 fdGZZ9mYWaFSVYxnJoVWd5qOk8VukODcB+mmzgdK4M8cUe+d+lZ5lTMcd3iBvLHQLH3whHVSVm
 ifn69M7jldsHlf9vr+pBQvi1s2w74XCEUeAAAAA==
X-Change-ID: 20261209-pktopts-6-6-y-a204c2f90e6f
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, 
 Anvik Loitongbam <permissiontogallop@gmail.com>, 
 Yingjie Wang <x-professor@outlook.com>, 
 Jiayuan Chen <jiayuan.chen@linux.dev>, Neal Cardwell <ncardwell@google.com>, 
 Kuniyuki Iwashima <kuniyu@google.com>, Paolo Abeni <pabeni@redhat.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796836946; l=6333;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=Rcj06ycu/rqpIqWcS/IYcCraf0UvTB3laHowWqqQ/cc=;
 b=OD8zqSHLZVbTNIkSW7qzwnN/7yXMrky//UJ8/dTpAduZxzh4bG1gWvYZgtlG1/gp5LzK3rVc2
 P/a2gMzOHlRCY/PSyblMPDl9jcVpPg2RshgafkmQKcUilmPxxfGgBiK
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

[ Adapted: 6.6.y tests np->repflow rather than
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
---
Notes for the stable maintainers (not for the commit):
- 8e069fd3fd39 has no Cc: stable. It is in 6.12.120, 6.18.66 and 7.3.7,
  but 6.6.y still reads ireq->pktopts in tcp_v6_send_synack(), and so
  do the other older stable trees. The change is the same as upstream; the
  only differences are np->repflow and the position of syn_flowlabel, as
  noted in the changelog.
- Tested on 6.6.164 x86_64 (QEMU/KVM, KASAN) with
  net.ipv6.flowlabel_reflect=1 and a local harness that races a
  retransmitted SYN against the final ACK over tun. The unpatched kernel
  reported a KASAN slab-use-after-free in tcp_v6_send_synack() once in
  200,000 attempts and the patched kernel none in 200,000. With a
  diagnostic-only delay before the read, the unpatched kernel hits it on
  the first attempt and the patched one stays clean for 20,000 attempts.
  Without KASAN the stale read is silent by default; with init_on_free=1
  it is a NULL pointer dereference ending in "Fatal exception in
  interrupt". W=1 build of tcp_ipv6.o is clean.
- Found and backported with AI assistance, per
  Documentation/process/coding-assistants.rst.
---
 include/linux/tcp.h | 3 +++
 net/ipv6/tcp_ipv6.c | 5 +++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/tcp.h b/include/linux/tcp.h
index e51ffc5c5de7..f5e40c682f32 100644
--- a/include/linux/tcp.h
+++ b/include/linux/tcp.h
@@ -165,6 +165,9 @@ struct tcp_request_sock {
 						  * after data-in-SYN.
 						  */
 	u8				syn_tos;
+#if IS_ENABLED(CONFIG_IPV6)
+	__be32				syn_flowlabel;
+#endif
 };
 
 static inline struct tcp_request_sock *tcp_rsk(const struct request_sock *req)
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 5c7a992f291c..de726ad98d1d 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -541,8 +541,8 @@ static int tcp_v6_send_synack(const struct sock *sk, struct dst_entry *dst,
 				    &ireq->ir_v6_rmt_addr);
 
 		fl6->daddr = ireq->ir_v6_rmt_addr;
-		if (np->repflow && ireq->pktopts)
-			fl6->flowlabel = ip6_flowlabel(ipv6_hdr(ireq->pktopts));
+		if (np->repflow)
+			fl6->flowlabel = tcp_rsk(req)->syn_flowlabel;
 
 		tclass = READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_reflect_tos) ?
 				(tcp_rsk(req)->syn_tos & ~INET_ECN_MASK) |
@@ -774,6 +774,7 @@ static void tcp_v6_init_req(struct request_sock *req,
 
 	ireq->ir_v6_rmt_addr = ipv6_hdr(skb)->saddr;
 	ireq->ir_v6_loc_addr = ipv6_hdr(skb)->daddr;
+	tcp_rsk(req)->syn_flowlabel = ip6_flowlabel(ipv6_hdr(skb));
 
 	/* So that link locals have meaning */
 	if ((!sk_listener->sk_bound_dev_if || l3_slave) &&

---
base-commit: 5988c32aec6c8c13172e7cbec889a6f68e1baf6c
change-id: 20261209-pktopts-6-6-y-a204c2f90e6f

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


