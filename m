Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469867;
	b=Z1UwEmfnXmXUn22WAyjGDNByh3OeP5I+I8P0kfaVKiq5LI4kIsDbX1Q3c2P5aUBIVlC1
	 xTcYROfqr4pzrw4I5l++L9OJsHj75z0jIu7UYKbOdfwiyNM0uJWCvmzVO1qQC2FZlP4lz
	 Ybi+HvBTlagaonVp+oQLnwyMCsTHzunfCKUdjOy9CH5ersU5rPnrkTr5I5O6l0RC1prN9
	 ikbhLUBsLJ95ue2ognkZSjTZrDw5GKjSrNWQloG3DnMLcvVlzbSavPDYFN/ySer2HPoS+
	 zYEnhrfST8nT8IS876t20oWGhoi3jvT7p97ZReWdpF+c6T/1JXBKg6I0xz3Ocy4SYKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=471DybLhqIPynS8nfePqmdsEh1HE4GzZp8HNTH5RjBc=;
	b=M5GVeZCAqIJduVjs9iz7MfnvjC7JKbeUQCjEkDmwbsdL+8L/7Yql/tvkxZC0Pio8uTsU
	 AWWNlXyu+rxMdrZXaQ6oDJFqSMTQD4KYpGVfCCWIIt2tS8r+G1I6oznu/083CymDExGb/
	 JkJxiPKtvQ3borOMnxj9Ve8mhb5IFuPwrbBpRho8kBw+BjXGaQNjTVph9YcDgOBO8qxOJ
	 iVU3N0NRX9TDjN0U62C9pCBvKuOdgPEBViHc5yTPchVAGLeUuxPZsrybOEFGiUhvEIKeR
	 t4hKS/Tbo/9miKzuexDilybstjwALB3396UypArxu3c3kuC5vqkDoyOw6s4Ycz1OJrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aoRxH1ek;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4ED606A691
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4ED606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aoRxH1ek
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f743644693so30387195ad.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469867; x=1799074667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=471DybLhqIPynS8nfePqmdsEh1HE4GzZp8HNTH5RjBc=;
        b=aoRxH1ek+3mPcGPq4mZC74Gs1XUUkl76Mb9EKJTB73s2TqHCtxCIiM2YUrKDP+TizP
         PuTWRneh8oCC/pIrYoEWg/siRHItJ+YQZ+qwk6k/13F/waUK3AUfsPFapSd4GSn36s+j
         GVRgNXRui6EeVCURF2UijrWW5tXMKqG+duTBb0B48NfVf9rBnHRroTDpn/WtKQIH2fp9
         ta8HxpFwtCpQmMJvkf08cpy+u6W+KDkdQ/Uyu5THYd1iJZIMn9Onj9PQkxDjGxRRXtrx
         QetBr2YHrTGa4oKAvrYcYZYpouoMm90+7hlazsfCogDw7GIyUv199mKWDCpLPAyF7R/v
         Ti4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469867; x=1799074667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=471DybLhqIPynS8nfePqmdsEh1HE4GzZp8HNTH5RjBc=;
        b=dLdRv+u3Ev/vzYXFmCCtu/rihrPySH2Y0ilrWiznlrmuNsuLPNHO1rjrl6sgcVdzZ1
         zF9F9KWP1c6yzNub+vk0ym4JGJZyLOSAmvuhDke1q155DJx4T6W8ffPDck/3CRAmLD4/
         fUHCHzDzXD5imbTLTvH4CwOWbN2oLT632daRSZz1bqgNUWh0YYbn037ZmDkTYz0klsAV
         cUlc80Rh5ytuF2xkbTwlVOUmelUes67g5lg9o848IV+isdURchj2G1/XTaWE0epv02ln
         96hyFTRLw9g/zo4TGJNENCUEqIxdZ8lduGC5hgHuZmQxw5QTcebKZ3CYsb72n1zVdNEe
         NtyQ==
X-Forwarded-Encrypted: i=1; AL+hErG81FPFWK8zUpjxeXPfuM4o2EhlkTlTBahaDOgrkGujnTh/Sz0bUihOa+NmWK1ZDVmyl697QHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCLqXhDgfpaFeCEEmtLH3D/pYLd3kkpKBp8icly16GkFzJ2J/M
	FcKk5VrpeKLV36HFXQ7zFKN45hMmqKQpkme2k7BUzQtMV2zrtKWRzMla7VihSFVBx+ayaA==
X-Gm-Gg: AZFdTZe0VUh/tjvJOMjWlAJcAbWhk0S39vNX1hAGgnsVsGKe4/l3xP8bP4wVeRmLNSu
	6WtGWGHY0W2FWphgcCQNlFUzD4CleQrSEWgh+dVoiy5U3NRrHIi3QRPK09B7wbIxLLJHXQPgurT
	8a0K6iQkwXRno2tQaBSY8W7cu8KIJy582aBpzYx8sBJ7Cd6hh/UUiZ3fYD60x3LCZMJl80B7RIZ
	OLcsW9Krqj/rEf/Qd/5TV4Y4uczDUVWpIQJq1mN/3lJRrQWNom42y/XsUHnJHtgbaXMHHXI/drg
	vsF72dS6TezLT4MEQMZvLERulVKgqOEzz5pcOWgNQ16KqpjxFkEXZ4Xg7TAtcY+LlY0MyOHm5Ul
	02SBRS3EHzt8JM0zCH0LHmVhppa6HwvaBeUHDfi3MCtGEjh3jtIXIic81Y1BapXuGeTChkCgLBQ
	vWSyFn+hHRMrU1/kblzqT/4Sou4Cpoo4JWR3XTk6CPw1gRXp3VK/BNKXGVk6bObjkms0etTkcnl
	FTFEzQt+i4MlgrAJ9Lm8p/xSBNBuZNT0AmoTK0VoVtRtBuicX0DC19XtLQqzxmT5gpqbpF/BR+W
	BnWo1j0aTjkT9fvB5lhYxUyGJSNgXP6rlmqz9EPN5QFEq8jgTcu+7hY1u7BGFv6lz9zIHuqXnCk
	/qJrALw6fKTOlsLSHcXyAcemyUKpuIyhydILxfsDzY5XJQV48noWh4KabM+/liqNoxGDKHAHZ66
	zyvwdvDdYzSNTyiH/Ox3WD9kQInbLUa/yLQ+SkMO1/mXkzGY41oXbQP7s3koUIYXJDpALov4DUa
	1cq6nZKg4v/cDP03kzleppXOtgU9Jis0WvnG5TSDwdwxsuh9vpZ/42jPPlN/M78M7Ruxx9wi5T7
	t2uw
X-Received: by 2002:a17:903:948:b0:2f7:3412:4d53 with SMTP id d9443c01a7336-2f7723720b3mr159111575ad.49.1798469866631;
        Mon, 28 Dec 2026 06:57:46 -0800 (PST)
Received: from tokyo ([2001:569:7cd6:8100:ae4d:655:60c0:d094])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm156708485ad.76.2026.12.28.06.57.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:57:46 -0800 (PST)
From: Atharva Vartak <atharva.a.vartak@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>
Subject: [PATCH ipsec v2 1/2] xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto
Date: Mon, 28 Dec 2026 09:57:36 -0500
Message-ID: <20261228145737.204161-2-atharva.a.vartak@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
References: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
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

When ESP encryption completes asynchronously, esp_output_done()
calls xfrm_dev_resume() which uses skb->dev to pick a TX queue and
transmit.  No reference is held on the device while the packet waits
in the crypto layer, so if the device is unregistered and freed
before the crypto completion fires, xfrm_dev_resume() uses a freed
net_device.

This is reachable from an unprivileged user+net namespace using
software ESP states with asynchronous crypto (cryptd).  No offload
hardware is involved.

Fix this in three parts.

Take a device reference in esp_output_tail() / esp6_output_tail()
right before the AEAD request is submitted for skbs marked
XFRM_DEV_RESUME, and drop it again if crypto_aead_encrypt() returns
anything other than -EINPROGRESS.  The reference is therefore held
exactly when a completion callback is going to run.  It is released
by xfrm_dev_resume() once the skb has been handed to the driver or
dropped, or by the error path of esp_output_done() which frees the
skb without calling xfrm_dev_resume().  Taking the reference here
rather than in validate_xmit_xfrm() matters because ->xmit() also
returns -EINPROGRESS when an espintcp skb was consumed synchronously
by esp_output_tail_tcp(); no completion runs in that case.

The reference only keeps the net_device allocated.  It does not stop
the device from being closed and torn down while the request is in
flight, and xfrm_dev_resume() would still call ndo_select_queue() and
ndo_start_xmit() after ndo_stop() and ndo_uninit().  So check
netif_running() and IFF_UP under rcu_read_lock() in xfrm_dev_resume()
and drop the skb if the device is down, like the lockless path of
__dev_queue_xmit() does with IFF_UP.  unregister_netdevice_many_notify()
closes the device and calls synchronize_net() before dev_shutdown()
and ndo_uninit(), so a resume that saw the device running has left
the driver before it is torn down.  IFF_UP is tested as well because
__LINK_STATE_START is already set while ndo_open() is still running;
IFF_UP is only set once ndo_open() has succeeded.

Skbs parked on the per-CPU xfrm_backlog each hold such a reference.
A packet resumed against a stopped TX queue is re-queued there by
xfrm_dev_resume() and retried from xfrm_dev_backlog().  If its device
goes down the retry now drops it (and its reference) via the check
above, but that only happens the next time the NET_TX softirq runs.
To make unregistration deterministic rather than relying on a retry,
flush_backlog() now also drops xfrm_backlog skbs whose device is
NETREG_UNREGISTERING and releases their reference, and flush_required()
reports a CPU as needing a flush when its xfrm_backlog is non-empty.
flush_all_backlogs() already runs after the devices have been closed
and before synchronize_net() in unregister_netdevice_many_notify(), so
no reference survives into netdev_wait_allrefs_any().

The receive side already pins the device: xfrm_input() takes
dev_hold() before the async decrypt call.

Fixes: f53c723902d1 ("net: Add asynchronous callbacks for xfrm on layer 2.")
Fixes: 95bff4b580e7 ("xfrm: Allow to use the layer2 IPsec GSO codepath for software crypto.")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20261210081220.971668-1-atharva.a.vartak@gmail.com/ # v1
Signed-off-by: Atharva Vartak <atharva.a.vartak@gmail.com>
---
Changes in v2 (addresses the three issues raised on v1):
- Take the device reference in esp_output_tail() / esp6_output_tail()
  around crypto_aead_encrypt() instead of in validate_xmit_xfrm(), and
  drop it unless -EINPROGRESS is returned.  v1 leaked a reference when
  ->xmit() returned -EINPROGRESS for an espintcp skb consumed
  synchronously by esp_output_tail_tcp().
- Check netif_running() and IFF_UP in xfrm_dev_resume() and drop the skb
  if the device is down, so the driver is not entered after ndo_stop()
  and ndo_uninit().
- Drop parked xfrm_backlog skbs for an unregistering device in
  flush_backlog() (releasing their device reference) and report such a
  CPU from flush_required(), so a held reference cannot stall
  netdev_wait_allrefs_any() at unregister time.
- New patch 2/2 migrates xfrm_backlog when a CPU goes offline.

 net/core/dev.c         | 23 +++++++++++++++++++++++
 net/ipv4/esp4.c        | 16 ++++++++++++++++
 net/ipv6/esp6.c        | 16 ++++++++++++++++
 net/xfrm/xfrm_device.c | 21 +++++++++++++++++++++
 4 files changed, 76 insertions(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index 3c58db732761..d11296224dce 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -6764,6 +6764,26 @@ static void flush_backlog(struct work_struct *work)
 		}
 	}
 	local_unlock_nested_bh(&softnet_data.process_queue_bh_lock);
+
+#ifdef CONFIG_XFRM_OFFLOAD
+	/* xfrm_dev_resume() parks skbs on xfrm_backlog with a reference on
+	 * skb->dev.  Drop the ones whose device is going away, together with
+	 * that reference, so it does not block unregistration.
+	 */
+	{
+		unsigned long flags;
+
+		spin_lock_irqsave(&sd->xfrm_backlog.lock, flags);
+		skb_queue_walk_safe(&sd->xfrm_backlog, skb, tmp) {
+			if (READ_ONCE(skb->dev->reg_state) == NETREG_UNREGISTERING) {
+				__skb_unlink(skb, &sd->xfrm_backlog);
+				dev_put(skb->dev);
+				__skb_queue_tail(&list, skb);
+			}
+		}
+		spin_unlock_irqrestore(&sd->xfrm_backlog.lock, flags);
+	}
+#endif
 	local_bh_enable();
 
 	__skb_queue_purge_reason(&list, SKB_DROP_REASON_DEV_READY);
@@ -6782,6 +6802,9 @@ static bool flush_required(int cpu)
 	 */
 	do_flush = !skb_queue_empty(&sd->input_pkt_queue) ||
 		   !skb_queue_empty_lockless(&sd->process_queue);
+#ifdef CONFIG_XFRM_OFFLOAD
+	do_flush = do_flush || !skb_queue_empty_lockless(&sd->xfrm_backlog);
+#endif
 	backlog_unlock_irq_enable(sd);
 
 	return do_flush;
diff --git a/net/ipv4/esp4.c b/net/ipv4/esp4.c
index ae701561d9f1..0c4fde9fb08f 100644
--- a/net/ipv4/esp4.c
+++ b/net/ipv4/esp4.c
@@ -229,6 +229,7 @@ static void esp_output_done(void *data, int err)
 	if (xo && (xo->flags & XFRM_DEV_RESUME)) {
 		if (err) {
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
+			dev_put(skb->dev);
 			kfree_skb(skb);
 			return;
 		}
@@ -515,6 +516,9 @@ int esp_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info *
 	struct aead_request *req;
 	struct scatterlist *sg, *dsg;
 	struct esp_output_extra *extra;
+	struct xfrm_offload *xo = xfrm_offload(skb);
+	bool resume = xo && (xo->flags & XFRM_DEV_RESUME);
+	struct net_device *dev = skb->dev;
 	int err = -ENOMEM;
 
 	assoclen = sizeof(struct ip_esp_hdr);
@@ -597,7 +601,19 @@ int esp_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info *
 	       min(ivlen, 8));
 
 	ESP_SKB_CB(skb)->tmp = tmp;
+
+	/* xfrm_dev_resume() uses skb->dev from the async completion, which
+	 * may run after the device has been unregistered.  Pin the device
+	 * before the request is submitted, as the completion can run before
+	 * crypto_aead_encrypt() returns.  The reference is dropped here if
+	 * no completion is coming, otherwise by esp_output_done() or
+	 * xfrm_dev_resume().
+	 */
+	if (resume)
+		dev_hold(dev);
 	err = crypto_aead_encrypt(req);
+	if (resume && err != -EINPROGRESS)
+		dev_put(dev);
 
 	switch (err) {
 	case -EINPROGRESS:
diff --git a/net/ipv6/esp6.c b/net/ipv6/esp6.c
index d654f0f44238..af1531ca1b0a 100644
--- a/net/ipv6/esp6.c
+++ b/net/ipv6/esp6.c
@@ -266,6 +266,7 @@ static void esp_output_done(void *data, int err)
 	if (xo && (xo->flags & XFRM_DEV_RESUME)) {
 		if (err) {
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
+			dev_put(skb->dev);
 			kfree_skb(skb);
 			return;
 		}
@@ -547,6 +548,9 @@ int esp6_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info
 	struct crypto_aead *aead;
 	struct scatterlist *sg, *dsg;
 	struct esp_output_extra *extra;
+	struct xfrm_offload *xo = xfrm_offload(skb);
+	bool resume = xo && (xo->flags & XFRM_DEV_RESUME);
+	struct net_device *dev = skb->dev;
 	int err = -ENOMEM;
 
 	assoclen = sizeof(struct ip_esp_hdr);
@@ -629,7 +633,19 @@ int esp6_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info
 	       min(ivlen, 8));
 
 	ESP_SKB_CB(skb)->tmp = tmp;
+
+	/* xfrm_dev_resume() uses skb->dev from the async completion, which
+	 * may run after the device has been unregistered.  Pin the device
+	 * before the request is submitted, as the completion can run before
+	 * crypto_aead_encrypt() returns.  The reference is dropped here if
+	 * no completion is coming, otherwise by esp_output_done() or
+	 * xfrm_dev_resume().
+	 */
+	if (resume)
+		dev_hold(dev);
 	err = crypto_aead_encrypt(req);
+	if (resume && err != -EINPROGRESS)
+		dev_put(dev);
 
 	switch (err) {
 	case -EINPROGRESS:
diff --git a/net/xfrm/xfrm_device.c b/net/xfrm/xfrm_device.c
index f153bf695b9d..3821ae9e752a 100644
--- a/net/xfrm/xfrm_device.c
+++ b/net/xfrm/xfrm_device.c
@@ -482,6 +482,24 @@ void xfrm_dev_resume(struct sk_buff *skb)
 	unsigned long flags;
 
 	rcu_read_lock();
+
+	/* The caller holds a reference on dev, taken before the async crypto
+	 * request was submitted.  That keeps the net_device allocated, but
+	 * the device may have been closed or unregistered in the meantime.
+	 * Like the lockless path of __dev_queue_xmit(), only call into the
+	 * driver while the device is up: unregistration clears
+	 * __LINK_STATE_START and waits for RCU readers before dev_shutdown()
+	 * and ndo_uninit().  __LINK_STATE_START is set before ndo_open() is
+	 * called, so also require IFF_UP, which is only set once ndo_open()
+	 * has succeeded.
+	 */
+	if (unlikely(!netif_running(dev) || !(dev->flags & IFF_UP))) {
+		dev_core_stats_tx_dropped_inc(dev);
+		kfree_skb(skb);
+		dev_put(dev);
+		goto out;
+	}
+
 	txq = netdev_core_pick_tx(dev, skb, NULL);
 
 	HARD_TX_LOCK(dev, txq, smp_processor_id());
@@ -495,7 +513,10 @@ void xfrm_dev_resume(struct sk_buff *skb)
 		skb_queue_tail(&sd->xfrm_backlog, skb);
 		raise_softirq_irqoff(NET_TX_SOFTIRQ);
 		local_irq_restore(flags);
+	} else {
+		dev_put(dev);
 	}
+out:
 	rcu_read_unlock();
 }
 EXPORT_SYMBOL_GPL(xfrm_dev_resume);
-- 
2.56.1

