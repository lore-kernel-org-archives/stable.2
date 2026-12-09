Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796836970;
	b=y8OrIDxMhM78rVhYmS/JOqz1fRLNwveBn5xU/TTjwZNo5XN9huxtcT31yNLpEL7TY+Z3
	 Yw/UO47nHKDhoXoEBZRNmZT6/AfvyHlMw+3khcP5wDTNnJxZVgGmDL0+uT20uH5RkoZlr
	 qjxX5FP23PVdZqlz4TZAND4fYADXRSJmhu9ZSGC+sYbZhippXpg6mujYntrpc97ovCq6b
	 Oy7UIfI51VDJZ+c66JZNW14JQIWAtbMPWsXr47qcfzc40lIc4WaLtCPFQnKscZWgtilaD
	 0AGqxFoHm4FHjOvRU9TJLKjyG1fWDOSVEcZVKmsJDZU3jMPws/hZ5DdlKdyp1Z/0xfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836970;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ZmQIOWgfaCVOc722pjnPdCsPKDgGQeah5tlrdSdNc0A=;
	b=vZnNRcKza2o+KS2iu0gCHLY7BTSbNIwrw0Je1S8jrwz4wTvZ2EyGcCyzTtszSNErigUf
	 2U2YPRPfrkpQje3/su3Kyw6ihfbWRqUEvlbzy2ng/ZRnEuXu6NMKS3q1nHnTPHyerkkdS
	 MpG8/Cwb3e+7KeAgP9etwShtb0ko+NXkOHmJviiIGJHYgpltU7nLwSV8XXUZCpYP6R7JS
	 zqsPuDtat2k8LQDTbgLEAlsaGWyzu4r/Ep3N5T9wkwqHo2Iwt48A86nay2FhDGR3lIx9T
	 VOkzcqPbfYbJORLp08+7RGrn0OboC8+ncchiE3BDn4NOSYk6veDDItcdukpr4W4Rcvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gL0k8wcW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B89D606A339;
	Wed,  9 Dec 2026 17:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gL0k8wcW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796836969;
	b=aAs9fCkHevxMBNA4iLfx+Z5P9z3CwRHarZ3Q2lKc2IPOmliTKkIFnMw4AJDfYlnNteOD
	 wiGCxu/wG+yniJDihKDsaE1/a94z4GvDy79V8VYpbj9LwrEexmc42MYdSNwO/2/Iv1qel
	 8g9hP3YJqfOUBzwYmZdwuP6DcD6YlLoscno0Uj/O0UiQYxLD8I9ohdTjkc3gUqDfkGYN7
	 QKu1a02JrnhfjdP16hbCoO6Usq9KGnI7bc08BcKxxkTWLKr0/dlNOZGfhFNX2M1KDQd6e
	 CtlVjqtYjZR/OsQw38y8Egu9Dqwo/odZAHOKrBErrA1khvlt39bv/7LgJVJebB4FtRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796836969;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ZmQIOWgfaCVOc722pjnPdCsPKDgGQeah5tlrdSdNc0A=;
	b=GkVa/TMlweIyHO2VrhDK2n6B90ROCHBPY4O8JiE6TWRZ9DvqfmzpFpft8co2xsvnUQCp
	 J4kAEmJQOsGZiczGakkDm6VeN6bF1BmBTpM+86Y7bx4IyDLk96fKVBYtRvdI2GV2aKhhS
	 pHT+oJ5kCv7cCyZhBZw/X/NUEBu2iKkiHRti1dtZJrBpe/5+Y1Jo7sxd6q/pvP+ucwc30
	 xECDhEl78LgzCCJ78NeGOOiA20IGkdD+7clPsNILHQozxLs+o/5sMC6tfGa9knLUFjMiG
	 LiddVU4gYRK+tsnWpV3a8hpwAsb0yloZAf0wtWP5oP11sc6OR4wzTrvUL8qWYWJBh1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD1A61F00A06;
	Wed,  9 Dec 2026 17:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836969;
	bh=ZmQIOWgfaCVOc722pjnPdCsPKDgGQeah5tlrdSdNc0A=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gL0k8wcWxqyllEh2kSsM6w55HgV/AM2d7lc9cV9skXeLLSof39HhvTv5aSsmd3S2V
	 kzGK7i2gZTrYIb/mq8j8ZPS3yReDs1Gv5TKXHs/lw40BLUagHhvA0Z05iFpFX9CKMb
	 pYnn9s131eS5aoEL3JQ7xvNvEui3odpjRwS4tV8cvxGqNXSL6pRzXD+UNLcX47qViI
	 tuyWIXy5jjpHESUqIoh58+HHlwmUtSZGKsdmy5IkchUuD1GpP7o5avEgxpPtHa2smV
	 x1IHhj5OSFWJYntOcXIdsPUE3JDxpf4oZTW16GvT7w9A8RYDnxVSswGJ21VbU06ekZ
	 zD2+p4y6VbzTQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61CED51A85;
	Wed,  9 Dec 2026 17:22:48 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 09 Dec 2026 17:22:46 +0000
Subject: [PATCH 5.10.y] tcp: ipv6: do not read ireq->pktopts from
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
Message-Id: <20261209-pktopts-5-10-y-v1-1-693e08a16041@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CQAwAv0J6tqRdBJWvGA+wVq0msNmuBkL4O
 6seZ5KZBUyiikFbLBDlo6bjkIF3BfhHN9wF9ZoZHLmGHZ0wvNIYkmGNTDij3xP7A3PfHCvIUYh
 y0+k3PENdMpUzXP7e3v1TfPreYF03ohcov3oAAAA=
X-Change-ID: 20261209-pktopts-5-10-y-c401c711b683
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, 
 Anvik Loitongbam <permissiontogallop@gmail.com>, 
 Yingjie Wang <x-professor@outlook.com>, 
 Jiayuan Chen <jiayuan.chen@linux.dev>, Neal Cardwell <ncardwell@google.com>, 
 Kuniyuki Iwashima <kuniyu@google.com>, Paolo Abeni <pabeni@redhat.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796836967; l=5929;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=8ATx9K5dIrn95+d1ho5jQGPTF6fUIXrj3A2YMbPk3dA=;
 b=K9/0mSG9IyssU0ETOFKdGeRVro9xs/zWVBa4khL2/IZlpEIhJ4KSRHZl0cTZ+cCfVDwKIJZ6/
 Z66arkWoxRnAv/cZ4cX5vOKZ5G2Am6MO29QqENI7Q+0STO22s22P78w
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


