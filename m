Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526256;
	b=cifyTLQTH1ca0mE2stbR5Gyny+zBW115GKhhGUfCIPHqBJ9yb0MPM+gFQpvFclkfMCnN
	 Yqi5SVZSpPsqzncNlZ/uHg9FfY/1xBgXiKXcSE0nJTvsnjW5Iv0eTeljeeOpuHSCTWHL/
	 oyJ3NjWIwDi4atHZRujK96DzVSjtsiBRVLO5TRtdPNbjga9wL6McA5ZCSgoSQCd4+1ONt
	 0ahicrcL5EFkQxsaeTi0vseGnx6wRvTVyc1qMbMdSunCnsEHGDqWKflbb0/VRJyMPqbzi
	 V76Czean0tddqiwLF8E0qcy/AyDt5IYYHnkY87+J37mGeQS/uGH2k3Z1NJVo1L10log==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AdRo7uIMdC3dGeeVANEthsmkgNLYvpGTwxVGikZnKfg=;
	b=Wjxpl2ACbjapNL8dwuKJPcSelTmrCfLGidy4sTnqoi/HbUaMRk6GxztN+eOwVNGPCQ7l
	 ybdm7oId8cm5Y9uYaa6FXyQa2VGfFvcLSwc+Lu9t2a3Ykc7tmohOL/HUh6Y27MRQ9JwEB
	 rk8QVHInIMdQp5ShMn7NVbEf2wYJ9ojznO14JwGQF/yfhGS653WLYA+jt8qU+Y/VAo6VJ
	 bW9cQm7NnSsIUkMrtX7gMbAnfcTiSgd+cJM3DKpmYX0HJY89Vx4VcWuo7bZ/YBr/kwFsn
	 8yR+HGtn/ySdocsngh+OCmmAzhhu1KOZUkoTv4vQhnZnev+mHPJf7pq2JoUE3J+Cy0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wf3/9yxA";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E19606A68C
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6E19606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wf3/9yxA
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so2644717a12.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526255; x=1799131055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdRo7uIMdC3dGeeVANEthsmkgNLYvpGTwxVGikZnKfg=;
        b=Wf3/9yxAQU/CTErVZxPQLf2rFdRjNjD/Ln+0m9NXZ4+mZgn86PUPxDGgKwX1lnAaAl
         pUVQHLe77cIILur4apKom8QMiDC9Gf4NSm5SFTxCV1MqAonxq/M87D+zWimYzY5qYj9U
         GDT4NHVBJKPZ8XRU6muFYV5/o2DvWpp1WxDyrxUVPkU7EuXtO2ijZQgIVTW/GZ7JO7IT
         jcxvXjqTV8PMHiAXiutiZwhtH58pliU4GRhx4IbQO39HvBuHrCEXf8oQ2g57hW1TJIWK
         8q9kVXjipO0BwpO5gkWjsQ/yPhf+9KrJfm3kICJGtekTdeaWPzgH/8PqrEHLdAQHJVNI
         mKIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526255; x=1799131055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdRo7uIMdC3dGeeVANEthsmkgNLYvpGTwxVGikZnKfg=;
        b=pukYFyL/rsRJtECG4oH3mNt7CdwQpjhWECiehdefs6Rad5vxXgsH+t5K4FiZMXnjdz
         jSrNWmgspEETR2pU81eEyQG2BmfK2luPqn+StgSw33DZWjmNPzOVAk5rxxG9rBHBRBqK
         YEN2Ekxwey5HiiEX2FafhmUYFZi4nkiJrEVu/VAmD1EHj3fmgn98AS86PtEWVVXihQnX
         VCCEgHq5QVbVPNvITSNYVFdlDtO82BTUHZoWnFA9CVfAxtVsC+c1uguhRLVS2YMbXr4O
         VM2/T0fAbKxwxTdEClZilMLnCip47cUgHzUPivt/sTZAmzCFPdIaz5GQEYZEJWfOREXC
         fxiQ==
X-Forwarded-Encrypted: i=1; AL+hErHT+vl3BHueF1nXD/V7DmdF4Nqp/S+n+3munIH66eYFsx1EFrTSTf33ZOG6YFTDjfqQ/xkailY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmpGZquAMBS3wixzKTLbVu6/4tOXxEhMj+x0um8xNNBWs1GDtK
	peqswWU4vqE+V647I119PdZQCc/zN9QUC6qDfgQv7kQgYcQ++/sXC/RO
X-Gm-Gg: AZFdTZfyXDpQPMgJAp0k2cgNtXqIVT815qmpVa2regEiLzsdQVlfn4CSjve2cfdBzg+
	1oY1dogJKkP3iNSfhymPGqu9bKS9qXyCnk9mXHXZ+qGGvYMwMzcwbgKwVXVVaDfKvK13NKL+/r4
	m3YB+sKO7sH6tEPjSNEUhW1nUxRHcZpAQEhavUbGbOzw70K2M/ZAhAWosovqKd4eKSxSgaWR6j8
	j2OB8hlHwiFnAuYZRjuIcRD38iT9wMhgBW2Pk/Fh+veB0p3Gpam/UXJPODZ3Joybig4xcfVIijX
	JT8ooYmN+SvkXRZnH9aq48Gh989QYZGLpkapgGv1frYq6+dYLN8wTPyi347+TpwmxWZG/BvgO1w
	65BkJQbiS3bgld7B7ZTpLD/rOOHYYRkpye0mxfv9NYqgS6b7ymwDJ8N6PZj9Afx/Ydh6ukIGRrF
	a3t5ToJSbYMHBKzHS6sq3OCWnerA6LI9eEn7p6CrzX4pJjPmcGrM25Lb7U62Rz6wte0EV6TVueI
	x5Zb4c0dOKC/j7eGCklFFzBwPuDoScTQHenm8BSy+ut7e1pvk3f2e96S1+ZhywREvy5jXzo82KP
	byrnxXQ+c54uNLBuhyycTB3lPo9j/qiPmJ9WPHOkORMy9s/8f3kvkUrdX8U8EfKiOmpoC7cdqHA
	KohwF0TOdoQZ149Aavjxq5HzZPQNtPwI0SWZd3BuNMgnH7Pj3SU9Tzn+CTc96Nd2S6Uue05U/Xt
	7oZip2OQuN8d39Jj14P7D9S98iFlz/v+E59AoPaiIsFnjYSBH1qmyPJIFH5237O9CzZgk=
X-Received: by 2002:a17:90b:180c:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3bbbb9da875mr17088680a91.54.1798526254751;
        Mon, 28 Dec 2026 22:37:34 -0800 (PST)
Received: from spark-da2e.tail8e743c.ts.net ([211.105.22.106])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm8796498a91.12.2026.12.28.22.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:37:34 -0800 (PST)
From: Jinmo Yang <jinmo44.yang@gmail.com>
To: ping.cheng@wacom.com,
	jason.gerecke@wacom.com,
	jikos@kernel.org,
	bentiss@kernel.org
Cc: killertofu@gmail.com,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jinmo Yang <jinmo44.yang@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3] HID: wacom: serialize mode changes with device removal
Date: Tue, 29 Dec 2026 06:37:24 +0000
Message-ID: <20261229063724.61200-1-jinmo44.yang@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261005035912.910925-1-jinmo44.yang@gmail.com>
References: <20261005035912.910925-1-jinmo44.yang@gmail.com>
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

A mode change on one interface stops and re-registers both the pen
and the touch interfaces. Removing the other interface only cancels
its own work. The worker can therefore keep using that interface
after HID core releases the driver's devres group.

KASAN reported a slab-use-after-free in wacom_mode_change_work()
when removing the touch interface after the pen worker had read the
sibling pointers. A reference on the HID device alone would still
allow the driver's private data to be freed on unbind.

Serialize mode changes with the entire removal sequence. Taking the
mutex after hid_hw_stop() would allow the worker to start the device
again and rearm init_work behind the removal path's back.

Disable our own work before taking the mutex so that we can wait for
a running worker without deadlocking and subsequent reports cannot
queue it again. Check for missing shared data in case a previous
attempt to re-register the interface failed.

Fixes: 4082da80f46a ("HID: wacom: generic: add mode change touch key")
Cc: stable@vger.kernel.org
Signed-off-by: Jinmo Yang <jinmo44.yang@gmail.com>
---
Thanks for the review, Jason. I've rebased v3 on HID for-next and
used disable_work_sync() as you suggested. It prevents requeueing
during removal, so the second cancellation in v2 is no longer needed.

I also implemented and tested a shared mode_change_work. As you
anticipated, the changes went beyond moving the work item. The
worker releases both interfaces' input resources while it runs,
so the shared data has to outlive those resources. Removing one
interface must also leave the work item available to its sibling.
My prototype held a reference per bound interface and drained the
work only when the last reference was dropped.

Keeping the shared data alive across mode changes also meant
deciding which state to preserve. I saw two regressions in UHID
tests of that prototype.

- After I reattached the touch interface, it was back in direct
  mode. An auxiliary interface requested indirect mode, but the
  worker was never queued because the shared request still said
  indirect. The duplicate check needs to account for the mode of
  the interfaces being reconfigured.
- After I muted touch and removed the interface providing the mute
  switch, the re-registered touch device still advertised the switch
  and ignored touch input. The driver needs to track whether any
  remaining interface provides that switch.

Both cases worked with this patch. The driver-wide mutex can delay
removal of an unrelated tablet during a mode change. Would you be
open to taking the removal fix now so it can be backported to
stable, and discussing the shared worker as a separate follow-up?

I tested with UHID, KASAN and lockdep in x86-64 QEMU guests. With
a test-only delay after reading the sibling pointers, the unpatched
kernel hit the UAF in 3/3 boots. The removal test passed in 3/3
boots with this patch and in 3/3 with the delay moved to just after
stopping touch. I haven't tested physical tablets or older kernels.

v2: https://lore.kernel.org/r/20261005035912.910925-2-jinmo44.yang@gmail.com

Older trees without disable_work_sync() need an alternative such
as the two cancel_work_sync() calls in v2, before taking the mutex
and after releasing it. Trees without guard(mutex) also need
explicit locking and unlocking.

 drivers/hid/wacom_sys.c | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/wacom_sys.c b/drivers/hid/wacom_sys.c
index 5bacd016c686..069cf87b33aa 100644
--- a/drivers/hid/wacom_sys.c
+++ b/drivers/hid/wacom_sys.c
@@ -789,6 +789,7 @@ static bool wacom_compare_device_paths(struct hid_device *hdev_a,
 
 static LIST_HEAD(wacom_udev_list);
 static DEFINE_MUTEX(wacom_udev_list_lock);
+static DEFINE_MUTEX(wacom_mode_change_lock);
 
 static bool wacom_are_sibling(struct hid_device *hdev,
 		struct wacom_hdev_data *data)
@@ -2879,14 +2880,23 @@ static void wacom_remote_work(struct work_struct *work)
 static void wacom_mode_change_work(struct work_struct *work)
 {
 	struct wacom *wacom = container_of(work, struct wacom, mode_change_work);
-	struct wacom_shared *shared = wacom->wacom_wac.shared;
 	struct wacom *wacom1 = NULL;
 	struct wacom *wacom2 = NULL;
-	bool is_direct = wacom->wacom_wac.is_direct_mode;
-	int error = 0;
+	struct hid_device *pen, *touch;
+	struct wacom_shared *shared;
+	bool is_direct;
+	int error;
+
+	guard(mutex)(&wacom_mode_change_lock);
+
+	/* A previous mode change may have failed to re-register us. */
+	shared = wacom->wacom_wac.shared;
+	if (!shared)
+		return;
 
-	struct hid_device *pen = rcu_access_pointer(shared->pen);
-	struct hid_device *touch = rcu_access_pointer(shared->touch);
+	pen = rcu_access_pointer(shared->pen);
+	touch = rcu_access_pointer(shared->touch);
+	is_direct = wacom->wacom_wac.is_direct_mode;
 
 	if (pen) {
 		wacom1 = hid_get_drvdata(pen);
@@ -3004,6 +3014,16 @@ static void wacom_remove(struct hid_device *hdev)
 	struct wacom_wac *wacom_wac = &wacom->wacom_wac;
 	struct wacom_features *features = &wacom_wac->features;
 
+	/* Our own worker may be waiting for the mutex. */
+	disable_work_sync(&wacom->mode_change_work);
+
+	/*
+	 * A sibling's worker can restart this interface and rearm init_work.
+	 * Exclude it from hid_hw_stop() until wacom_release_resources()
+	 * clears our entry in the shared data.
+	 */
+	guard(mutex)(&wacom_mode_change_lock);
+
 	if (features->device_type & WACOM_DEVICETYPE_WL_MONITOR)
 		hid_hw_close(hdev);
 
@@ -3014,7 +3034,6 @@ static void wacom_remove(struct hid_device *hdev)
 	cancel_work_sync(&wacom->wireless_work);
 	cancel_work_sync(&wacom->battery_work);
 	cancel_work_sync(&wacom->remote_work);
-	cancel_work_sync(&wacom->mode_change_work);
 	timer_delete_sync(&wacom->idleprox_timer);
 	if (hdev->bus == BUS_BLUETOOTH)
 		device_remove_file(&hdev->dev, &dev_attr_speed);

base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
