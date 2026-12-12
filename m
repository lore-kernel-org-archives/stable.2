Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048175;
	b=og+MG+YRVAtnyQ1oN18fevnJmBi5/jpMGWRzI4on+XSlCnu1CA6q3lB0zh/XXafVR+EA
	 Yi93w4EVvloh2iH7meV46RHNLebjlz7o2cR7k6aReat4KBnxy933yY14cBKTUnj23Xffd
	 YzgGrv3wMpm4oNuWP8igA7qSRd/c1ei5GW/HGgu6AhaUQO8nlhKLv69n4LzvWS2qns1j3
	 1wMLW9x4F8XQHRSxSd4hVPp/+Aqw040M4fb0upITf86wvedTH04Bh5MFIYJCIbckeXwo6
	 WItJQdmBGUYD4wPmEgxRgfmc5/IF3RGXSa0sU4Fv+3wk7m0O/dyQX+NYIEMBsIEX82A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048175;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=SrOfeiKe2/2bbKLHwMnPTlmI4oscwSTxXfL7vB3BSgo=;
	b=4+RJsnQxnWP/o9ynmUP8/+J6mmd9AJcM6frx+cLoWbJSOUZSqTVZEA8fEnPh7OfShNT/
	 TGIwMjLvFrGNWD+z9CANhDM8BnEmSZjAZjMSz+cl7Yfor8MprmvSy//YyQN+EvCCd9lKb
	 vbDhCUkXn6dp+AQyAySfhLe17p1mCIk3ulkUs39Tqf2bUnRLuiH9n9MxfFhUQHwYgmp/T
	 mQUwRCkHfL80eev0xI3qYieDGw237A7LJ1G94BklVoxRwc2EooPEg4rf/KHqM/xCz2kLF
	 8DV7xyW1zzIS6X+CuGRpxwlZjI7sivihaURbi2irkjiUT8CESIa7eagKG/9l1uB1E6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aXN0r6aj;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C3D606A31A;
	Sat, 12 Dec 2026 04:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aXN0r6aj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Sr
	OfeiKe2/2bbKLHwMnPTlmI4oscwSTxXfL7vB3BSgo=; b=aXN0r6ajIsgLXvefhb
	I2esjHM2yMqYH6eG7fT7PIvWVTC5Z79PFQJHVjV4pSi7wV6p/qE7fUicNNKisFuf
	EE7kE6MvkK8xoMIoIULpA+jveiPChswfCvFk3ucP6BVNL9kYkAOx/JOGuod71CKP
	PGqtOBgdoOB/+U3N/E3Gzyyv8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3PyVbxxxrzVuHOA--.58377S2;
	Sat, 12 Dec 2026 12:02:36 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath6kl@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: ath6kl: prevent hb_timer re-arm after ath6kl_recovery_cleanup()
Date: Sat, 12 Dec 2026 12:02:35 +0800
Message-ID: <20261212040235.44434-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3PyVbxxxrzVuHOA--.58377S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tryxtFy7ZrWxurW8JFy8uFg_yoW8Zw1rpr
	s3tasFgryvqF40v3ZrXF4rZFWUAasrJry3ur1UuwnxZrs3tr1rZFyDGFy5XFyDJF40va1I
	9r4vqrW3Arn5WaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j9R6wUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hzqO2scx1zJCAAA3O

In ath6kl_recovery_cleanup(), timer_delete_sync(&ar->fw_recovery.hb_timer)
is called before cancel_work_sync(&ar->fw_recovery.recovery_work).
However, ath6kl_recovery_work() unconditionally calls mod_timer() on
hb_timer at the end of recovery without checking RECOVERY_CLEANUP. If
recovery_work is running during cleanup, it re-arms hb_timer after
timer_delete_sync() has already returned, leaving a live timer that can
fire after the device is freed or suspended.

Check RECOVERY_CLEANUP before re-arming hb_timer in ath6kl_recovery_work(),
and delete hb_timer again after cancel_work_sync() to cover any worker
that passed the check before RECOVERY_CLEANUP was set.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 9233299394de ("ath6kl: Add support to detect fw error through heart beat")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/net/wireless/ath/ath6kl/recovery.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath6kl/recovery.c b/drivers/net/wireless/ath/ath6kl/recovery.c
index 43186c193..105362ce5 100644
--- a/drivers/net/wireless/ath/ath6kl/recovery.c
+++ b/drivers/net/wireless/ath/ath6kl/recovery.c
@@ -34,7 +34,7 @@ static void ath6kl_recovery_work(struct work_struct *work)
 
 	ar->fw_recovery.err_reason = 0;
 
-	if (ar->fw_recovery.hb_poll)
+	if (ar->fw_recovery.hb_poll && !test_bit(RECOVERY_CLEANUP, &ar->flag))
 		mod_timer(&ar->fw_recovery.hb_timer, jiffies +
 			  msecs_to_jiffies(ar->fw_recovery.hb_poll));
 }
@@ -121,6 +121,7 @@ void ath6kl_recovery_cleanup(struct ath6kl *ar)
 
 	timer_delete_sync(&ar->fw_recovery.hb_timer);
 	cancel_work_sync(&ar->fw_recovery.recovery_work);
+	timer_delete_sync(&ar->fw_recovery.hb_timer);
 }
 
 void ath6kl_recovery_suspend(struct ath6kl *ar)

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

