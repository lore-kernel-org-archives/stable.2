Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.35.192.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041108;
	b=CQTLLgWJifPmBEycCZcciq7dTAp8Q6zrBRpc5HDV/IiifhGI3jgKhzWWz28PWDJl6tLC
	 CfST99GV4viEe3jEMNCNhvr2B11vhHhZ8BvKqYldlv5rV1kRax9EzzWRSRmKRsbAGLsdC
	 lzH/ZObeRMHYa6F1Sqy0pLJbMRUh9kEpnowgWzF5dKu6PuNp84+RLPEXE9LNhwIJ6Yhnr
	 s0Y0ugUqIeyiVtBw2DEWVahKfT6OLl/KX5Bt0KZ3pM2z/iQ6qn3wcGIUbmRqBLYIvdjAl
	 UILdm+TKjYO9wAHTk9DCIYYarCTPHjE5hBznnlVnICG68nhGdJe0c1NPqGkFHg9XGCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041108;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=bp2/h0R48qsK9pFvj0F6KWJBvDhP5KR95iPxmYwRhVw=;
	b=XCNRRHTO/+pAIRxayWjpDE5ehhNAo3CWqS9bRe0K82FIvNt6XijbwY04QD4b1ymzyZ9T
	 NTfkpFlMu92EhnZV7VFmOMTbnZijpXnedf539z6kTgxaNSj7boEDdApTrA3zFzfRZwG+0
	 5FsFe96NtkuMGRjfYcbZ+ykM1K4Y9XNj7l8DZkvgAYToTWtICedyrMPYTIa4J6rmkRDFi
	 ee2Olu9ndQBHeQLBYJg1tpmYPpsj0wYVuA2C4JG5TtKEGBiLYMdLz3+5SWndgibl7mayd
	 etntjFGJIDyek1tvZk/49lDwe4CTNBpvR9WdWjoMONL9YqEFh4Hti1+61YhXRGPO5Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=HiLFi261;
	arc=none smtp.remote-ip=52.35.192.45
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8748A606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 15:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8748A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=HiLFi261
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798041107; x=1829577107;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=bp2/h0R48qsK9pFvj0F6KWJBvDhP5KR95iPxmYwRhVw=;
  b=HiLFi261P+bPM7e8dqFk8EQ9mQ8LfAxXnCZD6L8zRhMrP4QA8JFAMEhG
   lm1XR1HhIsqrp8B1hlXreEiW7MHNVE5d2Ky6nMU+lmH4Y3yd0GU51Dga3
   JCws3c1SF2y7k6sE3QQtGlype07QBecYigETiuPhyHF9siWH+t1n2ST5V
   XS/GIf/tnRMBwz7dYfqz9IPCcDA6JtUX7DXwVDE9Wh1m3RxlK6saLnsTy
   6o9NUCtMaUtvihoWCfqecEWKcoOrGBSz5fnecqVj2MyBtNAxnqCTzWkEs
   Iul2l6+CktrP/FVEA2hJJ1WodkyyUzg2UpbJimB0/qPu9IcCwbymvKUz/
   w==;
X-CSE-ConnectionGUID: 4iI1PABsTYSpF3RotsSSqA==
X-CSE-MsgGUID: EyxdnrJbToe0AYItKUKAIA==
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="37521714"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:51:46 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:26889]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id 8da7ddc9-506c-46ad-9c34-3cd937e2fae1; Wed, 23 Dec 2026 15:51:46 +0000 (UTC)
X-Farcaster-Flow-ID: 8da7ddc9-506c-46ad-9c34-3cd937e2fae1
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 23 Dec 2026 15:51:46 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 23 Dec 2026 15:51:45 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Usama Arif <usama.arif@linux.dev>, Steffen Klassert
	<steffen.klassert@secunet.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.1.y] xfrm: move policy_bydst RCU sync from per-netns .exit to .pre_exit
Date: Wed, 23 Dec 2026 15:51:40 +0000
Message-ID: <20261223155139.216726-1-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Usama Arif <usama.arif@linux.dev>

[ Upstream commit 3e52417318473782012b236d0325bf7d2266a597 ]

The struct pernet_operations docstring in include/net/net_namespace.h
explicitly warns against blocking RCU primitives in .exit handlers:

    Exit methods using blocking RCU primitives, such as
    synchronize_rcu(), should be implemented via exit_batch.
    [...]
    Please, avoid synchronize_rcu() at all, where it's possible.

    Note that a combination of pre_exit() and exit() can
    be used, since a synchronize_rcu() is guaranteed between
    the calls.

xfrm_policy_fini() violates this: it calls synchronize_rcu() before
freeing the policy_bydst hash tables (so no RCU reader is mid-
traversal at free time), but runs from xfrm_net_ops.exit -- once per
namespace -- so a cleanup_net() of N namespaces pays N full RCU
grace periods serially.

Use the documented pre_exit/exit split. Move the policy flush (and
the workqueue drains it depends on) into a new .pre_exit handler;
xfrm_policy_fini() then runs in .exit and frees the hash tables
after the synchronize_rcu_expedited() that cleanup_net() guarantees
between the two phases. Providing O(1) RCU grace periods per batch
instead of O(N).

Observed on Linux 6.18 with a workload doing unshare(CLONE_NEWNET)
at ~13/sec sustained: cleanup_net() and the netns_wq rescuer kthread
both stuck in xfrm_policy_fini()'s synchronize_rcu(), >300k struct
net accumulated in the cleanup queue, Percpu in /proc/meminfo climbed
to 130+ GB on 256-CPU hosts, and memcg OOMs followed. setup_net and
__put_net counts were balanced, ruling out a refcount leak.

Fixes: 069daad4f2ae ("xfrm: Wait for RCU readers during policy netns exit")
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
[ 6.1 5850bc4e1d0a ("xfrm: prevent policy_hthresh.work from racing with
  netns teardown") on this branch uses a work_disabled flag and
  cancel_work_sync() for disable_work_sync(), and that block moves into
  xfrm_net_pre_exit() unchanged. ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 net/xfrm/xfrm_policy.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index 9f28584d1195..63c98a4a14da 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -4134,12 +4134,8 @@ static int __net_init xfrm_policy_init(struct net *net)
 	return -ENOMEM;
 }
 
-static void xfrm_policy_fini(struct net *net)
+static void __net_exit xfrm_net_pre_exit(struct net *net)
 {
-	struct xfrm_pol_inexact_bin *b, *t;
-	unsigned int sz;
-	int dir;
-
 	/* Prevent new policy hash rebuilds before draining the work item.
 	 *
 	 * The upstream fix uses disable_work_sync(), which is unavailable
@@ -4158,8 +4154,13 @@ static void xfrm_policy_fini(struct net *net)
 	xfrm_policy_flush(net, XFRM_POLICY_TYPE_SUB, false);
 #endif
 	xfrm_policy_flush(net, XFRM_POLICY_TYPE_MAIN, false);
+}
 
-	synchronize_rcu();
+static void xfrm_policy_fini(struct net *net)
+{
+	struct xfrm_pol_inexact_bin *b, *t;
+	unsigned int sz;
+	int dir;
 
 	WARN_ON(!list_empty(&net->xfrm.policy_all));
 
@@ -4232,6 +4233,7 @@ static void __net_exit xfrm_net_exit(struct net *net)
 
 static struct pernet_operations __net_initdata xfrm_net_ops = {
 	.init = xfrm_net_init,
+	.pre_exit = xfrm_net_pre_exit,
 	.exit = xfrm_net_exit,
 };
 

base-commit: bba45698ca6fbf59c8640ade52f99d6085ef2b71
-- 
2.39.5

