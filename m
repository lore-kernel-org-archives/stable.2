Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762656;
	b=ypHgun7HWPOTV1KF7UDQzZKazF2izDeLJVl8NoHSHNQRhuINFhobOLjRX4MMAv8lHaDn
	 t6D08WMpxyhrclVyS63Myzog4Yb7g9e89HfHSdCMOJVDcUM6NpFiDxwcLLsTF7i4Kthso
	 BSHnb+gmC2O0yDKUoV+tjqBcapgOErKaxND8jzLuiDFhysDi82eDR0xiPWBkaM/aIkVUn
	 7oaCtHsmS1Ur63H3BYfc8GDAMR8n6hqi7je1wqiyViz+XZ77gEci0hWX4iOoYK3J5QJei
	 7Qke8iHy2KMQM8yhjmyv1FV2xLk6vII3uc/zLZq0hC5bv9LLqpp/WK69FxG9kCYQSrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762656;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=BPu08meQ80aw5lsMm6a9jqlCjb10q4nIpmSFCdgHTEo=;
	b=mBPFeEhSeWSB2Pw4o7V7PsIYkvIJQnI8Yu4x8TuOOE/+/9tFPsrbDw9jFP33EeTtQhFw
	 PViaum5tY9ydBoY4QC1hilnJUwEzDc8MB2O+KhNajlcQH/AFC7s+PndqunJNbq4lTIvOJ
	 yiSZmNMeqeLhdD3ujSdvT3h70don54SnTO/Xgvuoa24bVUfLFdk2q09sWLUFwoAv8ASbB
	 MlP15W82KHGs6zWIL72u1i5sD9p1aa2UFpqgqor4sExXmXC+/BhSd/w9DvlyGuzDFkrTW
	 i1l4VjP5SC5vW5EFOffNg+MgfcJW79hgsI5eYHA5Cl4Jbe3fRPkUS18qzIGYNbtvPcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=EzE8INeO;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B337E606A6A5;
	Sun, 20 Dec 2026 10:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B337E606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=EzE8INeO
Received: from PC-202605011814.localdomain (unknown [223.112.146.162])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7190f139c;
	Sun, 20 Dec 2026 18:30:48 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Sridhar Samudrala <sridhar.samudrala@intel.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH net] net: failover: Use rtnl_dereference() in failover_unregister()
Date: Sun, 20 Dec 2026 19:30:48 +0900
Message-Id: <20261220103048.4084875-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa293010a8803a1kunm9f1aaaccabea8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSR5PVkpJSB4eSRoYGE5CQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSkpJVUpPTVVKTUlZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=EzE8INeO8Hx0UCwlH+ZJFbdUv1YJF0CVtVwVDUPvhe7iYOB28f5qfNUg+TmbpDiF3/DK/e3nzVEugiSRw91e21elY/wtZC04+0fKaXgkcdL5u7BmyYJ8097Bwe7OuMGwxrLbSAe05fko1NvxZUZKkmgkxJ907UY8GFGe0gNWK+o=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=BPu08meQ80aw5lsMm6a9jqlCjb10q4nIpmSFCdgHTEo=;
	h=date:mime-version:subject:message-id:from;

failover_unregister() dereferences failover->failover_dev with plain
rcu_dereference() without holding rcu_read_lock(), triggering a
suspicious RCU usage warning under CONFIG_PROVE_RCU.

Callers invoke failover_unregister() under rtnl_lock() (as also required
for clearing IFF_FAILOVER in failover_dev->priv_flags), and
failover_get_bymac() already reads failover->failover_dev with
rtnl_dereference(). Use rtnl_dereference() in failover_unregister() as
well.

This issue was found by a static analysis tool and reproduced at runtime
in QEMU on x86_64 7.4.0-rc6 with CONFIG_PROVE_LOCKING=y,
CONFIG_PROVE_RCU=y, and -device virtio-net-pci,failover=on (with
net_failover's stats_lock initialized so lockdep remained active).
Unbinding the virtio-pci device triggered "WARNING: suspicious RCU
usage" at failover_unregister() before this patch, and completed with
zero RCU or lockdep warnings (debug_locks=1) after applying it. Also
build-tested with x86_64 allyesconfig and allmodconfig W=1 builds (GCC
15.2.0, CONFIG_WERROR disabled; zero warnings in net/core/failover.c).
Kernel selftests were not run. An LLM assisted with this patch.

Fixes: 30c8bd5aa8b2 ("net: Introduce generic failover module")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 net/core/failover.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/failover.c b/net/core/failover.c
index 4c3894a02cb71..2ede35790e709 100644
--- a/net/core/failover.c
+++ b/net/core/failover.c
@@ -283,7 +283,7 @@ void failover_unregister(struct failover *failover)
 {
 	struct net_device *failover_dev;
 
-	failover_dev = rcu_dereference(failover->failover_dev);
+	failover_dev = rtnl_dereference(failover->failover_dev);
 
 	netdev_info(failover_dev, "failover master:%s unregistered\n",
 		    failover_dev->name);
-- 
2.34.1

