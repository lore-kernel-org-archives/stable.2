Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798765467;
	b=B36VKHy9SlkHC630fY+4wdDTZxH6SKWdU6mgvYZ204dUiJIswqq/jqV4KkSVVVB6iqU/
	 c2ARWLjSjez98eTQLfNSqB62krRBQjfLQotqXl1ZRX10kRotwTncN5QTaBFxmPkTbX9ZC
	 tjXcXcvo4UKT1cH8LHyGpXjb1UqXUMLquIaDrB14w5fzxmPiJoHIajEe8vhu5H0pxp0ho
	 6upfdTetYC4QoO1+h75mMRVl33NkKuzyjjB39n8YPU6Isl9b6dnGTR86Trj1l8dMF32c2
	 ASEEcLgNko6X89wtPeIGfMDQ9qdDUYhY5jKtujRV96ugjGgoO3XiQpRH+yvW+1KLBJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765467;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9x9S6GDzEifbFROqsayPHX9VydjLsiODOb3MT2TLkvc=;
	b=Qpmse/cx5pPhLucbPSFj8uJsjogB6Wfea5cSXoHXp6RhkBfj0coqPD56TSZI+SlsZo5r
	 f4tAqitBpmzyYApdL/KinaB5YsyhtvFZ7+996JyYvGn725UXpWFwCwXKetdvDWvVQalsG
	 KQA63V6YMkr4x2HLeOe2i7FNvRzschF4sqaPGAFxgeYwgjP+d38dXrvx0qW4u6QgpayV1
	 xBVwNKknl0UlxTcEESqFOdz/BhwMP/mWATDZcL3eK6BKtKIxPOsZxXPQx5RGeM4ctqbm0
	 pn70PO4biCetDp/s5vIKQeYym8LbvEVMzIIpF1zbYd4CnUkMTOgNj7PavGrya7xEaBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNhDSimd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F22606A690;
	Fri,  1 Jan 2027 01:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNhDSimd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798765467;
	b=BvtyLr5ggetwXLXsri9a5JFX6SFGk+k04YSo9RdM/S1xJRQ9qslbHmgsACEUfNfi3BZW
	 ckplkEBmgXUjUWAYcIKIYraCkrRYsEcC753hU4Mb758dTvG0xa/NZvmpx8qn0NbMrbJrK
	 Zj/KYHsL1gCrJzSxSl3cPRROUBN5zPZZnrEbDsfD3sxY68JzBEVFd99mRhvMZfpbKlQWq
	 i8xgkEY6HjxyermvI9GgoxKTrCcsQ5mJKA7I8wGAx7pd1uPUdYBkMFQo/jPAvuu8ODmmK
	 2dyIyNhqt1w2c9P4olY3HNs004JG+/nwrUfal+sdzrHK6leiCAfTOXCfwWKJZeixerQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798765467;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9x9S6GDzEifbFROqsayPHX9VydjLsiODOb3MT2TLkvc=;
	b=fS/so1l22LY+25Ty17CaON0m+LYjb9/XpYFlFKBAYo2S4YZQRRkshMLWZWiC69Oh67TL
	 5JMk27Z4BWW+ZSKWPQaNKUIq6RbbOHJ0/0ax+2cAEDUiBd+ZhwFJ5mpoyKwE5ZJtCKJ5C
	 JcrXsJQ/2W3PZ0v89j5pVT+PavwgWf4XzYVoIdP0a5cgamyRiSdcsgaSq7G7uwYf7nOFl
	 DPZf6LU2dPNUc/Q4xkt4U2oHmF2Y42bIlA2XtkzMxgqC6ALNHucJfP6Jth6oHQ3m2Qwed
	 ULWreNdNpB+szQ5Wy/mguPHy6j9Rb1ZunAN7Qjji4dl9TPEQsZ48m/Drym5Flmv02GQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4B2B41F000D1;
	Fri,  1 Jan 2027 01:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798765467;
	bh=9x9S6GDzEifbFROqsayPHX9VydjLsiODOb3MT2TLkvc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TNhDSimdgBECExi8acdfYvB42D1YOOkCdUsIbW9qKNr0VhGm0FLGqtMVhYqWgNOb2
	 LMpVwSCltuu3YQtvEuK8aaRf3dFPsmBPYWkRpz28A9WxZrIAAjDy7DUKum9PF/2Lxi
	 cn/Dn1rkdXkzAGr9ra3EoMMQwdAS2y1mDl1BHHAOmhrNWNS1leGSCc75O40HvsFjTU
	 bUj00m2NpyO8CfzkzGMHtrazJ1oS7+xgXUiaBm2c2XToTnqxvt7zlk3dSqoYlRLefW
	 9SgdyxBmPQ9TzWxAJH1iQF1MiK5tL3MP8ZzWoXtuO2DlNtL073st2dKkal1W543RkY
	 IMrn+T4I6f6ew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CD46654F75;
	Fri,  1 Jan 2027 01:04:25 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Fri, 01 Jan 2027 01:04:22 +0000
Subject: [PATCH net v2 2/2] net/sched: cls_flow: fix reading of the VLAN
 tag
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
Message-Id: <20270101-tc-vlan-ingress-v2-2-5f32b2606252@jamessawyer.co.uk>
References: <20270101-tc-vlan-ingress-v2-0-5f32b2606252@jamessawyer.co.uk>
In-Reply-To: <20270101-tc-vlan-ingress-v2-0-5f32b2606252@jamessawyer.co.uk>
To: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, 
 Vineet Thakran <vineet789thakran@gmail.com>, 
 Stephen Hemminger <stephen@networkplumber.org>, netdev@vger.kernel.org, 
 stable@vger.kernel.org, 
 syzbot+433fcdf30a7bbd08fe2f@syzkaller.appspotmail.com, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798765464; l=1997;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=7MCpxLvS7foQtsLJeK1Fd3NH+3G6WVF1aO1A8f7AGHs=;
 b=czo2srih6VImXIwLVi3T22CcirXsNfB50Ga2vtMqN327/m13I2+TVjFV22qziz1rlYWyD+Icq
 g+l1jlwfwJ3BAvRHmml3sadfGYoGYd6XGJHSEYPozbi4c6TBtrlQ9XL
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

flow_get_vlan_tag() uses vlan_get_tag(), which is wrong for a classifier
in two ways.

If the device has NETIF_F_HW_VLAN_CTAG_TX, a tag in the payload is
ignored. On a veth device with default features, a frame that a packet
socket sends with VLAN ID 100 is classified as VLAN 0.

If the device does not have that feature, an accelerated tag is ignored
and skb->data is read as a VLAN Ethernet header without a length check.
On ingress skb->data is the network header. syzbot reported the missing
length check:

  BUG: KMSAN: uninit-value in __vlan_get_tag include/linux/if_vlan.h:567
   flow_get_vlan_tag net/sched/cls_flow.c:236 [inline]
   flow_classify+0x1b5c/0x2ed0 net/sched/cls_flow.c:326

Use tcf_vlan_get_tag(), which handles all of these.

Tested in a VM on net/main of 30 December. With TX VLAN offload on,
10 of 10 frames with VLAN ID 100 from a packet socket are classified as
VLAN 0 before this patch and as VLAN 100 after it. With the offload off,
the class is correct before and after. The syzbot reproducer was not run.

The bug was found, and the fix and this text were written, with AI
assistance (Claude).

Fixes: 9ec138101f8a ("[NET_SCHED]: cls_flow: support classification based on VLAN tag")
Cc: stable@vger.kernel.org # needs the previous patch for tcf_vlan_get_tag()
Reported-by: syzbot+433fcdf30a7bbd08fe2f@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2fbdf1.61d2ff64.2be1a.0016.GAE@google.com/
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 net/sched/cls_flow.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sched/cls_flow.c b/net/sched/cls_flow.c
index 2e1825f09ea1..e3661fa72fca 100644
--- a/net/sched/cls_flow.c
+++ b/net/sched/cls_flow.c
@@ -233,7 +233,7 @@ static u32 flow_get_vlan_tag(const struct sk_buff *skb)
 {
 	u16 tag;
 
-	if (vlan_get_tag(skb, &tag) < 0)
+	if (tcf_vlan_get_tag(skb, &tag))
 		return 0;
 	return tag & VLAN_VID_MASK;
 }

-- 
2.98.0


