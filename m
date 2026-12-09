Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800245;
	b=sf5Madu654LEBNlIckdIx/TbBL9iErv1sdBENiX3oSx7B66Mtgb89zXk6AhbX7iDn/Vk
	 PaUnfsCL2rSnNaT4PcDZu3Wa5FMQkmSfuJJmzvIadMwQN2q0l5j9QnCz4b+VioozfYaZ/
	 H8NjMXJ2e9Z9fU6QaM07eLLOH3cK+Hipq17P9mAqQLjrtjKaBjT48fLJkwsci/3L1j/w4
	 ZEE0FHASCAfM9j6BgZMamfVLTw9RfBZx5XoCstAMACQpjJHW3QaUdIabVIBhk06CGJZwv
	 /ZRy2GH/EP979IRVtW8lZhfYpnqRzkHs0bEhDpf7mtFKS8Zkwnsp3QQBOefF0toxixQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800245;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=362LXoAmzX3ofgBLZsKNzLmOYhO5Nq0yvLVieXsD1/g=;
	b=drq4JBUJTeWv6EfLayYHl8BJZC3qatHfqqz4PQbdehidSdgA4MrdO+1UrVCmq3zbjug9
	 gL1WHSoVQ/J9AIFARskquoW3B7MiWpA49cV0bAP7Ylk3BKvs/fw7/hfEZT7/OopHKoxyD
	 IUwn8vjEq9tMvb7rCfX9exn4vE8ji8YQP4kC6RhO5seXm7TWRSSyOsMmdgITwfOfL57eV
	 Bj8j9JdzpH9R9fPkJcnRogDnT+OlmxlUcFhTb0fDzEv0yUMlK+3ApiJ1L42769GFyNZzZ
	 5qMhJhaylit2/bKwmnikv5kTzzKwK4SntypNdUAViR6F42YlfTNnDC43VEBbCW1O6TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=A+T1yuUv;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B165606A31D;
	Wed,  9 Dec 2026 07:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B165606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=A+T1yuUv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=A+T1yuUv4Ed51uE5Bx8YLVylfmSkC7j/LQsFJZ/3DF/ET3iQUCuhxQPRUrrtPkM/cihpwN5ZOBrLr
	 bKuYKzxp0E9iFYJ2pH5iAcEad9ihZKl7gWny6PeKjVZiBHIlKkjCCzcDWdDLUd42IrIs2vGbS1j2Xk
	 bcMLQQtO36G1tqU4=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b18feeace7-cf9b9;
	Wed, 09 Dec 2026 15:10:34 +0800 (CST)
X-RM-TRANSID:2ee76b18feeace7-cf9b9
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from desktop-c950f82eaac8410e-20260515094303939 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b18fee83ad-4c51f;
	Wed, 09 Dec 2026 15:10:34 +0800 (CST)
X-RM-TRANSID:2ee16b18fee83ad-4c51f
From: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
To: amit@kernel.org
Cc: mst@redhat.com,
	arnd@arndb.de,
	gregkh@linuxfoundation.org,
	rusty@rustcorp.com.au,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Subject: [PATCH] virtio_console: don't leave dangling virtqueues after a failed restore
Date: Wed,  9 Dec 2026 15:10:29 +0800
Message-ID: <20261209071029.1626-1-zhaimingbing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

virtcons_freeze() tears down the virtqueues with remove_vqs(), but the
ports and the portdev keep their queue pointers.  When
virtcons_restore() then fails in init_vqs(), the driver stays bound and
the pointers keep referencing the freed queues: closing a port sends a
control message through portdev->c_ovq, unbinding the device drains the
queues again through get_inbuf() and reclaim_consumed_buffers(), and
remove_vqs() itself is called a second time, freeing portdev->in_vqs and
portdev->out_vqs again.

Clear the queue pointers along with the teardown, make remove_vqs() a
no-op once the queues are gone, and let the buffer paths return empty
instead of touching a freed queue.

Fixes: 2b8f41d84699 ("virtio: console: Add freeze and restore handlers to support S4")
Cc: stable@vger.kernel.org
Signed-off-by: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
---
 drivers/char/virtio_console.c | 32 +++++++++++++++++++++++++++-----
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
index b1b1aaf43e07e..4c3aba0b82b3b 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -478,6 +478,8 @@ static struct port_buffer *get_inbuf(struct port *port)
 	if (port->inbuf)
 		return port->inbuf;
 
+	if (!port->in_vq)
+		return NULL;
 	buf = virtqueue_get_buf(port->in_vq, &len);
 	if (buf) {
 		buf->len = min_t(size_t, len, buf->size);
@@ -559,6 +561,9 @@ static ssize_t __send_control_msg(struct ports_device *portdev, u32 port_id,
 	if (!use_multiport(portdev))
 		return 0;
 
+	if (!portdev->c_ovq)
+		return 0;
+
 	vq = portdev->c_ovq;
 
 	spin_lock(&portdev->c_ovq_lock);
@@ -600,6 +605,8 @@ static void reclaim_consumed_buffers(struct port *port)
 		/* Device has been unplugged.  vqs are already gone. */
 		return;
 	}
+	if (!port->out_vq)
+		return;
 	while ((buf = virtqueue_get_buf(port->out_vq, &len))) {
 		free_buf(buf, false);
 		port->outvq_full = false;
@@ -1193,7 +1200,8 @@ static ssize_t get_chars(u32 vtermno, u8 *buf, size_t count)
 		return -EPIPE;
 
 	/* If we don't have an input queue yet, we can't get input. */
-	BUG_ON(!port->in_vq);
+	if (!port->in_vq)
+		return -EPIPE;
 
 	return fill_readbuf(port, (__force u8 __user *)buf, count, false);
 }
@@ -1955,6 +1963,9 @@ static void remove_vqs(struct ports_device *portdev)
 	struct virtqueue *vq;
 	bool multiport = use_multiport(portdev);
 
+	if (!portdev->in_vqs)
+		return;
+
 	virtio_device_for_each_vq(portdev->vdev, vq) {
 		struct port_buffer *buf;
 		unsigned int len;
@@ -1980,6 +1991,8 @@ static void remove_vqs(struct ports_device *portdev)
 	portdev->vdev->config->del_vqs(portdev->vdev);
 	kfree(portdev->in_vqs);
 	kfree(portdev->out_vqs);
+	portdev->in_vqs = NULL;
+	portdev->out_vqs = NULL;
 }
 
 static void virtcons_remove(struct virtio_device *vdev)
@@ -2203,7 +2216,7 @@ static int virtcons_freeze(struct virtio_device *vdev)
 
 	virtio_reset_device(vdev);
 
-	if (use_multiport(portdev))
+	if (portdev->c_ivq && use_multiport(portdev))
 		virtqueue_disable_cb(portdev->c_ivq);
 	cancel_work_sync(&portdev->control_work);
 	cancel_work_sync(&portdev->config_work);
@@ -2211,12 +2224,14 @@ static int virtcons_freeze(struct virtio_device *vdev)
 	 * Once more: if control_work_handler() was running, it would
 	 * enable the cb as the last step.
 	 */
-	if (use_multiport(portdev))
+	if (portdev->c_ivq && use_multiport(portdev))
 		virtqueue_disable_cb(portdev->c_ivq);
 
 	list_for_each_entry(port, &portdev->ports, list) {
-		virtqueue_disable_cb(port->in_vq);
-		virtqueue_disable_cb(port->out_vq);
+		if (port->in_vq) {
+			virtqueue_disable_cb(port->in_vq);
+			virtqueue_disable_cb(port->out_vq);
+		}
 		/*
 		 * We'll ask the host later if the new invocation has
 		 * the port opened or closed.
@@ -2226,6 +2241,13 @@ static int virtcons_freeze(struct virtio_device *vdev)
 	}
 	remove_vqs(portdev);
 
+	list_for_each_entry(port, &portdev->ports, list) {
+		port->in_vq = NULL;
+		port->out_vq = NULL;
+	}
+	portdev->c_ivq = NULL;
+	portdev->c_ovq = NULL;
+
 	return 0;
 }
 
-- 
2.43.0



