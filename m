Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443715;
	b=w1X9WiG480W7wQSNbcSyYbxHJY5oxX2W7ZGUUo1NoszyltNClfgFgp3ha69zrzaeUrEv
	 2JiytminPRTLSCKXCyfFi83iMUkTSrjtDYVJl2cTgmCquyjTIq2PutGzPrvzTf4u53lEh
	 w/DZD3hDGjcVhEWD7NGHzS1hlbK/P51iTWjiRRepISnzSfVmq+Y93XYbOI7/Af8dPJqxu
	 qiCOGBB4CADcccedMipZ4tRC5SePbtia1N/veTcbN+37SW5aAsySIHYpHNOG4f39zf8EY
	 E4d7TnVRYMoyjxcjcif4+2YmP0ntSjhXmEsWpnxvkEB+bImLca1ZCzrFWbFt8FkkRVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wH4HxGo4yemG57rqDwEr2R4XkO50+PrKTh6xi0WcW4o=;
	b=ci2ioitdAVqa8HJ90lcVWpMoBq5BNLzJOjvdJBcSPPS7nph6de+jkSs5FbS1ld+TYnwb
	 Zw6O39yUT166tSwXbZSQpTdFIhV2p0iizVCX9+5ayq5MuTofx8SJ2Gl9bSaOBkXWSn1Y8
	 vwqnwiHN8MZNkU4jhBNUNp0UegP8V0iyCL+CwimpZr/yRxAM8TsXMCd568ieg1n9ox0vd
	 XTNIxEOSCapKxrZDB1FDZQU1rjK/Fbt9j49T+CTm3P9G1Rcj1QmCT85KccJpVPuv2ECOD
	 5pXvez0WyP7UUpquSMCvfifUpGNFG/lae+b/w8d/NWZqZPbFnjMtOi9Zl8fuD920o+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FEKbQaiT;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F222606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F222606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FEKbQaiT
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1728625b3a.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797443714; x=1798048514; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wH4HxGo4yemG57rqDwEr2R4XkO50+PrKTh6xi0WcW4o=;
        b=FEKbQaiTzdhp8JDN0CXg9nnnTIu/QGmdkUG2CjfxK7VZN53V7dWwVY5XH1cLfcEd66
         I3ZcIH03WMRFDBEYHnYyhh+rMDzlWl4geU+AW2yZf1avBcRsdpESEyertIIrQuWaZXLD
         14JZcV+kivZakgVmYt8YKxc7ZR9z2FbfpI+/u6+5KSOmFkDeFMn3Ucj6aYixszf5ZCNp
         LCzVwEjhiW6J3SIEQvFHEymxEWJu6KbAypuGfBuL+edjmx3LrXt4VHB7ceOPxlsLsEtV
         7xRutndFU2VTd3Abt3p0vZqhzSYRzN3c+rM757WkZZJOEn0uueZJquxrvSPVJCypQdpm
         9Abg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443714; x=1798048514;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wH4HxGo4yemG57rqDwEr2R4XkO50+PrKTh6xi0WcW4o=;
        b=H/jNNC5ae6COga4HuxKRr7NqlK60ArXOKAL6Hbt9i4HIyw7P7zO2rJyrvGj2XysMEo
         kI5fm9Q+3k45ZkrUNtDMT8ZPf9KFDH9vMLvux047nKgIA/XFAa3leR/LaKklIpqgwPaE
         saCt/Ps1e0OvaJFex6JwCIhJ6yyN/mayGyQ1BRwncU2/P59vo5ytupcw5omYkW17/jI0
         8Ll4M1Zi9ABcwBGEySugqrTNYXvnL1s8i0P55EJ3CFOjl3WpeSAk99dbCV/WvHAGLTdt
         xpEpr+ILX1waOrH2M1HyIgI+lIYFSZUwJVQ0nGTetcJbP13zqWORJ2Fsmc8o8NXIGTJw
         7Smg==
X-Forwarded-Encrypted: i=1; AL+hErFiLL8qHDCITv79otVMSyoT7Ar9EHc3furBZbodBJnH9pw3+GyCKIhGaA62Vx1VQadAP/WVLHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlWvZT/dMn6LDM8+X/FX8CC8a3vArGEUIFJJ29Bn3W7MNPKxgS
	HJRJgXliESD8oLKwSgECAn6lcJiRSLKXGQd1npStTLCXCTwCk/d41pT4PAHbsuz9YQwB2lHUabR
	OVg==
X-Received: from pgam10.prod.google.com ([2002:a05:6a02:2b4a:b0:cda:d173:c131])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:a46:b0:41d:a2ac:2773
 with SMTP id adf61e73a8af0-428310d4efdmr3596316637.66.1797443714412; Wed, 16
 Dec 2026 09:55:14 -0800 (PST)
Date: Wed, 16 Dec 2026 17:55:10 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261216175511.99239-1-elkin@google.com>
Subject: [PATCH v2] can: virtio: clear vqs[] on error and reset device in del_vq()
From: Elkin Cruz <elkin@google.com>
To: Harald Mommer <harald.mommer@oss.qualcomm.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Vincent Mailhol <mailhol@kernel.org>
Cc: virtualization@lists.linux.dev, linux-can@vger.kernel.org, 
	"Michael S. Tsirkin" <mst@redhat.com>, llvm@lists.linux.dev, irogers@google.com, 
	linux-kernel@vger.kernel.org, kuba@kernel.org, Elkin Cruz <elkin@google.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

virtio_find_vqs() makes no guarantees about the contents of the vqs[]
array when it fails: transports such as virtio_pci can leave an
ERR_PTR() or freed virtqueue pointer in priv->vqs[] on partial setup
failure.

If virtio_can_find_vqs() fails during virtio_can_restore(), the device
remains bound while priv->vqs[VIRTIO_CAN_QUEUE_TX] is non-NULL. A
subsequent virtio_can_remove() or virtio_can_freeze() calls
virtio_can_del_vq(), bypasses its `if (!vq)` guard, and passes the
ERR_PTR() or dangling virtqueue pointer to virtqueue_detach_unused_buf().

Clear priv->vqs[] when virtio_find_vqs() fails, matching the cleanup in
virtio_can_del_vq(). Also move virtio_reset_device(vdev) ahead of the
`if (!vq)` return in virtio_can_del_vq() so a subsequent unbind after
any failed restore (whether in virtio_can_find_vqs(), devm_krealloc(),
or virtio_can_open(), after virtio_device_restore_priv() sets
VIRTIO_CONFIG_S_FAILED) still resets the device before
virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)).

Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
Cc: stable@vger.kernel.org
Suggested-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Elkin Cruz <elkin@google.com>
---

Changes in v2:
- Move virtio_reset_device(vdev) ahead of the `if (!vq)` check in
  virtio_can_del_vq() so unbinding after a failed restore (find_vqs,
  devm_krealloc, or virtio_can_open) resets the device before
  virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)),
  per netdev Sashiko+Claude review.
- Rebase onto next-20261215.

v1: https://lore.kernel.org/r/20261214224801.2508494-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/net/can/virtio_can.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
index f67d0bf09681..2326b9bf4813 100644
--- a/drivers/net/can/virtio_can.c
+++ b/drivers/net/can/virtio_can.c
@@ -778,10 +778,15 @@ static int virtio_can_find_vqs(struct virtio_can_priv *priv)
 		{ "can-rx", virtio_can_rx_intr },
 		{ "can-state-ctrl", virtio_can_control_intr },
 	};
+	int err;
 
 	/* Find the queues. */
-	return virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
-			       vqs_info, NULL);
+	err = virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
+			      vqs_info, NULL);
+	if (err)
+		memset(priv->vqs, 0, sizeof(priv->vqs));
+
+	return err;
 }
 
 /* Function must not be called before virtio_can_find_vqs() has been run */
@@ -792,12 +797,12 @@ static void virtio_can_del_vq(struct virtio_device *vdev)
 	struct virtio_can_tx *can_tx_msg;
 	int q;
 
-	if (!vq)
-		return;
-
 	/* Reset the device */
 	virtio_reset_device(vdev);
 
+	if (!vq)
+		return;
+
 	/* From here we have dead silence from the device side so no locks
 	 * are needed to protect against device side events.
 	 */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

