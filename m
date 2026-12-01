Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114521;
	b=wiXFXQB7KwZ9YlPo81nB6rKC4PrXEBsSCidKB/m04+4A80pQ5LoSh8OTj4r7N7W5AHnG
	 jsMj1bDe6ldoEXKoYBX0tu4NrrQBKFTTf6fSqU9hqzLjibkPFah6JmqkYS1xS7802u4w2
	 YWWZvxZ94hfrVNp6b2LT06JFkpe0i0yaqDp+ied2k2wgjZAjsM0pmBtuBQ3dFtkgTWE9O
	 qvdDoI/THXDq7o9EMk6+76KgJD6xD+mP5PD8u/j3wAHCVmoxHvPNNGg0U9c8mkX8sM9XQ
	 qSqeWFwkkDMpjXcFZiY1YkAaWJAmRqef6QLOLKEvjlpdC/fe3ilFhresQ85TuwRXcpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dmr7LXtUH6IcDLr8ne3xxpOmftKO50mrJUwN890aO6s=;
	b=rtGq/ARBdmAbsx2b4Zk84bzzTbYvTptSUUBS3AVjwmfVkdWz2tQ2yGGc41Z+z1DcLm9p
	 +/RMKcOLS826PE55JutbHT3Q2zYbWVANYZNO9Ok6OYt9ptBOxNCWscUGxC5Ny6tjlUaZM
	 wwC+e84D28DSbzIHnN04uShbdl53bOnnSNoAHZYBb5mFyKi9f27m0GnSWceHuzBPkMJIU
	 C3gMkJW7xOokDrWZTpVgza4mwuUA3JbgqNDToN9sancAcBbpvOZuARWqbswCVA9WvYwk4
	 RiMp2NzbaB4mZJ0RMEJKMRZC6k3ejuox8MMqNgSlqQZCHjvnwq6GXnZcTNc8X/j2KVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yj3MPB+e;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B074606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 08:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B074606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yj3MPB+e
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3ae93a86008so5735103a91.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 00:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114519; x=1796719319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dmr7LXtUH6IcDLr8ne3xxpOmftKO50mrJUwN890aO6s=;
        b=yj3MPB+eFoMhr+G8ysLFN12rmSePrb8cHbS9ipc951zsd8HpQp2emgMmpsQJQLvWhl
         X6KgIPeTmf8JqeUybQSl4g3WItVZ53W5ODooTIdbgX7yuoAaRIKDboEK9DmeFT7QgYH0
         LY1RJY4PMmGc8zbe8mfFEgSGsXQG14VWbV51cvlOvP+x7TVG28vUjECrVnwF8pfui4dT
         ioHFgzggPd7C/OmrWCD7qTZrp/atUxqlcfFBXc3BGytRpiieRzSObnyOIvGpjBZu1q4E
         Lbo19mjOGsQErj9qfXciBrTsuqHmY+WR4XcRU0CeQXp/maC7gSWzWDtH2oE5ewvO55Ic
         raug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114519; x=1796719319;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dmr7LXtUH6IcDLr8ne3xxpOmftKO50mrJUwN890aO6s=;
        b=A8ypkAkLdtRExH7OOJ761xlb345s6FY/RZvrDxGCeOw94z8JX6fZnyK4cjaMhFcfEt
         bV4Pjs8YL7yJX4LwnNumkXYL9Ls5V10ND97Y+MAuePsnQAm9sLRJvjqoYEkV9GKeC9BR
         w0BjxaS1e1Y3Vl+h1FuuRYDWTbDgZFv/op5RH27/pEE8oEVsxlsJQZoJhSxxIqXYqn+Z
         TaIl4GQSTwfuK4WS4RAbruPWfyeihp2fou9yoCQNslki+4rY5V3myi9fyIlK3Xo6Crmb
         JJr2MDJ1yJ56SDyRQaUEKJ5z+0Xsmh6kmrWW/LwOXNsDpEDqvG9+O67nQ871v4gh4ADk
         ZG7A==
X-Forwarded-Encrypted: i=1; AL+hErH0Bns3KSw9hzHWjoYddgVliLzJOSLvxyg8evhTZeZcO1HTCJLHwMKZxsAuMU6H0TyUuoJhY+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eE5XLHV+flrYXBZfhhd6IlcbDZFmTCBD/kX2tvaevBvpPhbp6
	2kmMamoosR6VP3ooK+V5thWL3267bnf5LqPTkqLITJS3gA/wVYWZNWwi
X-Gm-Gg: AZFdTZcB2LpZYmFZuoAcW0i07e06rxyYBzFoqUQ4/74jY5uO0VH7x6umTq304UbHtL6
	+SNKdnGwINHDZb7C5Qut3RfQQpS7nC8rnOpXbUZhKvyUtRthzR7rRo/3Dap8ocWtapAEO66/GBm
	n0Ca3h61wCeeTgsffXUTMDG+KGYUUb+3B6t1v37/ho4/Y+hWYRcvpHUT5WVcfoNp0j+uJLvfnZ7
	xzOCzaBM1Ow09z7Va2KC8B89WpHlmZ5mRei6TNmKLpWNmIldEvoXOnbkNsrgWZ78EQczwu2uebO
	7P3oLAKfwNmTeRtXtWMYD4DN4nzOY5d/c54Li95Yafc5tm9Qnku2tDhHm7vij6HSqhvQANLH4UM
	tWmIIN7DKEnkNKScIs23VGUXRHPXPV0f+bkRcL2rL42rT3bqAIqJmugE7FzwC6ns6vyZVTzF9OA
	O29lGlEjOCYabF4rxIlVGBmxO0CkcFI6o3yjs5fXp7q1lASCeqQGduMxoWTKmQgtTSV8RXpX1+A
	njYlW7TK6BhgBhEsRoPoZD5WS6VJLU31F3hneNivKuhue5uJBy4zSmhgQX4TF2b1SBg6XS37bv/
	55iAhoG+nIcRZWslqdzhmELgDKyTGSovHKKC+MnCb37N/Q==
X-Received: by 2002:a17:90a:d2cf:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b41c9e46b9mr37296131a91.26.1796114519342;
        Tue, 01 Dec 2026 00:41:59 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:294a:adcf:603c:1c4d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ffa98esm59369428a91.17.2026.12.01.00.41.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:41:58 -0800 (PST)
From: Thanh Nguyen <thanhnguyxntester@gmail.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Thanh Nguyen <thanhnguyxntester@gmail.com>,
	syzbot+58beac388fb46ea52592@syzkaller.appspotmail.com
Subject: [PATCH] md: flush running sync_work in stop_sync_thread()
Date: Tue,  1 Dec 2026 03:41:49 -0500
Message-ID: <20261201084150.1120-1-thanhnguyxntester@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

In md_start_sync() on the not_running path, MD_RECOVERY_RUNNING is
cleared before calling mddev_unlock(mddev). After mddev_unlock()
releases reconfig_mutex, both mddev_unlock() and the remainder of
md_start_sync() continue dereferencing mddev (e.g., mddev->thread,
mddev->sb_wait, __mddev_resume(), and mddev->sysfs_action).

Meanwhile, stop_sync_thread() fails to wait for a running
mddev->sync_work in two ways:
1. If MD_RECOVERY_RUNNING is already cleared, stop_sync_thread() returns
   immediately without flushing mddev->sync_work.
2. Even when MD_RECOVERY_RUNNING is still set, it checks
   work_pending(&mddev->sync_work), which returns false once a worker
   has dequeued and started executing md_start_sync().

As a result, do_md_stop() can finish stopping and cleaning the array and
allow mddev_put() -> mddev_delayed_delete() -> mddev_free() to kfree()
mddev while md_start_sync() is still executing inside mddev_unlock(),
causing a slab-use-after-free.

Use work_busy(&mddev->sync_work) instead of work_pending(), and also
flush mddev->sync_work when MD_RECOVERY_RUNNING is already cleared so
stop_sync_thread() does not return while md_start_sync() is still
running.

Fixes: db5e653d7c9f ("md: delay choosing sync action to md_start_sync()")
Reported-by: syzbot+58beac388fb46ea52592@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=58beac388fb46ea52592
Cc: stable@vger.kernel.org
Signed-off-by: Thanh Nguyen <thanhnguyxntester@gmail.com>
---
 drivers/md/md.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a..81c6318d1 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -5200,8 +5200,14 @@ static void stop_sync_thread(struct mddev *mddev, bool locked)
 	int sync_seq = atomic_read(&mddev->sync_seq);
 
 	if (!test_bit(MD_RECOVERY_RUNNING, &mddev->recovery)) {
-		if (!locked)
+		if (work_busy(&mddev->sync_work)) {
 			mddev_unlock(mddev);
+			flush_work(&mddev->sync_work);
+			if (locked)
+				mddev_lock_nointr(mddev);
+		} else if (!locked) {
+			mddev_unlock(mddev);
+		}
 		return;
 	}
 
@@ -5213,7 +5219,7 @@ static void stop_sync_thread(struct mddev *mddev, bool locked)
 	 * never happen
 	 */
 	md_wakeup_thread_directly(&mddev->sync_thread);
-	if (work_pending(&mddev->sync_work))
+	if (work_busy(&mddev->sync_work))
 		flush_work(&mddev->sync_work);
 
 	wait_event(resync_wait,
-- 
2.56.1

