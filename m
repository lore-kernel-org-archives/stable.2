Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302999;
	b=12aH9NpwweI1HKFgo8FVBim9AeyqlIhFVqYfJEbR4mCxwv8LOCDgwoq2Ao+LkYiULp6/
	 nNcM29GooQCkSAYL12QV+FP3n0HENJfuB85W83WCTygoLhQmJPYicKxUgcgkgmr8lOdzu
	 wIhIRwhO+3lk2QUOnev6FA+o7sVCkJNRrn9uaaFQXZSFrRNd6I7heKwmuFaMy03BOdKTm
	 WePT7+Q1S++gfhYIftxBgb1GR5K+RyDr2b0ve0FX+2D/j+jowXotESGSiP38Io4WFFREa
	 7zHkVl78X3kkIwAN2fBPVBJsqSv4qQhU1K2eQa3Cxdck+933Sx0RwdkOKL2ZO6xG9yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302999;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DJg1YXG5o83fuW8MScqybaER47pOq/xXZ+y7UEOInEo=;
	b=0dwCruD/ND8vWPlk39dBuUG2o57uBTyGw+shb5Xj6BBqn89qGv5zkA4yts41kJFeIId3
	 y5uqffyA73YGixbnwKcxK1Ygx8tCE0gANWUKiZz7ccMThRjtj6nMUbDXtRQCbUAlint/a
	 7XFkBImfhkLvqEVqwMME5QLUeXXSiU/r0Ui9kBdGMIknBp/qbt+ft6tU8Xjpe1zVna3/w
	 faSbpRhusDxEb0o6fk9QDI3k9hv0XUy2aiQkhBSr3UkseXVzd3r5HhdBhrt2CPQWb708p
	 fsyX3e83qkDwI5XRdsR4soepS/uW+aEjOibNnwcRvgh8j1VsCJjD8u2YBl6vTkAo+4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hnAu59uW;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91754606A683;
	Thu,  3 Dec 2026 13:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91754606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hnAu59uW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796302999; x=1827838999;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=DJg1YXG5o83fuW8MScqybaER47pOq/xXZ+y7UEOInEo=;
  b=hnAu59uWoHeMdcBBS1K4/zbw8jVoTEJtNouq6W0UsxKFhTWuvTG3Crbq
   hvbdNfkCoChRechtdqoeoS2pYiKBmgIbtlvBfFgyd4dlk+6rfsT6joB64
   q43pfgT3FwSzCNQvOu+FsIv+GbALaNGPS/LhECJQmo5X/6SZrE0lrg9YM
   VCr99ylD1knDCo41soUpWXOusf5xl7JMfzELe3Weu7wUqwnUa/OYN3moz
   58CT4X1RLj3fl4O3bSsjE0MWJFjl98Cy0NCizZgsYhFY1P/9wlL3iDp9T
   Fft1lfVCrbnyQUi/R18MKO6UNI1vpXccTxs7CWM14A9Sx70GXV6Z5g9P0
   Q==;
X-CSE-ConnectionGUID: koLliw/xR86PrxdWG4uI3Q==
X-CSE-MsgGUID: 4G8Kh+3URTuIpb2iJikiuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5366913"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5366913"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:03:15 -0800
X-CSE-ConnectionGUID: LlVU8NRrRbGtVu6JkOcOFQ==
X-CSE-MsgGUID: qncpTxzaQ2Wyt5VOse4DtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14195734"
Received: from os-delivery.igk.intel.com ([10.102.18.218])
  by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 05:03:14 -0800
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
Subject: [PATCH net v4 1/5] net/sched: cls_u32: fix linked hash table refcount leak
Date: Thu,  3 Dec 2026 13:40:52 +0100
Message-Id: <20261203124056.547555-2-jedrzej.jagielski@intel.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <20261203124056.547555-1-jedrzej.jagielski@intel.com>
References: <20261203124056.547555-1-jedrzej.jagielski@intel.com>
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

