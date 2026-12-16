Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424875;
	b=hwCV+Govz5ODI0uuk+J0ATdZjkDYWtSdIRS0iAQU7iYY9urc48xTutKU0xXQSc/KhfCG
	 7aCizfjeJ05nhdnGMOfKPZu7f7oyGDszrQDDZD2yboZWwjxGLpk+dwPabrp48fjQFQMwp
	 hUMtsdXVa78OkfNOuIepUCl/p6bgaNYwAvNwjtPioyCIcAcUEXJpreFVTxItA603I95Ay
	 7L707qs8+CAEiUuob8rXg5V22dZNpqLdrCG+3dCNY5hwqPYre63FGehqov4BwltlgxUpI
	 wIbrueWXBjPV7Q7LI4I4PKiK8GUEKlo4EpZyBE0aWaJtd5Bznj3tT8hBk69RqU7c3Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424875;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7XXOzNHNdHv3W3ELMneGoLs14ZPFl12+LVBN0yO343w=;
	b=asAoPQtey0vO6LmywMNyrMrpKNhAm1u9SOYACzLlt7XG2T6r0p+9ECUQgNWWigGXXEmz
	 X9M8AvYw1IeDuU7MNB6enRk19EbTruaIftrQctpOAKYE7JjtrXkOStIIBZE4CvQVpHw9Z
	 LKXPhhfEAR6QpZRNN3xkJJIu3WVnFoT9M6vO8+HSe04z6x4OMgIMU1t6p2llM/9kpjWVn
	 H0BB8ExqxXl95przuVHYyEfqV9o7fqrUZ+LLwhStst1jvB2d7tmYaL9yKSRr0JO+vnoxp
	 E5byramPnsByXFiPJgYbjG+Fi+yGmuoMG7hHNHDSB28yprV3Y41SBwCoVluPfh5qXJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cN45Urvb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3862C606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cN45Urvb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937171F01566;
	Wed, 16 Dec 2026 12:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424875;
	bh=7XXOzNHNdHv3W3ELMneGoLs14ZPFl12+LVBN0yO343w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cN45UrvbgkYg7vZWNaPr5lK9QUlFdbVoOdxWHXq/y23YfIRBOrc4fYHOxhEbJ0N0S
	 kakeetWSXkdENL/txOLwUE4hkYrQ2kit3wRhuXNDRbpoiKdOuZxMorFfV88YSJszqz
	 PqxwxCVlcWWHjvg6RXogADYDQUYaDy25Hm+CMHdWQkCQn/8/cm5+/LMq7Lsj0VKrj4
	 EuQtKCVVyhvvTbCKHmnkzjxJ+Y/K25H/iYQ/2JfHEiVFnVD6WP17JUSgk7Tji/fEaa
	 9U3mGs9L4IwgFEQiJ0+ex3JATzcNWPb8E69jLki1crE5G7BmhdjII0B58sOOphPNV+
	 kryoRxnAneCyA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wang Zhan <wang.zhan@smartx.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/4] net: sysfs: use ops lock for speed and duplex
Date: Wed, 16 Dec 2026 07:41:10 -0500
Message-ID: <20261216124030.2921675-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216124030.2921675-1-sashal@kernel.org>
References: <2026121519-banked-quit-db54@gregkh>
 <20261216124030.2921675-1-sashal@kernel.org>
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
Stable-dep-of: 6bdcf4b4e99d ("rtnetlink: look the device up under RTNL in full rtnl_getlink() requests")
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

