Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798580082;
	b=j6MFhpJOedvI1kmCdszX8rdKzAIhMmvQPt6h2okYgxrwNzR7jIU9QHRkIpOVwdqwZ4ue
	 FRLrMwayl58O3kXKiv09GVlv59Z74HAu8KXgCPQXU3YrFzVvaIVYTYcPHnVqpTdy+aaE3
	 ApZlIRPHY8Hqfs9psMysDkgnRyugbDpjvA57tCw0dP7LCmEW3uP87u4azcdN1vl8ujKkd
	 BnMv+yIN21FMUv71sgVLx3wEaoQGeEcj7FOLlLep2y960BLgS11zYNuV9Mj5X/5Z08AlP
	 NpJOB2uEmKZ5f7TbthWbgsNfZzXrIsbCQpgFEzlQAZYiOi8uxT68qWze5dlLx5EJnhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580082;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=oPraAFl1IvkeT4XKkRdD4uhD/vnRQD2sWxB8MI/RUeg=;
	b=RhjDcvtpVGeRfToUAZhNa6Art6Iqr1OOnMJO49mT5aTB8CPf+1mFFPjlT0wxoFooAjw/
	 3eQ12bQxFrWvFftrzE/7s/mfEle0yhJtWTW1tZZf60Y6fHj0U3LH84HA4h6bJ5As6rMU7
	 AcigI2z5DP4n6KZxvuqIR0B3sWJgZ4cX1hrtb86ltkwELyFCYIZYvFx0siN5Qgjx04aTz
	 IMbhwbnLhPXO3+o8S3b3Slk31GXW7EqnGSQdB5G/i/9xPwhzrJnfJ0/BdupKgDlZfuMqD
	 QdzPzZdAiGj+mzeH+6eejIDB8LqWFSscuLfxIH/9B48fIVIboLQv1uWXYAYWe6G7Gag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsEwMH7Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B97606A31F;
	Tue, 29 Dec 2026 21:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsEwMH7Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798580081;
	b=OTpCm/7EmUFIpztaPxkoUxjWhQrE14gqyrjryZzxOAvtb4hG5jyC863lLok6ACGfuCy8
	 7h5YH/izXVFIfEJa9jNc19EM7EAdAktFQLfTmftSIE0h8KBWOAQ4NFqcGZDNuj2/AWoes
	 dCeU4RDrCjnFre5ErBkjFtj0OzeCoU6hEO4We4U1fojeDAZ3NhUVe8Uf0NDIOVYRtFbKt
	 r2roETk/byY3djfC6UcYOuoZIhyntkDz07ZGEGF68jxsThkzVDdtVcRtrYLJYfrsw+MJ2
	 49nhrmmMHwJ6JFzO7wtJpW5QnQW6QnFIvuQRhppxHx/ntT4oMeLmeVjVr1wFrzLgsQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798580081;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=oPraAFl1IvkeT4XKkRdD4uhD/vnRQD2sWxB8MI/RUeg=;
	b=xpsQoQ+LdZ+7SmIRKIHfT6Bimf90kkQZ9WgcAGF7KFgEUUOo6PixPORs2JqeCqYePP+t
	 rxgVFl7wIrDNRfHrP6WUOjoqmv9BsP4ozH5ObimaypaaeEOvXGaZU/aYR5vMeU1V2tlJz
	 mFrw9vtTk+l57dEfQCJ7w/zTGaFxkaPw/J9ZirNBQs4t2L8f8KSINfuldnymeFOO/9R8V
	 n68Wa5Sa7jJ8/+6HeFn0KzNEsXMBrXEWNe2KnHWJlnCe+TkPde9ihbWC3OX7wNqdBAcCr
	 XJefoenmg1+fKNQrZUaHuERSbZ0h0GymACXthhcUKco2RabjN0HGRQs/g4D2TBC0lRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F20651F000D9;
	Tue, 29 Dec 2026 21:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798580081;
	bh=oPraAFl1IvkeT4XKkRdD4uhD/vnRQD2sWxB8MI/RUeg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hsEwMH7ZN2gZTQTBP6RaKcvea+bBW2gqhrcGe49G7Iuc33yu6+1qPtlJ9YzPf2X3t
	 hhPvZuq5Huo5VHpyVPcqujW8c1zPfy8xd/9YUOYjKXEp8sRGeDiv/pQMR9X9TD2Dqw
	 68g5C0IUmVIga/UJ+8xNN4iNHm7VCKBu3b3SDlWVGKHdgvR/thIvB8cMlqo6A9cJx2
	 xqoliCJ+aNE1ShgOXcfd91WqjpCUustemkFuTms3dRypitSnYITdqjyuFhieKI7NCe
	 AZ4VdSaLEL6y2x2PjUZ8izogVDSlPJojexkyPSdFT/tG28JuxYxHovNpSEHGdG5Dh7
	 PlVuygjNLQKEw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 55DE1588D7;
	Tue, 29 Dec 2026 21:34:40 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 29 Dec 2026 22:34:36 +0100
Subject: [PATCH] nfc: port100: don't wait forever for a sync command to
 complete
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-port100-sync-cmd-timeout-v1-1-40896b8137d6@ixit.cz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBA0auUWTuQDEWNVxEXbTrREZqUTCKW0
 rsbdfkW/2+gnIUVLt0GmV+ikmKDPXTgH0O8M8rUDGToaIkcLikXawzqGj36ecIiM6daMLjzSCd
 HJlAPLV8yB3n/1tfb31rHJ/vy/cG+fwDM63JufAAAAA==
X-Change-ID: 20261229-port100-sync-cmd-timeout-f98b27920f24
To: Thierry Escande <thierry.escande@linux.intel.com>, 
 Samuel Ortiz <sameo@linux.intel.com>
Cc: oe-linux-nfc@lists.linux.dev, 
 Palla Raghunath <raghunathpalla.0209@gmail.com>, 
 syzbot+3decf7252f8521fa80ff@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4211; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=IKfKx5T2MN/sxTyhHDPOjOd+7TH1s4XA3FeagXkAeB4=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrNCdvOPHcX39desaFqYl4ZCcVfYkGtEZv3oyXf
 Wq5HOVMscmJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCazQnbwAKCRBgAj/E00kg
 ckCUEACMZfVloPrDOO5RMAq+MhGbOuIJtmoaTZ4xejdqLkpVyeyIKsnMUYxh8OXol/Vc+mTE48/
 m58XH9wn2CTXuGCqSsHuH2WSfb7GbL+sw3HpNNbRswplRsBsQelG6grP9oQmDOWwACaECFgYH0z
 R845fJkIHQ07OSl/tzbo2uL87RL/kUYeBhKMCAk5UrgSqhh43QXrY/f8FKVNqD9PsssdJjQoGHA
 TiyhgS91+q0Hv/6PF8ThERQtgFFh71xKSjCFRvgobQKvvuaGCdzDvcDwwb6d1tk/noU4cpjHJFM
 qAkwlfxloAPUUeaYLUyZkostVTulmcsjHCcDCb7qOP/oli9gvliauAwh025t9SnWyy92jHN/Q1X
 oFYNoiAuEJw0ETvRO+I39S/Id75fi6OKFQTNFnMBVrkOLTldFZ/zCT+R5XG5Joq+kjVLH+KGjWZ
 bRk56hnOElch4xNtVnv5WYvkBVVsPVUo1ntGgykuiLpYWZwHXbKqs5ImeU54krBOPD/FYxoum7E
 SrleRdohcje7luU+CUO9Bct5ftBd5GbjYbd7e93GQiVYP5hZIOxCYouN25GxiL5kLXN4AgqOHGj
 z3mONv2o6655qsXgQG/urXFIwhFd3J7HWDmEwWzb32hqVAkEkI8oCSvIURiVcepm1FYw1eYwDTd
 Rv/WjPNj/TwY17A==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

From: Palla Raghunath <raghunathpalla.0209@gmail.com>

port100_send_cmd_sync() sends a command and then sleeps in
wait_for_completion() until the device answers. There is no timeout,
so if the device never sends anything back, the caller sleeps forever.

syzbot hit this in probe, with a fake RC-S380 that enumerates fine and
then never answers GET_COMMAND_TYPE:

  INFO: task kworker/0:1:10 blocked for more than 143 seconds.
  Workqueue: usb_hub_wq hub_event
   wait_for_completion+0x2ca/0x5e0
   port100_send_cmd_sync drivers/nfc/port100.c:933 [inline]
   port100_get_command_type_mask+0x1df/0x3a0 drivers/nfc/port100.c:1018
   port100_probe+0x694/0xba0 drivers/nfc/port100.c:1549
   usb_probe_interface+0x788/0xe50 drivers/usb/core/driver.c:399

Probe runs from hub_event() with the USB device lock held, so it's not
only this device that gets stuck. The hub worker is stuck too, and so
is anything else that needs that lock. In the syzbot case the process
behind the fake device is itself waiting for that lock in
usbdev_open(), so it can never answer, and the two wait on each other
for good.

Use wait_for_completion_timeout() instead. On timeout, stop out_urb
first under out_urb_lock (unless a cancel ACK owns it via cmd_cancel)
so the USB host controller cannot still reference req->data when
port100_send_async_complete() frees the request skb, then kill in_urb
so the command finishes with an error via cmd_complete_work. Wait for
that completion before returning since the completion handler still
writes to arg on the stack.

Fixes: 0347a6ab300a ("NFC: port100: Commands mechanism implementation")
Reported-by: syzbot+3decf7252f8521fa80ff@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3decf7252f8521fa80ff
Cc: stable@vger.kernel.org
Signed-off-by: Palla Raghunath <raghunathpalla.0209@gmail.com>
Co-developed-by: David Heidelberg <david@ixit.cz>
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 drivers/nfc/port100.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/nfc/port100.c b/drivers/nfc/port100.c
index 993cd2db74721..c521c55d1d525 100644
--- a/drivers/nfc/port100.c
+++ b/drivers/nfc/port100.c
@@ -1,16 +1,17 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
  * Sony NFC Port-100 Series driver
  * Copyright (c) 2013, Intel Corporation.
  *
  * Partly based/Inspired by Stephen Tiedemann's nfcpy
  */
 
+#include <linux/jiffies.h>
 #include <linux/module.h>
 #include <linux/usb.h>
 #include <net/nfc/digital.h>
 
 #define VERSION "0.1"
 
 #define SONY_VENDOR_ID		0x054c
 #define RCS380S_PRODUCT_ID	0x06c1
@@ -81,16 +82,18 @@ static const u8 ack_frame[PORT100_FRAME_ACK_SIZE] = {
 #define PORT100_CMD_TYPE_IS_SUPPORTED(mask, cmd_type) \
 	((mask) & (0x01 << (cmd_type)))
 #define PORT100_CMD_TYPE_0	0
 #define PORT100_CMD_TYPE_1	1
 
 #define PORT100_CMD_STATUS_OK      0x00
 #define PORT100_CMD_STATUS_TIMEOUT 0x80
 
+#define PORT100_SYNC_CMD_TIMEOUT 5000
+
 #define PORT100_MDAA_TGT_HAS_BEEN_ACTIVATED_MASK 0x01
 #define PORT100_MDAA_TGT_WAS_ACTIVATED_MASK      0x02
 
 struct port100;
 
 typedef void (*port100_send_async_complete_t)(struct port100 *dev, void *arg,
 					      struct sk_buff *resp);
 
@@ -931,17 +934,27 @@ static struct sk_buff *port100_send_cmd_sync(struct port100 *dev, u8 cmd_code,
 
 	rc = port100_send_cmd_async(dev, cmd_code, req,
 				    port100_send_sync_complete, &arg);
 	if (rc) {
 		dev_kfree_skb(req);
 		return ERR_PTR(rc);
 	}
 
-	wait_for_completion(&arg.done);
+	if (!wait_for_completion_timeout(&arg.done,
+					 msecs_to_jiffies(PORT100_SYNC_CMD_TIMEOUT))) {
+		/* Kill out_urb first (unless a cancel ACK owns it). */
+		mutex_lock(&dev->out_urb_lock);
+		if (!dev->cmd_cancel)
+			usb_kill_urb(dev->out_urb);
+		mutex_unlock(&dev->out_urb_lock);
+
+		usb_kill_urb(dev->in_urb);
+		wait_for_completion(&arg.done);
+	}
 
 	return arg.resp;
 }
 
 static void port100_send_complete(struct urb *urb)
 {
 	struct port100 *dev = urb->context;
 

---
base-commit: 853aea2671a074ebb7fa8c4412f571cfbe96d7ad
change-id: 20261229-port100-sync-cmd-timeout-f98b27920f24

Best regards,
--  
David Heidelberg <david@ixit.cz>


