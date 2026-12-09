Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796836965;
	b=zBT5LdyZ+YoL46lZCouR2CpVwWClAmzh5cER1VpnZ7svspQa1Iik1MHolTtlEiavd8da
	 wbo1sYwloI2olDVWCj/td7r556409AdEiQCL46awYrvVvZZn7g7ZvFaHB2bs65LzaqYvy
	 ZJubB4paVL6ty1wMHSdTu8g+TZu7TdPkUaFLxSZcK00Qr1YrhGIMzC1sR0/torIrAuxWP
	 8OmfpZloFhdTvremTLebr7DVOaKfTa1Wqsl97EfrjU/fhTaCRFH30Gv009E9tsidwxlsH
	 QKJ+AoOaz7UgAb/aUX8UoY17pqNgePqB+ixwye4dzlDD3JMpCqWeIVwidEi018RyXfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836965;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=QmoKGbjD55qJwWQMvJCTzglwt3paU2AsvyPEVOgFS2k=;
	b=XijrJUQzoeBXLgmmkP5LwpZ3RCc23aP/VrGvMlad9aCxemwMaVX+Oz+NpwLshf1Jk6rO
	 4aiwgrQ2QVbVZo3aGHv1ybkeSZ+qamfYOG/Mro2bTKNOJxHBtAvgsmYZisH0bovgw0Gs6
	 9svfuaXTqg16tIP7s/eW83pvVABhLaCAzIQH87pMFWkUoCxA89VAxQUKUGRxz1wnoWduE
	 kPdEG+fdk30Ep2V6Ibg1KAKVV8C4crI02MpBghfggyDSjKTyR0rYQj1oOTpX45pdjd2Q+
	 30nM6x4kUWR7qDwt1v0z6mRsGJSPxrrE/ASFxQJbVy78D75LqmokbWnpsSFlt9py/ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrB6+iQJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA66606A330;
	Wed,  9 Dec 2026 17:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrB6+iQJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796836965;
	b=vj7wS64TbozN9CoWJCj0B3G1x/qr8Izp3ou36RyOTXA1ye7Y3AB7HTSg9h4SScLK01De
	 Rjk4YDphhovSE6bp/TPRRP2y1o5Pw1hVGW5c2fjVPbK816NW9elh/gkEWG05iutUIKWUQ
	 j5BjbFWmbrxOTZIXUj3v+OvQdoTXkb0H5YUcAB77W13GaM7Uqn/ZSUW5Dk53IjTmogqVP
	 ixzWiXtYLijEV77dRHwmVt7PX8oafeyVoG5aAxgdGyhuR8XlKe3RJjeVHcZuysYZ1d59g
	 D5hu+hhAIyVE+g4gEozCrlS3DSQ5ReXrTL4DzRLbg8a4GFfuop4gjstPFFl+y8bJOsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796836965;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=QmoKGbjD55qJwWQMvJCTzglwt3paU2AsvyPEVOgFS2k=;
	b=m8LCFFSUFst7KC/w5cfdSYzRLRJ7+GUFkhomk8UrrWQywqAdvzMBByyI0YcUYL32OEx5
	 uO8phBZtY+F4+x8Y7G8lM1TJk0z9izZy2iAd3r6tab2cXlOdmrGme574cPHOU6tDFjdVU
	 K4cMDdLfTwVcvbHNKuxdB1Ken+CYpua8X6AsvzLq98Yn9An7g2wO7HEriolZAAvSrDGEK
	 ILp3y6+/DSnotWCMYtKsn1+uxzHBD326AAdejngHLn5cmeE3o2NIktjBryxRqL20dGQjQ
	 i6n4iFhzDyt58vLIff/bH1olhNXoN5PzqDuQaLAkDhg3TvLmiR5MkpNkwjNZWTwufcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 872F41F0092B;
	Wed,  9 Dec 2026 17:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836965;
	bh=QmoKGbjD55qJwWQMvJCTzglwt3paU2AsvyPEVOgFS2k=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WrB6+iQJHUTqBISbykJ33XP2xd/6UxZkVD3x5gfsKLW3EJONrl/GFSFer9nhyy8Y2
	 S4GpG41C/Syy+6r4LTyJ4dHuk1pLa+FZu7/3uTBgPFMmGF8O7fo4sNadT+s2ZUULry
	 dOeuvs9uXMhkUgGBl15A//owHui3h+J/OgRwcWWeJf+uJh7tcqaLqokBnDkHv4JvJ/
	 9r7xrC7B8plDc+Sax3Z/f4T2f/cqnH4LBzE2DO/6PQ3CfovJkn5Igyt9Y8g00Vo45T
	 gvyRHLp6dkccNGjyorCHUvBPdiaYMtGKn0PcAqruLCyh5deCbeBvxh0u4p7firZB21
	 lkdrUCddXINaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1956151A85;
	Wed,  9 Dec 2026 17:22:44 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 09 Dec 2026 17:22:36 +0000
Subject: [PATCH 5.15.y] tcp: ipv6: do not read ireq->pktopts from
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
Message-Id: <20261209-pktopts-5-15-y-v1-1-c729e6deda46@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqDMAwAf0XyvEgbFsH9ytjDrJnGgZamjon47
 +u2xzu428EkqRhcqh2SvNR0mQv4UwVhvM+DoPaFgRw1nlyL8ZmXmA0ZPeOGjoS7szR9IAclikk
 e+v4Nr8C153qD29/b2k0S8vcGx/EBia5U13oAAAA=
X-Change-ID: 20261209-pktopts-5-15-y-02e5b4e6dc20
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, 
 Anvik Loitongbam <permissiontogallop@gmail.com>, 
 Yingjie Wang <x-professor@outlook.com>, 
 Jiayuan Chen <jiayuan.chen@linux.dev>, Neal Cardwell <ncardwell@google.com>, 
 Kuniyuki Iwashima <kuniyu@google.com>, Paolo Abeni <pabeni@redhat.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796836963; l=5929;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=eHZLGZm01QWXA1t+ykfXXSJELmkZf2MFxdONXqjTsRw=;
 b=o8NSLQUdhs1NTG+G5HjpuSXE+/DyGunluH70elLawrfLeiwe6YjaYuwpGxG8GEA6jm0C3Nqi3
 Iw/5xAnB8jNDaUtInSr66Q5Be8gAXdbxgOU72Bl7zot9g+5adC6k3KI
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


