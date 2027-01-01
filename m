Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811024;
	b=Ot8WuDl4Lc66GOkVdWpAEy67WOFaZLRYqGTyXlic9lwRFjd8iwVxsYK9EX1xz+FWZSyv
	 mbCbFm9RxRSZiCeb9MqONyOFi+plX7kVGaObg/E5bHdVy8WkRIV9xZZ9xQHLHHRpyfEfC
	 SCr+pWnUA2OAridIULEtr67zQDAm0Ryv5dayT0AGJVzeZHxOI/3+irWLYzLVRcMSqucjh
	 IUISl+hX3icsfiMGPzORKcLdxs7DPzRPu/IVyLtGMZnhAi39RFDiceqd+VvsBYNZZD8xB
	 fndCU1kFatp3SobGGsh+ukYHvuuut412n127rlowzE0gpAvywJeasu82qBoisCvDEvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=byq7RCxjDOSYetPH+QXYfPvdSAuhi9el+7xDixjVjTg=;
	b=KNGMhR1uf8AcBVwdrvh55ynmfflITdItgTjHEKjknILip1JMZlyzt7TLZLIDyu0+qIqX
	 YKb8SYKpJvZlXfSfb3pPFI/GiOaAyM0Lg1kRuX6vE4O3V7tmt1Ei+wUSgsozMWUFmlmIL
	 s/v+ZblWMmYDV5JoGSmtfhjGA8d2YrfkCzxwcjhQ5fzUlL/FA30UboevRkCssjydFHQIL
	 4AdgJixHX80jhbEHTfci8zW74LB/wFlu/Lz4MUtjT4orW9xm21cQoO8QlK1Qqty02oC0w
	 dSzcEZuOeR3rtQXByy4yvtxkCJJtkC591urUlnFcSITsNm71VnhgMBNzeCujgyYvukg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+CtH0DW;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16614606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 13:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16614606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+CtH0DW
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so54293845e9.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 05:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811021; x=1799415821; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byq7RCxjDOSYetPH+QXYfPvdSAuhi9el+7xDixjVjTg=;
        b=f+CtH0DWPQ0fAwbVm8RSxPPUt8TVaH1+M43Cwwlo7gEZrOravZ4U70n3+YHGksIrbg
         mjZ5LwEzL/Z8fLmrTwd4NTU4Wd0UWXlVpCq1mcQluzNTTM/VIBIolCKZVmWAREfnupOV
         CoehYzYxpKBbCP5FOm2fAbTV0UP9B3Gaz1vazJ5i/aY1d5pZBNZ2WbjzLS363BEtOQRi
         EpoyzqEcR4D5f/VCbg6wPlZppS0rcLFo3ml3BuWaDh9aH2/AcyrUppu5pRv+wm3HV8aR
         AfBC/GbXQQM2Y0YBRpStlgjTeNLbJuARsSF4S8SFx/Z1OVZ6MxrJiTeuQADUHizKsfY+
         CUMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811021; x=1799415821;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=byq7RCxjDOSYetPH+QXYfPvdSAuhi9el+7xDixjVjTg=;
        b=t2aNX281hOaAF/7/n1vvq9aZG3xzYRmHRkLYyS0C/UvnQBx/nHTGJVMpTPqzcX3dfp
         9Kppdn6MCPZSZik8MNfiyfvrGgrOMLL3I8dwvR8uLlHH8WsdgTuermnaSZThV1ZIKLgA
         o5mH1xMaeyp5npfa0cAIIxbdjrVnxxWbrAKtpr9KGwOheDCq/Rt8M199Uo97fwu61eh3
         BHj4f4NGiZyEh1Z/EANNjUTu7gF9ZCUi3oObMbMKxNznkSw2tLAVYZEnE1pj+gH7rI/K
         M1XxeJ++SXxfUxXP2ELyCWrb5iZIQda0WQeKTKi0jlF3UC6+4N9ywgiZa5yHWIOh4FFl
         U55w==
X-Gm-Message-State: AB4q+uHsOtMv3dE4wEuKXd6K0pbxjBCf5MHeZRR1xrWwKuCvizWyvNV3
	GOK0mNc36Rr5mI3ihubdksvMgO2SWUs4L2bqQ0wMo1X0zJRLV0HoAMHC
X-Gm-Gg: AZFdTZcME7c7CPQaIP69/NWzhRFAnQpk5Txv01PVjICSDznV6uDv/C+R1PlhnTYys6+
	3Fha+kzgz7c2SE94BjphkI6pyeL97+UmR+poS+8Wea/d43EfQp/le+eo79bXGknVvXic0oZPg5s
	Gn0sqV4UgIr+GtuC7uscB86xt0qVqtrYrQVyxQnnLPRpTNWAn5DA2CEu6OdbfdsiBC0Q1JOz3NY
	+tC3yTrPcwSpPKdegCbiuGiT0bZp3Db2tYLL0lP4kzfd0w+fgg0IMWeGyxxX8skSauidAJd3Kfh
	VJBKeCH7fg3qybPFrP1rr3wlH1XfZUl6vUcglBm7tyndJJ4RLrMhR66bUvxjvDT2imB6wc8cM/r
	AYwnMclkoLRmI0/AyaTEENE48KOSKiQePh64g21gxKDHIGRj0r4iDw0t/vyVTmuvVsKk1gRGrTb
	zlnqhlTEFNQSpUobAQpYGDMOCZjS/Z0oTxBAWjgeQZ/RG2ENesSywxKNU3tZPikqg85W6eIW1F8
	Sw3NTvUa4wobkrT0yb6hqJmRNMaq8J5xb5IipazMdzpEGVMUolHrorEKraAAl83gEGwAvWoB9Rx
	lxOtFdX7l1fKozy1ptzVmlcJy/KUqxlhqGhon17WOJO+DVT3eg1hRVkJLqxgDrzmO/nrcc8=
X-Received: by 2002:a05:600c:468a:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bdcf8b771cmr556578925e9.8.1798811021282;
        Fri, 01 Jan 2027 05:43:41 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm363967425e9.14.2027.01.01.05.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:43:40 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: stable@vger.kernel.org,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH v4] vhost_net: do not busy poll a virtqueue without a backend
Date: Fri,  1 Jan 2027 16:41:20 +0300
Message-ID: <20270101134249.523945-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

vhost_net_busy_poll() disables and enables notifications on the paired
virtqueue without checking that its ring can be used. When polling from
the RX path it also reads the avail ring of the TX virtqueue.

The ring addresses are only validated when a backend is set, so vhost can
access a ring that is not in use or was never validated. A backend alone
is not enough either: VHOST_SET_FEATURES can clear the ring addresses when
VIRTIO_F_ACCESS_PLATFORM changes, and with an IOTLB the metadata has to be
prefetched first, as handle_rx() and handle_tx() do for their own ring.

This corrupts guest memory in a normal setup: with poll-us set,
"ethtool -G eth0 rx N" in the guest is enough to trigger it, as reproduced
by Jiaming Fan on an unpatched host.

Leave the paired virtqueue alone in these cases and keep polling the
active one.

Found by Sashiko. Tested in QEMU, 30 runs each:

- backend on one queue only, both directions: used->flags of the idle ring
  is overwritten in all runs without this patch and in none with it
- both backends set, ring addresses of the RX queue cleared by enabling
  VIRTIO_F_ACCESS_PLATFORM: GIOVA 0 is overwritten in all runs without
  this patch and in none with it

Busy polling of the active queue still works in all cases.

Fixes: 030881372460 ("vhost_net: basic polling support")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v4:
- No code change. Add Cc: stable and the "ethtool -G" case
Changes in v3:
- Also check vq_meta_prefetch() on the paired virtqueue, and do not read
  its avail ring in either direction if it is not usable (Sashiko)
Changes in v2:
- Keep polling the active virtqueue, v1 returned early (Jiaming Fan,
  Sashiko)
v3: https://lore.kernel.org/netdev/20261231093431.296805-1-omermetekaya0@gmail.com/
v2: https://lore.kernel.org/netdev/20261229174537.576145-1-omermetekaya0@gmail.com/
v1: https://lore.kernel.org/netdev/20261228140258.290752-1-omermetekaya0@gmail.com/

 drivers/vhost/net.c |   18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 2adfe3678f..cc92391525 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -558,6 +558,7 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	unsigned long endtime;
 	struct socket *sock;
 	struct vhost_virtqueue *vq = poll_rx ? tvq : rvq;
+	bool ring_ok;
 
 	/* Try to hold the vq mutex of the paired virtqueue. We can't
 	 * use mutex_lock() here since we could not guarantee a
@@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	if (!mutex_trylock(&vq->mutex))
 		return;
 
-	vhost_disable_notify(&net->dev, vq);
+	/* The paired ring may have no backend, or its addresses may have been
+	 * invalidated. Only poll the active virtqueue then.
+	 */
+	ring_ok = vhost_vq_get_backend(vq) && vq_meta_prefetch(vq);
+	if (ring_ok)
+		vhost_disable_notify(&net->dev, vq);
 	sock = vhost_vq_get_backend(rvq);
 
 	busyloop_timeout = poll_rx ? rvq->busyloop_timeout:
@@ -581,9 +587,10 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 			break;
 		}
 
-		if ((sock_has_rx_data(sock) &&
+		if (((poll_rx || ring_ok) && sock_has_rx_data(sock) &&
 		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
-		    !vhost_vq_avail_empty(&net->dev, tvq))
+		    ((!poll_rx || ring_ok) &&
+		     !vhost_vq_avail_empty(&net->dev, tvq)))
 			break;
 
 		cpu_relax();
@@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 
 	migrate_enable();
 
+	if (!ring_ok)
+		goto out;
+
 	if (poll_rx || sock_has_rx_data(sock))
 		vhost_net_busy_poll_try_queue(net, vq);
 	else if (!poll_rx) /* On tx here, sock has no rx data. */
 		vhost_enable_notify(&net->dev, rvq);
-
+out:
 	mutex_unlock(&vq->mutex);
 }
 
-- 
2.43.0
