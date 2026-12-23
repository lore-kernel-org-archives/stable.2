Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041062;
	b=Cvi+Z8gYKhEKaXqMvx+sQ1O871vPY516QGtYOrBVb+G4YmTgHKemcFcFX2MQxNDBr4z7
	 Vt7wLAelQXh7pzgxMNNXfaivCZdjx8Yw1fieqAJAhGBiIhT+EP9lHK9sSXHblhEPVp9dL
	 LVvoVDrVc+1iPc0osI3o6Fp+eEerLJhobU7VxzJvQ5akeD6v3hJpQDhapXEiR0XFLj+4q
	 uPeSMaa4MgB8WCp4JvOiiyeDzpUqo6yG3CEa/tcc6qmk6Cvp3sAWKXIYerhyM72rTif31
	 nkkQTWoMFp3+uaE36fivnRbbL948xHkaqbGP+xK7+HxMnsyiEdCFOIqp2QTvmg4WUrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041062;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=FgQC5lS7zwy8RiN0E5IsM1kDxB7WYCRbnMOyRsJFl7s=;
	b=oSySarULnK20b3qOhk/oxXqG6RuYh2Ctz1D3F8CpX73y6s+k0/xXxhDAH0V/iuVQg3hv
	 cx1Xbi/2M0wPw6yvG/GFElbRBgAQ32U78a9IaaL8n8nRMIMBh+C+MRfm8j8WJ8u01LZf6
	 qZZ47o5O7SLP4ALRMADK8AZoOjMWlXFeFOy8kDzzc1NtSlw32apjP/AoMu8uCxFPGawE6
	 SHMcJdwwdJcXZqYIM1S/iBpeswVgw1XRVEIVKSi3m7dMAsmMITOdAJek4klCtByO488f1
	 GtKSJ12hm1gRPd7iu5F6LY7BiXo9ZQ/Q4f4wd5ZCes24wY945Ai/s2mJyMpS7FEaR0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=JuO8e5xs;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBA4606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 15:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EBA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=JuO8e5xs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798041061; x=1829577061;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=FgQC5lS7zwy8RiN0E5IsM1kDxB7WYCRbnMOyRsJFl7s=;
  b=JuO8e5xsSAgcLoJDJDEJnTbY6fx/exZqIOsWLN+f4RXWlWJy8uPHUI1H
   e/CzG+h2rNuE5xaBVNWwfVxwfx3k5BIlGuWwVx4Ve0s50f5R6pJgJciPH
   vvOr9mYosOKBlvYy29cXYnfYCnFSEy1DDGzHyK9e6mRrgGmVyYUoNkoAk
   qbgFch/RXWyqQ7Bt9IPgSzJhwJgsaoulLV1OtwxDo1AQU6mrAL3Jy/fx1
   nDMtVrW33MdPeC7YhyQw0vZRirfU3lAFqacVcLw7TjyBvBZaHgpy9l9VC
   szakcbHJ9qhMH68ej03pH8s2X3BkP4HxlB9sql4VazN4khXgOJTBcU4jn
   Q==;
X-CSE-ConnectionGUID: Sq6+Xiy8TF2jsIzRSuFYXw==
X-CSE-MsgGUID: rIhINqQ/QZCxrPALWf70CQ==
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="37615062"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:51:01 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:30120]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.20:2525] with esmtp (Farcaster)
 id 7713b01d-f280-4b38-b6b7-c3aa63183037; Wed, 23 Dec 2026 15:51:00 +0000 (UTC)
X-Farcaster-Flow-ID: 7713b01d-f280-4b38-b6b7-c3aa63183037
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 23 Dec 2026 15:51:00 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 23 Dec 2026 15:51:00 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Usama Arif <usama.arif@linux.dev>, Steffen Klassert
	<steffen.klassert@secunet.com>, Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.6.y] xfrm: move policy_bydst RCU sync from per-netns .exit to .pre_exit
Date: Wed, 23 Dec 2026 15:50:55 +0000
Message-ID: <20261223155040.55227-1-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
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
[ 6.6 08f3e29665c3 ("xfrm: prevent policy_hthresh.work from racing with
  netns teardown") on this branch uses a work_disabled flag and
  cancel_work_sync() for disable_work_sync(), and that block moves into
  xfrm_net_pre_exit() unchanged. ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 net/xfrm/xfrm_policy.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index 0b28fd9a2059..0c01f7dd898d 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -4159,12 +4159,8 @@ static int __net_init xfrm_policy_init(struct net *net)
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
@@ -4183,8 +4179,13 @@ static void xfrm_policy_fini(struct net *net)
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
 
@@ -4257,6 +4258,7 @@ static void __net_exit xfrm_net_exit(struct net *net)
 
 static struct pernet_operations __net_initdata xfrm_net_ops = {
 	.init = xfrm_net_init,
+	.pre_exit = xfrm_net_pre_exit,
 	.exit = xfrm_net_exit,
 };
 

base-commit: 92d8838b168bf8ed26c1ac4cc2704287f121cb75
-- 
2.39.5

