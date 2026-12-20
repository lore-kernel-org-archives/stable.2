Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762496;
	b=4lVPOKTQvSQ+BaMHwdGAmmdH+YgWaV9J/ofq5vVCpf7jvDOD8t7IWnH2VPoY6u+Yzy3x
	 M7qvQ2Q1n/XYS5LxWgvBVPtOXwdKRt5CK39pmb/iFZi9GZ2sn8UVx6JAfuYz8ft+aifQD
	 rZVaNj2Rknpuv8ln3mxK/vDP44/e3GIYDISqOLIlkjVT/Xmq79tS+/l5MHkbabk35yz8l
	 16jVb8m2peG6oDIPkw5JyJsrn8yoSaJ3unZ60xpLRsld+vFeUM7q29TcOeVypa7J8SLqN
	 dD5lemiQX+itCl2MHOx8E6fvHItcU8TGBoN3rC38RkfptkltV0vJgTRIWU/eEdRSoeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762496;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=0hm+nWfas97ZxRlQjVdxSJm0QLFevQs4uITB5GZpRvw=;
	b=cEEWYT6/bxMCbJeEXlPXWDMOWPGQZn39xgI/e1yfZu4UO0aAv9Af/vAK4eniCbcbFi4t
	 Jqg2Z3gfWgqCAzIHZGznKtm/4z5PC/7WNel7R2ImO/P/ltrMPHfNoD63PPH4f/8JLeaYd
	 pG5dxEyMIw7tn/KYZseWO/XhWDdK7q6y0q/RqV+5dO29kr/JqT0fox7mcANEyQ9lO8MMH
	 M9sSonIeyAte62rUKpSwBj9OUciyQwvDLV+MBMhkFcX9rRHrHTrfh4xdEvR6m3umVT6dq
	 weIXvrDBS5T9N6ieJEvBHHNfKVuRjvc+NzIOeKjoamdXGwGByZn9XwGgcOFkJ5o0P6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=DGCZmr6p;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A23606A333;
	Sun, 20 Dec 2026 10:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A23606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=DGCZmr6p
Received: from PC-202605011814.localdomain (unknown [223.112.146.162])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7190ecfb0;
	Sun, 20 Dec 2026 18:28:11 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Sridhar Samudrala <sridhar.samudrala@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH net 2/2] net_failover: Use rtnl_dereference() in RTNL-protected paths
Date: Sun, 20 Dec 2026 19:28:09 +0900
Message-Id: <20261220102809.4083760-3-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261220102809.4083760-1-runyu.xiao@seu.edu.cn>
References: <20261220102809.4083760-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa292fea58b03a1kunm6a724016abc84
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTUsdVh0YHUhPGhkYSkNJS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSkpJVUpPTVVKTUlZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=DGCZmr6p6EdD3uDF8fQtqQmfmXQeVkhNr3NsT6Gdl5f/1MhFLtP4c++CyC6BFUo+BcJVNm8/98BjJ1fnI/6xIehymBlmc4Bd1jj7qS4hCLO3t+f16etBIFr6LCP4rbnv4D2hcFzFDgcGCNGPVbMMYsesXySH+BLEir+eu14TlNE=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=0hm+nWfas97ZxRlQjVdxSJm0QLFevQs4uITB5GZpRvw=;
	h=date:mime-version:subject:message-id:from;

Several control-path functions in net_failover dereference RCU-annotated
pointers with plain rcu_dereference() without holding rcu_read_lock(),
triggering suspicious RCU usage warnings under CONFIG_PROVE_RCU:

- net_failover_destroy() dereferences failover->failover_dev before
  acquiring rtnl_lock().
- net_failover_vlan_rx_add_vid(), net_failover_vlan_rx_kill_vid(), and
  net_failover_compute_features() run under rtnl_lock() and dereference
  nfo_info->primary_dev and nfo_info->standby_dev with rcu_dereference()
  (and the VLAN callbacks call sleepable vlan_vid_add()/vlan_vid_del()).

Move rtnl_lock() ahead of dereferencing failover->failover_dev in
net_failover_destroy() and use rtnl_dereference() in all four functions,
matching the rest of the driver.

This issue was found by a static analysis tool and reproduced at runtime
in QEMU on x86_64 7.4.0-rc6 with CONFIG_PROVE_LOCKING=y,
CONFIG_PROVE_RCU=y, and -device virtio-net-pci,failover=on (with patch
1/2 applied so lockdep remains enabled). Before this patch, all seven
dereference sites triggered "WARNING: suspicious RCU usage" during
device registration, VLAN add/del (ip link add/del type vlan id 10), and
virtio-pci unbind. After applying this patch, all operations completed
with zero RCU or lockdep warnings (debug_locks=1). Also build-tested
with x86_64 allyesconfig and allmodconfig W=1 builds (GCC 15.2.0,
CONFIG_WERROR disabled; zero warnings in drivers/net/net_failover.c).
Kernel selftests were not run. An LLM assisted with this patch.

Fixes: cfc80d9a1163 ("net: Introduce net_failover driver")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/net/net_failover.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/net/net_failover.c b/drivers/net/net_failover.c
index 9ed10ac78db93..6d294346237e0 100644
--- a/drivers/net/net_failover.c
+++ b/drivers/net/net_failover.c
@@ -265,14 +265,14 @@ static int net_failover_vlan_rx_add_vid(struct net_device *dev, __be16 proto,
 	struct net_device *primary_dev, *standby_dev;
 	int ret = 0;
 
-	primary_dev = rcu_dereference(nfo_info->primary_dev);
+	primary_dev = rtnl_dereference(nfo_info->primary_dev);
 	if (primary_dev) {
 		ret = vlan_vid_add(primary_dev, proto, vid);
 		if (ret)
 			return ret;
 	}
 
-	standby_dev = rcu_dereference(nfo_info->standby_dev);
+	standby_dev = rtnl_dereference(nfo_info->standby_dev);
 	if (standby_dev) {
 		ret = vlan_vid_add(standby_dev, proto, vid);
 		if (ret)
@@ -289,11 +289,11 @@ static int net_failover_vlan_rx_kill_vid(struct net_device *dev, __be16 proto,
 	struct net_failover_info *nfo_info = netdev_priv(dev);
 	struct net_device *slave_dev;
 
-	slave_dev = rcu_dereference(nfo_info->primary_dev);
+	slave_dev = rtnl_dereference(nfo_info->primary_dev);
 	if (slave_dev)
 		vlan_vid_del(slave_dev, proto, vid);
 
-	slave_dev = rcu_dereference(nfo_info->standby_dev);
+	slave_dev = rtnl_dereference(nfo_info->standby_dev);
 	if (slave_dev)
 		vlan_vid_del(slave_dev, proto, vid);
 
@@ -384,7 +384,7 @@ static void net_failover_compute_features(struct net_device *dev)
 	struct net_failover_info *nfo_info = netdev_priv(dev);
 	struct net_device *primary_dev, *standby_dev;
 
-	primary_dev = rcu_dereference(nfo_info->primary_dev);
+	primary_dev = rtnl_dereference(nfo_info->primary_dev);
 	if (primary_dev) {
 		vlan_features =
 			netdev_increment_features(vlan_features,
@@ -400,7 +400,7 @@ static void net_failover_compute_features(struct net_device *dev)
 			max_hard_header_len = primary_dev->hard_header_len;
 	}
 
-	standby_dev = rcu_dereference(nfo_info->standby_dev);
+	standby_dev = rtnl_dereference(nfo_info->standby_dev);
 	if (standby_dev) {
 		vlan_features =
 			netdev_increment_features(vlan_features,
@@ -798,13 +798,13 @@ void net_failover_destroy(struct failover *failover)
 	if (!failover)
 		return;
 
-	failover_dev = rcu_dereference(failover->failover_dev);
+	rtnl_lock();
+
+	failover_dev = rtnl_dereference(failover->failover_dev);
 	nfo_info = netdev_priv(failover_dev);
 
 	netif_device_detach(failover_dev);
 
-	rtnl_lock();
-
 	slave_dev = rtnl_dereference(nfo_info->primary_dev);
 	if (slave_dev)
 		failover_slave_unregister(slave_dev);
-- 
2.34.1

