Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043184;
	b=CXsOt1ArTs3SZVy7CRsMF+0zPYarlU5K/GKp0uwPTQdVxRI1wiX29bHU9B7mXRz0Q/Hi
	 iHwn53OjXiKtdOczSRqN4bYsZxzqlQ+98VOHLQ6N7OKUZC/r8e4xHSeh5FveHcOy5ZIBm
	 qx/RP0ZVwKN4UmFF+a7ydB8iEKdRfNgtlSvJLjrBVoYoZJldRu+GOJucNKHRL7PuuQykD
	 KL8R9UEE0e9ZjVg7qBqDHpZQ46NXB3JIZvjDeX4MktVd9xDVPnPZj8yqPPnetEefYnI++
	 tzZmc1Ao8ZI62tp9B3y1j4SWkzKwubCM6k7ITgbCsNBvTTuWNvW9oumFTmLh9aN1PzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043184;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5k3AUzqYavQyPImYU3mGNc8DRwQ9y/L0Ydow23VMhn0=;
	b=V/sckr8jKpr7VZPQPOalZvsHKYXcm7iMlyVdLNFlwRlYr+/0/vZRNsP41lPgv6mVjFe5
	 KYKuYz5cEM3+pcIaJTlCPmF+4sAfybr3siARev5pYTwpAy8IA1PQK1KeJFbmeAjta+F2B
	 42HdGeTQp9v7UwBnwwD0fc5bozHTmE1JvWWR0YbtGsKeljnXWQS35Ho0E/gRkySdKIZaw
	 id5s2Kin3Nbog8E+5omZRHefG+GLjZJvuCN2KxCXwppocPC5cmc03RiCLu85xhWA85LQV
	 pizb7qAK6+ArSfJOGibDeAlT2G3bWZAcpvV+zRF9dkZXqD0o5gKHy+tHdZiDOocTCLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LXa2PC1b;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B780606A687;
	Mon, 30 Nov 2026 12:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B780606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LXa2PC1b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796043184; x=1827579184;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=5k3AUzqYavQyPImYU3mGNc8DRwQ9y/L0Ydow23VMhn0=;
  b=LXa2PC1b3rSHA9mWywChkpR52fyjv1FpM+IPZePBQLO65D5NcfkQfxR/
   mM6mMJ7W7ehuoiq5WdgmGvakdYcoMbCCbz/ywXd+guYHNppN9Kkshrrg8
   wNHYLeNF5qtwWy6gJwylhQ/QPCb5n3gOSZ9mAQKdbb3kwYVPCIyInrBx3
   krmKGd7B5M20sob536nymK/I+WVNlHSzsOOE2pPH7CgzVoP7U6of0UoXF
   7Zg5mnaumFXMleorUVS2xLJgn0MV+PQqs2U8KM8DE2ERSdvfALkZ+54iD
   z/G30iId+nSAANWXqEOc7oTOWAp2JhVF38pguKYeDrjhFI6AScm6MlVF2
   Q==;
X-CSE-ConnectionGUID: OeoQmq9pQGW6Vi1Snx4EwQ==
X-CSE-MsgGUID: j+cm4VmRRK6urxv9boxaNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4778626"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4778626"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:53:04 -0800
X-CSE-ConnectionGUID: Os1JfVp+RUGyQo926g6ceQ==
X-CSE-MsgGUID: SfP15SNKSLOlX2Zz83U5bg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12957241"
Received: from os-delivery.igk.intel.com ([10.102.18.218])
  by orviesa002.jf.intel.com with ESMTP; 30 Nov 2026 04:53:02 -0800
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
Subject: [PATCH net v3 4/5] net/sched: cls_u32: feed u32_replace_hw_knode() with correct set of flags
Date: Mon, 30 Nov 2026 13:30:27 +0100
Message-Id: <20261130123028.516696-5-jedrzej.jagielski@intel.com>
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

When trying to offload u32 cmd by adding skip_sw attributes it gets
ignored and it cannot be correctly processed by HW and tc_cls_u32_offload
struct which is then passed to driver lacks skip_sw var enabled.

Encountered the issue while developing ixgbe.

u32_replace_hw_knode is fed with the TCA_ACT_* flags (bits 16+)
instead of TCA_CLS_* flags (bits 0-4) which actually stores the flags
parsed by tc, so tc_skip_sw() always returns false. This leads to
ignoring some of the attributes which meant to be configured on filter
setup.

None of the TCA_ACT_FLAGS_* is actually used within
u32_replace_hw_knode(), so there's no point in passing them.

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
index bf4dc4244b84..48c581d6830c 100644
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

