Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513921;
	b=z4M154T0OQxnBDSXeWLXJr2Bhz7eMYFiklF0Y2MZnvTW57YGxc2TVyEnut497jhtQ4rS
	 lHx5v/2GLD5RF1iaLN/m/Sa2gffxgaK8jjhaXgu864VFRTIvz0fnIK6l6MyEo7chK/CC0
	 DJbKt6RTWIJGCdVGf84DZjngRRC7gjBrEFiae7wDYuFKxbLJMZu2UrlBNn6dX/TCEwtFc
	 cfmct5Kd8wMod0Eo9Yczk/yX+rLVcrfqLDIuAC+fyk/+wRnvhPAKJcxhiQjAoNIzL5u7G
	 WTHh1moOKtK8T4kePpvw1xuBZMz2zRBp44gzJsOTSK8E/XuX4fN3Ps2fvguATD+L4uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513921;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DXg8CZGZDJi0kC24J2sV/fp6qDe/H8pTaqy7fod1/LI=;
	b=OUkyjOzgdjiItkVg65h/u82UnYJfcwxODi8vrG6Ijb3965ihdGJ47zYrr5WUcpDYUFZe
	 8Xx4P2cy/oZlZXm5110R9G/hNaia70BzXskJvAnF4ZptvNJ6rrSlHdxXeeQcB9GIdYcxR
	 rthMcRmXUvRdIDXz5e3/4Hjro5BnT4Oez0L45QQV2GbfKZG8rj0e2b1cFA6rK2t/XLI3c
	 V9q3HK5Zo4l3aba9CCoaFsh9au9uJ0J+rIGBoEDJuGbTf6bGP1IFmlvQEFpVQ/uMcl6BR
	 rjljul3BEtw6bwjOmZKuPPYYWSFxnrT8lWUB9cf6+f97Q0Kt6E9uZCf9BH9NpgmSYyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=iFH1a9RO;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37FC9606A690;
	Tue, 29 Dec 2026 03:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37FC9606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=iFH1a9RO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=iFH1a9ROMsHUKjKItIQnaVT4SePu5h3yn0GU67fH6bwUagjygjsLrvh2Dd5at+NB6eyGYoJH8pKPm
	 cRS4r7fyGIrSGgVcDNQ3D5VvsxhhPmBBlRLp6V/4RKNvc7O9ahl2S0eGPnpMSRUfLz4VBC2QTsj1iZ
	 VIwQHug0Lezhqr1E=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b3324f8158-7f8a3;
	Tue, 29 Dec 2026 11:11:52 +0800 (CST)
X-RM-TRANSID:2ee76b3324f8158-7f8a3
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b3324f2955-96780;
	Tue, 29 Dec 2026 11:11:52 +0800 (CST)
X-RM-TRANSID:2ee76b3324f2955-96780
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Kees Cook <kees@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v7 1/2] virtio_net: restore the MAC address on resume
Date: Mon, 28 Dec 2026 19:11:46 -0800
Message-ID: <20261229031147.4958-2-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229031147.4958-1-yanhaishuang@cmss.chinamobile.com>
References: <20261229031147.4958-1-yanhaishuang@cmss.chinamobile.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suspend resets the device, which puts its MAC address back to the
default. virtnet_restore() doesn't send the user's address again, so
the device drops unicast packets for the interface. Since commit
123470748205 ("virtio_net: atomically disable rx mode work") this shows
up right after resume; before, QEMU's device stayed promiscuous until
the next rx mode update and hid it.

Send the address again before the queues are enabled, using a helper
split out of virtnet_set_mac_address().

Found by code review and reproduced in QEMU: after setting a new MAC
and an s2idle cycle, unicast ARP requests got no reply. With the fix
all are answered, also with S3, hibernation and legacy devices with and
without VIRTIO_NET_F_CTRL_MAC_ADDR. The virtio_net selftest passes.

Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to support S4")
Cc: stable@vger.kernel.org
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Tested-by: Kees Cook <kees@kernel.org>
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/virtio_net.c | 63 +++++++++++++++++++++++-----------------
 1 file changed, 37 insertions(+), 26 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c315963..1fab45cd8c5d 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -3669,45 +3669,54 @@ static bool virtnet_send_command(struct virtnet_info *vi, u8 class, u8 cmd,
 	return virtnet_send_command_reply(vi, class, cmd, out, NULL);
 }
 
-static int virtnet_set_mac_address(struct net_device *dev, void *p)
+static int virtnet_send_mac_address(struct virtnet_info *vi, const u8 *addr)
 {
-	struct virtnet_info *vi = netdev_priv(dev);
 	struct virtio_device *vdev = vi->vdev;
-	int ret;
-	struct sockaddr *addr;
 	struct scatterlist sg;
 
-	if (virtio_has_feature(vi->vdev, VIRTIO_NET_F_STANDBY))
-		return -EOPNOTSUPP;
-
-	addr = kmemdup(p, sizeof(*addr), GFP_KERNEL);
-	if (!addr)
-		return -ENOMEM;
-
-	ret = eth_prepare_mac_addr_change(dev, addr);
-	if (ret)
-		goto out;
-
 	if (virtio_has_feature(vdev, VIRTIO_NET_F_CTRL_MAC_ADDR)) {
-		sg_init_one(&sg, addr->sa_data, dev->addr_len);
+		sg_init_one(&sg, addr, ETH_ALEN);
 		if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_MAC,
 					  VIRTIO_NET_CTRL_MAC_ADDR_SET, &sg)) {
 			dev_warn(&vdev->dev,
 				 "Failed to set mac address by vq command.\n");
-			ret = -EINVAL;
-			goto out;
+			return -EINVAL;
 		}
 	} else if (virtio_has_feature(vdev, VIRTIO_NET_F_MAC) &&
 		   !virtio_has_feature(vdev, VIRTIO_F_VERSION_1)) {
 		unsigned int i;
 
 		/* Naturally, this has an atomicity problem. */
-		for (i = 0; i < dev->addr_len; i++)
+		for (i = 0; i < ETH_ALEN; i++)
 			virtio_cwrite8(vdev,
 				       offsetof(struct virtio_net_config, mac) +
-				       i, addr->sa_data[i]);
+				       i, addr[i]);
 	}
 
+	return 0;
+}
+
+static int virtnet_set_mac_address(struct net_device *dev, void *p)
+{
+	struct virtnet_info *vi = netdev_priv(dev);
+	int ret;
+	struct sockaddr *addr;
+
+	if (virtio_has_feature(vi->vdev, VIRTIO_NET_F_STANDBY))
+		return -EOPNOTSUPP;
+
+	addr = kmemdup(p, sizeof(*addr), GFP_KERNEL);
+	if (!addr)
+		return -ENOMEM;
+
+	ret = eth_prepare_mac_addr_change(dev, addr);
+	if (ret)
+		goto out;
+
+	ret = virtnet_send_mac_address(vi, addr->sa_data);
+	if (ret)
+		goto out;
+
 	eth_commit_mac_addr_change(dev, p);
 	ret = 0;
 
@@ -5830,13 +5839,15 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
 	virtio_device_ready(vdev);
 
-	if (netif_running(vi->dev)) {
-		rtnl_lock();
+	rtnl_lock();
+
+	virtnet_send_mac_address(vi, vi->dev->dev_addr);
+
+	if (netif_running(vi->dev))
 		err = virtnet_open(vi->dev);
-		rtnl_unlock();
-		if (err)
-			goto err_destroy_pools;
-	}
+	rtnl_unlock();
+	if (err)
+		goto err_destroy_pools;
 
 	netif_tx_lock_bh(vi->dev);
 	netif_device_attach(vi->dev);
-- 
2.43.0



