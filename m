Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482115;
	b=eEsETZH9W+mv+KvXx0fbyJgIXoeESY5XgioPiQft8P5y1WDCfRdvRxWxysHSSD61lOID
	 tyENbZlTsXeGZz14rlh9U7JR6Lk0ib8OxJlGBtP8xna4AsKBen0n/oJUSKmDDn1VyVqqV
	 s3J/SyR0zba8FQxOoDGCFX6qHJouTcx0XzkQGMUg6c/8yLhTi6R79FeLMMJSvTlj8lnHH
	 MAu65yRGhIFYdOLUmDE516W94pN9muIWkP4+HYl/kQUSq4q43gKsQkyETSQSpZRcxNM8t
	 PnT20PmDtx2iEIU0mpx1bBKyQPyCs1mNI3YHT6rXmHjUepsMYv6R/hIan+SmSIISWuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=LjXk7MHLMSdLXrvemGq4bSaQTRmlkgCiSSuiLCz3cag=;
	b=BnT60OMkxcLWkg+6WC6f81Me6zUwPNDatEkAPvtAs5FBt65gJSsIZYTWqyj3pDkjC4+V
	 7ZkCIj/PdEs0TNYfsS8ECeG9vv1UG6R+ZMaYHiV3VML2tKk3sD/qA28ePo2ahL/efhQJX
	 YbERGubgR+zAGLbuI+74sM408C4jELAOIIgLB8XLnGwjAjFgDNi2bjrWyHf4NTcvoeco4
	 nFQWjKQK6wHhi45z3+RTp09mhlIe/r12i7++lc4epR+vQOVa2MKrYhYcJg5G7DVWlTFxf
	 zPJx6DskokdbvzRFqbTLe1NYSQ34OfBM5SzJdQgEniYKekuk6psVklxtmVDEKcFztDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=YlcwEU8K;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D75606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 18:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D75606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=YlcwEU8K
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so34150515e9.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 10:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798482113; x=1799086913; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LjXk7MHLMSdLXrvemGq4bSaQTRmlkgCiSSuiLCz3cag=;
        b=YlcwEU8KDg6OgAU4etlHFD0a0o7ojKxvrzlBDgzPi4NGwNuntdF7wxvr6s64+Q2k69
         QFfOo826wj0phQTlpp/GDJdyey74q7JlmJy+qhXhscknqkvSHHa3LrhQ0MHfNVToNHpV
         jCsejcD29kac3I/5bKAwRImFc2mgsTKeVxO96niNARUww27o+Ge28rdq0B/TkSRAkkwz
         kte5VEAzgJ32ixJ0rPnCEqydIz7iLkYxcAw0+AHXLXS/8sISzClOdTW/qUpyKpSJt9c8
         wYwb+mAwp3EqruEX2Y4WbhBnJ5TNh/X95Rj0r0ctJOC2Ym73pZ9lDDBNx6JhTxTQNzgF
         pKwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482113; x=1799086913;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LjXk7MHLMSdLXrvemGq4bSaQTRmlkgCiSSuiLCz3cag=;
        b=moswQv6wBpvxQFnlzuRJmMdSQ+nlHGr7Ky7Of9xjBipa33uxW6vZ89Iv4CJKAydxoA
         4g7unykyPe45zHuSgNOATjcJLMFDmhsd4JjMTLUUHgCK7En/Tv1EOUDMRZmSp4mEMK+n
         G9jUMzlQ51q99SQWIrkVTteEv3e2lrbWT2Aiv60IFlib8GKdsiFolt4CfaYcnidJn9yM
         w29jwopOcSNZ1L6fg312Akr5QGI5XRLBOqJYFwRgguqmpwPUiwNOPvZJoeclOJR4fUYO
         LD+5Y2tU8R1xQEKbELvU/8mALJI86YSifj8KShTBn+jKZ7iq7aiM83+O1WXSqKwRo9QG
         HOew==
X-Forwarded-Encrypted: i=1; AL+hErEf4YAtDeblwBauLGf8kms+fg/D+minXevRwPt/zDQlfk7VTVTGezxnbjlSEZYxCNir0tCHmEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq89vR0o/mrE+knejcm9vDVTJbaT8mGT+eM59RV6cTcHZlAHkn
	l2fJrk2Sws6BBZ/RZzoKnKgOdFLJQQRJb/Fo5bEb8K/96pfCuT+ty9MAq/iqR08A7YY=
X-Gm-Gg: AZFdTZeD1a0WVdEW0DoLmFBhTWKUwisfq0gDqJA2yMIsi50JtAwiIiZdg9LDE3aS502
	6SgVbSbumCO75HC0QMJ++yq/73dBv/POEte2g/0T2douRzB0X84vlCY8usDzjUqJqrDnn8tP/UF
	4GIGOhnZ8DSvcSGS9XVcIOlBelbDho1KamETyTRxGnNXV9jNzMCKVs5t4CU4Ew3DkMc7C0ujrtv
	dUwfZw0dA6zjZ8ZUskb3Qs+rhlcoXML22WSeoP51UzT81JrJ+t/qnoAf7/NFA8eOREPSO84EJi4
	NMPZZBK1T38++Jn/7On8TXJV3ewmAygds9mnuPgKQkgwRjhO5f5uhvr3rA351PYX/mXiAVbZ7w+
	XnoXURVTbSDw0bd2FyRHeEp372oOQ7nsG/kvtAO8yba8WDeMxXxhn49dc82nmwgKeDgaxtKaoj1
	I0d/mBFMUlhVfu9/VF9w0HAZUsy2RyaNbh4nhilf8BjRAPZZ+IjMAnY7fVz5IKk/tU7HWUuJkzl
	I3b6GGSECs2vpdmj1Ble2h1OmWs/Q2QdoM6dz+1/om/kAIXkfWri9CbZG6sb+3p0PsCVGP8tfXj
	vwyw4m5qyZFfkwrjjjeLX3GxEgwOTEE/liwgvGQWFmLXhqvC1vcjqU/TNDhDCNzNcuNz8KZ7FxG
	qExDEIJlG/CkKTTGoajHKODqEghucCjfZaQ==
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id 5b1f17b1804b1-4bdcf8bfb46mr321019565e9.14.1798482112873;
        Mon, 28 Dec 2026 10:21:52 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm500805315e9.3.2026.12.28.10.21.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:21:52 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Mon, 28 Dec 2026 19:21:33 +0100
Subject: [PATCH] drbd: wake the receiver throttled at max-buffers when
 pages are freed
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261228-drbd-max-buffers-wake-v1-1-66d51564f0bc@linbit.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MSQqAMAxA0atI1ga0qFWvIi5am2oQB1IcQLy7x
 eVb/P9AIGEK0CYPCJ0ceFsj8jSBYTLrSMguGlSmqlypGp1Yh4u50R7ekwS8zEzYFLoqrfG11g5
 iuwt5vv9v17/vB9k2wKZnAAAA
X-Change-ID: 20261228-drbd-max-buffers-wake-94765baf877d
To: Jens Axboe <axboe@kernel.dk>
Cc: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, drbd-dev@lists.linux.dev, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
X-Mailer: b4 0.14.3

From: Lars Ellenberg <lars.ellenberg@linbit.com>

When a device holds max-buffers pages of received data,
drbd_alloc_pages() sleeps a full 100 ms, even when local writes complete
and free their pages a millisecond later: nothing wakes it. On a
Secondary the receiver thread does the sleep, so replication throughput
is capped at about max-buffers pages per 100 ms, 80 MiB/s with the
default of 2048 and 4 KiB pages.

Fix this by waiting on a wait queue that drbd_free_pages() wakes when
pp_in_use drops below max-buffers. The wait still ends after 100 ms and
then allocates anyway, so max-buffers stays a soft limit.

Do not wait at all for read_for_csum(), which asks for a non-blocking
allocation: return NULL, and the checksum based resync retries later.
Until now it slept in the worker thread, which also sends the
application writes.

Fixes: d5dd409812ec ("drbd: Remove the open-coded page pool")
Cc: stable@vger.kernel.org # 6.17+
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_int.h      |  1 +
 drivers/block/drbd/drbd_main.c     |  1 +
 drivers/block/drbd/drbd_receiver.c | 31 ++++++++++++++-----------------
 3 files changed, 16 insertions(+), 17 deletions(-)

diff --git a/drivers/block/drbd/drbd_int.h b/drivers/block/drbd/drbd_int.h
index 20899a0d7e45..5a8958fdb5b1 100644
--- a/drivers/block/drbd/drbd_int.h
+++ b/drivers/block/drbd/drbd_int.h
@@ -902,6 +902,7 @@ struct drbd_device {
 
 	struct list_head resync_reads;
 	atomic_t pp_in_use;		/* allocated from page pool */
+	wait_queue_head_t pp_wait;	/* pp_in_use dropped below max-buffers */
 	atomic_t pp_in_use_by_net;	/* sendpage()d, still referenced by tcp */
 	wait_queue_head_t ee_wait;
 	struct drbd_md_io md_io;
diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_main.c
index 38026d38aa38..22eca5bc214c 100644
--- a/drivers/block/drbd/drbd_main.c
+++ b/drivers/block/drbd/drbd_main.c
@@ -1974,6 +1974,7 @@ void drbd_init_set_defaults(struct drbd_device *device)
 	init_waitqueue_head(&device->misc_wait);
 	init_waitqueue_head(&device->state_wait);
 	init_waitqueue_head(&device->ee_wait);
+	init_waitqueue_head(&device->pp_wait);
 	init_waitqueue_head(&device->al_wait);
 	init_waitqueue_head(&device->seq_wait);
 
diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 4869434dc73a..203fda71f03e 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -85,17 +85,14 @@ static struct page *__drbd_alloc_pages(unsigned int number)
 }
 
 /**
- * drbd_alloc_pages() - Returns @number pages, retries forever (or until signalled)
+ * drbd_alloc_pages() - Returns @number pages
  * @peer_device:	DRBD device.
  * @number:		number of pages requested
- * @retry:		whether to retry, if not enough pages are available right now
- *
- * Tries to allocate number pages, first from our own page pool, then from
- * the kernel.
- * Possibly retry until DRBD frees sufficient pages somewhere else.
+ * @may_wait:		whether to wait while at or above max-buffers
  *
  * If this allocation would exceed the max_buffers setting, we throttle
- * allocation (schedule_timeout) to give the system some room to breathe.
+ * allocation: wait until pages are freed, for at most 100 ms, to give the
+ * system some room to breathe. A caller that may not wait gets NULL instead.
  *
  * We do not use max-buffers as hard limit, because it could lead to
  * congestion and further to a distributed deadlock during online-verify or
@@ -105,20 +102,18 @@ static struct page *__drbd_alloc_pages(unsigned int number)
  * Returns a page chain linked via page->private.
  */
 struct page *drbd_alloc_pages(struct drbd_peer_device *peer_device, unsigned int number,
-			      bool retry)
+			      bool may_wait)
 {
 	struct drbd_device *device = peer_device->device;
 	struct page *page;
-	struct net_conf *nc;
-	unsigned int mxb;
 
-	rcu_read_lock();
-	nc = rcu_dereference(peer_device->connection->net_conf);
-	mxb = nc ? nc->max_buffers : 1000000;
-	rcu_read_unlock();
-
-	if (atomic_read(&device->pp_in_use) >= mxb)
-		schedule_timeout_interruptible(HZ / 10);
+	if (may_wait)
+		wait_event_interruptible_timeout(device->pp_wait,
+						 atomic_read(&device->pp_in_use) <
+						 drbd_get_max_buffers(device),
+						 HZ / 10);
+	else if (atomic_read(&device->pp_in_use) >= drbd_get_max_buffers(device))
+		return NULL;
 	page = __drbd_alloc_pages(number);
 
 	if (page)
@@ -149,6 +144,8 @@ static void drbd_free_pages(struct drbd_device *device, struct page *page)
 	i = atomic_sub_return(i, &device->pp_in_use);
 	if (i < 0)
 		drbd_warn(device, "ASSERTION FAILED: pp_in_use: %d < 0\n", i);
+	if (wq_has_sleeper(&device->pp_wait) && i < drbd_get_max_buffers(device))
+		wake_up(&device->pp_wait);
 }
 
 /*

---
base-commit: b4157e095cd34c055d821541deaec9dab2d71209
change-id: 20261228-drbd-max-buffers-wake-94765baf877d

Best regards,
-- 
Christoph Böhmwalder <christoph.boehmwalder@linbit.com>

