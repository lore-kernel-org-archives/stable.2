Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896734;
	b=zipwruZDuIXsqdXAIewZbJopbi79AhkTcIXBjla36kNrzvrqoDY4bzzSniMTTGsdmI12
	 KQVqRmOn/45Sg6a2HkzI5jI0CC6/nTwWc7uD+UZvlhp2xu+8mxNBLlVmfPbEQ7jRABhV4
	 +AWV9HdQXtwK0hguUsUMJidgpW+X/S86rH9MZuT/SRt5rDWyAFwTkjfOyHQ86WFUgQ4Eb
	 PINp9Uv4NrzHPZs1RaudjdodUj+Bm2z/oayrX8fdY74MNI8IdAvah5U/Koe5N57ZHKiyh
	 rinEpHn118S4Vu1oIThra8rBsgbzfzaLSdY17Sw3DKDRH3k5dkfJekfOjQKF2RVEaEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896734;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=G2mduB+reSnJpY+yO8YpXQMrW5ha4IldLE3+LlGs87A=;
	b=StuC73ndzqpnStPYvT+DdlsDr1oVBG4n2FHIVKiLbZSK/csB0FTmfQ0TL2AFDlA1eHT3
	 mNBAPFopwH0FArDRfQdJnSskqizKUBg4g9nky1CgLd0vMyvmmCy6Y5BH0PjJHIQJaYH63
	 EZOaO5FEIdOhajGtLPqiQPJzCZD0S0Vh0cEvcyfe613abfcnB3zPqKHpO8hlIrFzXXURa
	 78V7mQdSa/vjDK/6STidgaSRgDU3kDrMlu967nCyQUVtR8FmeFZA+015outF9ob7NBxHr
	 LsFlxWMM9hefaJJPp7EIinULphruAc9dkJ1Oc87Dz6KhdWbBwKxDnvE0LPbMZ7XU+Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aM+kSXcx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F26606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aM+kSXcx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C88161F0092B;
	Thu, 10 Dec 2026 09:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896734;
	bh=G2mduB+reSnJpY+yO8YpXQMrW5ha4IldLE3+LlGs87A=;
	h=Subject:To:Cc:From:Date;
	b=aM+kSXcxZzwX5Ma3pAFGjGOhtPwVoqmHdl20YOQWovAq4vkx6H6Id2kITtv3PNlhI
	 xXzWWJLHeJeTKPmVN+XfHRdcIRzLzdmlp2FWuJwQ2ZEEAol8BxPf2rR7hxiN1EPjZW
	 lrItlZXbCA1LeFbTa9SmhOmryaitvVN6yVtKuRoc=
Subject: FAILED: patch "[PATCH] virtio: Release the OF node when unregistering the device" failed to apply to 6.1-stable tree
To: yigejiang86@gmail.com,mst@redhat.com,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:58:43 +0100
Message-ID: <2026121043-evidence-supper-2f6e@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x b31ad78b6fc87209556621f615020fc02390f005
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121043-evidence-supper-2f6e@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b31ad78b6fc87209556621f615020fc02390f005 Mon Sep 17 00:00:00 2001
From: Yige Jiang <yigejiang86@gmail.com>
Date: Thu, 19 Nov 2026 18:06:06 +0800
Subject: [PATCH] virtio: Release the OF node when unregistering the device

virtio_device_of_init() acquires the OF node reference once during device
registration. virtio_dev_remove() currently puts it on each driver unbind,
although rebinding the driver does not acquire a new reference. Repeated
unbinds can therefore consume references not owned by the virtio device.
Conversely, unregistering a device that never bound to a driver leaves
the reference held.

Move the put to unregister_virtio_device() so it is paired with device
registration. Save the node pointer before device_unregister(), which
can free the virtio device, and put it after unregister has completed the
driver removal.

Fixes: 694a1116b405 ("virtio: Bind virtio device to device-tree node")
Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/sashiko-outbox-203883@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261119085343.virtio-of-node-a02bd3cf522b@gmail.com>

diff --git a/drivers/virtio/virtio.c b/drivers/virtio/virtio.c
index a8588d7ad109..c8be1a3f479d 100644
--- a/drivers/virtio/virtio.c
+++ b/drivers/virtio/virtio.c
@@ -381,8 +381,6 @@ static void virtio_dev_remove(struct device *_d)
 
 	/* Acknowledge the device's existence again. */
 	virtio_add_status(dev, VIRTIO_CONFIG_S_ACKNOWLEDGE);
-
-	of_node_put(dev->dev.of_node);
 }
 
 /*
@@ -604,10 +602,12 @@ EXPORT_SYMBOL_GPL(is_virtio_device);
 
 void unregister_virtio_device(struct virtio_device *dev)
 {
+	struct device_node *np = dev->dev.of_node;
 	int index = dev->index; /* save for after device release */
 
 	virtio_debug_device_exit(dev);
 	device_unregister(&dev->dev);
+	of_node_put(np);
 	ida_free(&virtio_index_ida, index);
 }
 EXPORT_SYMBOL_GPL(unregister_virtio_device);

