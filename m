Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762495;
	b=DyBcGGxN68x0mZKIqkQDUnUlooqaGw69rx9Gb7SlxHDcutbUeAGz+Gu/rMDFy+SRd3Q4
	 EAjd3LvT4kUGnaXFqkcWCju6befy7Wvwsyz3+DzS3uXm6RWxJkHVgd2uM5hwMF4MmeXUe
	 O9Jr6VZlb/7dM/4Ru6ZezF6aPljshDlUdcEfx8MqG3W8EYZ+EDlW+Mx/bTAia5dQU7+63
	 dAbqf/6DQ/NLuE9BXBj0QfcF6oqbFtHLGeWZtGxEK21ZlYMh2AmlgZCxLT4O/KUuqhHBg
	 P24nJPgM8VbwZmTKiylAYfDdHvQvabyb0hQ7lJ1nHz17RaLQVrYvKpgiSdO9F59Ns6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762495;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=yRkxIry8OSK4peqejUtgO8VE/enWPOEnPChZJTtRVX8=;
	b=uplgWjMKvW12a8Rzy+Hl83W88UxlN/HIqS/+KA0ivHs/aXzz6Ax6eQjXgodFA2WaJOVQ
	 p+1VBbFVP0Y3PxoQ8NnU/nBo40Hcrvsd+q5l6DFULU529Mi2CvPnqEPyu7AtmxJgDtMN1
	 XfQhlN4YptZ/JrgHLBtqHMJuJuRyjStwYprST896U+n5DXJOrEWHn1zymbnMDxiSo4Jlu
	 dW+iDIvobjznGziOMfpuPVYxq0MTvKgWDbon+YqIHdUYDVYl6oU1EiBFs9pf0CeaCy7rR
	 RRDviO1WyR/wkMRkuWuOwIdkf1zg/jKvIXJX8pDdUBoAS2vmP1uV7sGWBqSnCj+2wgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b="LnxaMLd/";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C411B606A325;
	Sun, 20 Dec 2026 10:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C411B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=LnxaMLd/
Received: from PC-202605011814.localdomain (unknown [223.112.146.162])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7190ec98f;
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
Subject: [PATCH net 1/2] net_failover: Initialize stats_lock in net_failover_create()
Date: Sun, 20 Dec 2026 19:28:08 +0900
Message-Id: <20261220102809.4083760-2-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa292fea2c003a1kunm6a724016abc81
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHhpKVkwYSk5OS0xOTUMYT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSkpJVUpPTVVKTUlZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=LnxaMLd/+4GNVlID2t1/lkh3koFswQds4NTO/ldXJAvw53StwaGWsLzVZC/YR+ckUlfD4tpEym33K2XJDrTuX1GZeE9XD8J2i0Yt5PL34kUAtEQsQ/AqkohU/3PRf5o5TRPHlX4jpjS5Z4cRHqPAEZVhDrkw0oQqP+5Yz+dsMzY=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=yRkxIry8OSK4peqejUtgO8VE/enWPOEnPChZJTtRVX8=;
	h=date:mime-version:subject:message-id:from;

net_failover_create() allocates struct net_failover_info as private data
for the failover netdev and registers it with register_netdev(), without
initializing nfo_info->stats_lock. During registration,
net_failover_get_stats() acquires nfo_info->stats_lock, which immediately
triggers a lockdep uninitialized-lock warning and disables lockdep:

  INFO: trying to register non-static key.
  The code is fine but needs lockdep annotation, or maybe
  you didn't initialize this object before use?
  turning off the locking correctness validator.
  Call Trace:
   _raw_spin_lock+0x2c/0x40
   net_failover_get_stats+0x5e/0x380
   dev_get_stats+0x5b/0x280
   rtnl_fill_stats+0x36/0x130
   rtnl_fill_ifinfo.isra.0+0xa24/0x1db0
   rtmsg_ifinfo_build_skb+0xba/0x120
   rtmsg_ifinfo+0x3c/0xb0
   register_netdevice+0x7d4/0x980
   register_netdev+0x1e/0x40
   net_failover_create+0xc6/0x120
   virtnet_probe+0x72e/0x1050

Initialize nfo_info->stats_lock with spin_lock_init() in
net_failover_create() before calling register_netdev().

Discovered and verified at runtime in QEMU on x86_64 7.4.0-rc6 with
CONFIG_PROVE_LOCKING=y and -device virtio-net-pci,failover=on. Before
this patch, boot immediately hit the non-static key warning above and
turned lockdep off; with this patch (and patch 2/2 plus the
failover_unregister() fix), lockdep stayed enabled (debug_locks=1) with
zero warnings across boot, VLAN add/del, and PCI unbind. Also
build-tested with x86_64 allyesconfig and allmodconfig W=1 builds (GCC
15.2.0, CONFIG_WERROR disabled; zero warnings in
drivers/net/net_failover.c). Kernel selftests were not run. An LLM
assisted with this patch.

Fixes: cfc80d9a1163 ("net: Introduce net_failover driver")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/net/net_failover.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/net_failover.c b/drivers/net/net_failover.c
index 1b5213e870703..9ed10ac78db93 100644
--- a/drivers/net/net_failover.c
+++ b/drivers/net/net_failover.c
@@ -706,6 +706,7 @@ static struct failover_ops net_failover_ops = {
 struct failover *net_failover_create(struct net_device *standby_dev)
 {
 	struct device *dev = standby_dev->dev.parent;
+	struct net_failover_info *nfo_info;
 	struct net_device *failover_dev;
 	struct failover *failover;
 	int err;
@@ -719,6 +720,9 @@ struct failover *net_failover_create(struct net_device *standby_dev)
 		return ERR_PTR(-ENOMEM);
 	}
 
+	nfo_info = netdev_priv(failover_dev);
+	spin_lock_init(&nfo_info->stats_lock);
+
 	dev_net_set(failover_dev, dev_net(standby_dev));
 	SET_NETDEV_DEV(failover_dev, dev);
 
-- 
2.34.1

