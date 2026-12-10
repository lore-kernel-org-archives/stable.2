Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896726;
	b=PevLPps6a+9NrNbg098eH0wqnzrkbFL1u8HPvGKsKyHxrkzqNDFqp0zx13NfrTZwjCMY
	 S7H5ZojiIZKqBo2O+jgyWPGqQPAXLt1yjLyT4eNgyXsppiy3pERSv0jUNbN3XezTSh8Bk
	 m5IJNEdvSuha4+0qaLgnBQamN9pLEeRDrOYNxo09dXAZ151dNfcPA4R+8HNx8WZFY4XPm
	 3zkJkIdHxrBGd7PzRoFBujjiU+1SfrCgs0OY6gt+4ZhPMlD814irLGDj5IsPGTvW3/muu
	 Bs1vBMAj5YAnHgWD+Vq18dDBpT/0sepdQmyJPWPdFuZs1Vqeuy1DsprSRaFj/s328hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896726;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VjvYw7bHP1HdcQV3of3Ool+8J9+oJ9mnJRbYOuiA2aw=;
	b=42/KdJXdp/KniIHuVimTaaxgp2cWV4ft/azJs+LWz1+R2ee2l+Wi0ekMSc1bmXwbrLhR
	 E98NN9G4rCQZNS6d4mTPcRRIr5eAEl1zeqrLfVp/B9sJ3TFcD61dG0/DVu84dQZvqWTSJ
	 jQLOFNaLW3vGj6Dur5t/gJyc/R6qwNg9rAzjE6GGUZyIIvDTB1b7eL90cMEYPO7dz0I+a
	 g0CrwRs4ZykwSXiG0g+WjStdTfvQ7FmVVA2xUitt9FfRKM8v+bQsbpR0rtLCzj9xe3KRV
	 7MZQx0G5cHN1O8JIc67ygJck+PzzVLNJLtb0YctVjBY+2DcKCn3Tpq+T76lvI1PY6sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I3+I5gqS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A442606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I3+I5gqS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60B451F0092B;
	Thu, 10 Dec 2026 09:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896725;
	bh=VjvYw7bHP1HdcQV3of3Ool+8J9+oJ9mnJRbYOuiA2aw=;
	h=Subject:To:Cc:From:Date;
	b=I3+I5gqSEtqFPkMeIAk6mj1nOOvWdFjZ0nsAjqopToDYd1WctmEBitIn+99vmhEbT
	 d2Zb40z8Wrb2H1FnxgLUXGfStsLFGOUj5/wyu5kjSmaFbqnQWJRcMDWhYuWgTMpEAj
	 KGwUVKRZV93oxAhnXHfORGVzCunCFkZeyPXxsowE=
Subject: FAILED: patch "[PATCH] virtio: Release the OF node when unregistering the device" failed to apply to 6.6-stable tree
To: yigejiang86@gmail.com,mst@redhat.com,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:58:43 +0100
Message-ID: <2026121043-shakily-colossal-9cf9@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x b31ad78b6fc87209556621f615020fc02390f005
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121043-shakily-colossal-9cf9@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

