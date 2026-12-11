Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000418;
	b=XUMosi+/s0r95eTTXWOrhEATK3ZfXq7OXHLFdTCWSf8+ujF1u4KS/DUohrhmMYKL+s0s
	 U93Mv/2nBMarlIQC9khARsYYu3SAK7n07rURj9QR02pIRfNz0aGOoC5kH+xl0w3msFJfN
	 wHYLeRIOd4DG3T30RuKDZ2ejg93vGeYLWbsx9v2V3nXGWWov5TRy4iTWDlQUHW/yWgHiw
	 dmNexaupHlW3emGWRfKWpr4IQjjl/Jl1K63px/MetIx8GbYUNW2VLD2T/ACZEHSXnbVDr
	 eU5qLYAiJEY3RGj6IG+9bTciF+VkkOFpq4GS6+35I/TSsl5jkIYt2spMrZ8drc4DM5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OHM+/Oe1MbfDmW+Qvmugr/cnt7B5eiJrbcIBLum2vZw=;
	b=CXVKb6Et4oNEkJOtrzV4KFzSu7gvMzB1d6vKCGSTO+B7W2mfGF725qc0OIzi6qWtyfVV
	 f0fp2DeC9ywfWsHvETuh5cFOGxyQxfg4LlZvdXd3C/QU60NOPgImYAx6aWYn0BHenD4Ca
	 s4noYBnsnTAmmSHjEkXz/FYjjLpEPYcdNVWIxhtiRv6qSA7FNhc9cycIlyGhuU0W3o1Zo
	 Hduyiiq7ACnYjxVg2qKc4dCIjxIb4+8u35nPbrRCgORKN1mvRenayGPl19VxbCPUqfnpT
	 VYA/jHwyg/Cqf8XKU1QEzkSdK+OYexi5WQd4zadGtDz/eXlwHZuULI9F5htVuQfNWzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="h+/7zqZj";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1854606A6A5
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1854606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=h+/7zqZj
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a358881793so617432f8f.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000416; x=1797605216; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHM+/Oe1MbfDmW+Qvmugr/cnt7B5eiJrbcIBLum2vZw=;
        b=h+/7zqZjos9hoXZxCjRGM4Cd3G/Oj+eS5HlDnvh3YtpEcWkUiw1Vz96ahTVGMcZXFK
         ZQk2nQ6+lVY81uFA7E1sLTL8jvJPmaxm5RUmETSebS3w8kmPaDk5/xoyRgV0rIj+i0t4
         wQX6LdDbAig46disFyr8vHhZ2fiYsKIg1ZUjbgMzrql7u3h53QzLO7SXkuoGWOyN8ESx
         4l2WL1Petknhqgq9VXhTUI/8qf6qotfgR4sf6QXxttqFjqQf2TqoWFF5eOCRKlr8JLKT
         8r86H+Z1HcKCfTstIqDXXsdQkeojsR6qvvYC88CAZ1SIP/gI0gg5ToRUkvhDBtyFJhtj
         BShw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000416; x=1797605216;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OHM+/Oe1MbfDmW+Qvmugr/cnt7B5eiJrbcIBLum2vZw=;
        b=Ziz5WHVpfHwCsug+0bJcDEZiU0Sm1CVEnf2KvhvEIgT4K9eXZmz22zIBuhaDKvnVfl
         5sOQv34yj3ae1/LAbUArMs0vXZBy+RbMx0afd7qU57WI2zuVd6686lCOGV6ehLOwMi1X
         AnMC5q37b6BJ4ndB9kCmJoAb8tc0L4vwdE4Mj7VEvlsMIuuyRc/WQ7cnI7NDCS1T+91b
         42i82nDDwGUlaNXy7oSg/EUZb/iLm7+6blJ/xpPFmqpv6bFTDBuL7iXJGPK5FkOryYKL
         /fItt70lXw19o1fjUUXdhrGD4b62jxOPi2LZOWRfbgHJh/JnKiajSCt8uBcEWwbd/D9S
         YMYw==
X-Forwarded-Encrypted: i=1; AL+hErGaZVsq6krmEf66gSLS4qyB9qN6oitkXyM2GDhBG4zPraP/LP9CgE0rzGcRxvWkllkqkLhiPts=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlYzLTbJDCQ+qUKOBfmyebD/0AFZnbldb032zSzgbhNrT92BIt
	Ebp9OifMlMfC7IaQwYwuJkJQqebJlYTUn93Sj6RiKmWUdZKNK2e7RfDHN/lep6l6fIc=
X-Gm-Gg: AZFdTZcv8DJOJn+MmfhqA9FUGdjSpEpy/gsTApSNqSfmUJTGMEowm0ztEe8nO2Ndv3Y
	e9wyridbql9qlptLmNzYjs25gFahwdQzUxorKePrqAXxZkbYpd9jthOdskmjhVxSeJYJ2Rp77qV
	IPKPuDAV7JEiAbaffwn3c7HhsLMJPnKZuFk/BYSOybcRDiDKcLOzsKukZL/Bu6RyJwtVGsyr6HV
	kuEYDCPdDVlJaPXvaVFuBlRR8llkCm6/fToHVxTuo5b5QomfQ3AOHZSbA6IsVH+ErRgnelkikVR
	ljlKMSCMDw6TQNUaG5u7mZ9SEHZMMZLxgIx9GzY5RaV658KWfqneprgEh5b6i2tMSTDtBkkPc1B
	Mv1lLUtvhSekt4qO3+AEh/fK/2SLY7HKMHeAGBeDXqA2OnlMMhWgAluAHHauRBeP/oLNMJBZl1O
	Ki/a6CFsefIB68uQ+CgY20xlCFg4PyESAJma1z2ZOeQJMD52DWdIU+bo8HUrwyvmJl1YfAZo9+j
	cEog3iupOB1jkibs7xjHN9hoxEwlIqm5dgMr5R4wDFbJYgIW0DqEiSWqWfvwfxR8f99uKN8uUcR
	Ei+JrPIq7R23Yze/K0tLWyAiK6L/vwbziED4qT/+YUX0p8XUessTkwhvhpDIt4XO4afW58thEKd
	dHIRsOgjLgGTT
X-Received: by 2002:a05:6000:2505:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4e33ef3d94emr5110363f8f.31.1797000416274;
        Fri, 11 Dec 2026 06:46:56 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:55 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:53 +0100
Subject: [PATCH 3/5] drbd: shut down remaining device timers on teardown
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
Message-Id: <20261211-b4-drbd-7-5-1-v1-3-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Bin Luo <luob87709@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Bin Luo <luob87709@gmail.com>

drbd_init_set_defaults() initializes four timers on struct drbd_device:
resync_timer, md_sync_timer, start_resync_timer, and request_timer.
However, drbd_destroy_device() only calls timer_shutdown_sync() on
request_timer and start_resync_timer, leaving resync_timer and
md_sync_timer unhandled:

1. resync_timer is armed for SLEEP_TIME (HZ / 10) in make_resync_request()
   and make_ov_request() (and for jiffies in after_state_ch() and
   drbd_start_resync()), and is only deleted in drbd_disconnected().
   Because adm_del_minor() allows deleting a diskless secondary minor
   while the connection is still active, resync_timer can still be
   pending or running when the device is torn down.

   Worse, resync_timer_fn() queues the embedded &device->resync_work
   directly onto connection->sender_work without holding device->kref.
   Even if resync_timer were shut down only in drbd_destroy_device(),
   the timer could fire after adm_del_minor()'s drbd_flush_workqueue()
   and before drbd_destroy_device(), leaving &device->resync_work
   linked on connection->sender_work after kfree(device).

2. md_sync_timer is armed for 5 * HZ in drbd_md_mark_dirty(), and
   drbd_md_sync() / drbd_determine_dev_size() only call non-synchronous
   timer_delete(&device->md_sync_timer), so it can also remain active
   or running when drbd_destroy_device() frees the device.

Shut down all four device timers in adm_del_minor() before flushing
connection->sender_work (once the device is committed to deletion), and
also shut down resync_timer and md_sync_timer in drbd_destroy_device()
to cover direct destruction paths such as module cleanup.

Tested in QEMU KVM with KASAN, LOCKDEP, and DEBUG_OBJECTS_TIMERS
enabled using a loopback DRBD pair (two loop-backed resources connected
over 127.0.0.1): 5 cycles of Primary/Secondary replicated I/O data
verification + Online Verify + DRBD_ADM_DOWN, and 15 cycles of live
DRBD_ADM_DETACH + DRBD_ADM_DEL_MINOR while connected during active
VerifyS / SyncTarget transitions, all completing with zero KASAN,
ODEBUG, or Lockdep warnings.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_main.c |  2 ++
 drivers/block/drbd/drbd_nl.c   | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_main.c
index fd83fc492a79..38026d38aa38 100644
--- a/drivers/block/drbd/drbd_main.c
+++ b/drivers/block/drbd/drbd_main.c
@@ -2155,6 +2155,8 @@ void drbd_destroy_device(struct kref *kref)
 
 	timer_shutdown_sync(&device->request_timer);
 	timer_shutdown_sync(&device->start_resync_timer);
+	timer_shutdown_sync(&device->resync_timer);
+	timer_shutdown_sync(&device->md_sync_timer);
 
 	/* paranoia asserts */
 	D_ASSERT(device, device->open_cnt == 0);
diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index 5c8a3ab326d7..c0eae7e913d4 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -4483,6 +4483,16 @@ static enum drbd_ret_code adm_del_minor(struct drbd_device *device)
 		_drbd_request_state(device, NS(conn, C_WF_REPORT_PARAMS),
 				    CS_VERBOSE + CS_WAIT_COMPLETE);
 
+		/*
+		 * Stop all device timers before flushing sender_work so a
+		 * firing timer (notably resync_timer) cannot queue device
+		 * work onto connection->sender_work after the flush.
+		 */
+		timer_shutdown_sync(&device->request_timer);
+		timer_shutdown_sync(&device->start_resync_timer);
+		timer_shutdown_sync(&device->resync_timer);
+		timer_shutdown_sync(&device->md_sync_timer);
+
 		/* If the state engine hasn't stopped the sender thread yet, we
 		 * need to flush the sender work queue before generating the
 		 * DESTROY events here. */

-- 
2.56.0

