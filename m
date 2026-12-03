Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303020;
	b=AVsyh2NL9bQXP+VM5YBDbO+SaSuqPALjEg95AMQSxGG/OIDJzZR7oSSROVMp36YyujwN
	 56sa+9iiAibZxjoFSD7h6xwXbTkAvMDZQyX1oRaP7Q5jbNnJQXr+MuKcax9RbecXTFFix
	 6nYGQVC+Y84wpkN3AAx/2jmsz+xhe2rLaJzpK91QjU0MUB/KDlCsgyVkvCc/6tgKFWpcN
	 jti/tB8aCH0yzN2au+Zl8/gwuyBDTMj++/szghxaxpJ9dvFIDeIVc0yVtM4K4c/8KVrHv
	 cpUdS0yGbwuY4r02w0BejV2Pi1RPe2ZZxawiZs6g+4IYoJqcehwqDjqB1duUAaw3ECw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303020;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IPQhE7SWecwbpeNcOEql6W+k/iNcz9nc90pOEwNMBms=;
	b=yNgXbymhDHhy5lywbXPSLhYkL/iaU+GYBBqQYXdUw7lllcDLyI7Cy1++3U3taLh81EkY
	 7bRpIgwEoVS/X2bTe8PQnlhXY5K24VMcrx26Nus4Nx6U/LFUUFD2rsO9xxFvu1vT6YOYx
	 b+ptUmz5z0lWJiwxYawC50Rg/vC9Sg3akERE1ff46KDm0MV24qO13cD7iX4xwrsmNa7iH
	 82WmOdfcHyzoAQsdYdqDmTn2vAn70o8JetN7Cw7J+bt4EV8W3X9n4OPY8JubkblYNqPQY
	 swQRvEifpsyGploS406in1BHzbf8Ichd31SakL6hlDv1bmIbAEpgRGIxfnuHa/NC3QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DywZnYQ7;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94CDD606A322;
	Thu,  3 Dec 2026 13:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94CDD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DywZnYQ7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796303020; x=1827839020;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=IPQhE7SWecwbpeNcOEql6W+k/iNcz9nc90pOEwNMBms=;
  b=DywZnYQ7H/tqywuREhMfIqOMkiY63pVq/kwgAA3mQmzgRK+AifT0f2JE
   8ngdiP/iD5/UWvosREINaSx71XvDg2xEbA5HpOlsmgGqbfhYo5KRQDM+Y
   eDu3HaIO7CxUzp42h8GCzKazAQGAoaaLYIRMO6C7+cPhPkQizSmA/lmmG
   3ozEqnipxzkWXxhCdqo6Ffh6j5nFM4t3jWNhKUZstsHrMsaNCwVqJsPgB
   dal/JXRddAIfWB3uj6He4837lL9rsHhUtPik7i0Ol/B2fdyodhEYA2kjw
   K358qvlS9HO1ehEAbXCcNDIcLwMGsEPu2JV75zLUCMd/66DxS2Q9yIygj
   w==;
X-CSE-ConnectionGUID: lRgeZKmdQQ69iPM8mlE6cg==
X-CSE-MsgGUID: mjnIQ/PyQLy1KrojNQiYxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5366944"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5366944"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:03:22 -0800
X-CSE-ConnectionGUID: HHt0xvB4RlqfgNpKoSTTug==
X-CSE-MsgGUID: Ko+Y6IRnQLaV6gJT6XMcYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14195748"
Received: from os-delivery.igk.intel.com ([10.102.18.218])
  by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 05:03:20 -0800
From: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
To: netdev@vger.kernel.org
Cc: anthony.l.nguyen@intel.com,
	kuba@kernel.org,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	edumazet@google.com,
	Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
	stable@vger.kernel.org,
	Marcin Szycik <marcin.szycik@linux.intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [PATCH net v4 4/5] net/sched: cls_u32: feed u32_replace_hw_knode() with correct set of flags
Date: Thu,  3 Dec 2026 13:40:55 +0100
Message-Id: <20261203124056.547555-5-jedrzej.jagielski@intel.com>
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

When trying to offload u32 cmd by adding skip_sw attributes it gets
ignored and it cannot be correctly processed by HW and tc_cls_u32_offload
struct which is then passed to driver lacks skip_sw var enabled.

Encountered the issue while developing ixgbe.

u32_replace_hw_knode is fed with the TCA_ACT_* flags (bits 16+)
instead of TCA_CLS_* flags (bits 0-4) which actually stores the flags
parsed by tc, so tc_skip_sw() always returns false. This leads to
ignoring some of the attibutes which meant to be configured on filter
setup.

None of the TCA_ACT_FLAGS_* is actually used within
u32_replace_hw_knode(), so theres no point in passing them.

Other classifiers do not put TCA_ACT_FLAGS_* during filter setup.

Looks like commit 695176bfe5de ("net_sched: refactor TC action init API")
shadowed the local flags variable which used to be set with
nla_get_u32(tb[TCA_U32_FLAGS]) with the flags as the new function param
while not replacing for none of the u32_replace_hw_knode() calls.

Because skip_sw is now honored, "tc ... u32 ... skip_sw" add/replace
commands that previously succeeded (and were silently skipped by the
software path) will now return -EOPNOTSUPP/-EINVAL when the block or
driver cannot offload the filter.

Fixes: 695176bfe5de ("net_sched: refactor TC action init API")
Cc: stable@vger.kernel.org
Reviewed-by: Marcin Szycik <marcin.szycik@linux.intel.com>
Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
---
 net/sched/cls_u32.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
index 7ec05629e860..2c1dd926f6c0 100644
--- a/net/sched/cls_u32.c
+++ b/net/sched/cls_u32.c
@@ -956,7 +956,7 @@ static int u32_change(struct net *net, struct sk_buff *in_skb,
 
 		u32_bind_filter(tp, new, base, tb);
 
-		err = u32_replace_hw_knode(tp, new, flags, false, extack);
+		err = u32_replace_hw_knode(tp, new, userflags, false, extack);
 		if (err) {
 			u32_unbind_filter(tp, new, tb);
 			__u32_destroy_key(new);
@@ -1194,7 +1194,7 @@ static int u32_change(struct net *net, struct sk_buff *in_skb,
 		struct tc_u_knode __rcu **ins;
 		struct tc_u_knode *pins;
 
-		err = u32_replace_hw_knode(tp, n, flags, true, extack);
+		err = u32_replace_hw_knode(tp, n, userflags, true, extack);
 		if (err)
 			goto errunbind;
 
-- 
2.31.1

