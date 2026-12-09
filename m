Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796836955;
	b=Vxr5Ryd2bxbUiVS2irLeJwbmCxNcvLuNTN2DaTvBmdUhr+xW4eKStNezlAwxXW+Bo0Zj
	 7y+QCOMe9OeeiAUsEpWZj0fesewNyK25HgYkeaj5Mxln68aA0Kehp6JmaHMF+Oi+1xYuf
	 CDwtcbH333RKaTqHrRyA0pHp0sA/0OjqxEy4AIy+qBJG3TYO4bwlhhgUd2MvOV87Snm6+
	 GMPoAqWOhEBY0bUN34TnCqoGI+wBJy8+2ENaKDgLyRIn/Hokob+TphacaVdcNlVDAKypP
	 cHkoHyeA2azvlQ1E9IRtasSoKNJ58yUsWrRocTklk3copOyY3s8sOl1IjDu7PfvankQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836955;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=L75AzTj/XTYmAbSW7ZurmSsSgqHdCcCANSrGR4Bfqqk=;
	b=mrrK6DIXH1IfR7vyJa4uwShwrsJSEpuutdZkmenUu9uavI6hnRVUVZnKIIcWi9YVUv/4
	 AWKIGtr18lWf4oUBx0M3dsvnAxJjOCFsIhWnzxr9akDG5r02yeX8S20V7bBa1Z6SI3c7M
	 GjS+xiN93+hmllhUDxT5X6cWu/IEYaaIZz9357L1r4y0Lx9x9kuh3qEVrCIps+PFzfj/o
	 oD6Dm8XMM+Yu/pywgIycyNNnctsGd2kgLmSigyaXkPBG0wMtKGlLI7tvuP8icy0DhIXE0
	 jzg9V6fSGjTCU5AO/bvoAVBCm8CQ1fsgMvj++dBIMs34M2q1/GJqE6R2R6gQdaohDBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZPJvBbS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88082606A33A;
	Wed,  9 Dec 2026 17:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZPJvBbS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796836955;
	b=J17D5hgewvq3XvSwJTvNAbq2oeB3d0peA9YqYrJDK26JyeRmzxCOHJgtuQFRaQgGr85g
	 ABRlJpMK40gMbwt6tTFDvgyWoRmRK/vNK4KO0zbFB9Fc1lHOaIUiJnkGHlSnCBoUstRAH
	 zy1K6nGbwcfne/orAG5FW7Iuuia6dW8Eu/HOD6mfkIDFMEsoPUYq4oPHU72eux+GysFen
	 pyyxCqV/de4A+1z9YmC/0cd2Bw3CdskGAhCKUI0WEdi2KeQgUzVQjyzNdJlxqzr85VYqx
	 uV0S6Lb8bExmO3vKeR1IUJpSFv4/1KOFJt2xDtKPHDsC140OXiFfOEBUjznEdBQXGYg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796836955;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=L75AzTj/XTYmAbSW7ZurmSsSgqHdCcCANSrGR4Bfqqk=;
	b=cfO7fYtuiyDXxHzMj684Ubbd3WHRwX8HFV156gXjr6qH2aJreCj7/PAWn+e+3go9ZY1j
	 Kn3n0RtFJnv2FYWFnwfivYHBILiyysAMc6dE9C9GNL0hjgHSUR7fMcGu1s5g+gFO9Hnzi
	 zRP5hnQRhwofpwEuxxYGCK+qAcMTqjbAwqvdoNJVnwBv4gdEebQ34MM0I7kLei1Y6w7i2
	 PitONs5LNlJ0GVzOPhY8zCHWqGB8I5DtEZGG1Bfn6eJAPU7c6d6HRREQGWMjfeZ6TzFhl
	 LZTE2rmCff37bF25vlMbi/6NqZQR2VRXUA5tNFq62WTzy59Kq4nJ0+jOH7VZvZX8vNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 69DF31F0092B;
	Wed,  9 Dec 2026 17:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836955;
	bh=L75AzTj/XTYmAbSW7ZurmSsSgqHdCcCANSrGR4Bfqqk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZZPJvBbSJSGYwnpKRM2DBaBTQLQAqOBVtkl12rF1SClFZJnUrWlGMF2JCL+qF1qNh
	 T3UTG53WchoJV1fW46tPcHYJxXVZjxnES6s24N56ulLMys1s/BzazpNWspvhvFVYa5
	 yYhKkIixnus620Wlpxnckl8/3Pe5AlDb6H7g6SeC1r1WzkfZ94p+wlhMEe3b1Gu+Vk
	 NX8WJjWjlaqJuL1xovA4T5L54Olec11Nbiz3PF+KKWx4tfTo3kxfhvFZl/n6WgKmMd
	 AWdesv+7C5bFxNsZt6Q6Rp6b0nG9m3G9pYtt+ZzI4xBDx2jM4xjv+0Q0YBspKsNu9t
	 4tYK3wSHjGXUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F1B7B51A85;
	Wed,  9 Dec 2026 17:22:33 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 09 Dec 2026 17:22:32 +0000
Subject: [PATCH 6.1.y] tcp: ipv6: do not read ireq->pktopts from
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
Message-Id: <20261209-pktopts-6-1-y-v1-1-cdf9b325a17c@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBAAvyJ77oobMMV+pfQQk9WuBQ3ZWCri3
 03b4wzM7KCchBVu1Q6J36KyzAXoUoF/unlklFAYTGMsmabD+MpLzIoWCTe8Umud8S70wUFpYuJ
 BPr/fHWxN9QaPv9a1n9jn7wuO4wQ7z8eseAAAAA==
X-Change-ID: 20261209-pktopts-6-1-y-7156a2cadbda
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, 
 Anvik Loitongbam <permissiontogallop@gmail.com>, 
 Yingjie Wang <x-professor@outlook.com>, 
 Jiayuan Chen <jiayuan.chen@linux.dev>, Neal Cardwell <ncardwell@google.com>, 
 Kuniyuki Iwashima <kuniyu@google.com>, Paolo Abeni <pabeni@redhat.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796836953; l=6192;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=w61FkTAkxCUh6C75HV7veDQ23qQK7WR2zsG/6iTjpZc=;
 b=yPkEu8PcwlyJpZQxOyMA54vcFztoVEjQ11iJ7xVzX7GShUZd0nRzuibc+Zp+rlBxUeD4KEHxH
 98DzoBw6IPNBOwP2bnNpvhtVfOn26UlcyPI6oBf+9TF1QWNo5lGboE4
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

[ Adapted: 6.1.y tests np->repflow rather than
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
  but 6.1.y still reads ireq->pktopts in tcp_v6_send_synack(), and so
  do the other older stable trees. The change is the same as upstream; the
  only differences are np->repflow and the position of syn_flowlabel, as
  noted in the changelog.
- Tested on 6.1.194 x86_64 (QEMU/KVM, KASAN) with
  net.ipv6.flowlabel_reflect=1 and a local harness that races a
  retransmitted SYN against the final ACK over tun. The unpatched kernel
  reported a KASAN use-after-free in tcp_v6_send_synack(), freed by
  tcp_v6_syn_recv_sock(), once in 200,000 attempts and the patched kernel
  none in 200,000. The same change on 6.6.164 also stays clean with a
  diagnostic-only delay that makes the unpatched kernel hit on the first
  attempt. W=1 build of tcp_ipv6.o is clean.
- Found and backported with AI assistance, per
  Documentation/process/coding-assistants.rst.
---
 include/linux/tcp.h | 3 +++
 net/ipv6/tcp_ipv6.c | 5 +++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/tcp.h b/include/linux/tcp.h
index 7efca409f654..e2ff015b81a5 100644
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
index 479a4a74d1d1..5f34c3b45e71 100644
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
@@ -785,6 +785,7 @@ static void tcp_v6_init_req(struct request_sock *req,
 
 	ireq->ir_v6_rmt_addr = ipv6_hdr(skb)->saddr;
 	ireq->ir_v6_loc_addr = ipv6_hdr(skb)->daddr;
+	tcp_rsk(req)->syn_flowlabel = ip6_flowlabel(ipv6_hdr(skb));
 
 	/* So that link locals have meaning */
 	if ((!sk_listener->sk_bound_dev_if || l3_slave) &&

---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261209-pktopts-6-1-y-7156a2cadbda

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


