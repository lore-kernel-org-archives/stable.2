Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436110;
	b=T0Bz68p8LiXx2UZ61fh9tUkZAI7pi8rms/JxF9fZlsfCKQmQlL0E1BFSM2QgTTf6hhA8
	 LY3Abw/8nYiB1EMXawVHn9rZ1A7GgVZCqpE/lRx5G8fd3pd7WMTqOzp6+53i+RGqAFUw5
	 tnHqpxdIrWOcgkqn+lAovXuDj8tX/0NkJCJ9zECQ56fS2sibuyLeITaQG4ZqYIBWEBmq/
	 S/YommFjNmQnDl3QUnYjkj/7oLmJzB+h9tCKhyYF1nzwPq3mcCZ4LJEGiN7Uamm9JddJG
	 1RmqF8JfNFlhZsDDujnb1LAPa6ULDlvNzmQJYy//4qHnJEagOwsOze2z1MGpvHDgKuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Cel4Kjz7f9NjgDFXKz/GR6psNfckl60oGmvFD7hge54=;
	b=COMuInEpplZMg5dUaq4HlO4xiiQ27czd6YTXGCo8J2jIN5jpKowI5V0IR5/stKtLShzh
	 Est2OFzjuknVB2pkKfEsAXV6CkPTjewzp3fEvLoEToHPg2T2YpTo8ObxPkvDwxPZquK+K
	 ZvrXIF0SF0/tWCUHrwD8kMIDBxivk/p+ci1X0ArZdfFGUlW1PfQomG+RfU7PAK9KpiZDm
	 HLN/TTr4PQgR/8GFMaAbfMA1Drs8kGCEIXOiIsM7XI8l7Cnr1txncijvscgbJdoc4DorD
	 wleITeGJwe4WxVQ0y53nr9BfrqZl6H4UTiCnC+rMwscrblZTuQzmRjDh3Ud0Y0Xc2gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYHOsKOA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD49606A326
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYHOsKOA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 930691F01565;
	Wed, 16 Dec 2026 15:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436110;
	bh=Cel4Kjz7f9NjgDFXKz/GR6psNfckl60oGmvFD7hge54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aYHOsKOA3uNUCu72I7AU+YCVHcuJtnFZMy7h//M0VnRPpTnBtpCecZLPA7cc69nLC
	 L8KfKbeOEfn6Z/Tfop6TCjc9TIqvu4P15V41M0WJW5daslRPisekuR3/WhMz1/zNRD
	 ptUzWMV6HvulMv/hui86/3P/qXIBjnW1o2McElsRiSVEzbcwmf6mKDjysvwMmj5ibJ
	 JsCmhvYFC38nvNeFbaytv77qGvjLReT9Y5lgSp5d2M3B5JTTAT4Ce1taA6ura3rDQh
	 ppQpbL8HNp3S46sn55sO0NGR9oBROR7Y3pvqq/NAtffsjsL+Ujq+oLEcg1/iEF+zqK
	 hWntbZ1nv7vqw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wang Zhan <wang.zhan@smartx.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/5] net: sysfs: use ops lock for speed and duplex
Date: Wed, 16 Dec 2026 10:48:24 -0500
Message-ID: <20261216124620.2912924-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216124620.2912924-1-sashal@kernel.org>
References: <2026121515-setback-expletive-9bfe@gregkh>
 <20261216124620.2912924-1-sashal@kernel.org>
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

From: Wang Zhan <wang.zhan@smartx.com>

[ Upstream commit 5d074ded6714fe44edd10b5f20cc43d74612579f ]

Reading /sys/class/net/<dev>/{speed,duplex} takes rtnl_lock() even for
ops-locked devices whose get_link_ksettings callback does not require it.
This unnecessarily serializes monitoring reads with unrelated rtnetlink
operations.

On CPU-throttled hosts, a periodic reader such as node-exporter can hold
RTNL for hundreds of milliseconds while an mlx5 callback runs, delaying
unrelated rtnetlink operations.

Use the netdev instance lock for these devices. Retain sysfs_rtnl_lock()
for legacy devices and callbacks that request
ETHTOOL_OP_NEEDS_RTNL_LINKSETTINGS.

Preserve the existing speed and duplex sysfs ABI, including -EINVAL for
devices that are down or callbacks that fail.

Assisted-by: LLM
Signed-off-by: Wang Zhan <wang.zhan@smartx.com>
Link: https://patch.msgid.link/20260903133314.3703381-3-wang.zhan@smartx.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Stable-dep-of: 7228acd58801 ("rtnetlink: queue the rtnl_getlink() reply before releasing RTNL")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/net-sysfs.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/net/core/net-sysfs.c b/net/core/net-sysfs.c
index 9590f254cc28b..061d69d6050ac 100644
--- a/net/core/net-sysfs.c
+++ b/net/core/net-sysfs.c
@@ -123,26 +123,41 @@ static int sysfs_get_link_ksettings(struct device *dev,
 				    struct ethtool_link_ksettings *cmd)
 {
 	struct net_device *netdev = to_net_dev(dev);
+	bool need_rtnl;
 	int ret;
 
 	/*
-	 * The check is also done in __ethtool_get_link_ksettings; this helps
+	 * The check is also done in netif_get_link_ksettings; this helps
 	 * returning early without hitting the locking section below.
 	 */
 	if (!netdev->ethtool_ops->get_link_ksettings)
 		return -EINVAL;
 
-	ret = sysfs_rtnl_lock(&dev->kobj, &attr->attr, netdev);
-	if (ret)
-		return ret;
+	need_rtnl = !netdev_need_ops_lock(netdev) ||
+		    (netdev->ethtool_ops->op_needs_rtnl &
+		     ETHTOOL_OP_NEEDS_RTNL_LINKSETTINGS);
+	if (need_rtnl) {
+		ret = sysfs_rtnl_lock(&dev->kobj, &attr->attr, netdev);
+		if (ret)
+			return ret;
+	}
+	netdev_lock_ops(netdev);
+
+	if (!dev_isalive(netdev)) {
+		ret = -ENODEV;
+		goto unlock;
+	}
 
 	ret = -EINVAL;
 	if (netif_running(netdev)) {
-		if (!__ethtool_get_link_ksettings(netdev, cmd))
+		if (!netif_get_link_ksettings(netdev, cmd))
 			ret = 0;
 	}
 
-	rtnl_unlock();
+unlock:
+	netdev_unlock_ops(netdev);
+	if (need_rtnl)
+		rtnl_unlock();
 	return ret;
 }
 
-- 
2.53.0

