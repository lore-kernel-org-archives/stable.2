Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436109;
	b=qQeMvsHe+UuQACwSdp08oDcWkhfu/fbi8Xmh1Nfk4hRUzCr+jXdd2uJh9ZYi/1SL6JH4
	 /WsIixdY84ESdra6qqRpJRdNDAyvVQ6oKkjP5+dAnjoDgvslhamDFxWoxiJ1h3xD5widZ
	 7G5jz3rEJDpx9n3wS6/tHeFU6J81EZJ8e9Wi/EPqRkXu1XCU57DeXzL2RQv9HjV/jy6K/
	 2bZExghjq/LJtcnl30xfbawlyi8APrpqDCzVlldsEo4rCh2YkDk42n9ev3FsghfoEEVaF
	 mk7cg/rZqIraj+xWbb1YoF3wvUsg0mWO2V7bl6eLVxauxTtVHtjt64X9BHIm2/YgXyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436109;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=q3pOjk8ObMjkTFykH15e/rOAtMDxQ8lo/GcKhoWGqQM=;
	b=M+f59OKCCk7OSnuCsGkB9Hky04x2x4zbsjLDX6eLnzxLhEJ3XMjQy8+vM+9jxLzxFa9i
	 DoJGO5cUmpwCXDTqSz8EgHylwRQHMwnINBYRHfq3sO5lTCJLp+gnVthzL6wXqtxs8cbdQ
	 f3bdpNFODkfEbzwdx0h3yBML7Mn2cNVB0GtqOy/lfmORWU7XCdmfArbN0+F80vl2VVjCc
	 KUPwfKcIDEf3saVaIh34Yu3sWaltFJREwshwrJvBgMRlw8XQV2qeoy5dlK82ybQi0EoXI
	 Rz0hhP3VgsYrBjw1IfV3iCwBZn8NTGw63b3g/WQ+znUDzlxjDxBq45Aj1X4tRYx0rkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4aaRR8x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3B7606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4aaRR8x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB8191F01566;
	Wed, 16 Dec 2026 15:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436109;
	bh=q3pOjk8ObMjkTFykH15e/rOAtMDxQ8lo/GcKhoWGqQM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E4aaRR8xysUTa5bUwT5lwV/ZBaT/4j3VJebfsIe5T3zLywI7OnvkBxQTUtI/9c62a
	 jNVarul+xxQYujf7qiBNLn1/tA9++w9cqX6VMxqOOxoZ+N1hDkHHDv4zOkau274lic
	 hxCpDdxIEhsNd7NRxebQ5zLE+bh6GBarOGD8+o6mqaNv3V13PAphOXxNwyHDLEK9NW
	 JB/IauqkQjA+ItBooUcBlzNFPgeog9M33kf/E61g7WmizOtiYIfxuIs1RUkRIbY73D
	 0DPNECFt1LbRgr8V9uHJYBdj9tqV8QnjEkZOiPEpOzhnYtG5fzVUC42lndGCZzovyy
	 EEHbzrtZsWdUA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wang Zhan <wang.zhan@smartx.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/5] net: sysfs: factor out link settings read
Date: Wed, 16 Dec 2026 10:48:23 -0500
Message-ID: <20261216124620.2912924-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121515-setback-expletive-9bfe@gregkh>
References: <2026121515-setback-expletive-9bfe@gregkh>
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
Stable-dep-of: 7228acd58801 ("rtnetlink: queue the rtnl_getlink() reply before releasing RTNL")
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

