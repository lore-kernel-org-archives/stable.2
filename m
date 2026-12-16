Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436111;
	b=P3ukG0dOpeJ/z2KrrHIkLzON1JZG7aXEngqwG/9U1IjgiLpoB0qE2TibtWG54QS9KxND
	 mWuezygT3At0yE26WUP9halFqUqF+XbOTILUOXUXJNvCsgVtAGN9x778SlnG5uY+xNbWw
	 Y15B1+IMbDBHL5QrnipVnf1+vTO06imMti2GmJyS+81FF2XO+ycB1Wy8khCUZU6sp3VMM
	 aLjG5QEj5kwlOZYbU+b9sRwXtu/ox2+jDQKeqanhHClKc5FkozT+MYZDPIcGjer2YOzia
	 rAb+jVdIF1zaGFZYkTZ8GHFA+NwugIumrFJbqrRdaXmlOL7EfnrzFS1yL3qVIG68OKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436111;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ou+enrxjo8CQoPpeDmrftG0TxTIB+3Ass3FzRrZxh3g=;
	b=aqa86GkdHFqt1tnzIkOMCwOichJmA3zf20gALc6LehvMS3fQzDsIPiNuViiwCMXZKQmI
	 QvXICjyOyiqE8DVaTsQ8QzUO4nsDDuR55BVckxxQx+/9Y0yJqSmZz9kSrv/9Bwl0yFTDC
	 P9hQSNaOZDKbdMG/chGdtPAlV2UipzMJqi6PZTz4e2GHY4J2+bT1O/JtpAzhBlY6PJOWU
	 rO6hnQ/lO5AgIYY8Y3Ed6/s5ESO6/2bH1BpjC6pPgVL5BH5y9HfqLYDQm+5xDvqZR2vyc
	 80RLuUYg8sPxRizfj8iyCuwC1Ph0CIQF4Eg//eXUfHXfnZIc43vc/VbY+FCaMSW8bNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjS6kOBd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EF0606A326
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjS6kOBd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DDA21F01566;
	Wed, 16 Dec 2026 15:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436111;
	bh=Ou+enrxjo8CQoPpeDmrftG0TxTIB+3Ass3FzRrZxh3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WjS6kOBdefeg+XuJ1D5UPCvYY3IC4JOXOm7TRwhcwl5bizW0LakXv/e7toY6pmyvz
	 twa1sLnqnVQpim1sJsiDAleu91Hf3C4SFyB6ftWJ4TkXPTfyuRFZEaP4LUdgtNWljg
	 Bt1acL1AckkX5VMsVi3/g6EvtZa2y4zAJiZf753nkTrXD+FZKVOoeHDPs3cg/BXsgu
	 UehjQOzes4/6oyTI0F+asMacU3nRrux402fQ2dVpTh0Hs3LmX+7Ftl/AVxlxfnHkWk
	 RwawBGBjrFYyLll8crrMjCtHMg4Elp51hJ97nqiXDiZZdjs0X8Yvw/I2/rz/PgvMrB
	 AZ20nv3dPTBFg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Chris J Arges <carges@cloudflare.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 3/5] net: Rename dev_isalive() to netif_is_alive().
Date: Wed, 16 Dec 2026 10:48:25 -0500
Message-ID: <20261216124620.2912924-3-sashal@kernel.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit 2e65372a2b64a1d6d1e27dff0579b3a609b2e405 ]

The next patch needs to use dev_isalive() in xfrm.

We should try to avoid using the dev_ prefix on APIs
we export via include/linux/.

Let's move it to include/linux/netdevice.h and rename
to netif_is_alive().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Tested-by: Chris J Arges <carges@cloudflare.com>
Link: https://patch.msgid.link/20261001204752.2572265-4-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 7228acd58801 ("rtnetlink: queue the rtnl_getlink() reply before releasing RTNL")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/netdevice.h |  6 ++++++
 net/core/dev.h            |  6 ------
 net/core/net-sysfs.c      | 16 ++++++++--------
 net/core/netdev_work.c    |  4 ++--
 net/core/rtnetlink.c      |  2 +-
 5 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index e1b6831542080..98522648b86ef 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5742,6 +5742,12 @@ static inline const char *netdev_name(const struct net_device *dev)
 	return dev->name;
 }
 
+/* Caller holds RTNL, netdev->lock or RCU */
+static inline bool netif_is_alive(const struct net_device *dev)
+{
+	return READ_ONCE(dev->reg_state) <= NETREG_REGISTERED;
+}
+
 static inline const char *netdev_reg_state(const struct net_device *dev)
 {
 	u8 reg_state = READ_ONCE(dev->reg_state);
diff --git a/net/core/dev.h b/net/core/dev.h
index f159a7c7beaa5..471bf63607d04 100644
--- a/net/core/dev.h
+++ b/net/core/dev.h
@@ -411,10 +411,4 @@ int dev_get_hwtstamp_phylib(struct net_device *dev,
 			    struct kernel_hwtstamp_config *cfg);
 int net_hwtstamp_validate(const struct kernel_hwtstamp_config *cfg);
 
-/* Caller holds RTNL, netdev->lock or RCU */
-static inline bool dev_isalive(const struct net_device *dev)
-{
-	return READ_ONCE(dev->reg_state) <= NETREG_REGISTERED;
-}
-
 #endif
diff --git a/net/core/net-sysfs.c b/net/core/net-sysfs.c
index 061d69d6050ac..c06bc1010ebf1 100644
--- a/net/core/net-sysfs.c
+++ b/net/core/net-sysfs.c
@@ -100,7 +100,7 @@ static int sysfs_rtnl_lock(struct kobject *kobj, struct attribute *attr,
 	/* Check dismantle on the device hasn't started, otherwise deny the
 	 * operation.
 	 */
-	if (!dev_isalive(ndev)) {
+	if (!netif_is_alive(ndev)) {
 		rtnl_unlock();
 		ret = -ENODEV;
 		goto unbreak;
@@ -143,7 +143,7 @@ static int sysfs_get_link_ksettings(struct device *dev,
 	}
 	netdev_lock_ops(netdev);
 
-	if (!dev_isalive(netdev)) {
+	if (!netif_is_alive(netdev)) {
 		ret = -ENODEV;
 		goto unlock;
 	}
@@ -170,7 +170,7 @@ static ssize_t netdev_show(const struct device *dev,
 	ssize_t ret = -EINVAL;
 
 	rcu_read_lock();
-	if (dev_isalive(ndev))
+	if (netif_is_alive(ndev))
 		ret = (*format)(ndev, buf);
 	rcu_read_unlock();
 
@@ -247,7 +247,7 @@ netdev_lock_store(struct device *dev, struct device_attribute *attr,
 
 	netdev_lock(netdev);
 
-	if (dev_isalive(netdev)) {
+	if (netif_is_alive(netdev)) {
 		ret = (*set)(netdev, new);
 		if (ret == 0)
 			ret = len;
@@ -303,7 +303,7 @@ static ssize_t address_show(struct device *dev, struct device_attribute *attr,
 	down_read(&dev_addr_sem);
 
 	rcu_read_lock();
-	if (dev_isalive(ndev))
+	if (netif_is_alive(ndev))
 		ret = sysfs_format_mac(buf, ndev->dev_addr, ndev->addr_len);
 	rcu_read_unlock();
 
@@ -319,7 +319,7 @@ static ssize_t broadcast_show(struct device *dev,
 	int ret = -EINVAL;
 
 	rcu_read_lock();
-	if (dev_isalive(ndev))
+	if (netif_is_alive(ndev))
 		ret = sysfs_format_mac(buf, ndev->broadcast, ndev->addr_len);
 	rcu_read_unlock();
 	return ret;
@@ -747,7 +747,7 @@ static ssize_t threaded_show(struct device *dev,
 
 	rcu_read_lock();
 
-	if (dev_isalive(netdev))
+	if (netif_is_alive(netdev))
 		ret = sysfs_emit(buf, fmt_dec, READ_ONCE(netdev->threaded));
 
 	rcu_read_unlock();
@@ -824,7 +824,7 @@ static ssize_t netstat_show(const struct device *d,
 		offset % sizeof(u64) != 0);
 
 	rcu_read_lock();
-	if (dev_isalive(dev)) {
+	if (netif_is_alive(dev)) {
 		struct rtnl_link_stats64 temp;
 		const struct rtnl_link_stats64 *stats = dev_get_stats(dev, &temp);
 
diff --git a/net/core/netdev_work.c b/net/core/netdev_work.c
index e721a06d58df1..955eb1dc8c888 100644
--- a/net/core/netdev_work.c
+++ b/net/core/netdev_work.c
@@ -31,7 +31,7 @@ static void netdev_work_enqueue(struct net_device *dev, unsigned long events,
 		return;
 
 	spin_lock_bh(&netdev_work_lock);
-	if (!dev_isalive(dev)) {
+	if (!netif_is_alive(dev)) {
 		spin_unlock_bh(&netdev_work_lock);
 		return;
 	}
@@ -163,7 +163,7 @@ static void netdev_work_proc(struct work_struct *work)
 			/* We took another ref above */
 			netdev_put(dev, &dev->work_tracker);
 
-			if (!dev_isalive(dev))
+			if (!netif_is_alive(dev))
 				core = events = 0;
 		}
 		spin_unlock_bh(&netdev_work_lock);
diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index 580101b5ab585..cbdfe553005ec 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -4338,7 +4338,7 @@ static int rtnl_getlink(struct sk_buff *skb, struct nlmsghdr *nlh,
 retry:
 	if (need_rtnl) {
 		rtnl_lock();
-		if (!dev_isalive(dev)) {
+		if (!netif_is_alive(dev)) {
 			err = -ENODEV;
 			nskb = NULL;
 			goto unlock;
-- 
2.53.0

