Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296771;
	b=SlLX0bvTDzR9wFroEnP9gjp/fTlYnyI7KTlmQN/2YT21O/4B3wwbD67UL+7gU3gXkBN1
	 FbZGx9YwqYnbZf4zxkCFmPa9BK8JLoLIf8T9pbKeCaBRfB699OxvSpXc0fYC1RQkxKJmk
	 iejZzhWa0NoqthYl6NAdUE1B++9KfjawdKnbuvLosyIYuZUgIGftIJSwK4Z97ytWFDdP1
	 43Mp4VJ9NNRu/Ek5LtUFaCyLMJ4SENcXhcc4Q8MHjPZVjh5zp8/qxnu8o1Pze99gkTip7
	 LIkCqY6T6wZWvBcr6aVAoRe4S+LqtkExC6Z5VWcEXNu5v3tm8k6ENMUdASgF4mtAymw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y61li3y5Tj3GTvIMpVIhHI0s6ldLfMbARA54qElwSX4=;
	b=MFFjqSwbkatL8sG0lwXDbGL9d/h1jd6FweQQOP0RBp/Xis65olyBspsx4onAbRof18SC
	 34Za9AHJNKeOmrTT1Vk6y0Hn6xYLFSrBxdAsEk1Eqjk+cqRknnE4bO7jMKFDRHmqbBNzV
	 dn4nupfROzcReLa83YDTomJkKADlt2zn49bSQqZShKN3Gi3kS3EqJTXGR58F5ewinUjc8
	 M+vv2emU1bUinLMHHZsZAzR+oXmT4i9vmyMgrigH2nsfFcNI6cY9AOTLO5KfV3mAzVawY
	 KW4HcvLZJlwwNVdJOyAzGwHGdtmzDep/H5FbXCH0lxtw5DMWBqjxSjR8D6jBP7fud0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZ6bh2aF;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FAA606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 01:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZ6bh2aF
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1af1d8f9cso90291a12.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797296769; x=1797901569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y61li3y5Tj3GTvIMpVIhHI0s6ldLfMbARA54qElwSX4=;
        b=IZ6bh2aFAKGcjA8ohnO+J43nrz0++Ejx3hjT1kJAaaBd6MH3/+DxmQqMvtOLcbik9/
         wFh5BfgTuM/QGu9pAPU4FC67YF4vyZg9sB2SoOVb9G3K9d9tOVQupKHIlPRVTSIQ5vUD
         ZDYpxvmMgJHmSdWuNB6xEIn9Fvc4WinErJ7GO95qcvdzQ6P6hSKP+g5UHhl7kk1PqL/t
         dnkEiZCiEufukiodMY0ktcvPNsynzVNEyKvVDAPDcDamo8T3l6+ogyFgXxshD71xUMv0
         aYHMCJgRuYXOVuo2MofOLu/m6trfIWIJs0Rkmo5U00gfhVz8oV2ioXS1VNaWoto9hFR+
         ic+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296769; x=1797901569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y61li3y5Tj3GTvIMpVIhHI0s6ldLfMbARA54qElwSX4=;
        b=gE037UZkFkU0NKjxybr3GrZETv0d+XTHETKUoSZEq5KV+elMtQ5Wb12n10cEukMt19
         pzCANo5++1LI2XM6M2GCsFXCHy8/bBiR6F5/pa8D0Qhv2YtQe0hYbYTKs/sdBfwv3blf
         AgfO905sHgVMhJUBL4UJ0/QP3gAdI+P2BvJt1UvGjkXpcYxaxejbWxeAwAN4uy5rFOc3
         vEyZqi1BMe0vs9REhh2pn+dUvmbTK84hXr1K6yXp4zMeWMQcgMINms8uB1nLRcJOD7W/
         K8z4TNnVeIfxmQpmCvqH26QLZV2xvBGzZ+WhuaHz8SqcRMVQggrlI2sYUsIo7tNQz4jn
         Nabg==
X-Forwarded-Encrypted: i=1; AL+hErH1HwbX7noJjB2OSuuInGixK3ZSzEWYAtTcUqpV2YXQNPh9JEam1J4n2T2g33XyDCegLBAKNb0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Djt2VZ4jMP99O+Hg6jQERehhKIl2QX+n0gDP9aiRqvoTbFj4d
	k4ZXHA+IDYVhda/Jw+80HpxFhObV8zVIZxocqR+PRBtIZJl2035sLJJ9
X-Gm-Gg: AZFdTZdUdfxyETkefABCWQYC4e9QP/2f9gUxqmWYMdvI0CHOGXwXTSIJSoemK74/F1F
	ZuJvPQhz7DQF6MvGBlSHboAG9De93Pvx73Z8CJuitlJ8Mt7VyZ3CUDLaAkSsykVwgmGOE/EJiPt
	9R5y9kQ8wXt/MtROvq/UjcMZm6Q8Ro91cozE1CIvG9VzsXrurb2ael0Syxz9aJbt/+fWktx5K/l
	RZlzUCdDITaOgHZt1RD84iq9nnhk+BKStgSFnbsyEgsGVmXaDhpguD0J57ngj8hfTuNELhRzgGO
	QTeHOvvlANnsIlcfjjq+95Yr1CoMBtqyGTZKXqspsP1D8VSGhtCw94kBw7f4e9fkSS7REW+LKFc
	Czjp9+JYspIQVDGlj9gEEO4aQ4VnB1van7uNHfMvsIa4L1JYsJyVXrqWlBH8FQ15lM2eCGd8sGQ
	kc1cu7Qn8Jgxk41INHtXzUnpzvMpnXFor2zyZt9MPpgolWFl2NDmSa1q/NhelRjpimb8wS2lgFv
	iMFYXkoEgMJ+m4Lv3rzEDizaFmTxifHwz5ClfVVuBDBX97+Fvbu6xNIsG/zdVOOaQm2RkmXf7nr
	M+xPR9t8Ppw=
X-Received: by 2002:a05:6a20:a11b:b0:3e2:8ca9:5c6c with SMTP id adf61e73a8af0-42340a2e823mr7832267637.20.1797296769545;
        Mon, 14 Dec 2026 17:06:09 -0800 (PST)
Received: from localhost ([2001:67c:1562:8007::aac:4468])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c5fb19e8sm238558a12.29.2026.12.14.17.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:06:08 -0800 (PST)
From: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andrei Kuchynski <akuchynski@chromium.org>
Cc: Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>,
	linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: [PATCH v3] usb: typec: ucsi: Fix deadlock between port unregistration and DP altmode work
Date: Tue, 15 Dec 2026 09:05:59 +0800
Message-ID: <20261215010559.1800104-1-acelan@gmail.com>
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

From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>

Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
ordering in port unregistration"), ucsi_unregister_port() holds
con->lock while it unregisters the partner and its alternate modes.
Unregistering the DisplayPort partner altmode ends in dp_altmode_remove(),
which does cancel_work_sync(&dp->work).

If dp->work is running at that point, it is waiting in
ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
up when the connector reports disconnected. With a monitor still
attached the connector stays connected, so the work spins on
mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:

  INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
  Workqueue: events_dfl_long ucsi_init_work [typec_ucsi]
   cancel_work_sync
   dp_altmode_remove
   device_release_driver
   device_del
   typec_unregister_altmode
   ucsi_unregister_altmodes
   ucsi_unregister_partner
   ucsi_unregister_port
   ucsi_init
   ucsi_init_work

The altmode work itself does not show up in the hung task report
because the trylock/msleep loop keeps scheduling.

This is hit when ucsi_init() fails after the ports were registered (for
example on a PPM command timeout) with a DP sink connected. The stuck
worker also holds the device lock, so a later poweroff hangs in
device_shutdown().

Clear the cached UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port()
before tearing down the partner, so ucsi_con_mutex_lock() sees the
connector as disconnected, the altmode work bails out and
cancel_work_sync() can complete.

Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering in port unregistration")
Suggested-by: Andrei Kuchynski <akuchynski@chromium.org>
Cc: stable@vger.kernel.org
Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
---
v3: Removed the comment from the code, since the commit message is detailed enough.
v2: Drop the new 'unregistering' flag; clear the cached
    UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port() instead,
    as suggested by Andrei Kuchynski.
---
 drivers/usb/typec/ucsi/ucsi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index e117bd7a1e61..ba5aff80276c 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2031,6 +2031,7 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
 
 	if (con->wq) {
 		mutex_lock(&con->lock);
+		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
 		ucsi_unregister_partner(con);
 		/*
 		 * queue delayed items immediately so they can execute
-- 
2.53.0

