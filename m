Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108170;
	b=2XB3WB8PcrY9RdMwZuPoHQh0utrwJp3+rGQgdvwTvvXpGya7oMNv7FjegTgNSZTFqZPh
	 ASn7tdkm+yxir9QgmNthixNAmvF1HPjU0l01rWmQ1bQW0gxahoKYRQjydmnasr+3JlmkF
	 8dYaNz5SXaPkFSvvmSVU6VEv40n/eGjRVN768JNBm553w4QF2WR8K+mwZA8bKVGEjwqBS
	 c18ZFaRIUDC9xpjNHG+LRyN//cRFWhbdySE5nnDyrNfXLDovvDlUzC7lrIqfOt98uqqO+
	 pzDo6eunBFazymY2ZpnJaN2PHtLOxQyPT3bCtSVZtbzH5waQs6rXSzSCTjvYVe6gnrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rI5DlWveSoUuS3Cpexw2bmZkFHRKWGxRCABLOOiGOTo=;
	b=BEjLurz3r6yiOlmCWU7vu8B5XSBJg1xS43vvFamN3hUrDTeBdsFkFwIHN5iMnTHARJDW
	 pYlyYmYLo5qBUsVZPx3FTO25rWhqVBWcyECa8J1oleIkyBJvmsCNh4/OdTmZ2omD88sV+
	 EPyGc/f65++3rS+l5X558F17/cxoUqEgvY+wnkCy9LJcOigEvP9QxINzYMZ7TfBISQ6K+
	 fDbyrhJpLhFZNA3OFJLAKoiVzfFz4U3mt3RAbm7e9va2ehfBCMAhTqESbuq9I6nnc7OtF
	 pDIUWDm//5yvk5CLlVmT4ohHoCwiGWN+gXhFVT4ofJs/M/CZjXd60TspnHjyV92tHqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--khtsai.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TrrMPnJE;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D61D606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 10:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D61D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--khtsai.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TrrMPnJE
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso39046985ad.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 02:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798108169; x=1798712969; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rI5DlWveSoUuS3Cpexw2bmZkFHRKWGxRCABLOOiGOTo=;
        b=TrrMPnJEZrXc1w5CrIT1oDq5uweDqaq2cyAa75Sj2aP9Ar03aAPStxP8wVCqMi4KkE
         KrjdZKdfsNLnSwMrE7rBFvNUB6w4njK6yNKbcq16/jmRJ0vZ6PIcsq6xZES/rae3KqN5
         hcumfmp92L8/BNPz1wEdBJCfGfK6KJtbmwNvK/1+frLu/1fREveo7CItWJ7igKV5jN+k
         YIWX9LvUJQ57I5HDwJlC0Ykgdfp4lp1sT8Sr8gc7uWFG+8UjsxlwG1DQKv87cnjOYVdj
         84EzGz3JteCssohDTP0x2dm1DvKPUi4mnTWdkPE3X2+dCMrQU7aqDl/sdWmg99cv/hx9
         HbEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108169; x=1798712969;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rI5DlWveSoUuS3Cpexw2bmZkFHRKWGxRCABLOOiGOTo=;
        b=SvqMDrWb9Csza8FVwc+5zv+dKhLq27Uq7mKSByQgTcc/kgBlRZeam8D9gnVMW+/n4N
         vMaBOG35G01UsFBkJbbevt9y8DidZQNBCglrk8V7MnGRVattoyGpTl1Gj1MZe/DTWVoF
         nD8ry/yEZwGWrxo1UMXrjzNZD8vupdPaegnP12CnojgHehiF5ZBrtvV4FHujCgUFsjUR
         xfQRUmDzxybSy/FdOwYkYfBO+BybyyiW66J9kJa/T6ERn+k9jc0NfV5OoSm7Ep1vPpkf
         6ZUBb6a275X04Vpd0Qe0oDbdQ043Rje8wdAL1SOVeFmNUstBlAhADr65Ed98mWRlddCe
         YmKQ==
X-Forwarded-Encrypted: i=1; AL+hErGk8y5bjPyPgg9acbd6R9EFb/TrCsLYBX3IUmt5ol15uGStcyRtw9+rR2myLpy37YJvJ2YSt7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXaIs8nUFjiRNBYcCPRAt72DI5gL1NbWMT7k6Hr5TyRg/Hz7rF
	nMBXr3iy/F3CfG/K8zVMoUCgGUB5OZyfPWLLLZxJeKgL+Hk5vd544p8njt1cCG//U9TOIHT0p+9
	29h9HAQ==
X-Received: from plbkz4.prod.google.com ([2002:a17:902:f9c4:b0:2f0:4f60:5499])
 (user=khtsai job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e54d:b0:2f5:5da4:1160
 with SMTP id d9443c01a7336-2f77236153fmr88464925ad.45.1798108169298; Thu, 24
 Dec 2026 02:29:29 -0800 (PST)
Date: Thu, 24 Dec 2026 18:29:16 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAPvzLGsC/yXMQQqDMBBA0avIrDvQhBCLVxEXnWSiU6iGjLYF8
 e6N7fIt/t9BuQgrdM0OhV+isswV5tJAmO7zyCixGuzVemOtQ3KoWTC+MTJtY1LMT7wFnxwTGR9 aqGkunOTz2/bD37rRg8N6vuA4vn7TxSx4AAAA
X-Change-Id: 20261224-b4-spi-dw-debugfs-pm-8c6f4ebb16c7
X-Developer-Key: i=khtsai@google.com; a=ed25519; pk=abA4Pw6dY2ZufSbSXW9mtp7xiv1AVPtgRhCFWJSEqLE=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798108167; l=1200;
 i=khtsai@google.com; s=20250916; h=from:subject:message-id;
 bh=gsAlx3nMGTRbyim9cLQePqKdABtM/ALtiC8sTohrIg0=; b=pujylZflni1sliPua42cDcWl6tm5pKJxnHVfyPbsN4GpBuWK9nWjBvGdA9He3LMYhZ4L3lBma
 HMbOWWuuV0JCO525vZsfyTe0Gy5hzg2Zae5VoqhEzw3A0hXFgaUsHpi
X-Mailer: b4 0.15.2
Message-ID: <20261224-b4-spi-dw-debugfs-pm-v1-1-6f4241676750@google.com>
Subject: [PATCH] spi: dw: wire up debugfs regset device for runtime PM
From: Kuen-Han Tsai <khtsai@google.com>
To: Mark Brown <broonie@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Serge Semin <Sergey.Semin@baikalelectronics.ru>
Cc: linux-spi@vger.kernel.org, stable@vger.kernel.org, 
	Kuen-Han Tsai <khtsai@google.com>
Content-Type: text/plain; charset="utf-8"

Set dws->regset.dev to dws->ctlr->dev.parent so debugfs_regset32_show()
resumes the controller before reading registers, avoiding bus errors or
hangs when the controller is runtime-suspended. This matches the parent
device already managed by the SPI core via ctlr->auto_runtime_pm.

Fixes: 8378449d1f79 ("spi: dw: Use regset32 DebugFS method to create regdump file")
Cc: stable@vger.kernel.org
Signed-off-by: Kuen-Han Tsai <khtsai@google.com>
---
 drivers/spi/spi-dw-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/spi-dw-core.c b/drivers/spi/spi-dw-core.c
index bdab590a579d..ccb91b6d384a 100644
--- a/drivers/spi/spi-dw-core.c
+++ b/drivers/spi/spi-dw-core.c
@@ -87,6 +87,7 @@ static void dw_spi_debugfs_init(struct dw_spi *dws)
 	dws->regset.regs = dw_spi_dbgfs_regs;
 	dws->regset.nregs = ARRAY_SIZE(dw_spi_dbgfs_regs);
 	dws->regset.base = dws->regs;
+	dws->regset.dev = dws->ctlr->dev.parent;
 	debugfs_create_regset32("registers", 0400, dws->debugfs, &dws->regset);
 }
 

---
base-commit: fa5ccd654e4616f0527885235aeb9e6e1cdec22e
change-id: 20261224-b4-spi-dw-debugfs-pm-8c6f4ebb16c7

Best regards,
--  
Kuen-Han Tsai <khtsai@google.com>

