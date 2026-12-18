Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568527;
	b=R8yM/6rAHqxKu05pmUPWM+n8qe+YEM0HrQJascJiWt7fj4LTXfwn2UbSSlKCHAFfWb7S
	 VvcwsCehy4ABFQ/8KPyuW3uT+y7CP0wBVQVMGujetDqbka/WO4QkB7U/N5CKkCvwOId74
	 I2fd2pcvLKW/5FQ3Tlw3eT7wWIXsc1rxnsBIWhfbT5Ww8yYTdF4Erb6HvQYhfMywIfwri
	 5tzN06DRCmgLsa2bu3JJ+WXLdWnfZkOMuo5H8WYa5XmnzZpggFp3HuLBsfftP5loKF6J6
	 veF5XvphErDvWbBPhrxXqSuWoqR7WRNvGonF2UwF+VJerZXJkCyY7ajBg6CozdeEJ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BqL++0ihKjRzbL/l+604DxU7m/7e9GzdNJV/TPpVBBE=;
	b=t0vexfRX7mBfIp59NhfxFGz+TdnkvtRNkg3oAMYR2vX33DjZ98D7HuLFMGvQqsKFRaYI
	 NX8p4qLbJ3pLmqHxbwvYJFCcBLmDt8oh92xCtXLuaHgjlYMbFoPHyBPyM71PuJx1zZAAJ
	 8HYbFVzkZpDXT4vL/BoOPuTDNMBFNT8yarcfo+x3waHJNLHaGFloPTQKwId2pL9YWPvGG
	 llGqCo8p9eQwba7V/wI4M3x80Clk1GOuRPpXmzSijvIIfcvifDO9BOdvip42AfJ9GEwz/
	 Po5jckBh5jO7AS2UOnzsoAs4H/HW4bqKcOAanZiCt3iO+BeaJ8+Aqd8np3FxhEkOfGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrDkCSLF;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B9E606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B9E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrDkCSLF
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-46556b9e02cso246588fac.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568526; x=1798173326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BqL++0ihKjRzbL/l+604DxU7m/7e9GzdNJV/TPpVBBE=;
        b=BrDkCSLF4wjsA8REXQvCpKtc+SdVyFWF1XdqFzvyG/LRaSD5ysVd/2gFJbvLOryWt2
         i8s9g1OApyfyI6Kw1GaaFzTNH+hruIewU4C6mINCMIoy0Z1d71KkrFD74BlzTc/rFHVj
         0ofWpLbLdfuEP+sb1m6ogz32F87FCBMPyzSTo4tSccSBd/aR2BcDPfdllkqMr7TmDTyw
         Xz3+KSJ9jwjH21PqBe8yq11kaBeS5M4kIRfk719lh4z+dGRHy0hknSm8WAShNh8lUMKi
         JXIUMR+VWxhhsffo+KdFK0V0PxuwUtl+Cusp8Rx51bZIPprVpXmYwXh9fP31V6MbGKUm
         Hy3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568526; x=1798173326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BqL++0ihKjRzbL/l+604DxU7m/7e9GzdNJV/TPpVBBE=;
        b=oAihbZogrPlA550ix54tfUdBXkuc5PrOPazc2l7WsFPgRcu3mb5OtkvCZrQUSz8dia
         F+pTBCfCM5cgjMFF3NpqEfzx8r1WB3fWF1hx0Fom0Cw6bW9M9xUT7ej/pbvRr4aP6+g5
         nc8NXNPi2CyqGIzXBvCINWcUq6eRO2oufimYMvyXg+6L52qXvY5G4u7dSGo7+Q2Mgdah
         pp6rbyDdcQi1+bvawGnkHNaf8N1YgPr+TIfjEU/cj707nTWMc08MA9xbbDXqNWPCW7qF
         kBmEVtKu3pnkipZuf+4AEKsg63ZS6c2jtBQL583rNUCcghAUt5S19JCZd15X3l1f5sql
         +EjQ==
X-Forwarded-Encrypted: i=1; AL+hErEAlrsGHJIgXjNvivlYsWwPIzFgf1Aq+mUZmDV6p1NE3dgzhfJOSoSdrYn0dQ4yr09ayYoh+f4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIG0adNQBcxff7KVM6PkjSHVIlER+PxRYG1DJKglkUdyzLssao
	ZeZRPTN0qfpzkxBuL7Mw9yCutmMIBcXEb2zJoQq1M7yvupr3+G4XFxUD
X-Gm-Gg: AZFdTZfH0l5UWtMEfP/GtA7egQl4DJ5Opt/FFk6n/lRD18Q5E/JIhjEcbg0f067AG4V
	X4AEEbS9MJUPZ0tOtdeLs7PqZcQZQbi1qlkmJgvFBv4FLu6IkdQkC/ObuvzdRm0V/lRVRvN7MNR
	fgvFO1JnrD8uug28qOW23twHa2G0ADrOERGjO6Qy04uvh1Qr8zJXx8Zqt7OpNlYgJHKOVkn193b
	or7ivRede/8J4qyDjxpdEC5OtoCX55K+Ki569XVvngA/o6kW+qu5fYRptWSp+hjbDw6Gv4SYhyE
	ngOBsuKNv7qlPpyDzDJlcbTP7qrHahjNWKyPKRPgrdZsJ60Tuc1oq2t/p2QXyFKK/JkZdC1Vakt
	mbBkVmBukMnW+7wPHzZcNkCeDDFJ7+DayaInF9CGP2yRkTaAn3+Af7zf1BKRTU/TvRMKRdrNcI/
	Br4zZFaTAM35WTkmbNKEJclwx4ol6qMaVohGL4t18TWT/4ygBSRh7OzXtBh7Y0zaUhIcQ+2SSum
	rWAA5PVJnaN4i7vQKclOkpE77bH60r7TZGKJHfcfh81QKQEzBzktH5qdVRMz1gVRFycFzbzYPdh
	kPtpb7ND5G/p9WzQZ+mrNcCyF6AWC38JRW4uZtowSwj8iBZM4FvaurrYVfNNP7LG6hLiXpX53tE
	2GXsszsZ35antwqwN0tPSi7JihbDnJIU1ykN1HspxOI6mC6UqwdBqio/scHq5QifDPWG5ZYicse
	J9rziNsbxxYbJWp05/TXjhwYhr12dFno7MKblJq+M=
X-Received: by 2002:a05:6871:3309:b0:4a6:d645:94a9 with SMTP id 586e51a60fabf-50c875104e3mr2612003fac.4.1797568525696;
        Thu, 17 Dec 2026 20:35:25 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1732csm9485476fac.6.2026.12.17.20.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:35:25 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH 1/6] ublk: pin ublk char device over the quiesce cancel
Date: Fri, 18 Dec 2026 05:35:06 +0100
Message-ID: <7df73023fbc3e86d76956cbc45a2e1db19f83de6.1797567835.git.tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797567835.git.tom.leiming@gmail.com>
References: <cover.1797567835.git.tom.leiming@gmail.com>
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

UBLK_U_CMD_QUIESCE_DEV cancels the io commands after dropping
ub->mutex, and nothing ties the cancel to the ublk server it is meant
for:

- on a device which isn't live, it returns 0 and still cancels. During
  user recovery that takes the FETCH commands of the new ublk server
  without setting ->canceling, so END_USER_RECOVERY goes on, and the
  next request for such a tag dereferences the NULL io->cmd in
  ublk_queue_cmd().

- after the unlock, ublk server may exit and a new one may attach
  before the cancel runs, with the same result.

Do as ublk_stop_dev() does: hold a reference of ublk char device,
taken under ub->mutex, over the cancel. Its release can't run, so no
new ublk server can attach. Cancel nothing if the device isn't open:
each command holds a reference of the file, so none is left.

Fixes: b465ae7b2524 ("ublk: add feature UBLK_F_QUIESCE")
Cc: stable@vger.kernel.org
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 61a5b69d1910..f974b23d05a6 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -5488,6 +5488,7 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 {
 	/* zero means wait forever */
 	u64 timeout_ms = header->data[0];
+	struct file *file = NULL;
 	struct gendisk *disk;
 	int ret = -ENODEV;
 
@@ -5516,15 +5517,23 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 	if (!timeout_ms)
 		timeout_ms = UINT_MAX;
 	ret = ublk_wait_for_idle_io(ub, timeout_ms);
+	/* no release, so no new ublk server, until the cancel is done */
+	if (!ret)
+		file = ublk_get_ch_file(ub);
 
 put_disk:
 	ublk_put_disk(disk);
 unlock:
 	mutex_unlock(&ub->mutex);
 
-	/* Cancel pending uring_cmd */
-	if (!ret)
+	/*
+	 * Cancel pending uring_cmd, without ub->mutex: see ublk_stop_dev().
+	 * No ublk char device means no server, and nothing to cancel.
+	 */
+	if (file) {
 		ublk_cancel_dev(ub);
+		fput(file);
+	}
 	return ret;
 }
 
-- 
2.56.1

