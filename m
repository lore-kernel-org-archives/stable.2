Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798642903;
	b=kt7pUAjMMY8w8f0MOzSJuxV3E9Qyc8BOjCB1kGS0/0hzmdbDrmWWtXwdvolY6tL5yaAQ
	 p280FRffD95VZltmlmc0DuMnKJeXb86SL6i85dRh7ANHsYeOyJgGiZ8/Rz1e0ihc6P/iY
	 eyWjRx/4J5RDNXMOSaOc5krEFiE0dvGEpjL7EENfZO+b33i81ALp7vZExfcnXYt8lUCJ2
	 BRTi+OZRBSE9IKIlFM1QzO4tuZrF7rtmFocKKPEVj2qjaUMcuZ+uZzveYnaSKaQDL65Zi
	 mEJqBnY0meNx5cQ+JClq22L1yFiciX5gqe4+JusQ1bBSMCAFDXR6Mr/qifCeALHntMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642903;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GYyCvOLhtJ05af5RqPBO5BbVBQE5Ktt41l7iY0nZN1w=;
	b=r/YCyc7FUJ9H2Ipno1+DMMOomhj+zLK57Q5XTAp6R31Q41MTdappXzmk761wQnszp6z+
	 xQHkHGb3hbPGMbgLX35/kX5/j/P7txMvS9P+eyAIRfal5Fh5hMXAXarsjmA/bTfX9vDFj
	 VVQzraZM52ILPrHbqZiIaoGcQgLwxT95LyF6KqZNzUxbZ7CzR3g71rTyx+47mcvObe6HY
	 cp6D7dzQuQeI1+ZydP25DvGXdJXGpO4HtLhX5krgKo+j4s42eHMknpLIDfGtCg/0ae36Z
	 chjsmbFaF37hh4uBYE2j4h5HnN1DsFC8dwtpKviGeMZ1fq54FSB4opvj4l7rW8qr6dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D4Nynt/9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A5D606A31F;
	Wed, 30 Dec 2026 15:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4Nynt/9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798642903;
	b=IjzJNTfnMCXSZ/dR4OouGhlf141JERW393UVORYcNOBkbgYSynTAzv59XcWo10T382Ww
	 sXHtZVAvhxUHbW+PMPjbawdKLp+XqYWQSx2SNynXSebV9McodWHkiFA0lx5NaCmMsQ0+k
	 Ed9tfVy3M5uiRTtA/zDmp2y4PUXQsHkdvfgqZLbqIDxi4F2DDeD8lakJMVS4nw4Rygktl
	 P9Vfrai2xV9NttjgzxvLTH7NSb+GZSzWx6luxVSHzHC4ZjyR5NOltjvr/QWTHqWFD874h
	 crUVyONjeN71kG6egLe1an4OiHxDHacypVAvCnGnLIjJjC4kSDg4/x86coCEUUbZ18Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798642903;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GYyCvOLhtJ05af5RqPBO5BbVBQE5Ktt41l7iY0nZN1w=;
	b=0x/SgqK4uoxpGTzVndwe10qE6ULqtd/3e9ppZJHxMZKFPLTAi7Hz8goCMdI5n4MMrBPF
	 2pCHzuRbjiUnXzQ5+EO/x4r1UqYmhqcuU0gC9xHe6ZNDalJhtQrLXl7JPx+5TCtBa3QJs
	 nQUHV4Hb020wWhxatJd/rfdSh6/7gHpYqA/lp/DXGB2b9crQGEJZKbB51nRfnnWjaCb9Y
	 tu6VtQg2xv2e+SwZNZhzuNOc8vH6JOp4FSe2lvBWFEqB+U3CD9fMohTqPftauu1zuRwbX
	 i1gnfVZj87ZtylMVX3a9l88Y+Mt3UU+A+W4EqY77Ye6CeN4ssxfNKFxIvZ71zvyxTVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E73D61F000DB;
	Wed, 30 Dec 2026 15:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798642903;
	bh=GYyCvOLhtJ05af5RqPBO5BbVBQE5Ktt41l7iY0nZN1w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D4Nynt/9w3cgpp6ICnodjniolit1frwpq3a5kpgNN48fVF4Sj4roOwD/jvK4b4sfi
	 o9GChnFJyL19/QLzxkqRSlWLSakSoWaq7Sech1EJ6WyA+6IGCB09zB84D0NIX9lE97
	 A3975UJYzvokerGVPHiVDDLpEnLvR6tjYTecEovo62H0ua2cHbz6xHBzlN7D2dBQvN
	 BJT2bqejDCBPZwnyzl2yKUyBQnp+q4GL0fyscwzd7pFxYE6AVCERWfPnzAmpxkPA43
	 bhb4H7eTdvOGYSndVKzsBwHToW/xC1n36VWBXndQBokkMREyGyEoqzrwhB6xOdIcyp
	 681dzsqjy5s7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7282058B9D;
	Wed, 30 Dec 2026 15:01:42 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 30 Dec 2026 15:01:39 +0000
Subject: [PATCH net 2/2] net/sched: cls_flow: fix reading of the VLAN tag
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
Message-Id: <20261230-tc-vlan-ingress-v1-2-80bb9c34e2b4@jamessawyer.co.uk>
References: <20261230-tc-vlan-ingress-v1-0-80bb9c34e2b4@jamessawyer.co.uk>
In-Reply-To: <20261230-tc-vlan-ingress-v1-0-80bb9c34e2b4@jamessawyer.co.uk>
To: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, 
 Stephen Hemminger <stephen@networkplumber.org>, netdev@vger.kernel.org, 
 stable@vger.kernel.org, 
 syzbot+433fcdf30a7bbd08fe2f@syzkaller.appspotmail.com, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798642901; l=1802;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=kRrPrxp3tlWiBDwK4dQu6/boLk4LNMG2ISVje35dzgk=;
 b=7NWY8PFozvSRiSbhAnkHYr3Oh7dI4vCpyiBoiv/tbNAHsBGSXzCe9TzxyCUF8RbvFD34EPajN
 o/297sqR1CWB/QnpiWTDJWQvfdw7b/lK1kW63CzseXOeRSiuIq+C35A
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

Tested on net/main: frames with VLAN ID 100 go to the class
for VLAN 100 with txvlan on and off. The KMSAN report itself was not
reproduced.

The bug was found, and the fix and this text were written, with AI
assistance (Claude).

Fixes: 9ec138101f8a ("[NET_SCHED]: cls_flow: support classification based on VLAN tag")
Cc: stable@vger.kernel.org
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


