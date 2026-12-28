Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466042;
	b=pFs8oBR/q4GD+h67wDqmCRYUbTKk1Eh39Tb0lrCLBDIrUee2KeL6yBVoD9CvTROD8jz6
	 bXCUPonekP9CDEtydL2HFMJ4bEyd2ZvTAwFjlVJzqouJo6MgFNvrNP1D+fvV4k+yGXBpf
	 fs/JGmbBsqWwJ2Zx8e4Tu4R52OPf06T5tg6PNEC4nZUSSxeFHIye7qhyM1w/D8GPoSV2/
	 81N5he87wWq+L3YJ8IFk67xgWXgD1gkXnaM58rB84+/WMoM/mno+lssKjFyZEMRXN33Yz
	 652AJ6/xCai9x2Kl9bYmbWsAba6KOfN4SmGAKtXNzw2VDp5rGaZeSxmn4BOKc0dfGfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AGb3mzBz/fESvv8Wq6cgnzNWnWGyq63VgtWN8+2TVGA=;
	b=Y8hnbh5t4GG2LizB1M0igOFfVk71A40codkb3AB3EeU+vSytcJSP3oYCVPgl6c306paF
	 H7egucoI3FAfwXXhDPzW+yuXvDetgrBcPTWv8t9mqHF7IcJxRQJ2N68QT2spEsWKPfrpQ
	 IxFgmkmfcPSUpvbg25YYV3eJw6BMBk7z/OQ5Uq81PeYziAg945haQqhCTzns0l8xunwLQ
	 LTCU3XKPchtZf+9cIPuaC6/5duMm/iNHwP+skTL81HdcZQd2If4IkqM5PJgByYt90Pz6L
	 qFDcRMyBzT3VfyMDaNIl3jndBBDSLj/vBmhABeGp3Y/Zm1YR35tlXJOk5QMgOZXL5bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rXL6/Nwr";
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5A9606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B5A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXL6/Nwr
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-866bd3192b2so1750666a34.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466041; x=1799070841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AGb3mzBz/fESvv8Wq6cgnzNWnWGyq63VgtWN8+2TVGA=;
        b=rXL6/Nwr8laj5VQMN1TgGSVcEvF4Hq2fWnYjeWo6V5Uz0G4driy5gvhWQVUvQvT1kQ
         nZ2zQoOBn8YZCkKIOIuW849cmUXyzQ/pDrNgoYBrC49xk2MvKO+ApvTwpoKwTSlEvqnO
         imWXoEEUIBUihaAnQx2QetVgH+6kcGhKjJ3eOATiLKNEG+7PPC+CNboTiktnNOQuonvG
         jDkuJnQaAx8XHaFXNckPE1mp3d2wuRNGRwvGUR/qFsbseJIRWScYPKhXBvuy8ZaMSw+q
         CdwfQDhhn48ShZe76KN5JiG6rQmshntPlLzYjTPuKtJRnh3Kg9RGoqSimhAcZlIHQSE5
         nVoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466041; x=1799070841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AGb3mzBz/fESvv8Wq6cgnzNWnWGyq63VgtWN8+2TVGA=;
        b=esqn8lncKrQtqBSgGhgj+1mvNHdY3n1L6mnCPhrsE7rTawC1fjSDl9BbJIH+53E7MQ
         9DdUSqP+pxmWgWNz5dINMZiMo8ZgvySSsg0HKmxY3I2/SfVxPRKfPTxl+1lA5JARkspD
         46AcJ1HIdzDe66zq+G7FDmZ4xImL69Z45a+4uZZsZtEoYFNTkO8Ggvjz+piZAWc10C9t
         ljJyWb378rnZFaix980vTfB7Keh7sKc0KnwRy/B36zd6qxoiCQfvzjmg3/ItTTOu4Kwa
         qTvrCUo9dUt6hjXRRPFYhEvoD/SrT2oBo9Yi0MsNqslzf1B1XYwgcbDg6S3e+GZSV+Ho
         dWvA==
X-Gm-Message-State: AB4q+uERPg12eFkzvlAm9x8L1ki36QjLK3xfJYkQmnI29i+sPlcnqUrv
	yiYnWnpUyqQ4HXwozXXUHXS+NwsAFEGOraHk5kU88DUsRcFndVnxjcEEWRb0oXH0B3k=
X-Gm-Gg: AZFdTZejYx4zEWfS4/84tSUE870rSsjXHC/jt6Y/ahjSk/5auM3WCh4rXydTKr+66eu
	GdarJc9JnKOuvFzk183kICdwqvWJkQAMwhELWXFKdMUg3LFkyYe42TGUGZFH31wm18P1ao5HojT
	oM2mZ/BIGDOm7h7SzLupbm5jCcWZP3nnsq46nk0+49dPkY/UnimNlBGc5TPcO6HDL5a8rA6MYLV
	TlkqraYwGIYXU2rHf5gkjW1P7lN7NEE92jGmZV5KskH+nqqeK6GfQbLAJ++PLPTH/DqypPBVmJY
	wtrixDjTYAVIymmha+IgSmgjjGMtktWh6NeFz3feTa1mlSWpW6o8+8DXl99JIhaRcb3ck82kfOT
	kXn+nKN3/4o8KljDGeX2EB35jtlrHUewdTDcun11n2VEsMLLRO+66qX3QGdIG0asgRBhXOFTJQI
	hZVhQvgsK6At72Hdlh1uMz6eawg7fEzUjy+fxl4svDefoF1sDRJQh/WcDVwDX8BV7FQuVwremha
	Er8DZPRpG8cfBQ1OeRhE1HpqvD7wmVtWpB4GsMJ3fElh4UuLlw0PPIp7yrGPvXjgaKxvqg84VJ7
	H9irOmOt9hsm4cb9jjKat8ho5UMrM28uUzqVkIOYpE9UBav0DMhjAyfwmQBH0PBitO9vSXDAWKN
	/1UJZWTu1/RNXq5NS3NO+tHYziLcFqT35qShR3HzhWZkT82y0SdzHzQvFxelYkUje4QwIAeyZOg
	Pp5FjwtFu+WRPsxJOBBwweW6XPzSPqbbCg0dknWx0=
X-Received: by 2002:a05:6808:67c6:b0:594:17d:bb57 with SMTP id 5614622812f47-594017dc131mr2543121b6e.62.1798466041221;
        Mon, 28 Dec 2026 05:54:01 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.53.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:00 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <ming.lei@redhat.com>,
	Ruikai Peng <ruikai@pwno.io>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 05/15] ublk: fix use-after-free in ublk_partition_scan_work
Date: Mon, 28 Dec 2026 21:53:13 +0800
Message-ID: <20261228135323.3014430-6-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

From: Ming Lei <ming.lei@redhat.com>

[ Upstream commit f0d385f6689f37a2828c686fb279121df006b4cb ]

A race condition exists between the async partition scan work and device
teardown that can lead to a use-after-free of ub->ub_disk:

1. ublk_ctrl_start_dev() schedules partition_scan_work after add_disk()
2. ublk_stop_dev() calls ublk_stop_dev_unlocked() which does:
   - del_gendisk(ub->ub_disk)
   - ublk_detach_disk() sets ub->ub_disk = NULL
   - put_disk() which may free the disk
3. The worker ublk_partition_scan_work() then dereferences ub->ub_disk
   leading to UAF

Fix this by using ublk_get_disk()/ublk_put_disk() in the worker to hold
a reference to the disk during the partition scan. The spinlock in
ublk_get_disk() synchronizes with ublk_detach_disk() ensuring the worker
either gets a valid reference or sees NULL and exits early.

Also change flush_work() to cancel_work_sync() to avoid running the
partition scan work unnecessarily when the disk is already detached.

[ Ming: adapted: added ublk_get_disk() and ublk_put_disk(), which 6.12.y
  does not have. ]

Fixes: 7fc4da6a304b ("ublk: scan partition in async way")
Reported-by: Ruikai Peng <ruikai@pwno.io>
Signed-off-by: Ming Lei <ming.lei@redhat.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 56 +++++++++++++++++++++++++++++-----------
 1 file changed, 41 insertions(+), 15 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 35f4bf3eeab2..d9e0c4d54ddf 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -195,20 +195,6 @@ static bool ublk_abort_requests(struct ublk_device *ub, struct ublk_queue *ubq);
 static inline unsigned int ublk_req_build_flags(struct request *req);
 static inline struct ublksrv_io_desc *ublk_get_iod(struct ublk_queue *ubq,
 						   int tag);
-static void ublk_partition_scan_work(struct work_struct *work)
-{
-	struct ublk_device *ub =
-		container_of(work, struct ublk_device, partition_scan_work);
-
-	if (WARN_ON_ONCE(!test_and_clear_bit(GD_SUPPRESS_PART_SCAN,
-					     &ub->ub_disk->state)))
-		return;
-
-	mutex_lock(&ub->ub_disk->open_mutex);
-	bdev_disk_changed(ub->ub_disk, false);
-	mutex_unlock(&ub->ub_disk->open_mutex);
-}
-
 static inline bool ublk_dev_is_user_copy(const struct ublk_device *ub)
 {
 	return ub->dev_info.flags & UBLK_F_USER_COPY;
@@ -1534,6 +1520,46 @@ static void ublk_abort_queue(struct ublk_device *ub, struct ublk_queue *ubq)
 	}
 }
 
+static struct gendisk *ublk_get_disk(struct ublk_device *ub)
+{
+	struct gendisk *disk;
+
+	spin_lock(&ub->lock);
+	disk = ub->ub_disk;
+	if (disk)
+		get_device(disk_to_dev(disk));
+	spin_unlock(&ub->lock);
+
+	return disk;
+}
+
+static void ublk_put_disk(struct gendisk *disk)
+{
+	if (disk)
+		put_device(disk_to_dev(disk));
+}
+
+static void ublk_partition_scan_work(struct work_struct *work)
+{
+	struct ublk_device *ub =
+		container_of(work, struct ublk_device, partition_scan_work);
+	/* Hold disk reference to prevent UAF during concurrent teardown */
+	struct gendisk *disk = ublk_get_disk(ub);
+
+	if (!disk)
+		return;
+
+	if (WARN_ON_ONCE(!test_and_clear_bit(GD_SUPPRESS_PART_SCAN,
+					     &disk->state)))
+		goto out;
+
+	mutex_lock(&disk->open_mutex);
+	bdev_disk_changed(disk, false);
+	mutex_unlock(&disk->open_mutex);
+out:
+	ublk_put_disk(disk);
+}
+
 /* Must be called when queue is frozen */
 static bool ublk_mark_queue_canceling(struct ublk_queue *ubq)
 {
@@ -1785,7 +1811,7 @@ static void ublk_stop_dev(struct ublk_device *ub)
 	put_disk(disk);
  unlock:
 	mutex_unlock(&ub->mutex);
-	flush_work(&ub->partition_scan_work);
+	cancel_work_sync(&ub->partition_scan_work);
 	ublk_cancel_dev(ub);
 }
 
-- 
2.56.1

