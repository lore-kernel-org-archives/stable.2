Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424874;
	b=d70sE4jgK7XSNFigtigv7OueBdc4IiTe/No9Oy04Tdq+e/RXKk8ihfW62IcHcXYWkgaZ
	 cRdUdj/Y+soAsuVL6D36Hk1qBrAbquB8NAptltrsONl6qzpawaLlZmK/Gn7o07Dm/APZB
	 VOfiEvNigYhsGDZpdoJd3hitk66i1mxA2hY3wI9lvK5TH8/2VltAc2NNV9qucVJEt0C9W
	 5mCNQNGlDweGQCBNXipkpw1ZWTAX1Pj6wZ3xq94TFslpnolxJf1+WiU+lutlflInMNh7Z
	 2+Hn32qPXffGEggsnJ4/M5Ll7E519agPcBq8atdjtafg77z/kan+BqPyWOv1C9F1bIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mrg+GiYr1IU2eRaCuwrFNlFMtn5qoOni2e84V7IfH4A=;
	b=kTGSg3mgUuTyXBYLngSJXp/Amqg/PU17nCYeM1z828eqh6R3BMv4xJTXI6L0D0s6NpTH
	 w4GnR5LgzLfcxp7ys9tkXqAY5AUiX50oqh5uWisqpgKU5BWdOIB1GRk55q0OxfSvK3qWe
	 vjaozA+dejsb1jtsz//TQlUvSum46Vnxv6/BNeU/Gjyi3ZGVMl0OJYrHMSDkjXIvAi7aT
	 beDKSidlWskKIQoVnTwoUtuXrdFtoyaOfxQzPEHlWJdICCmCWZKW+qPd8JpME6zDCMhhr
	 mPHS7dDdTaJWRyT60DtJEMtgO6L3+yLM1ICk27cldkU3bmI68xPdbLPuuES5l8lNxtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mu+eDIlL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD04F606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mu+eDIlL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D56691F00936;
	Wed, 16 Dec 2026 12:41:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424874;
	bh=mrg+GiYr1IU2eRaCuwrFNlFMtn5qoOni2e84V7IfH4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mu+eDIlLSMcPf+MoVrXlg0hZKcR4g5xDacVyJQ+Tvl/kyt3CBCGAxzvmaBirVU/92
	 PhvpgPNd6hFT+wLjy3UEGXS1xHoTcMgF5KQ5WgAVU2btYqRSqDTXLtoTe+aAh2MTFj
	 lh1AG4XcYw+jTMej8/Jj/y94xD63L8NF+3m18YSE1UhzxaCkEhiZ289jF1Jyk5YD6m
	 7ZImlmP45hewkrIM3IZaTvEd/nP6ywWRoiX837xJtwEMn83zsSHXCfoPS+RcEr0SgR
	 udFVzBEW7cnFoX3D2WhN4pUZBQX+8QzfaZ7CExYYTh3KAOeYp8ZFM0yQKStMzqT4Zh
	 s4HErEDDjqJFA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wang Zhan <wang.zhan@smartx.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/4] net: sysfs: factor out link settings read
Date: Wed, 16 Dec 2026 07:41:09 -0500
Message-ID: <20261216124030.2921675-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121519-banked-quit-db54@gregkh>
References: <2026121519-banked-quit-db54@gregkh>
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

[ Upstream commit fc73b71c1bdbf293d3fca7158424d6117466d4f8 ]

speed_show() and duplex_show() duplicate device validation, RTNL
locking and the link settings query. Move this common work to
sysfs_get_link_ksettings() so later locking changes stay in one place.

RTNL is released before calling sysfs_emit(). The lock only protects the
link settings query; formatting uses the local cmd copy, so the sysfs
output and error handling remain unchanged.

No functional changes.

Assisted-by: LLM
Signed-off-by: Wang Zhan <wang.zhan@smartx.com>
Link: https://patch.msgid.link/20260903133314.3703381-2-wang.zhan@smartx.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Stable-dep-of: 6bdcf4b4e99d ("rtnetlink: look the device up under RTNL in full rtnl_getlink() requests")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/net-sysfs.c | 97 ++++++++++++++++++++++----------------------
 1 file changed, 48 insertions(+), 49 deletions(-)

diff --git a/net/core/net-sysfs.c b/net/core/net-sysfs.c
index f457c8a8bcc19..9590f254cc28b 100644
--- a/net/core/net-sysfs.c
+++ b/net/core/net-sysfs.c
@@ -118,6 +118,34 @@ static int sysfs_rtnl_lock(struct kobject *kobj, struct attribute *attr,
 	return ret;
 }
 
+static int sysfs_get_link_ksettings(struct device *dev,
+				    struct device_attribute *attr,
+				    struct ethtool_link_ksettings *cmd)
+{
+	struct net_device *netdev = to_net_dev(dev);
+	int ret;
+
+	/*
+	 * The check is also done in __ethtool_get_link_ksettings; this helps
+	 * returning early without hitting the locking section below.
+	 */
+	if (!netdev->ethtool_ops->get_link_ksettings)
+		return -EINVAL;
+
+	ret = sysfs_rtnl_lock(&dev->kobj, &attr->attr, netdev);
+	if (ret)
+		return ret;
+
+	ret = -EINVAL;
+	if (netif_running(netdev)) {
+		if (!__ethtool_get_link_ksettings(netdev, cmd))
+			ret = 0;
+	}
+
+	rtnl_unlock();
+	return ret;
+}
+
 /* use same locking rules as GIF* ioctl's */
 static ssize_t netdev_show(const struct device *dev,
 			   struct device_attribute *attr, char *buf,
@@ -332,70 +360,41 @@ static DEVICE_ATTR_RW(carrier);
 static ssize_t speed_show(struct device *dev,
 			  struct device_attribute *attr, char *buf)
 {
-	struct net_device *netdev = to_net_dev(dev);
-	int ret = -EINVAL;
-
-	/* The check is also done in __ethtool_get_link_ksettings; this helps
-	 * returning early without hitting the locking section below.
-	 */
-	if (!netdev->ethtool_ops->get_link_ksettings)
-		return ret;
+	struct ethtool_link_ksettings cmd;
+	int ret;
 
-	ret = sysfs_rtnl_lock(&dev->kobj, &attr->attr, netdev);
+	ret = sysfs_get_link_ksettings(dev, attr, &cmd);
 	if (ret)
 		return ret;
 
-	ret = -EINVAL;
-	if (netif_running(netdev)) {
-		struct ethtool_link_ksettings cmd;
-
-		if (!__ethtool_get_link_ksettings(netdev, &cmd))
-			ret = sysfs_emit(buf, fmt_dec, cmd.base.speed);
-	}
-	rtnl_unlock();
-	return ret;
+	return sysfs_emit(buf, fmt_dec, cmd.base.speed);
 }
 static DEVICE_ATTR_RO(speed);
 
 static ssize_t duplex_show(struct device *dev,
 			   struct device_attribute *attr, char *buf)
 {
-	struct net_device *netdev = to_net_dev(dev);
-	int ret = -EINVAL;
-
-	/* The check is also done in __ethtool_get_link_ksettings; this helps
-	 * returning early without hitting the locking section below.
-	 */
-	if (!netdev->ethtool_ops->get_link_ksettings)
-		return ret;
+	struct ethtool_link_ksettings cmd;
+	const char *duplex;
+	int ret;
 
-	ret = sysfs_rtnl_lock(&dev->kobj, &attr->attr, netdev);
+	ret = sysfs_get_link_ksettings(dev, attr, &cmd);
 	if (ret)
 		return ret;
 
-	ret = -EINVAL;
-	if (netif_running(netdev)) {
-		struct ethtool_link_ksettings cmd;
-
-		if (!__ethtool_get_link_ksettings(netdev, &cmd)) {
-			const char *duplex;
-
-			switch (cmd.base.duplex) {
-			case DUPLEX_HALF:
-				duplex = "half";
-				break;
-			case DUPLEX_FULL:
-				duplex = "full";
-				break;
-			default:
-				duplex = "unknown";
-				break;
-			}
-			ret = sysfs_emit(buf, "%s\n", duplex);
-		}
+	switch (cmd.base.duplex) {
+	case DUPLEX_HALF:
+		duplex = "half";
+		break;
+	case DUPLEX_FULL:
+		duplex = "full";
+		break;
+	default:
+		duplex = "unknown";
+		break;
 	}
-	rtnl_unlock();
-	return ret;
+
+	return sysfs_emit(buf, "%s\n", duplex);
 }
 static DEVICE_ATTR_RO(duplex);
 
-- 
2.53.0

