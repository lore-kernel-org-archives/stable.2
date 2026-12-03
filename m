Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303000;
	b=L/7bwgREvRdsFPLkExHJM32tSVX5uTE2LNId4ELKBJyaNDeppDhRPmC3sLvPBTMzz+7P
	 0sUiOzoJDm7x2MZTZwjTlcEMZS+w0GnVGm/ssGB+1lrE18cA6WI1CQSweA8ZfTuJwnFj7
	 CVMQTrIo4RIT17Q/5GbBBKoXLm31qGzihMhF96HplTkHpQCEYZER01XNmVqV2eVyRjyfd
	 yaMs8GpprN7tIeThgWXOxUFBo4F+h3KesWNHWAGrRhDYupfkVR31OWBBIrr74YzwlY84u
	 BalZVWdUBb8sSVOcvII5u4pkTDZTFbZDyfYoVX4BV+UCahx6d1RmtzGCptrrTn8ixTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303000;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=98inL/yNQkJSaSi0XA8cs69fKuqGUsUu/ybUoMEohPY=;
	b=PVvsIxOO98m/gcBDFE12yEfl3lnHlVwoWDyaWqQFhFypDjo06QHoJVAQv+1JC9+gn56c
	 pM/LplE/AJcevOtpeSVmMs3ALvWNBFE9yt0nwpUoWm9BAIwcZSYtYfGyMHoX/p++qKhyZ
	 3fmkuxWhm4l/oV6cqqoaEmNF56rJVAaO/WpwGsGHIKf5UOpd18tfx5TpynvlAKw0r82+/
	 IdNLwho88OR/2hgCDcIQ7o6kBoHu4R23lYkE0W9j6u7OE2i7iQMSXohY492Np5A5aTvgu
	 ykh+ZSszVvtWXk3Nd4DXPOKEPDCaa1NsSn8DPR+NOlXBE/07F5rGR10Lv77yEH6+fTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GxrwMHrH;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D376E606A691;
	Thu,  3 Dec 2026 13:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D376E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GxrwMHrH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796303000; x=1827839000;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=98inL/yNQkJSaSi0XA8cs69fKuqGUsUu/ybUoMEohPY=;
  b=GxrwMHrHfWxz7EGUR4UyaWocO290DdLDdIAVxdDsjwGtSaex5iB06LiC
   gjnbzi/YdjC4ATX9KdaPBK/rWKE1WZfSZyE6teOmK1wkT+xZyM3i9Okmm
   4y5j6RP2XhdRNSYlssWziOSIVkNcB/8ladqNQezlZD3edsVk0j/y4DV+a
   45/LGY5WHE2S9ceNaLj3ExL0f0PPQsYlz3/IbA1vauVqjUX11awpLwKM/
   nTcadDdBGXCOquVF4C6QKtKw68Xre5I75EYTMwwtVkgRLbv/99rt0gLB4
   HQINnDbugzrKHfq9DdJyjvdb6h/O+qeAXPgWgMuLAaQf9UhkQuqf3p4sS
   g==;
X-CSE-ConnectionGUID: 9u/mJuvpSJ29mqjbuP3QlA==
X-CSE-MsgGUID: rgiT58yiRLyZb7xtTUhjZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5366934"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5366934"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:03:20 -0800
X-CSE-ConnectionGUID: QTAiUv/cTvmXJRJZtUh+Rw==
X-CSE-MsgGUID: 4ATlHU4WS0WY1r11XYKotw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14195741"
Received: from os-delivery.igk.intel.com ([10.102.18.218])
  by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 05:03:18 -0800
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
Subject: [PATCH net v4 3/5] net/sched: cls_u32: don't remove old HW rule on failed knode replace
Date: Thu,  3 Dec 2026 13:40:54 +0100
Message-Id: <20261203124056.547555-4-jedrzej.jagielski@intel.com>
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

On knode replace, u32_init_knode() copies the handle of the existing
knode into the new one. If offloading the new knode fails,
u32_replace_hw_knode() rolls back with u32_remove_hw_knode(), which
issues TC_CLSU32_DELETE_KNODE for that shared handle and so removes
the HW rule of the old knode, which is still installed in software.
For a skip_sw filter, u32_classify() skips it, so the filter matches
neither in SW nor in HW, while userspace is told the replace failed.

Add @new_handle to u32_replace_hw_knode() and roll back only when the
handle is not shared with an installed knode, i.e. when adding a new
one. On replace, leave the old HW rule in place, in line with
tc_setup_cb_add() treating a failed add as non-destructive.

This is a trade-off for blocks with multiple offload callbacks.
tc_setup_cb_add() stops at the first failing callback, so callbacks
which accepted the replace before it keep the new rule, and its
link_handle may refer to an hnode no longer referenced in software
once the new knode is destroyed. The removed rollback deleted the rule
on all callbacks instead, including those which rejected the replace
and still held the old rule. Since commit 695176bfe5de ("net_sched:
refactor TC action init API") skip_sw is ignored, so the same split
HW state is left, but silently and with the new knode installed in
software. Unless a netdev sharing the block is not offload-capable
let userspace know via extack that the hardware rollback was skipped.

Rolling back per callback is not possible, as tc_setup_cb_add() does
not report which callbacks succeeded and drivers identify u32 rules by
handle only. Re-offloading the old knode is not done either, as
drivers which reject an existing handle (e.g. ixgbe) or handle
REPLACE_KNODE as an add (e.g. cxgb4) would not be restored by it.

Drivers which destroy the old rule themselves when REPLACE_KNODE fails
(e.g. stmmac, nfp abm) still lose it, which is not changed by this
patch.

This is a forward fix for currently dead code, which will be uncovered
by the upcoming patch "net/sched: cls_u32: feed u32_replace_hw_knode()
with correct set of flags".

Fixes: 245dc5121a9b ("net: sched: cls_u32: call block callbacks for offload")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260813122242.1690024-1-jedrzej.jagielski%40intel.com
Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
---
 net/sched/cls_u32.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
index ae1b6476f921..7ec05629e860 100644
--- a/net/sched/cls_u32.c
+++ b/net/sched/cls_u32.c
@@ -548,7 +548,8 @@ static void u32_remove_hw_knode(struct tcf_proto *tp, struct tc_u_knode *n,
 }
 
 static int u32_replace_hw_knode(struct tcf_proto *tp, struct tc_u_knode *n,
-				u32 flags, struct netlink_ext_ack *extack)
+				u32 flags, bool new_handle,
+				struct netlink_ext_ack *extack)
 {
 	struct tc_u_hnode *ht = rtnl_dereference(n->ht_down);
 	struct tcf_block *block = tp->chain->block;
@@ -576,7 +577,11 @@ static int u32_replace_hw_knode(struct tcf_proto *tp, struct tc_u_knode *n,
 	err = tc_setup_cb_add(block, tp, TC_SETUP_CLSU32, &cls_u32, skip_sw,
 			      &n->flags, &n->in_hw_count, true);
 	if (err) {
-		u32_remove_hw_knode(tp, n, NULL);
+		if (new_handle)
+			u32_remove_hw_knode(tp, n, NULL);
+		else if (!block->nooffloaddevcnt)
+			NL_SET_ERR_MSG_WEAK_MOD(extack,
+						"Replace failed, hardware rollback was skipped");
 		return err;
 	}
 
@@ -951,7 +956,7 @@ static int u32_change(struct net *net, struct sk_buff *in_skb,
 
 		u32_bind_filter(tp, new, base, tb);
 
-		err = u32_replace_hw_knode(tp, new, flags, extack);
+		err = u32_replace_hw_knode(tp, new, flags, false, extack);
 		if (err) {
 			u32_unbind_filter(tp, new, tb);
 			__u32_destroy_key(new);
@@ -1189,7 +1194,7 @@ static int u32_change(struct net *net, struct sk_buff *in_skb,
 		struct tc_u_knode __rcu **ins;
 		struct tc_u_knode *pins;
 
-		err = u32_replace_hw_knode(tp, n, flags, extack);
+		err = u32_replace_hw_knode(tp, n, flags, true, extack);
 		if (err)
 			goto errunbind;
 
-- 
2.31.1

