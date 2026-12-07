Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609411;
	b=2RoLE2CNdWZF1Wbq47Ld3VBOv15hlOkl/ksB4GaMPm0D8TbEWAXWlBHrrBtXJ0q9r7fu
	 5g2St2YeI2dq3sZxWWuwsEMWazRiGcTm3/ZJHZYGJ6YKh8vhaU+etz3/CSIsGkxDkqKdX
	 XPXBtmYEzjYCtH6+f8/v50h5RFMUwowRUOMK++3y7Smro+sihUk4Cek59wi0IWbZwi73x
	 pCM0/XTv7nIFzROzYwaQwbkk/ctAxLNMiJfTUe5Pr2FAu16gCB3gYvY2evUjsVoEW01Wz
	 WuDh8wPle2tyVtp4mfruIvMVr8b341rXeXOANflPuGCOml9nIUgKW1oKqRHS78Dhyrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MQXwx+vrQOAwkKBusn6JzHY614XRW2x8/L1eQ2czkyA=;
	b=N2oMa2wVcL2SruDWbdtTilLxOR2099fk1IA93XllBvOrJsYNZc7B9L5uzTyyppjn+ZwP
	 i1l79zqsHkuOZQ1nEmU7IJsOWSFoJ/KQEAeHKQgVrN/xKO+3zYygSzoc1m1I+3QgyOkf8
	 fWpHaG2feTxo9O0jSeNgXdMRmVg7FTMClXD4K/TQZpQkl9zNeQg6ly1BLx5K1DFSlRD/2
	 uk39984b6tYHYZzJJFdkYgvFp5G/vyjHfqY+eNwRemXmEGuzUyM2lVzje0YUOqVIcCUvD
	 f3iCGgaEau6aQG218RxV1P01chtkjLvsY1huATQJG9iTFtPdkAUgHHcoZYbtmhR3Xlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGbzkI4x;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91739606A322
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 02:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91739606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGbzkI4x
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so6480935c88.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 18:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609410; x=1797214210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQXwx+vrQOAwkKBusn6JzHY614XRW2x8/L1eQ2czkyA=;
        b=ZGbzkI4xLHGy28u/2uuxSF/X4gly1MEXpQ1yvk81LjzWkuz3Mh7aR/7VUphB4Kw/UU
         jahCvk25GAxLW1l9GXNkcjrNG4+o7hR7//fGtDD9LFvJCfNKd0UM3qQC/m8v+xLRpZiM
         q7smTwIGSKKOY/RmxxIITGjWkvIoE71xChMgF1wTlPUJJWiPql3R1xOXCfJs9QpRT6da
         jxH8157isDNWuUJUuhWZuOqqhXHb+4spChMMyDp4pHgiz4YrbhE5wmCbep0OtNGt/XFe
         OPYnHRg6Pz8Rh8x5RKWiawHmC2C62f7sm80VAlhcuUzPB/5AigWPWcEauD8hM5i8zzWp
         5jDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609410; x=1797214210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQXwx+vrQOAwkKBusn6JzHY614XRW2x8/L1eQ2czkyA=;
        b=aWyN1E3h4HZENz4dicp0HD7KsXHDypXTjUaqg15gSjK45iR7mfV1xqa2szuXXKsitg
         nApJ192KZfGTuptitRUPqfxYZ/44/EdOj2vy3Nw/W8tzjb1EDBmLNd9XGJ1eX9qEbqMm
         HzgFv7h36zmIzM+QoiMGd6T4whZGxuuQb1hpEF8Ah6YoIyMTDk++Tu1UevOj+pVp2Pme
         u/BTsmvirLTi1j491ZJg0VmdmQMqb1Zg8ayL8JolZFpHGDxksy+M657/UdQ2Cihuccy7
         jCgjkBBO2Sbl2/LEcew1C02PbPUgJk/3mdzNFweRgu5eb8BY8bQKLWt+p5wY1tDvhYWy
         U/Og==
X-Forwarded-Encrypted: i=1; AL+hErGhQT4VwxeeXI+T/dZ5T4UuN4nYvn4P36780EDued3QdJfiyc8an55PGKNid1E17gsx3U8X55U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ofHebnO5HaQLo32fVjZRm3nvcsDWy2fzyuxN/laT34kEGs8pI
	Rqx68BcSjx7EfsEK8Ar3j0eF3ws9JNS+ezecalYQqF1FK3/2QAZuXIFC
X-Gm-Gg: AZFdTZeYoc4bNuc13DGq7W8ULyRT3pkt12PwL6g5D+t+gaopm05+B/UFFJ5g+gtz6e/
	gcxTSOeBCK1c/Mh7DG6sjg/+7rZ+0wF4qYn/2XoUPLZtRiKkko5FFLdZiMEcbIIxSSlxDJumXm8
	WUwbsvHJMSLoLOqDQrarpoi+9K1+X2hwTSVygTZhwYAYMd0tHFiGPv9DpcWgYUgf63YpkSAGMHX
	ovgbUDqK1RY2i86EFosFbZRyWZrH5es6UZ4JD6X8HjwYT0bArN3DoWPKcEfAO2SnkLoM2eszYbL
	mpduaj+6rVnTc1vJ+6XHJWhQUu4YrJxN0ubb6mmXEhky7b538kdOX8CSGNv/cAyG2YdvVfYEB/1
	NMwCNtsrc6vZI7ev6XPz0+HfbjS5vbJYXe/+8C4OEuSZQfsVu2r1B5JRxxcJQCquXHeNlj0ISqr
	aeY45U09Zj4D7Nw3/f5/3yZimS1+/ahYAEI01qmX5UHUM4C+p/sFZ64aytCWCDw5lM1217CrJh/
	AbLG9ELl2p+i/TzL7Lfvj3Uvzzv2no39Ww6OvRDuN1oxvRyYOXIVl5Hqk4a6RcT+wDkgtwdeGGI
	MpG77JjipURYFIKr68PU/IJ6D3gm6+iboWF1r1ODAOkf9mnY4gHHKUIbzUUE
X-Received: by 2002:a05:7022:b148:20b0:1b3:a8a3:c6de with SMTP id a92af1059eb24-1b5d705a135mr9172654c88.5.1796609409495;
        Sun, 06 Dec 2026 18:10:09 -0800 (PST)
Received: from dell (133-32-177-1.west.xps.vectant.ne.jp. [133.32.177.1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm30857333c88.6.2026.12.06.18.10.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:10:09 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>
Cc: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] most: usb: stop link_stat_timer and poll_work_obj on late probe failure
Date: Mon,  7 Dec 2026 10:10:01 +0800
Message-ID: <20261207021001.3094853-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

hdm_probe() registers &mdev->iface with most_register_interface() before
allocating and registering the optional DCI device. Once registered, MOST
components such as most_net can open the interface and invoke
hdm_request_netinfo(), arming the self-rearming mdev->link_stat_timer
which schedules mdev->poll_work_obj.

If allocating mdev->dci or device_register(&mdev->dci->dev) subsequently
fails, hdm_probe() calls most_deregister_interface(&mdev->iface) and
returns -ENOMEM. While component teardown calls hdm_request_netinfo(...,
NULL), that only clears mdev->on_netinfo without stopping link_stat_timer
or cancelling poll_work_obj, so release_mdev() frees mdev while both remain
active:

  BUG: KASAN: slab-use-after-free in link_stat_timer_handler
  Write of size 8
  Call Trace:
   link_stat_timer_handler
   call_timer_fn
   __run_timers

On late DCI failure, shut down link_stat_timer with timer_shutdown_sync()
so concurrent hdm_request_netinfo() calls cannot re-arm it, flush
poll_work_obj with cancel_work_sync(), and then call
most_deregister_interface(&mdev->iface) so release_mdev() runs only after
the timer and work are quiescent.

Fixes: a4198cdf0c34 ("Staging: most: add MOST driver's hdm-usb module")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Found by code review and verified on v7.4-rc5 (x86_64) with CONFIG_KASAN=y
using dummy_hcd + OS81118 gadget and a MOST component arming
request_netinfo() and failing DCI registration: pre-fix hit
slab-use-after-free in link_stat_timer_handler() and wq_netinfo();
post-fix passed 10 iterations with 0 KASAN/timer faults.

Aligns with Josef Bacik's pending disconnect fix ("most: usb: don't use a
NULL device on disconnect") by using timer_shutdown_sync().
 drivers/most/most_usb.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/most/most_usb.c b/drivers/most/most_usb.c
index 6437733af..6e59df112 100644
--- a/drivers/most/most_usb.c
+++ b/drivers/most/most_usb.c
@@ -1065,8 +1065,7 @@ hdm_probe(struct usb_interface *interface, const struct usb_device_id *id)
 		mdev->dci = kzalloc_obj(*mdev->dci);
 		if (!mdev->dci) {
 			mutex_unlock(&mdev->io_mutex);
-			most_deregister_interface(&mdev->iface);
-			return -ENOMEM;
+			goto err_deregister_iface;
 		}
 
 		mdev->dci->dev.init_name = "dci";
@@ -1076,14 +1075,19 @@ hdm_probe(struct usb_interface *interface, const struct usb_device_id *id)
 		if (device_register(&mdev->dci->dev)) {
 			mutex_unlock(&mdev->io_mutex);
 			put_device(&mdev->dci->dev);
-			most_deregister_interface(&mdev->iface);
-			return -ENOMEM;
+			goto err_deregister_iface;
 		}
 		mdev->dci->usb_device = mdev->usb_device;
 	}
 	mutex_unlock(&mdev->io_mutex);
 	return 0;
 
+err_deregister_iface:
+	timer_shutdown_sync(&mdev->link_stat_timer);
+	cancel_work_sync(&mdev->poll_work_obj);
+	most_deregister_interface(&mdev->iface);
+	return -ENOMEM;
+
 err_free_ep_address:
 	kfree(mdev->ep_address);
 err_free_cap:
-- 
2.53.0

