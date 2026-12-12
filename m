Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797041739;
	b=5Smn32XytuqVTIUCmJMzFmVcrzQg5edcuO0i3emqLg4l7dKA+nn1s9A2WiDgBzowW6n7
	 dsYa45O0LZd+abDgRXuM4HrEXzuy+Kc7yVHL2RywSKjxQV0gbMb98hMhGIOKXmDsx2tOO
	 T/DvXUfXHUmEu/EsLWC0RwhsD1Xt7YnKbRNqaNZerZoh0IIEwr92A5dHdhj1ZQnNwa2Vi
	 YjZD444eC2vlaTs+7EIHXicVIkzDkin+s18qkJJSKhsruLnBOJ93nkitr8jKYkZs2FWSG
	 Z0jYjGUdWeNt8L4oSIHe77k9i9F3QvYUM4P/QP/2IWbfTQBeDLeNLSHDQgbMg06YPTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041739;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5/DYvofATF+VY0tSU3we78mPDjHEpKez56B0ciULRVQ=;
	b=MYJZR3AgjEg5Tn25tFIqi8YcrgIPQIAKIGdlU4176trQi4dSCHIq/B5vcr21Ut1dQOZb
	 RthTTQBLCucOM3r9GNZcoRMBSBDjg+4KJ8LkkuZjczwNe4P9FxSUX5fR2cdmZdPGh9K4R
	 cjtgd/c2I8waMeuuQaVniJ0hhqD/vSpFeUcp9BqHEsI9nlRgBoOuW71msMvfEHKHXhwCW
	 w8/MFY+rjIzNykHmLVUwnZaUiOw7kRm4enSk0m2kE/PNnpZ3z648WK5/Pib6G7RZzzOhg
	 rFaFiG5p1oUvo3uM+poKYz2zxt4cKs8gHdJr46jn0IayDoEfJt/eY05aYtGkoM9ZbSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j28IEPA0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1CDA606A32E;
	Sat, 12 Dec 2026 02:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j28IEPA0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797041738;
	b=IISOjpufnneu6YwjLCUz7VX2ajXEvX6/HDktqpPMhTRnBbZAv5D5SWWfCJKOgSiaudUl
	 IbJHn0A8MGVQfccdwTJ0hYjWK2BJIiajj2i4aG927LQnC73MqSASa930eTY2mjIBjBWiJ
	 9Lh4RI/kYpvNGq/Y+h6SZiKxmQNTMU3jBmQFqz6+b56ZTXG1uSlJgHEOCfNazkmtsUQw3
	 W3cIGo+6KJYlDxy3NUh59pa7LawVQhxC7RxwOj3Jj2C94bvDp5UBmPfDcT6x8zo+qxxEf
	 mKBZII/Evkt7UH0L8jqlSItNIgv5aPyF4MHgGNXlfbUzpohNdmBSNzJbmFOnsx2BVNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797041738;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5/DYvofATF+VY0tSU3we78mPDjHEpKez56B0ciULRVQ=;
	b=bR9ehb/XvIIgUkeR+H3dBDId0Z9/xuhwUCXfsXdy5KV7jKcZBeemH3iVetwrKnypos3T
	 D1vVOidFOPyNp9cro56g/Pj26Hyt7ysaaxBfrl8XHriWR50yqGmXUHcHTwkUzjxOPmLxG
	 77vQzg1wXXHK0kohCCJxrNPTuUjh5MvOqx5+vKdUHBlGWYhSiF0QtT6ar+X8spd4RP6dX
	 qJ/5tL0XoqzBRlZY5UvSkpN+I2K5Xy//cATtgd0l7JP8RkT8U1EoBLjhQrr6ROksTC+SP
	 8xkaQB6O6iFRKbrdt8zjnE44hlGD301jllPmUFzVhzq8/PxDutJiWkeL6VIksrL9Ukw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2AB6B1F01564;
	Sat, 12 Dec 2026 02:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797041738;
	bh=5/DYvofATF+VY0tSU3we78mPDjHEpKez56B0ciULRVQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j28IEPA0bx5BbzYpu/empqYzhYiYfORZvRymyZGI4aCv+gl/ZxYk5N1CCf8gGu+eC
	 VHtsJLSMU8AHqnlQmCEYXgotfzor/MRi74pTEflhBlrXcrCwMotLUlN5re256Saawx
	 WTtOIeYUMqv90+UTDY7/k1XN0vlB8a8mvuIWCANRw6LdJKR3y+rLUYm1CXmtbISFVz
	 bemS5SMvyjDfMrFEOwjJ5wnP0shBu+9dC6hfgPN8iQ5tKcvqgMRLf65VMQeokbXWj0
	 sB3H1kEufUlOQy8iuX6K4Ak8kW2iUypkcqTonUumnGKPsjfkT2h5+79ijo/8eZW7ss
	 NCeX0ukm0kNHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ABB7452BDE;
	Sat, 12 Dec 2026 02:15:37 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 02:06:02 +0000
Subject: [PATCH 6.12.y 1/3] wifi: mac80211: drop oversized fragments to
 avoid extra_len overflow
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
Message-Id: <20261212-wifi-612-v1-1-25650eef67bf@certik.com>
References: <20261212-wifi-612-v1-0-25650eef67bf@certik.com>
In-Reply-To: <20261212-wifi-612-v1-0-25650eef67bf@certik.com>
To: stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>, 
 Yuchao Zhang <ndaugoing@gmail.com>, linux-wireless@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797041161; l=4292;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=ZV9uTmHS7hjOuYhylIhe/ZxOUxTixs/CrnN1vB67gfQ=;
 b=h+8GqVEKCfaBzzxm4/YKCLJAOr21QGlraFU2AkKNEja13731/RwL53yFgUuGROUanqDXHxJVV
 xsHqBmD/OX8CYKJ/3Wmi4YB63S4PtZuIlLmhtuNiQYaLjxqvw9Pgjrx
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Yuchao Zhang <ndaugoing@gmail.com>

commit 5e4f3509793b4db2c0835340224743db680e861f upstream.

In ieee80211_rx_h_defragment(), fragment payloads are accumulated into
entry->extra_len as subsequent fragments arrive:

        entry->extra_len += rx->skb->len;

When the final fragment arrives, the head fragment is dequeued, and
pskb_expand_head() is called with entry->extra_len to ensure sufficient
tailroom for all queued fragments before copying:

        if (skb_tailroom(rx->skb) < entry->extra_len) {
                if (unlikely(pskb_expand_head(rx->skb, 0, entry->extra_len,
                                              GFP_ATOMIC))) {
                        ...
                }
        }
        while ((skb = __skb_dequeue(&entry->skb_list))) {
                skb_put_data(rx->skb, skb->data, skb->len);
                dev_kfree_skb(skb);
        }

In commit 69f132236827 ("mac80211: shrink struct
ieee80211_fragment_entry"), entry->extra_len was narrowed from unsigned
int to u16 in order to reduce structure memory footprint.

However, an IEEE 802.11 frame sequence can contain up to 16 fragments
(frag numbers 0..15). If a sequence of large fragments arrives (e.g. from
a malicious peer or rogue AP), the sum of fragment lengths can exceed
65535 bytes (for example, 15 fragments of 4400 bytes total 66000 bytes).
Because extra_len is a u16, this addition overflows and wraps around
modulo 65536 (e.g. 66000 wraps to 464).

Consequently, pskb_expand_head() allocates only the truncated amount of
tailroom (or is skipped entirely if the head fragment already has >= 464
bytes of tailroom). When skb_put_data() subsequently iterates through the
queued skb list, it appends the full payload into the undersized buffer,
causing skb_put() to trigger skb_over_panic() and crash the kernel in
softirq context.

A legitimate MSDU in IEEE 802.11 is at most 2304 bytes (or up to 7935/11454
bytes for A-MSDU, which is not fragmented), well below U16_MAX.

Fix this without increasing the size of struct ieee80211_fragment_entry by
checking whether adding the incoming fragment length would exceed U16_MAX.
If so, purge the queued fragments and drop the frame.

Fixes: 69f132236827 ("mac80211: shrink struct ieee80211_fragment_entry")
Signed-off-by: Yuchao Zhang <ndaugoing@gmail.com>
Link: https://patch.msgid.link/20260918034004.85078-2-ndaugoing@gmail.com
[assign a separate drop reason]
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.12.y keeps the drop reasons in an older enum layout; the new reason
goes there. The rest is upstream's.

Tested on v6.12.121: W=1 build and QEMU/KVM boot with hwsim. The
overflow path itself was not triggered.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 net/mac80211/drop.h | 1 +
 net/mac80211/rx.c   | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/net/mac80211/drop.h b/net/mac80211/drop.h
index 59e3ec4dc9607..77d18db4a5145 100644
--- a/net/mac80211/drop.h
+++ b/net/mac80211/drop.h
@@ -67,6 +67,7 @@ typedef unsigned int __bitwise ieee80211_rx_result;
 	R(RX_DROP_U_UNEXPECTED_VLAN_MCAST)	\
 	R(RX_DROP_U_NOT_PORT_CONTROL)		\
 	R(RX_DROP_U_UNKNOWN_ACTION_REJECTED)	\
+	R(RX_DROP_U_DEFRAG_OVERFLOW)		\
 /* this line for the trailing \ - add before this */
 
 /* having two enums allows for checking ieee80211_rx_result use with sparse */
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index 415d16ed08084..cd40f277eabf7 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -2379,6 +2379,12 @@ ieee80211_rx_h_defragment(struct ieee80211_rx_data *rx)
 	}
 
 	skb_pull(rx->skb, ieee80211_hdrlen(fc));
+	if (unlikely((u32)entry->extra_len + rx->skb->len > U16_MAX)) {
+		I802_DEBUG_INC(rx->local->rx_handlers_drop_defrag);
+		__skb_queue_purge(&entry->skb_list);
+		return RX_DROP_U_DEFRAG_OVERFLOW;
+	}
+
 	__skb_queue_tail(&entry->skb_list, rx->skb);
 	entry->last_frag = frag;
 	entry->extra_len += rx->skb->len;

-- 
2.43.0


