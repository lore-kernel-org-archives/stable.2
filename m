Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.229.205.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797819528;
	b=pDdiHMa4GIiyI2vZvosPh64r0BArm4Aj/5dGq2/fpyXX4T/YRyjmRgD4vfaF3wHabALm
	 igVhmeQfLSB/xEPwn3weaxXMj7tDqRJmBWNA4zpvHPEIavkEJQE03ny7OPBFQenrjf8bR
	 C8JeLCDvxXogFCQ4s8AXCkRvVNPRy8WYk3X+B75YV1Zf+50QY47GBjDe41njGWJsPtZzq
	 kZOpy4PgYogVry0CsNrpJhubPPiRwYJkBAPitQ5rKiEU3+JRpEvbj+QMeXfj4W+UL2vVN
	 7CzC7uBD3Wbe++/5VevlMWEpDDUQ9bAKOI1W6SlzGLf/z3XDRAsaPel3pV2vruSanbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797819528;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Message-ID:
	 Date:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=EaNrhXLKo6lpYtA7f5ITiv9t5/dcRNDiPj4Ipj8AvzE=;
	b=NuOqXvjd/k98LJmjbWXDJhxYl3CrhNSUyAcNdhe2k+DQwNhuv2RWO8HfsYRmc2/qBT5S
	 FqSpK9cGDUxhqDWmDT418+ewyLI9HJ96137nJoZaGd+AZxhdwM0IbtJfKA5YxHgpZYROD
	 oCK0u2lkXF8HMrH6aDl4UlQhlCIAKZh10FFV1O30/U/L19aCDyjfgRk4jBqVUf3Daq5mz
	 Ae71OrXMoFgyGUEAzcWt1Bu91V5ZnLcrwKNvWg2BCwLm7q9QywrJRhc9LMQPiXyK2rBia
	 NBwiM8oIjC/yGtzC4FQSJPGZiC0N9HqsqxccCwM3qLDTiA9wbR0wisYN62htGzEsnUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=52.229.205.26
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.229.205.26])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91E41606A31A;
	Mon, 21 Dec 2026 02:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Message-ID:Date; bh=EaNrhXLKo6lpYtA7f5ITiv9t5/dcRNDiPj4Ipj8AvzE=;
	b=q1D1P6XbXAu+YW8D/fnNk+2DbxYrus0p8r/yTrLRJAM+wX6I6/Vrr18WRWNU3O
	1cwzyqG6eIWLAZVhNFm8Hzy1vZ74mn8IB8Otbc/QNFmwJLBiowEOApbxHp5yM1/9
	8wr44BK9wg76NOBATLlCHVa5Kcme1xoT3TC1oXl6yw8t8=
Received: from [127.0.0.1] (unknown [113.200.174.23])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkC2XutwjChrfG8OAA--.48061S2;
	Mon, 21 Dec 2026 10:18:25 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Elad Nachman <eladv6@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    netdev@vger.kernel.org,
    stable@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Bin Yu <byu@xidian.edu.cn>,
    XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH net v2] net: marvell: prestera: Fix double destruction of FIB
 hash tables
Message-ID: <179781948576.20564.667073585469090929@stu.xidian.edu.cn>
Date: Mon, 21 Dec 2026 10:18:05 +0800
X-CM-TRANSID:BbQMCkC2XutwjChrfG8OAA--.48061S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGw48ZF17tr1kCw4rCryrXrb_yoW5Kr48pa
	y0kFWayr17t3y8Z397J3yxZFyrXan8X3yjgw4kCw4Sva18Gr9rAryUua4xWFnxJr48Zry2
	qr4Y93WDursxXw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBK14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8JV
	W8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r
	4UMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_
	Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x
	0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8
	JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIx
	AIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7VUb9NVDUUUUU=
	=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUOCWsn6oIwGwAAsM
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

KASAN reported a use-after-free in prestera_router_fini() during
QEMU fuzzing. The free stack points to prestera_k_arb_abort(), which
already destroys kern_fib_cache_ht. Code review showed the same
problem with fib_ht in prestera_router_hw_fini().

Both paths call rhashtable_free_and_destroy() with a callback and
then call rhashtable_destroy() on the same table. The first call
frees both the entries and the bucket table. The second call reads
the freed bucket table and can free it again.

Remove both redundant calls to rhashtable_destroy(). Keep the separate
cleanup of kern_fib_cache_ht on the prestera_router_init() error path
because it does not call prestera_k_arb_abort().

AI assisted with code review and drafting. Compile-tested on x86_64
with allmodconfig and allyesconfig. No hardware, reproducer or kernel
selftests were run on the patched kernel.

Link: https://lore.kernel.org/r/178952253180.22033.10137454952622538480@kernel.org
Fixes: 333fe4d033fa ("net: marvell: prestera: Add strict cleanup of fib arbiter")
Fixes: 1e7313e83ef7 ("net: marvell: prestera: Add cleanup of allocated fib_nodes")
Cc: stable@vger.kernel.org
Reviewed-by: Elad Nachman <eladv6@gmail.com>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
v2:
  - Combine the two fixes as requested by Jakub Kicinski.
  - Explain how the second destroy can also double-free the bucket
    table. The code changes are identical to the two v1 patches.

v1:
  https://lore.kernel.org/netdev/20261216062550.2959-1-23159100078@stu.xidian.edu.cn/
  https://lore.kernel.org/netdev/20261216062550.2959-2-23159100078@stu.xidian.edu.cn/

 drivers/net/ethernet/marvell/prestera/prestera_router.c    | 1 -
 drivers/net/ethernet/marvell/prestera/prestera_router_hw.c | 1 -
 2 files changed, 2 deletions(-)

diff --git a/drivers/net/ethernet/marvell/prestera/prestera_router.c b/drivers/net/ethernet/marvell/prestera/prestera_router.c
index 0c4f462baa6ef44deea97236b8c8066a0becc4f0..5d958e0737c7390a99c6d84e97cc1eaeac4cd3e8 100644
--- a/drivers/net/ethernet/marvell/prestera/prestera_router.c
+++ b/drivers/net/ethernet/marvell/prestera/prestera_router.c
@@ -1636,7 +1636,6 @@ void prestera_router_fini(struct prestera_switch *sw)
 	prestera_k_arb_abort(sw);
 
 	kfree(sw->router->nhgrp_hw_state_cache);
-	rhashtable_destroy(&sw->router->kern_fib_cache_ht);
 	prestera_router_hw_fini(sw);
 	kfree(sw->router);
 	sw->router = NULL;
diff --git a/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c b/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
index ccf6cf98920f2f5fbe93aae3b28e0c81610be37d..63d34468abe49760f7b587acc466523f088c5ce9 100644
--- a/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
+++ b/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
@@ -102,7 +102,6 @@ void prestera_router_hw_fini(struct prestera_switch *sw)
 				    prestera_fib_node_destroy_ht_cb, sw);
 	WARN_ON(!list_empty(&sw->router->vr_list));
 	WARN_ON(!list_empty(&sw->router->rif_entry_list));
-	rhashtable_destroy(&sw->router->fib_ht);
 	rhashtable_destroy(&sw->router->nexthop_group_ht);
 	rhashtable_destroy(&sw->router->nh_neigh_ht);
 }
-- 
2.34.1

