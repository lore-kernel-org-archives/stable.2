Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248389;
	b=0oQzoE01sg4Ft0GSVZOe/Y0+/V5a0sjYA/5e6V9pvztzvdYeMOQVl2BiLau9W08vKRK7
	 BA/MwARxevDMM7qnIPnmw4+y5Oz6rwlwjZ1d+mkdtbg8SkNp1MNbLjM86wf3ZFTmJxsuK
	 des/KDeW9RIj2pZjgHbNIq4qiMKGxJgSI9edkRMdf8eDhhtDI+zQp6JN2LhDu38uSOMUp
	 XvuzPGwq9i5rvsDO2hvZZhnDIwSeNJby8AjiUMnO6Z2D/Db1IV/7MlMDwEh2Vabuh/VcL
	 L7pfscANOmOqEwotEB+tp4UUaRTwLzbnkkmIbJ0b1bUuQC3LoWYQgqJ+cdmZbZbYaKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RRQXgRAon/lntCEvy5oN7L4zmK4GzbQdHtcj6sN3qHQ=;
	b=1g5Z7cnHnSmEyR7pETc+YFwgZX3lMdVHLhEDGcn4co0MpaUp3/c194NTQT+BNgUMU3eg
	 6Fvy+6jml4b5WwayI5KYKNyIqnYsI5zRCCbQKQbuH9wDImk/46vNMYgaTI5gIkswpMEOL
	 e7y5pM+8BsYt6wgBQZSoI4DalPL3Mc0X8qHlDSuH0waBTrsJuMXFCcINw/Okur9AFpbCL
	 Z1688wCSMpnKA0dwhyO7LW7ti/UOuZgeEZeN1ZLH+u8kt9M1jYH978fwz8umBd1B3tWYi
	 ptLPh8ZTQe4ahrJXurPv9nXxlg1Husrr/eGqndoXO9c9LtqDpvxph3sQTCTAwuUEFdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+Ne7cQl;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C2F606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+Ne7cQl
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f03920c477so26122735ad.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248389; x=1797853189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RRQXgRAon/lntCEvy5oN7L4zmK4GzbQdHtcj6sN3qHQ=;
        b=f+Ne7cQlvzXkLqg3hUkBHtXonC42f23VTtMe7ocoHq3X/SNGBg59KRpVj+l6/PWKUs
         eL9/cOTwUKj9e3WN/3vDfCXgeY8na/qQnTHamVrr5ztIlLfx5BYUjk7QWsjLVLgO0PHg
         c+o9zKJqArhBn7yNu4APVAQzSznqWPuavwk2TZILYplds2oq4RAKC4VoOEI4cKqNClrG
         E6g413e6KkWz7bKQV2tYscVMlG0qqDhjt/RJ6G/aLVgaWDt6c/eGUZbThgJfZJRkTTxV
         cM21kCuJKfA3ZXK+rBDZxrLOAGtOsCXIv57y+O0W3s/gdAaLv9ixpmydRK17jFnz4mSj
         lNNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248389; x=1797853189;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RRQXgRAon/lntCEvy5oN7L4zmK4GzbQdHtcj6sN3qHQ=;
        b=G1fTO6n0gtJuMgNX3zqdQ+xcLqtafQXXCgDSKelJyIttVMKGOLzq2lADXh1Xmqz5ja
         /oL7PXnds5tiGCTGscsxJjbi1pbx6NlHuA6nFzCRIk19sVGCV8Dke4aRmCAevB/illz1
         EPjA8ulUk9Tnz+wq1HHl4Fyuk71u2EWS1/f6BUqlR8E6h2c8dE+zpsGWdFyL2jlm332e
         syzJzdYJFh3FeqRwiiXAu470GfPseSJ8BIHFuowOtcUG4elJUUkAIvUQpGvKUYirkuZV
         EEgY/Foa72gTMFGg75BcnFfEk2BcAWREO8idhEY3JNmmeOfKbTeePCxBtbA6dCleW11y
         i9xQ==
X-Forwarded-Encrypted: i=1; AL+hErG2CkpEacM4W3CTMwwm6726UQlCgGhPZYaM3Y6Iw0zIV2ekHTW8Su3EmK5VU58VNEkDHFCg2yc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0ObCeZibt/kZdKXdEdnTI83lanV81YajrgVR2l6BOFu1YAB1z
	o6kmgeySJLkgRQCL43RB+wGSHDK9p25DnY6e6LDdbU3k96KZVjsMF8r2
X-Gm-Gg: AZFdTZemDRwIxkA1rO6LhHeoKLtILNi3fEKnIcnVb60zYJ8KsBRYp9mBk8zs0EkAI+6
	ASb5N6xgu2cXsB0YVOtchfpQc6lugyUsiK+xqNVzS8DHtWU9hcS2/f1/qcU6xqAoajQa/9CNdCI
	Q5ojY3EXPn8QNmTMxEJOha4tIwqN+22kE2JbwUu+beOrhK2ksiCCUTJmQ6hXQzJJxoaMJV5aMsE
	mWtATDdcC1nj5lDTOEd8qmEa84KXQQmXFUTc2puKXDWdslbAWBf2NX2AtalO+9JhpT4tyr0vzCc
	vpwSlffvzZL7lwJGBjizawCL+0vuvFwqj426xwXJCz4ooyRS/61omZQ0v2H/XEF6cBMyc8cZtl7
	LSWhur7g2hLeSeHMMZ1KoVSBhI9YXUZryxSV1dQDjyWJBml011tYHkS8AuhEovHjrKUnMZ7jT4Q
	85DO++2/Nir4ds3TErmX3Ny+6XwMJQ+MmKjWiyhyYONfWFYkj7Xqyjm+9HAsQ67zDlBKsyangK+
	UevbPoa84tVtwVtULeAlLcoP19Qq9AedXLVy5Oy+Ioz3QMxz0KFtC6M55R2Te0NfDnveMfrAbIY
	uznecYijlCR2lwH8SnpsQZA=
X-Received: by 2002:a17:902:d542:b0:2f0:25ea:8fca with SMTP id d9443c01a7336-2f4a92b56e4mr48445195ad.26.1797248388716;
        Mon, 14 Dec 2026 03:39:48 -0800 (PST)
Received: from server-31.. ([64.112.43.92])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307aa49sm42798565ad.25.2026.12.14.03.39.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:39:48 -0800 (PST)
From: Teng Wu <wutengaa@gmail.com>
To: alexandre.belloni@bootlin.com,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Teng Wu <wutengaa@gmail.com>,
	stable@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH] rtc: sh: free the alarm IRQ before disabling the clock
Date: Mon, 14 Dec 2026 11:35:57 +0000
Message-ID: <20261214113557.1247693-1-wutengaa@gmail.com>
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

sh_rtc_remove() disables the RTC module clock while the alarm interrupt
handler is still registered: devm_request_irq() hands the IRQ to devres,
and devres_release_all() only runs after ->remove() has returned.  An
alarm interrupt delivered in that window runs sh_rtc_alarm() with the
clock already disabled, and the handler reads and writes the RTC
registers.  On SH/RZ the RTC module clock is gated by the SoC clock
controller (CPG).  Accessing the RTC registers while that clock is
stopped is not allowed, and may hang the bus.

Free the IRQ explicitly before disabling the clock, so that no handler
can run past that point.  devm_free_irq() also removes the devres entry,
so the later devres cleanup does not free it a second time.

Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Fixes: 0209affa6eef ("rtc: rtc-sh: use devm_*() functions")
Cc: stable@vger.kernel.org
Signed-off-by: Teng Wu <wutengaa@gmail.com>
---

Tested on 7.4.0-rc6 with the driver built out-of-tree (RTC_DRV_SH is
limited to SUPERH/ARCH_RENESAS) against a stub platform device, a stub
gate clock and a software-triggered alarm IRQ, widening sh_rtc_remove()
after clk_disable() with a kretprobe.  The unmodified driver executed
sh_rtc_alarm() 250 times inside that window with the module clock gated
off; with this change the same run executes it 0 times.  Not tested on
real SH/RZ hardware.  Builds cleanly with gcc 13.3.  checkpatch --strict
reports two expected warnings: Reported-by has no Link: because there is
no URL for the report, and the Fixes commit is missing from the shallow
test tree.
---
 drivers/rtc/rtc-sh.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/rtc/rtc-sh.c b/drivers/rtc/rtc-sh.c
index 49f737206..c4d205dd6 100644
--- a/drivers/rtc/rtc-sh.c
+++ b/drivers/rtc/rtc-sh.c
@@ -450,6 +450,7 @@ static void __exit sh_rtc_remove(struct platform_device *pdev)
 
 	sh_rtc_alarm_irq_enable(&pdev->dev, 0);
 
+	devm_free_irq(&pdev->dev, rtc->alarm_irq, rtc);
 	clk_disable(rtc->clk);
 }
 
-- 
2.43.0

