Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466068;
	b=Ierdo80YL4zf5010dB0j9KXw++tsLYB+31RfAauCe7Ojx8A3BSUjEvyirywSjYqygP8w
	 F2vTxf7MWNSqSJJ1jBM+nBZaM4+r1EHUYoQLOaN+xXUCx4EH9bv+6kWcOJWMUYEWOcRtH
	 0FxOyrYQOtwbw9w5yXAn64rXJkypHhodsvWRldC+Fl+QP1l5QhTt8QIwKnI9t0y/N5G4k
	 0yqwEeI1Q+BlSZGI/Qb7yPsyjVLt8XGM45IDUKvrEftXkua3lhtwfFntM/p2gTaPAqM3n
	 azmwk+ZYOeAbR93dlQhphhzQShR7gfxSTdMdir/s89ZzZCXCuD7v1YVAKnHQCxGATuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ue6T+TXhmEux1A1rn1Co1bupJ/7+TYeQsfgZIJ/YJY4=;
	b=r4wQr+CO7hvAVSynkAB6y7VLl4Tno61AUZ1v4pAx5q0ufD8szeVomdV0j/Y1DuKtDpCg
	 tFiRrHkYQtjerOIii3Id9M7IbSXDbsOgKiTnSm7H8TZziyD7Z3b1bEv2rKnkfPcUKwLH9
	 +zHApokxbj7g8nQdKFIzyCi/2wcOoAUD8QGTMYh3kHbjnJ8juV6ROd7UtlNYpaKsa8LVB
	 JYr2hwfB06sHc8oWADFxd78QaEE47tL0KuxxnaXCPwYHK9HkwAJ6CmaQSOA1xKkwak1V7
	 hm+8NdBQG2K7k7v2Z91wlJEjhy3oE1HskmiqoLhQKwm/G1/aIxvLq006v6mL8FxHqGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfrmeqU1;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A36606A683
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A36606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfrmeqU1
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-586dfbe4e2fso2954278b6e.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466067; x=1799070867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ue6T+TXhmEux1A1rn1Co1bupJ/7+TYeQsfgZIJ/YJY4=;
        b=WfrmeqU1p6xsl3bab6Rl5KjtwA+M1NK/LVd6MbOfswOX97IZPwp3LGS7EmbGK/l+F2
         Y+UROBXi10hvUzq4kc4PIXE0tSZfu+M2vavGCA0oyCp/QcoLKIF6P8rYKqZOymWo4vJF
         Z0VyKZSQlM75z5bD+ivgkCqjZmMwAjdQk9ONEXEHF+XMyognHUvV9o2zndQSekVbTT3R
         t/JACnmlM5Y9XSg2s2iby5Azd1tIzMeRnG9gSc3l6Do6osA7UCXM/5YYoey6esPChtg0
         Xxi3FyAw52iyJY0UlpSDY4d/St+LgVAKxaCmbeE54E/9NXFTOWJfo9knLFBoWg/00TcD
         d78g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466067; x=1799070867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ue6T+TXhmEux1A1rn1Co1bupJ/7+TYeQsfgZIJ/YJY4=;
        b=DCy6U4hnFKdq9cc+H0GNhiMYRY3/07IDIucxnZpUIQRYzLAI/ERtmEqKN5na7XXq+d
         V/xI5vmXU2t3AU059ZT76Dz8IsqdsOa0jZ/8F1nCcu4ZzQM+W82KUvddYb3Rrlo77IM8
         2kFjeqr+1cNFLWFfXkV1p6Bhbtyl5DsOH5MZEJTCc3fcm0Mj1Dp9cFJoGA1EA2/UcCn7
         d3WobTzfVGBAdPY4Oba+YUJUfMHgypx9D5ygeT0PWyIqYje7kPwmRE5uHSEVlo9yobc6
         Cg4niwODoXquz0RXJ9MPCLYEt1Q0DPRekcvDw0DN8/jmKcjECMHxCI+Jq7slE6+ImbGO
         xBbg==
X-Gm-Message-State: AB4q+uGF7plOgaLaCgxxbIqRvQ0QHg+ZTBvN3JQzfIrXC7SJ5pYTQG+f
	SmxtRNaGmsXeQ9x5BIKuh1JlesIUvnvPUujJ2gB/jzpJ9uW93ab0iQfHzdTJxSrLQsY=
X-Gm-Gg: AZFdTZeMbIGREmc+1DDBCOiZiraynt+1ewBgcVvKgrw65umN/zAhaH6fT2cq6s8omWd
	Q1aJcXkf2jfz/U1MQTkcL61UsTh05jJKidYQTBYQSdFSVD8JX6JBAVM90870Cd94nzRwppem1dK
	0103iGQfk+2UrHMfTY122+SC+b5fqeUjguUiJrQYBB3czl2OcVx8F8UlQAqShV/HSu2TquYr8tw
	CxtoV9nBHcB/oQnsadZhPNrJjeNyXsBDW9uFWlkZcciRLmm+4HJost4NzvHI+W7TmbmfyPloSOY
	FHRjhDWcydWxfqrpAVmJkAgMzjs5VG5Qj9uwi1gFO8d7+QQv+UejiRntoglAUBOWTdtat76Gstb
	PkQVP6Edj0wXrlsfiGYKYqYH6dMNFAGgigjY0D/arwr/Ai4GK9BLygbxVtlgxiDhlnPxehTcDuF
	xvMf6o0R/uZc/sJrwEExqdsoJTG3mJBOK+4Qr8wR8RisCVn66qzKWCcOMEAJogc9eNyE5nhwjxI
	OQ+Gl5MYeKUxtnHJTahrTLsmD39bdr2IKD5Iw7bYG/n4ilcOVpWrtp5RDk7E1wfmy6a3Rh+I7vJ
	NiJs3LSZkKp85Ud8BoPwZ4DwAyn2Ie0BX3qaQOVD63dNA57njKCf67C+V24qr38srjjpRmCMXuf
	Yrw1yx7wwC3SKreChSxZJw+5LD1iv5PD8usAWX0/2HtA0l78uBXWeBF6OdQl+h95eBKkJJuH2g6
	Z9fjcsmgXmmnZWXx+eNhl4Wd8hFbOF4r8YRDm3HOE=
X-Received: by 2002:a05:6808:538d:b0:587:322c:e3ea with SMTP id 5614622812f47-5899d7b2028mr14808147b6e.13.1798466066662;
        Mon, 28 Dec 2026 05:54:26 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:26 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Josef Bacik <josef@toxicpanda.com>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 10/15] ublk: refuse to go live after an io command was canceled
Date: Mon, 28 Dec 2026 21:53:18 +0800
Message-ID: <20261228135323.3014430-11-tom.leiming@gmail.com>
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

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit 7bf71ecab1c225d4f7d0717ec482638a03527be2 ]

Since commit "ublk: keep a canceled FETCH round canceling until the
server is gone", a device whose FETCH round saw a cancel keeps its
queues canceling until the server goes away, but START_DEV and
END_USER_RECOVERY still bring it up. Without UBLK_F_USER_RECOVERY, or
with UBLK_F_USER_RECOVERY_FAIL_IO, every request of the new disk fails.
With UBLK_F_USER_RECOVERY, requests are requeued and never kicked: after
START_DEV the partition scan hangs under disk->open_mutex, and after
END_USER_RECOVERY every read parks while the command returned 0. The
server cannot fetch the canceled commands again, so the device can't
serve I/O until it restarts anyway.

Return -EBUSY from START_DEV and END_USER_RECOVERY while ub->canceling
is set. In ublk_ctrl_start_dev() check it and publish ub->ub_disk in one
cancel_mutex section, and have ublk_start_cancel() read the disk in its
cancel_mutex section. Today ublk_start_cancel() samples the disk before
taking the mutex, so a server dying during its own START_DEV can mark
the queues without quiescing a disk START_DEV published in between, with
its first I/O past the canceling check. Now either START_DEV sees the
cancel, or the cancel sees the disk and quiesces it before marking. The
END_USER_RECOVERY check is best effort: the disk exists there, and a
cancel after it is the ordinary death of the new server, which
ublk_start_cancel() handles by quiescing and marking.

[ Ming: 6.12.y has no cancel_mutex or ub->canceling: check the flag of
  every queue, and publish the disk under ub->lock, which
  ublk_abort_requests() already takes to read the disk and mark the queue.
  In the documentation, a device which START_DEV refused has to be
  deleted, because 6.12.y does not reset the queues when /dev/ublkc* is
  closed. ]

Assisted-by: LLM
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20261011063555.1142277-9-tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 Documentation/block/ublk.rst |  9 +++++++--
 drivers/block/ublk_drv.c     | 34 +++++++++++++++++++++++++++++++++-
 2 files changed, 40 insertions(+), 3 deletions(-)

diff --git a/Documentation/block/ublk.rst b/Documentation/block/ublk.rst
index ff74b3ec4a98..ba4b3dc11cc1 100644
--- a/Documentation/block/ublk.rst
+++ b/Documentation/block/ublk.rst
@@ -118,7 +118,10 @@ managing and controlling ublk devices with help of several control commands:
   After the server prepares userspace resources (such as creating per-queue
   pthread & io_uring for handling ublk IO), this command is sent to the
   driver for allocating & exposing ``/dev/ublkb*``. Parameters set via
-  ``UBLK_CMD_SET_PARAMS`` are applied for creating the device.
+  ``UBLK_CMD_SET_PARAMS`` are applied for creating the device. Once all
+  queues are ready, the command fails with ``-EBUSY`` if an I/O command
+  fetched by the server was canceled, because its io_uring is gone. The
+  server can't fetch it again, and the device has to be deleted.
 
 - ``UBLK_CMD_STOP_DEV``
 
@@ -195,7 +198,9 @@ managing and controlling ublk devices with help of several control commands:
   command is accepted after ublk device is quiesced and a new process has
   opened ``/dev/ublkc*`` and get all ublk queues be ready. When this command
   returns, ublk device is unquiesced and new I/O requests are passed to the
-  new process.
+  new process. It fails with ``-EBUSY`` if an I/O command of the new
+  process was canceled already. The recovery can be started over once the
+  new process has exited.
 
 - user recovery feature description
 
diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index b4c558479948..d78541104f91 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -2441,6 +2441,16 @@ static struct ublk_device *ublk_get_device_from_id(int idx)
 	return ub;
 }
 
+static bool ublk_dev_canceling(struct ublk_device *ub)
+{
+	int i;
+
+	for (i = 0; i < ub->dev_info.nr_hw_queues; i++)
+		if (ublk_get_queue(ub, i)->canceling)
+			return true;
+	return false;
+}
+
 static int ublk_ctrl_start_dev(struct ublk_device *ub, struct io_uring_cmd *cmd)
 {
 	const struct ublksrv_ctrl_cmd *header = io_uring_sqe_cmd(cmd->sqe);
@@ -2459,6 +2469,7 @@ static int ublk_ctrl_start_dev(struct ublk_device *ub, struct io_uring_cmd *cmd)
 		.dma_alignment		= 3,
 	};
 	struct gendisk *disk;
+	bool canceled;
 	int ret = -EINVAL;
 
 	if (ublksrv_pid <= 0)
@@ -2516,8 +2527,23 @@ static int ublk_ctrl_start_dev(struct ublk_device *ub, struct io_uring_cmd *cmd)
 	disk->fops = &ub_fops;
 	disk->private_data = ub;
 
+	/*
+	 * A canceled command can't be fetched again, don't bring up a disk
+	 * over it.  Check and publish the disk in one ub->lock section:
+	 * either this sees ->canceling, or ublk_abort_requests() sees the
+	 * disk and quiesces it before marking the queue.
+	 */
+	spin_lock(&ub->lock);
+	canceled = ublk_dev_canceling(ub);
+	if (!canceled)
+		ub->ub_disk = disk;
+	spin_unlock(&ub->lock);
+	if (canceled) {
+		put_disk(disk);
+		ret = -EBUSY;
+		goto out_unlock;
+	}
 	ub->dev_info.ublksrv_pid = ublksrv_pid;
-	ub->ub_disk = disk;
 
 	ublk_apply_params(ub);
 
@@ -3050,6 +3076,12 @@ static int ublk_ctrl_end_recovery(struct ublk_device *ub,
 		ret = -EBUSY;
 		goto out_unlock;
 	}
+
+	/* as in ublk_ctrl_start_dev(), but best effort: the disk exists here */
+	if (ublk_dev_canceling(ub)) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
 	ub->dev_info.ublksrv_pid = ublksrv_pid;
 	pr_devel("%s: new ublksrv_pid %d, dev id %d\n",
 			__func__, ublksrv_pid, header->dev_id);
-- 
2.56.1

