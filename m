Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272260;
	b=GXHee5Rax0IJ6zZfYrvkJ4HFxC0E+TEIr/mFeUsSHa/P7q1ChNrqmluvG9fYKjFW7pJS
	 MPl+zWKefjiWnIxqXEVZ3Ir7fRrhVFLqWR2o2I7BV6klHHXtnifemyTc4jdd0QMG/g7BU
	 oTPfJ7lJ1gc98S8Z/nD2ZK+tU42LmYTn1Opmw9+PD/AvUUnI8FbiugsQS/c3syHmz+sjI
	 hOqJ6r3z4pkgp1J+0xdHzhRiJ00mYmB/xaEMV6H2UOAgCtnUdw4L+tEx3mZq8A/7hDdM1
	 JGob4XTO2DdIzrWaNZCgYVKoDNx8gW4h59gzlYSDt7zbDvXb1AqfsdNTqJYax4dCTUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PqTkwIuCn3HNZSf6xi5F8jvN6lxlu8XRbQvmflmplqI=;
	b=kKengveOqB7WDQNfxEnyZmKoXeDJDVowy2EVTRFME6SjHASBZMjvR9qTuwmhxvNyc95e
	 uQALQj+h3JhwwAlxXmJZz9GBCrLERJFIU92t35/XiTnxgMajZP5B6zZ8TazyhbMsnPO+8
	 5voVyC714dNQlyPrCXLtOmN2BuCzt2ccD1N6wrfRoDxiYrr7sje0E2jD9as+mnRD7+W+B
	 OxL1sPFRASAbKyuNeNH5mQRmsLQHAfCgpuS9LX3I335w6ZfcnkDXBRfpPrYipc4uM208m
	 GQn0uhE+NqR8HdLHnSZCUGCJJnQgglnlWiDmI+dRIQ4loSQTeBrnIMAA/XNR/5DtTpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dlMRTE4x;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA0B606A327
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 08:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA0B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dlMRTE4x
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso4443227a12.2
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 00:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798272258; x=1798877058; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PqTkwIuCn3HNZSf6xi5F8jvN6lxlu8XRbQvmflmplqI=;
        b=dlMRTE4xLAtsqa2ArSYL2lE9mpNI/97Eyw9e4jHcv/lA1n3NAj9U7yLhlQk/bDe5Ki
         herxkocYNWeo9VUzcKGUX3L7kiuZm8VMtO5m/J9rwjsAAMPURsd9wi7q3MNtoP9f1ANM
         +/C1lkrs5ojBrc273iKpvXDmZqKsKfonkgfLAS3Zoat8qtXDuk3VfvMwyKpPhBbqH5F9
         rv22CRAOJpMKHqCmV/qlU8bh+nPa6XU57ZtHqI9J0JNO5hAMOLp5XH4fcW3ne+g23dtl
         E5kfrDfgBsLEQtBjcYpTnlHegM1ZSUGKcwVs/9rle6fB2kBfmnhjSaRsDtDAgK1yZpCP
         ohyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272258; x=1798877058;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PqTkwIuCn3HNZSf6xi5F8jvN6lxlu8XRbQvmflmplqI=;
        b=CZBKZydiJeL8HRSbFUThOMkvvBEr9ZD05t57VYvrmk+n4/9YAzpGfhJAjXQvfOkzRe
         cP+nE4xd6DsZM1pmkQkUOmOEZtRdR0RQY+XQnBBXtSAxSz0zMlCIJz6Sg7r5UQV56Cen
         8XgFAGY045jyMLG0KDd6HW8Lzd3oCbyQmzPXiBWbpKky2swnbJ8A/UmaGLVnQsdmYpTW
         FgZVnk4utRL9f9sZRA0CGmeoDVTIWQavG7rzHV9wjsFOtPe6IQveo77NedpqvjWUSi+W
         RCM43xlZYzYx4JDxjZ7u98qK/zcvdn0bhVfMz7oX6zoyHBqbFaB/oaqOFlBOAzF4QZ7e
         0q2w==
X-Forwarded-Encrypted: i=1; AL+hErFttjhQxnbLViJQL955KZUq6zOkOY3xgWTIyZay6e3IHn1AYdf4PZ9SZUIdGjJaQBcMEp20cGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDf6oB+qlkWQXEm4X0+yhCFy8m/DZa1UqdWjkayf9JnWYIk0Mv
	OwhqVvegcZm+Mc5BlGTbSS4UVWsutH11Fh5JXMS4NXZizWe8/AQbu5qYsOc9CeOvVfM=
X-Gm-Gg: AZFdTZdIZihBnRg+qJMsMIwxGo7GQjismsKW9so4HgaUwIBzoGNMJGBjFn1cd2n6R9g
	f72u6RlYTzSEsSztLgBdZqSAQEIRCJ4r4qY1qDYfBlNQhyrfDTZ0qLXf+jVquOFyRv0aH6f0wSc
	XXU/H0Zx1+v8SAJJFoHd0J/I1+pavCxKjlod+Ox7rwscC2cm2UbNMj9N5tkG8ktbqG4Tw0XZo+v
	fHizOKVj7aB8+M9EU4pfcS5Sgpm+4smt8ryax/+uvF8Bg8X3FWrzFO0bRjlFZaO6f3L3nq3U0YP
	y0C1pRhwbmQjT/sCiLqCYuf907b2JmlnXGwdSh5RayrqT6xzhSsPot7WdWTUs2VsOiAQWQwO+ln
	qjMZ0kUhye12qLxyBxTqDBsv/XvwTiaomKvs12AqLZ7LnisFTrmf2Usrq2f8XsXZJEUqzLLRlMy
	ShyKltMw4Ox9goKVvv3c8BDE6dPRycItet/Ck5s76FWvpAt8+psxFhONoJcCfiSAKoorGfEfflZ
	xbfjURMl6MUOk1Sr3dUAIutsky96QkesCUDGOKEe6PV5FWi2SosDg6w8Ongwihg/HW79yVs8ydB
	7TEn633QSa/W8onT9Grlc5pYAQ4UOjZnCy9I4b+3xBUdRT/+n5ajHJPJTAC4R7eHTgz2tasTkXt
	zdg8le0iDTVYupa5F/x8X9ToKFNvx/VPwOkessvc=
X-Received: by 2002:a05:6402:510e:b0:6d2:bbaa:a773 with SMTP id 4fb4d7f45d1cf-6d2ff20bd8emr7060977a12.7.1798272258318;
        Sat, 26 Dec 2026 00:04:18 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm4175178a12.4.2026.12.26.00.04.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:04:17 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:04:11 +0000
Subject: [PATCH 1/4] scsi: ufs: core: hold host_lock for active_uic_cmd
 write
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
Message-Id: <20261226-b4-ufs-core-fixes-v1-1-489c59519a1e@linaro.org>
References: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
In-Reply-To: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>, 
 Chanwoo Lee <cw9316.lee@samsung.com>, Dolev Raviv <draviv@codeaurora.org>, 
 Sahitya Tummala <quic_stummala@quicinc.com>, 
 Stanley Chu <stanley.chu@mediatek.com>, Can Guo <quic_cang@quicinc.com>, 
 "Bao D. Nguyen" <quic_nguyenb@quicinc.com>
Cc: linux-scsi@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Concurrent interrupt and clock-gating readers race with the unlocked
store to hba->active_uic_cmd and can observe the pointer before writes
to uic_cmd are visible.

Commit 2d3f59cf868b ("scsi: ufs: core: Move __ufshcd_send_uic_cmd()
outside host_lock") dropped host_lock around __ufshcd_send_uic_cmd()
assuming uic_cmd_mutex suffices.

However, interrupt handlers (ufshcd_uic_cmd_compl() and
ufshcd_update_uic_error()) and clock-gating readers (ufshcd_gate_work()
and __ufshcd_release()) hold host_lock without uic_cmd_mutex, while the
clearing paths (ufshcd_wait_for_uic_cmd() and ufshcd_uic_pwr_ctrl())
hold both uic_cmd_mutex and host_lock.

Take hba->host->host_lock around the WARN_ON() check and assignment of
hba->active_uic_cmd in ufshcd_dispatch_uic_cmd() before writing the UIC
command registers.

Fixes: 2d3f59cf868b ("scsi: ufs: core: Move __ufshcd_send_uic_cmd() outside host_lock")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index ff3a2bc49d86..fa7f0fcd327c 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -16,6 +16,7 @@
 #include <linux/bitfield.h>
 #include <linux/blk-pm.h>
 #include <linux/blkdev.h>
+#include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/hex.h>
@@ -2604,10 +2605,12 @@ ufshcd_dispatch_uic_cmd(struct ufs_hba *hba, struct uic_command *uic_cmd)
 {
 	lockdep_assert_held(&hba->uic_cmd_mutex);
 
-	WARN_ON(hba->active_uic_cmd);
 	WARN_ON_ONCE(uic_cmd->argument2 & MASK_UIC_COMMAND_RESULT);
 
-	hba->active_uic_cmd = uic_cmd;
+	scoped_guard(spinlock_irqsave, &hba->host->host_lock) {
+		WARN_ON(hba->active_uic_cmd);
+		hba->active_uic_cmd = uic_cmd;
+	}
 
 	/* Write Args */
 	ufshcd_writel(hba, uic_cmd->argument1, REG_UIC_COMMAND_ARG_1);

-- 
2.98.0.rc2.307.g244b56dba8-goog

