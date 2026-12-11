Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796958242;
	b=pJ6MzqQDHrswrCuCXbi0VlrthB+vRCw60/E9y3Fc1mJLTgkQDyy00qqru9ZfXTdgT0Ij
	 kjD5BbTsBVwoeOh0UgKHzH+kugqWexnMUH6v/fs7/M6labYoyuF6MKdCKvadlawUyciXz
	 Jl/QwkwTrPnUP4iTUHNzl5hglOLLfbH3juho9hBGm710vtNDzh4EAcdhndT0E9oEfZsQJ
	 M4fT+8eTzIaDM4hz5cApG3kuGbhpO+AEyvHnTPsk7uoZC4x9CVn1VM/6A6qzED72/rStU
	 bAPm/MEKUz8qDKcVsz3lFaiMKP1YfAvm5dxg+xODFhTZpC0zUSUSxyadrFFWSY/dXkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958242;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Ws3bmWnmpTH1fVMCoDxzh5liDX8DR1E+GSG19FQ4q68=;
	b=vmpgZgpfzq15hXeA+3Jzn258N+Ai9NQi8lg3f+H4V2mwwLvMTcmTZPywHtI0cf/M4QIB
	 VAbWCN7hqdMZ6IT20BmiRLHxFfhPC13NLbf4s5cgTDcrLvU6yOKwAxtQGaqe+j2sGZq9t
	 EOr3nLl8ZKFGskWizSdfXhv2viRSusq8Y/V3v+h7FkkhMH95q3wTQXsbbNDSIxyVH+66E
	 UqizczTJUWEs4yJPKDU6OKFkHJtxNnxNcDB+5T9nxPqrWRf0iZUPnOeEGurEgEYOTfJEN
	 Qk8upHG3/VfczBf2FBvcsHu72IcpwOSX8ylfzyd39AV9CGax/i+blnIVSWa3PY54/Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5XG6SMW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3589606A329;
	Fri, 11 Dec 2026 03:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5XG6SMW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796958242;
	b=n7qOzuYaFAvNw8fjzPXrqpPc3KS5mjymqOAp5HPqx19D+0w8IZOCJj+GFMNp14x0QA/8
	 iL2RSWsxxGV88QbxPVSZJ2h4b8tllDBZr9VKi6Ia+eA/H81WlVATl4P5W8KZhpwBF2i2B
	 AFSbeMWsjievSC75CCpWcptdJly9WxTkrgnRlU+I8SB4mLxTdiK5Ok0vfwl/HJ5UrCLe9
	 18gc1ow4GSXZlUKmGiCqvxeif7p3dr1LK9t2Beccwg0TkzlxCnyw6g9he16FP8gAIQf/y
	 iQ1UHt5Uz/WiF6NoXE6o0UD0rLR485cQN2ViCIAOs3rl1KVCWGbkT5DD9DE2iZIWTBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796958242;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Ws3bmWnmpTH1fVMCoDxzh5liDX8DR1E+GSG19FQ4q68=;
	b=mWw0TWVGkT+zwKMZY8Em5t6KRzRmcM6ZVlsTNPtZAscJ1bdXhMBsPY/GRoEwpbFaQ0Is
	 WnJwK+57tHgJDBkmemAsWwMbkXyLX8x6ZD2ftGM/LtHR6BP0em1L7i3nLqBFNh7baV8+X
	 //cjCZLPjpNT4oOAuACPMnaq3ICbgjcilpyYFawgDB8tHtUifsiDD0oUxbtzw8peXRiW4
	 YTsPJyw40JXFCb5gcawJNXjBzjRl7BzVxkVLQq5NueGfwsSqKUssqCmUhZ3OWpH2Af7D1
	 pWUPwHhvD7nYCWDZfUCrCwRAK27yEfvzFTtlF1lnqPJG6D8xGLGESm11AWorS+Z+l5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED4221F00A04;
	Fri, 11 Dec 2026 03:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796958242;
	bh=Ws3bmWnmpTH1fVMCoDxzh5liDX8DR1E+GSG19FQ4q68=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=k5XG6SMW4TB+BiPOywGAfUABBY0NxRqi9I0sBslNygwMwQsB1NOgY+sBNzV/78Xcm
	 KcSEYnRlh1wk+N38xTUJwZEi3IBazBabHjdaNMK4yEEEE28nRrckt0+jtokjFzfz57
	 ylULYv2BIXp83g7YYuxmxWP8bMThVRmiIu/0fIQ0elCdz/RxLxPx7UMPwlhtkqmZUB
	 x77PiwDdx+3nIGBCKcaCHAk1ZdFY244XOd2MuuAJ4vh3nByFDF1boHDPBgo2ODes4/
	 shVE1sew8lvRGn/mihS1vfP1SwZJHGmyb21fzyNVCKti02VeROt2pkDiloyTi1d5oe
	 PjCoroUVYlWrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 742A05245A;
	Fri, 11 Dec 2026 03:04:01 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 02:51:47 +0000
Subject: [PATCH 6.6.y] net: skbuff: do not leave stale header offsets after
 pskb_carve()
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
Message-Id: <20261211-skb-carve-66-v1-1-9e5ee44e84b6@certik.com>
X-B4-Tracking: v=1; b=H4sIAENlG2sC/02NQQ7CMAwEv1L5jEsTIaPyFcQhcQwNoBTFpQJV/
 TsJXDjuaHd2AZUcReHQLJBljhrHVILZNMCDSxfBGEoG21ky1hjUm0d2eRYkQun2O0M9c7A9lMk
 jyzm+vrojUEvtG04/rE9/FZ6qqha9U0GfXeKhIpUUpnG8Y+Xb/wtY1w/fWOtVpAAAAA==
X-Change-ID: 20261211-skb-carve-66-e074169ccd29
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>, Paolo Abeni <pabeni@redhat.com>, 
 Allison Henderson <achender@kernel.org>, netdev@vger.kernel.org, 
 rds-devel@oss.oracle.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796957507; l=6583;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=DYzGZrkEma8Qjsu6kKfbL8FhsGN9HeWq38NU2MAollo=;
 b=mFF+wZWkA6aJfxmO7NyKHdpKHucL9d05Te2xOmtNitHekDgkjgPgmNyXpBtAodLD1hj6p9KqU
 7cnHQ52SZxKDc+dYpfB3aX+ERYqm5dnl4NmgGA5JwZiAsBIYX5pbfVm
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Eric Dumazet <edumazet@google.com>

commit a5117e1eccac6ee3bd4aed7cacf8ebcb6b3eb309 upstream.

pskb_carve_inside_header() and pskb_carve_inside_nonlinear() remove
the first bytes of a packet and reallocate skb->head.

All the headers that were present before the operation are gone,
but both functions call skb_headers_offset_update(skb, 0), which
is a no-op : skb->mac_header, skb->network_header,
skb->transport_header and skb->csum_start keep their old values and
now describe bytes which are no longer there.

Both helpers size the new head from the old skb_end_offset(), so the
stale offsets still land inside the new allocation. They point past
skb_tail_pointer() though, to bytes that were never initialized.

pskb_carve_inside_nonlinear() is the worst case, because it leaves a
zombie skb with an empty linear part (skb->data ==
skb_tail_pointer(skb), skb_headlen(skb) == 0), while
skb_mac_header_was_set() is still true and skb->mac_header is way
ahead of skb->data.

The only user of pskb_extract() is rds_tcp_data_recv(), and the
carved skb is queued on tinc->ti_skb_list. When the RDS incoming
message is released, rds_tcp_inc_free() calls skb_queue_purge(),
which frees the skbs with SKB_DROP_REASON_QUEUE_PURGE. This is
visible from drop_monitor, which then tries to pull back to the
(bogus) mac header :

skbuff: __skb_pull(len=234)
skb len=6968 data_len=6968 headroom=0 headlen=0 tailroom=0
end-tail=384 mac=(234,14) mac_len=14 net=(248,40) trans=288
shinfo(txflags=0 nr_frags=1 gso(size=1428 type=16 segs=5))
csum(0x100120 start=288 offset=16 ip_summed=3 complete_sw=0 valid=1 level=0)
hash(0x7b446c6c sw=0 l4=1) proto=0x86dd pkttype=0 iif=60
kernel BUG at ./include/linux/skbuff.h:2847!

Add skb_carve_reset_headers() to mark the mac and transport headers
as not set, reset the network header, clear skb->mac_len, and drop
a now meaningless CHECKSUM_PARTIAL (csum_start no longer describes
anything).

Invalidate the inner offsets as well. Unlike mac_header and
transport_header they have no "unset" sentinel, so a leftover
non-zero value still looks like a real header. Zero
skb->inner_mac_header, skb->inner_network_header,
skb->inner_transport_header, skb->inner_protocol and
skb->encapsulation, so that all the header state is invalidated in
one place.

v2: fixed an inaccurate changelog. The stale offsets stay inside the
    new skb->head, which is never smaller than the old one, they
    simply point past skb_tail_pointer() to bytes that are gone.
    Thanks to Xuanqiang Luo for insisting on this.
    Also invalidate the inner header state, as suggested by the
    netdev AI review :
    https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260911114922.621937-1-edumazet%40google.com

Fixes: 6fa01ccd8830 ("skbuff: Add pskb_extract() helper function")
Reported-by: syzbot+586af68eb819833c2d91@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/netdev/6aa3e9d3.f2639fcc.29487d.0028.GAE@google.com/
Cc: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: Allison Henderson <achender@kernel.org>
Cc: rds-devel@oss.oracle.com
Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Link: https://patch.msgid.link/20260915130423.3956471-1-edumazet@google.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ adapted to 6.6.y: use the branch's transport-header sentinel ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.6.y has no skb_unset_transport_header(), so the new helper sets
skb->transport_header to the same ~0U sentinel that this branch's
skb_transport_header_was_set() tests. The rest is the upstream diff.
It also applies together with the queued 6.6.y backport of
7a505bb0168a.

Tested on v6.6.164:
- x86_64 allmodconfig W=1 build of net/core/skbuff.o, base vs
  patched, no new warnings
- booted base and patched kernels under QEMU/KVM: RDS TCP registers
  and the 17 IPv4 UDP GSO selftest cases pass on both. The RDS
  receive path through pskb_extract() was not exercised at runtime.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 net/core/skbuff.c | 32 ++++++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index ef8e2c8fa028..f0de0479e457 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6440,6 +6440,34 @@ struct sk_buff *alloc_skb_with_frags(unsigned long header_len,
 }
 EXPORT_SYMBOL(alloc_skb_with_frags);
 
+/* pskb_carve_inside_header() and pskb_carve_inside_nonlinear()
+ * remove the first bytes of a packet and reallocate skb->head.
+ *
+ * Whatever headers were present before the operation are gone,
+ * we must not leave stale offsets, otherwise users of this skb
+ * (skb_dump(), drop_monitor, taps, ...) would read or pull garbage.
+ */
+static void skb_carve_reset_headers(struct sk_buff *skb)
+{
+	skb_unset_mac_header(skb);
+	skb->transport_header = (typeof(skb->transport_header))~0U;
+	skb_reset_network_header(skb);
+	skb->mac_len = 0;
+
+	/* Inner offsets have no "unset" marker, zero them so that
+	 * skb_inner_network_header_was_set() becomes false and no
+	 * consumer mistakes them for a real (and long gone) header.
+	 */
+	skb->inner_mac_header = 0;
+	skb->inner_network_header = 0;
+	skb->inner_transport_header = 0;
+	skb->inner_protocol = 0;
+	skb->encapsulation = 0;
+
+	if (skb->ip_summed == CHECKSUM_PARTIAL)
+		skb->ip_summed = CHECKSUM_NONE;
+}
+
 /* carve out the first off bytes from skb when off < headlen */
 static int pskb_carve_inside_header(struct sk_buff *skb, const u32 off,
 				    const int headlen, gfp_t gfp_mask)
@@ -6495,7 +6523,7 @@ static int pskb_carve_inside_header(struct sk_buff *skb, const u32 off,
 	skb->head_frag = 0;
 	skb_set_end_offset(skb, size);
 	skb_set_tail_pointer(skb, skb_headlen(skb));
-	skb_headers_offset_update(skb, 0);
+	skb_carve_reset_headers(skb);
 	skb->cloned = 0;
 	skb->hdr_len = 0;
 	skb->nohdr = 0;
@@ -6636,7 +6664,7 @@ static int pskb_carve_inside_nonlinear(struct sk_buff *skb, const u32 off,
 	skb->data = data;
 	skb_set_end_offset(skb, size);
 	skb_reset_tail_pointer(skb);
-	skb_headers_offset_update(skb, 0);
+	skb_carve_reset_headers(skb);
 	skb->cloned   = 0;
 	skb->hdr_len  = 0;
 	skb->nohdr    = 0;

---
base-commit: 5988c32aec6c8c13172e7cbec889a6f68e1baf6c
change-id: 20261211-skb-carve-66-e074169ccd29

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


