Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797976662;
	b=DTUgGVYl6B8lV2p6rYWZI6CRUhmJ6urAR7e/WNVw63Aw+AYj8wd/yfHQAHXlfMSXCnAu
	 pO1j6PXTasfpAasPXL8U4o7K1DmyQaYHReV+m5Bvur2O80haPUI0zEEPDAPJX/zmmGitC
	 iS27aNMpjAvd68HlY6x6AOAlC9sVz1U2lcC4FAYRwJ2PDNnCioD9lBzHODCm18v9tGCmT
	 NI8jaMUujytxe7EeF5bUlOvESZxQcrY0lHHqtPZcrGffAnmw5SlBACbi7HC9voR+YeLpi
	 7tYxpLoxt/2nco3KbgxIA7H6Kke9UkJfSRfvCmK2kiANHAVqz9qxynTqBzPNAN2hGGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976662;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=4JQZJAjd3BUoZVNE1e31bQP9SygL+Iam6O24ngu3/yY=;
	b=It6+W6wu3XOjrpAgLDQ8cD+DCW2IccIzVCipSqcLiGNsNdvV6Vf6SkAuMB6YO2Xd2h2A
	 pOhWOkafFxil1dPwwRV8Hg6WXg1kV2uYJfTSYEMqXmhnRtw9Q1uryIgTP3QUpJsyDSDWD
	 KSMKXxORV4IO3HFDpFaM7ulL7ym79SrtBiqPnSAn3Gfw8Fba1e/8BGIT4mDG4pwiKzXvi
	 OyIHPAiR9jQE4H0wqYGnr6/B36Cm5uBLTVX9MRNa4kUMYqfFOmATLvsq1G6ImOkUSLVh5
	 7HVObTangZZ2lCdpEUt9sNm2MFavtgUGkwLiBsIC/EnaS6xCnvEKwCyZloG4tlvUkRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqbrRGYr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B60606A31A;
	Tue, 22 Dec 2026 21:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqbrRGYr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797976662;
	b=qo5WEZZ6cUtNKvx+SBwxRB3EzZcx6cEgE2RsiYSKVpKtAop17c+AJUXs812JnV/nd42R
	 0qxYGHducV9VAlc/5DOPB2fRPJZXf9osJQwLBV8vpW33taMKlTnSdW9Dp9XKCotsLf494
	 f/19cAwKJ3Pgz6aqlXzHZfMS8kOQs2K8eqxfq4kmj9AwY1Ah+XChdtTfsWJA5iKrNoFCN
	 IkMQQmyuFsEOsfT/kojCzcYEy1yA68RdI7md3fAncgbJTPWRWM/1rx5yM2JMVt9oR74wg
	 hUh312vtZHjDLtM2M0WTuTheTcYju5lWHS6Piy7whG6TioLX2p+1CJDKIORl26g0ZdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797976662;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4JQZJAjd3BUoZVNE1e31bQP9SygL+Iam6O24ngu3/yY=;
	b=ZpvglivBr0ZJod2Q6CIqeIzwc+wN4Aliu50ulhCGvBvwFtrBIVq81rRPZSDSgSPj3112
	 wVeOQuGg9VMFOlhWwN2zGWAH6JBP1B0DPvLTNn+ZDlaQSzR9edQYeht9p+CXgdIH+RyBZ
	 KUIXCt/i3ew7GD9nnSkhly63kk7OnvYcz7R5fgqIkha/d9P6SQ7LLiPSUuYNmx7sQFWeg
	 9lVqK7WML/IafAAh7/XF654/9lMN6DfL1sqdZeYuoPmE7Wd9+Y3Lot5vC6WwYQi3J5Ie+
	 T0ibP2EjiCs79yEI8l4dR1LtVkmrSgtuxAiO8zIk4qJXezFCe2vqbW/UjOTD1/fZnYg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E39BA1F000DB;
	Tue, 22 Dec 2026 21:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797976662;
	bh=4JQZJAjd3BUoZVNE1e31bQP9SygL+Iam6O24ngu3/yY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oqbrRGYrOwaBrOQJ/OKTWU2PRYJ3i+QJJnEDck1KKvkbqTEcz+Q5hjHKlm8K8gYLj
	 NULsqpQ29bUvLJ1M3Pvg+Ut2/JON6Syi0vwR0aW1vq9SE/JsHD6PvXYrGOXVB6uWBb
	 pwJxMwm9f6yafknao0HDynw+2P50MO+dxuayVxf52wKdFHI0FNZz9xwG2Wd+Ee0Ps3
	 2RqTv/wl5qIaopvS+f61oFanSgDjBctcbTq0oW47qa0rVCpZ/GWAbMKptTlXKdKO9f
	 YFtmIUKI0bUxTikVxDM4G4eozsg4JlEDv9rJ+KfNwnbQiDuVCx440RZJvFde6kdh3A
	 8FBg0Qfao1rMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 77A9F56B37;
	Tue, 22 Dec 2026 21:57:40 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Tue, 22 Dec 2026 21:57:37 +0000
Subject: [PATCH 5.15.y v2] tcp: ipv6: do not read ireq->pktopts from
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
Message-Id: <20261222-pktopts-5-15-y-v2-1-451556964a7e@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBREr0L+2jZtQzG48h6GRSlfKURL+gvaE
 O5uwbXLN5mZtwJhcEhwKVYIuDhy/pVBnQqwvXk9kLkuMyihKqlEzaYx+ikS00xqlphQqNsSq84
 qAXk0Bby7z3F4A82l5gmaX05zO6CN+9ve7B1FH9JhXuTR/ydZJJPMnlWdPdiZsroO5olE5p0wc
 Ov5PEKzbdsXMO3qoM4AAAA=
X-Change-ID: 20261209-pktopts-5-15-y-02e5b4e6dc20
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, 
 Anvik Loitongbam <permissiontogallop@gmail.com>, 
 Yingjie Wang <x-professor@outlook.com>, 
 Jiayuan Chen <jiayuan.chen@linux.dev>, Neal Cardwell <ncardwell@google.com>, 
 Kuniyuki Iwashima <kuniyu@google.com>, Paolo Abeni <pabeni@redhat.com>, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797976660; l=6187;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=RBea6kyRPmtVhA4enPy7Tv3SrTWhjZM3k5SJWBmH4/A=;
 b=5RiFLFYLNb/9jn4av/CqNydTRvCI4xtkQp2Fc5ZVsWrQ+HmE1QWDTJbARAnKPXXY+g3Cwc/rF
 1edw/N3D13UCMZsy4c5Y19WY/IZY/a0Wosj2zKsX9xoR13cUbKYgIuX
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

[ Adapted: 5.15.y tests np->repflow rather than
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
  but 5.15.y still reads ireq->pktopts in tcp_v6_send_synack(), and so
  do the other older stable trees. The change is the same as upstream; the
  only differences are np->repflow and the position of syn_flowlabel, as
  noted in the changelog.
- Compile-tested only on 5.15.227 (x86_64, W=1, no new warnings in the
  touched files). The same change was runtime-tested on 6.6.164, where an
  unpatched kernel hits the KASAN slab-use-after-free in
  tcp_v6_send_synack() and the patched one does not.
- Found and backported with AI assistance, per
  Documentation/process/coding-assistants.rst.
---
Changes in v2:
- Add the Signed-off-by of the submitter, which v1 was missing. No code changes.
- Link to v1: https://patch.msgid.link/20261209-pktopts-5-15-y-v1-1-c729e6deda46@jamessawyer.co.uk
---
 include/linux/tcp.h | 3 +++
 net/ipv6/tcp_ipv6.c | 5 +++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/tcp.h b/include/linux/tcp.h
index 07a84ae6bf81..3ab4c6bfb205 100644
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
index 4303d46fd405..af79afe7f92a 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -542,8 +542,8 @@ static int tcp_v6_send_synack(const struct sock *sk, struct dst_entry *dst,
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
base-commit: 9bdc23a21e3dd189f7352bc41f3c7f225a21ec07
change-id: 20261209-pktopts-5-15-y-02e5b4e6dc20

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


