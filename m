Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.220.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668448;
	b=zTy8awhMheksaq9X64Z32X8B7VSjmi1qchTz65Em10zuKexoBzIE9ODfWhYGtJsE6m2p
	 Ps/K6ibDtw9kYVixUg0A4fLJWOSPtWhWNBAHWiE5XUAwXZROrr4fF65p/yZEefaELMFDu
	 ZYYmPoDOrFlZlLL7QjggrrdfgjrAEl8jl7gfXRPPU2LN9nnbE6OsSGmJqcQgOBdLQOEB+
	 D1wjAdjqc9y9PpnFscnxJhdZpHaNn8t9P0kTir7ROabhjk5Kq3ppfmLFEhiolwRtZG7Nm
	 5WjWgEVwe5Fr2adDjOWPBvJdVbic0ZCzxa7bxtbm/GNptySBSBJ49UFQHr+rQj1qmRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668448;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Continue-Bored:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-CM-Envelope:
	 X-CM-Analysis:X-AuthUser:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lA72NW8+79+V/Ttz7SFUCjZ5qDqHKWfiv0pOvxGrg8k=;
	b=oJNFnvRytHWYwdLzcPK62fXTZKF6Htz3UQo8P7/wCWFoLc4jjJet3FpWCxvvv/qCxGbw
	 REy63pNk2UESv9yVw+djUNe+uutwGx0LWfdlg3F1baRUrbflKQS6gDtR8QYso6aYAM73/
	 YLY+fHFwniyQveBkXS9YDH0gjCCeeSqOXxs04Au0eNBkUZLAjtCRmUJrunrUQaaxUJ9gV
	 XLT4aG4ZUxZF0cf2aIaOk74VVSVQ+q3f6kZ8E8yzytIlhKNFOuSNmjKa4xL3jCBH6uYQT
	 fQ2JbaK557g9hKuQjswF3H5kwp0dGY74d7eBKUaaarz2GGtZfc6YExHjNtnuzURJHvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ioarx.com;
	spf=pass smtp.mailfrom=ioarx.com;
	dkim=pass header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=eKVIY1n3;
	arc=none smtp.remote-ip=23.83.220.53
Received: from dwarf.yew.relay.mailchannels.net (dwarf.yew.relay.mailchannels.net [23.83.220.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B0E606A687
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B0E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ioarx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ioarx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=eKVIY1n3
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id C9D8D64332C
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:07:20 +0000 (UTC)
Received: from fir5.relay.mail.hostinger.com (100-103-62-29.trex-nlb.outbound.svc.cluster.local [100.103.62.29])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id 2D94D64233A
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:07:16 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
X-MC-Relay: Good
X-MailChannels-SenderId: hostingeremail|x-authuser|security@ioarx.com
X-MailChannels-Auth-Id: hostingeremail
X-Continue-Bored: 2b2c7ba112d0a5c0_1798668440739_2770492763
X-MC-Loop-Signature: 1798668440739:827813296
X-MC-Ingress-Time: 1798668440739
Received: from fir5.relay.mail.hostinger.com (fir5.relay.mail.hostinger.com
 [148.222.54.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.103.62.29 (trex/8.0.2);
	Wed, 30 Dec 2026 22:07:20 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50Ijoic3RhYmxlQHZnZXIua2VybmVsLm9yZyIsInRlbmF
	udCI6InNlY3VyaXR5PWlvYXJ4LmNvbSIsInhfY3VzdG9tZXIiOiJzZWN1cml0eUBpb2FyeC5jb2
	0ifQ==
X-Hostinger-Mail-Id: 5f516ab6049d11f2999bbc2411963110
Received: from smtp.hostinger.com (136.159.30.183)
  by smtp.hostinger.com (KumoMTA 172.65.255.143) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id 5f516ab6049d11f2999bbc2411963110 for <stable@vger.kernel.org>;
  Wed, 30 Dec 2026 22:07:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ioarx.com; s=hostingermail-a;
	t=1798668435;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lA72NW8+79+V/Ttz7SFUCjZ5qDqHKWfiv0pOvxGrg8k=;
	b=eKVIY1n3u05XEyN1xmQd1I43151pogga7hlynHGC8kfRA84L9XuaKQ2cAmPDhZPl2RrhkN
	7eYoeBXY9DZ1ngGPQDGd7qek6NHoucrvglCdgorw0QsZYfnnW9BrtlUynApRgHzSVxUkQi
	V4MLgP8DwJ6aY/UyY+YgP6O1ZkSoma1YITKQhZJ2Rlg32wEZQceECXZ6ShkdSOQbp5db9Z
	3YSZhxtrZTIgeGMceK07T8081Teqm3TuKyt5z1BSLKOOUXU7o6AXPs7zavLuguVA8ipwpE
	WOCMrh8xFlVS1fE7pqHr9r1NqZiiaO0GQnhhEMm9d0ZUT41Bov0zx/1xLwxSqw==
X-CM-Envelope: MS4xfNfplEJijTG0COxV/z172GwXrERqr4AbJB5inAKWNb/dZ4EBFg+J/+h+qdG+1nKewB5fSEWEt0PuQVlm4GBsFuOQvS+5gLq9qBgF8eSMPan9jXzyxnSk BMGCOme62vdhVQoNEmwVHILD63TTK3YG1hsdrQf8n3miQgJHso4wmi0SCl2SpJ8fvzmB/Uwv51E9xAABjMZiF8ysKLI2hd50lgFmYNRIOc+p3OcUooWA7qnh S0YoviBlPyJIStW76uGX9n+QPGLis9ppzdj/YMZ8i7LvEKgWrXKWvtLsKUeKDvrIrnla5lmBVAEqpLYittfocVftJX9cKQOh1FGIgz37WN4kOPOk5XvE1qyM 4b9R0m4Wn58UmrPxYxnGIYzDkspKpJ/dcGjzFSGYbaG9pSvCGruLf51nC4/eCb2xHT4QmS2s
X-CM-Analysis: v=2.4 cv=CoDtcW4D c=1 sm=1 tr=0 ts=6b358093 a=E0bnLSsyYiZzMZiXWNkdgA==:117 a=E0bnLSsyYiZzMZiXWNkdgA==:17 a=pUM-KoujPXoA:10 a=pGLkceISAAAA:8 a=3HDBlxybAAAA:8 a=YyWad-C4AAAA:8 a=zYl_dL4rguxQz9dQqLYA:9 a=laEoCiVfU_Unz3mSdgXN:22 a=axF2gdSAH91XkHQ5xmYM:22
X-AuthUser: security@ioarx.com
Received: from Ruzbahani.ucalgary.ca ([136.159.30.183])
	by smtp.hostinger.com with ESMTPSA
	id kCChMIWANWugDToA1MgVLw:T6
	(envelope-from <security@ioarx.com>); Wed, 30 Dec 2026 22:07:13 +0000
From: Ali Mohammadi Ruzbahani <security@ioarx.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Weiming Shi <bestswngs@gmail.com>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH 6.18.y 5/5] netfilter: nft_set_rbtree: skip transaction elements during GC
Date: Wed, 30 Dec 2026 17:06:07 -0500
Message-ID: <20261230220608.3513-6-security@ioarx.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230220608.3513-1-security@ioarx.com>
References: <2026123035-synopses-famine-8586@gregkh>
 <20261230220608.3513-1-security@ioarx.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Weiming Shi <bestswngs@gmail.com>

commit 86b6471e690c67d4c5a1892993f34e080f1eae9d upstream.

Since nft_set_commit_update() runs set commit callbacks before processing
NEWSETELEM transactions, nft_rbtree_gc_scan() can observe elements added by
the transaction being committed.

The scan records an interval end in rbe_end without checking the element's
transaction state. A later, unrelated expired start then moves both
elements to the expired list. The synchronous GC queue can free the new end
element before the transaction subsequently activates it, causing a
use-after-free.

Only consider elements that are fully active in both generations. This
keeps transaction-state elements out of the GC scan and preserves interval
pairing across skipped elements.

KASAN reports:

  BUG: KASAN: slab-use-after-free in nft_setelem_activate
  nft_setelem_activate net/netfilter/nf_tables_api.c:7047
  nf_tables_commit net/netfilter/nf_tables_api.c:11137

  Allocated by task 130:
  nft_set_elem_init net/netfilter/nf_tables_api.c:6794
  nft_add_set_elem net/netfilter/nf_tables_api.c:7523

  Freed by task 130:
  nft_trans_gc_trans_free net/netfilter/nf_tables_api.c:10506
  rcu_core kernel/rcu/tree.c:2919

Fixes: 1e3b9e1c77fe ("netfilter: nf_tables: call set ops .commit when building new ruleset blob")
Reported-by: <co+ee5e50ef2670e5f4@bugs.sh>
Assisted-by: LLM
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Ali Mohammadi Ruzbahani <security@ioarx.com>
---
 net/netfilter/nft_set_rbtree.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/netfilter/nft_set_rbtree.c b/net/netfilter/nft_set_rbtree.c
index c00ac231ccda..2874df593fde 100644
--- a/net/netfilter/nft_set_rbtree.c
+++ b/net/netfilter/nft_set_rbtree.c
@@ -907,6 +907,8 @@ static void nft_rbtree_gc_scan(struct nft_set *set)
 		next = rb_next(node);
 
 		rbe = rb_entry(node, struct nft_rbtree_elem, node);
+		if (!nft_set_elem_active(&rbe->ext, NFT_GENMASK_ANY))
+			continue;
 
 		/* elements are reversed in the rbtree for historical reasons,
 		 * from highest to lowest value, that is why end element is
-- 
2.53.0

