Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043177;
	b=ecX27aeF/7X41V1qAFBkXPELkbzsQ2L8LOqZ8eIMPYrXDBEU4xNeUi1pIvA/I2QDxWFg
	 +45qP6Jx3FTvd6e5oKO/USySipvSMsn5aFfXhmkuSbmdHixzZQrK81Qkdoq6b/dlPO/4X
	 YmwQs9/7RFMPm24w9VCYU0ut7YJ0ffHy9jTjeJB4rCigWzSqrj1nAkrGbfV16XipeXkeI
	 NV+d7Eeo7FkbydyO7qPen8mzTUrbr2tIQy5Mh5AI+hrpukJTCeW33g4Tj1jpcBRZGaH6J
	 T64KuJkVe1OFTVUZBFu0pPqjgIK8YwKcGBRxSLQGPA7BLxpi2/RGM150nnXSpfPeM1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043177;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DJg1YXG5o83fuW8MScqybaER47pOq/xXZ+y7UEOInEo=;
	b=HJfTpDf6Hd7eSEnKi+sqZaOvkKMqSwrd6MJ1WBrgtIU8jBGqih91Pm4ED0fO/t2JjiBH
	 MKqceITmpa4ErsZr9a5H5AFr/yq6L6+rOAVaf8wpHm3Ui/Ig8kHuQY4EDbTRJM7qF0s28
	 Vc4k7K0x9U9dvf3A++oJdx7FNLph28aZp/XWwJl8i7S+WDA+0XLR0KNmyC7oNCfS5lEb9
	 c+NbgktlO/HYE6j1oENhg8uLXQVmjCyKYKUgdsmmB+YYVNeDD8lFILQ82hbCx5t1CLXZF
	 6AHi5G1gAJI0x9/QkkRafyUQNWXKKEQUnyFC4YDP72TS0cPnnWMEp5AKIX/IoZEgvmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hscaISPg;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3F2606A332;
	Mon, 30 Nov 2026 12:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B3F2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hscaISPg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796043177; x=1827579177;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=DJg1YXG5o83fuW8MScqybaER47pOq/xXZ+y7UEOInEo=;
  b=hscaISPgPz1yAO+uhDKC0ne68QzmNxzp8j/OYbKLKZHzDLRdqTlUOZ+y
   DePoyDgvz9woY5i27JtIRplwLu73uLWYRMBSga+7kh3atfrIbiiFSYGGq
   iqeH30tLorxZ/0b+La6/L1YtvLDstIK/69qr6c47QjwW4qpzSsvBLqgo5
   wa1XUXybuZX8901LmUFWnMJxc3/UBzY4bCy0Q5RxFeskGr54j4BFv6kTc
   ESFW3B77zZznhDyMhcuAZrSgavKyZqysusKbePIMBN7I0kRIYwfito/WU
   M1GdngnIIvthCmw1mNEcxG3Mo/W90e84KyjBJYhs7hiesmQgxnmCs0N1q
   g==;
X-CSE-ConnectionGUID: iZhXST3ER0qEWWyhKCcD4g==
X-CSE-MsgGUID: YqoEO48vSfa2z+9o0nYuGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4778568"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4778568"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:52:57 -0800
X-CSE-ConnectionGUID: wHqEpLBwTlm2hi479yHFgA==
X-CSE-MsgGUID: hAQpGS9GTGqoJyceKX6dxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12957182"
Received: from os-delivery.igk.intel.com ([10.102.18.218])
  by orviesa002.jf.intel.com with ESMTP; 30 Nov 2026 04:52:55 -0800
From: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
To: netdev@vger.kernel.org
Cc: anthony.l.nguyen@intel.com,
	kuba@kernel.org,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	edumazet@google.com,
	Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
	stable@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net v3 1/5] net/sched: cls_u32: fix linked hash table refcount leak
Date: Mon, 30 Nov 2026 13:30:24 +0100
Message-Id: <20261130123028.516696-2-jedrzej.jagielski@intel.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <20261130123028.516696-1-jedrzej.jagielski@intel.com>
References: <20261130123028.516696-1-jedrzej.jagielski@intel.com>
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

When a new filter is created with TCA_U32_LINK, u32_set_parms() resolves
the linked hash table and increments its reference count, storing it in
n->ht_down.

If u32_replace_hw_knode() subsequently fails, execution jumps to the
errunbind label which frees the node with kfree(n) but never drops the
reference on n->ht_down. This leaves the tc_u_hnode refcount permanently
elevated, preventing it from being freed when the hash table is later
deleted.

Drop the ht_down reference at errunbind before freeing the node.

This is a forward fix for currently dead code, which will be uncovered
by the upcoming patch "net/sched: cls_u32: feed u32_replace_hw_knode()
with correct set of flags".

Fixes: d34e3e181395 ("net: cls_u32: Add support for skip-sw flag to tc u32 classifier.")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260807100356.1083774-1-jedrzej.jagielski%40intel.com
Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
---
 net/sched/cls_u32.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
index 91f4e6458785..c544c8e4e876 100644
--- a/net/sched/cls_u32.c
+++ b/net/sched/cls_u32.c
@@ -891,7 +891,7 @@ static int u32_change(struct net *net, struct sk_buff *in_skb,
 		      struct netlink_ext_ack *extack)
 {
 	struct tc_u_common *tp_c = tp->data;
-	struct tc_u_hnode *ht;
+	struct tc_u_hnode *ht, *ht_down;
 	struct tc_u_knode *n;
 	struct tc_u32_sel *s;
 	struct nlattr *opt = tca[TCA_OPTIONS];
@@ -1221,6 +1221,9 @@ static int u32_change(struct net *net, struct sk_buff *in_skb,
 
 errunbind:
 	u32_unbind_filter(tp, n, tb);
+	ht_down = rtnl_dereference(n->ht_down);
+	if (ht_down && refcount_dec_and_test(&ht_down->refcnt))
+		kfree(ht_down);
 
 #ifdef CONFIG_CLS_U32_MARK
 	free_percpu(n->pcpu_success);
-- 
2.31.1

