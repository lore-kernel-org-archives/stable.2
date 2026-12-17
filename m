Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533687;
	b=c7HnBnuUzNzbMkg4cJjaM54JMLxcnW+tYXvhd+NGBCaZEyEl7HMM+oVqALWxe46WPgkF
	 gY99rywUqbAtvnnYkDLON/ojW1qk2Kb3LHSUiq9w81ibCS60ELejZJ1sJCWD94tfJ2zVZ
	 HzdJFkgaKs0+kg1F85qS7WbSGJsHpexQ43u4An2kjOyACS8uoCoY0PdYhF3ba70iLSHoG
	 40xWZ2YdKzla4rHdw5S0xJRNsdmgy3WyqGUuYbvmTk1t+2EMBglLExySY9GipP7hpbZCC
	 os7GN3cF2/y0BRURl9qZ3qYNbaGT2aCHJB1+C7ARgbRgHqduVYvCyHrAKa3ojQ37jdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=sOwmZtPc0y3NuGai/g4vHoAgsyToxHJz7NrpDCenDqA=;
	b=V5nLFw5buUJJbg5T4ysd/ugSSEOwH58/FRA/XZ9uIDMA4TdYupL8wlu2wCaV92NOg3y9
	 8oiu4eKmXhYEtYITf0b7FVcrY6r/w9JXay223g9ac+E1cibvmEh8gn5Frl47rkpiVvyYD
	 ZJyjIYrj1N/0PzMVrCZJLneowqzwQ9AThS/1Y52sjo2lWO811rL1+TwOnr2aCb1e4oB39
	 tsRwdAHMLZRQQ64tcNWPuK0aZUeVAP9MRjK0Q58lkpjf/c9dZNtWQplO9Cr8wUrTAq4Et
	 FpyesYpaIvjw4xQVDnty+bKAtjtCII7jqXVeQFTWY3/K4X1aCSOZYTZFnpQxsfXA9Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l688CK1v;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B951A606B797
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B951A606B797
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l688CK1v
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f156ce1844so571218b3a.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797533686; x=1798138486; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sOwmZtPc0y3NuGai/g4vHoAgsyToxHJz7NrpDCenDqA=;
        b=l688CK1vftTEBeo8THQ2rBVTpH6gch5cBzNg2ZPr5Xe+sMlDtMT52BbX72zeu1KhjY
         ix/RdqK6AkP7SkWkxvpp8VS+5Rw3vrf4C/irvciL5p5uY6Yqi4xtHTADYBr5Hkc0SBvg
         OV3MthMz4J2PMafp2dtDDu5A8cIgP75RpR0XmcWG+0f+ld/xwDmEYAMfY+TbSdCCAthM
         eZoHfL59606PCQN/4nr0S6FzKFYEFDNCKt1RtLN/3sZmZL50PgdV3/KwfU2oJdWCEjYX
         vBhTI+oielAEZ3yLVbtuGPGPbksixyx7+5jvyIvg6TZlR1hKCQbmVyBRn3aJ33GfwgwD
         ramA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533686; x=1798138486;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sOwmZtPc0y3NuGai/g4vHoAgsyToxHJz7NrpDCenDqA=;
        b=XPHkw/IGU7TdbyyFbNPz1XZrENZhKGEiIfhFa9dSRJ2KWWxaZTmx05pJYFVjYX4jWk
         wVpf8Y9FJCFNh3dPRA+0J7xD7jOm4a51ek0ObdKTMfin4rvcGRD89kQ8EpDFOBWcQiUr
         5b8ttbtt6FzvF+FuST3UAUgAuc+aQIhP5OVqXRt/lJDoD71Ul/7qH0+VQUY4A2z61VSH
         qfCQLhLZnblqvaW2cixTC05A17oTmAkipalNh0O5BWBh0LWus2wWY0kjre8h+3P1yGeX
         xDekFKxn1zexJx+9OLcVUA5ewu0k5xsaTO3Ys6TayYkJOLt6rAcJiBZrWQWTQbOS9T2B
         pQzA==
X-Forwarded-Encrypted: i=1; AL+hErGWy2XmmHIgesHvSgPUDQFaW4/s6JFzmuznQo0ZtVBdAjIxLogt0CHxmXgJniwcR6d6YkSm5QU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEr0CaabAymROxIaObChzhuHMly/claJdR1ZkLsOUvKjPpSafX
	Njxm2foIOGxJQsGrJhU1Rrm6tO0eyyMv8e0akhbI37SWIWRghbf6dt1OJwLioSTh4iI=
X-Gm-Gg: AZFdTZeNTej06rhBhzkDMuXz3ap7B3ppk9npuh8IGbP7MU5Ja0yxnpN5aewZbxEy7J2
	fdt7hgDUvihRGNE9e4tJAmr4YS7rZ6n99CjP7A1i2agb1Uax3Hr4RREvDEj7E+huYL1Bvl6vL4s
	LsrRfNtLcoD/62A0uELIr1g5+17wxdIVoQmV0+6ntt5+VMgpKK5OSfaFg56HWWeB8J8ZM1CNJhO
	Sos6jXzNZ+sg3z21GBQ5nUOxr1/+egt6PDdzZ9y6Swd3T4lUAKO79eeoZjUKj+D7099jhp38keY
	xPld3wZm5cULmQeQ/iMPSCGl9OIKR+Knjstlf3i7oE3abwbF4MjixNK2zGnJGs257UwyKCR1zug
	2drBBBtqRWq4EmW+NwsrOfw+FTKjLvuNXHNPgHuSkUszV5NCzatt/Hood0puhjem5RS8hJdaciE
	KgqIs16XZQRBIzqpURGDyMvCzXxn5PiXptkAhLPcdMNUG/NYgGeGOcyXSsWGhnaXPLViFx1m1Cf
	P23UbEomvVqWmUzl2e8AMzQhM2brf2S8I36fN1nFVzQvNXGM7yU14We3zn7OleAE+BCGO+eMYwo
	FFiHbrjKJaxF6T9r33wlKUzZlLDjeSfYa7fUifWcN1o7QNyJ
X-Received: by 2002:a05:6a00:6f53:b0:8f2:283c:92db with SMTP id d2e1a72fcca58-8f2283c9496mr154665b3a.59.1797533685802;
        Thu, 17 Dec 2026 10:54:45 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8ef887666e9sm9103592b3a.22.2026.12.17.10.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:54:45 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Thu, 17 Dec 2026 10:54:17 -0800
Subject: [PATCH] spi: spi-mem: reject operations once the controller is
 suspended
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-spi-mem-suspended-v1-1-5b765d3b8517@baylibre.com>
X-B4-Tracking: v=1; b=H4sIANgvJGsC/y2Nyw6CMBBFf4XM2jGWYKn8imFR2kHHpDw6lJgQ/
 t0qLk9y7rkbCEUmgabYINLKwuOQQZ0KcE87PAjZZ4byUmpVqhplYgwUUJJMNHjyWBmj+6t12vg
 b5N0Uqef3r3lvD5bUvcgt39DfiDSnfLYcGnRWCN0YAi9NsdbnCqNT0O77B0q5q+ihAAAA
X-Change-ID: 20261217-spi-mem-suspended-4886f5ac68d9
To: Mark Brown <broonie@kernel.org>, Mark Hasemeyer <markhas@chromium.org>, 
 Frieder Schrempf <frieder.schrempf@exceet.de>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2657; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=vyZPL3FkUa8wpULhqIa45PjFNiX16FZlPSm5AkI35FA=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJC/0Bh9xxkvluaqVSYMvQBfEca/zUVQxVoHz8
 WNuzdsXhNCJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayQv9AAKCRBZNxia0/vG
 ZbjDEACVPf/GMKWZ+1lFsr4sudasL0z6CIsVBSTlwSCy1t9bpc3/0u3Xj3EFd0Hzq8hbavot9i2
 mdfKY/cikj9ZRWDwRw833BPVkQxSRG284S1pkk03ly7+Nh4VSXYmkb/BDpFJTQx9WkGCLgofOPT
 mMEPcPNSNIgLVBA+G/BeATKGgrPFLmGtxC3p/6o61jD1ht+HYMxbsNvPdUTpnrkRMx90jyHAbkK
 q6yNv5AFrbrcd9tDCNYsRRRXwIDnYqXAHhjH9JJPEF+8JkQEzqhNQ1besripKFVRZF87BnaHcvt
 bb5Um14vLDd2Kj5OCawhx3MZGwFi6hqZArFOtd8CPmwOOJjUDROqa49l86crBBUEM4gqx2QEkuA
 4oeyffU4hoU9nuPeGJUn60yiTEjKKUDxVjeEwHo9kLZ5Gh6Vt9amjyA6unUbmeZV1/5ePOWHqpt
 MOnkg685gUzI/7HIOMxVFN+cj1Qf1jjPOYy3rvhSpTFDJbrOJh2eXkx55VSA72T4E900Lad161I
 ee/cxw+L54fxoj5e9EmnNe9Edx/E6luWxVHaaET8pwXqaQltHBoWtdiFPJjlw5g1A3BFnYlwxAJ
 i8QlyDREDqC/65iHzWGFxeyVC+SwzwzOO4DwkWUzWAtZXSEG6rYA8Mz8r7J+WfS0Rf7VHZ/oEyK
 Jaqg2jHZ+0phF9g==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

spi_controller_suspend() marks the controller suspended under
bus_lock_mutex, and __spi_sync() then refuses new messages with
-ESHUTDOWN. spi-mem operations take the same lock but don't check the
flag, so they can still be issued after the controller is suspended,
racing with the controller driver's system suspend.

With cadence-qspi, this lets a DMA read be started on a controller
whose clock is already off. The transfer never completes, and resume
blocks until the read times out.

Check the flag in spi_mem_access_start(), and fail with -ESHUTDOWN like
__spi_sync() does.

The flag was added by commit bef4a48f4ef7 ("spi: Fix null dereference
on suspend"), so stable trees without it need that commit as well.

Fixes: c36ff266dc82 ("spi: Extend the core to ease integration of SPI memory controllers")
Cc: stable@vger.kernel.org # 6.1.x
Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
I found this on TI AM62L during s2idle suspend/resume while reading
from OSPI flash (cadence-qspi, using DMA for reads). A read started
after spi_controller_suspend() reached the controller after its clock
was turned off; the DMA never completed, and resume was stalled for
~65 seconds until the read timed out.

I tested this on hardware (AM62L EVM) using TI's ti-linux-6.18.y
branch, where spi_mem_access_start() and the controller suspend code
are the same as in mainline. On v7.4-rc1 I've only build-tested it.

I used an AI coding assistant (Claude Code) to help find this bug and
to write this patch and its description.
---
 drivers/spi/spi-mem.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index b94680b60af9..5431996cac43 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -320,6 +320,20 @@ static int spi_mem_access_start(struct spi_mem *mem)
 	mutex_lock(&ctlr->bus_lock_mutex);
 	mutex_lock(&ctlr->io_mutex);
 
+	/*
+	 * spi_controller_suspend() marks the controller suspended under
+	 * bus_lock_mutex. Refuse new operations once that has happened, like
+	 * __spi_sync() does for regular messages, so that they cannot race
+	 * with the controller driver's system suspend.
+	 */
+	if (ctlr->flags & SPI_CONTROLLER_SUSPENDED) {
+		mutex_unlock(&ctlr->io_mutex);
+		mutex_unlock(&ctlr->bus_lock_mutex);
+		if (ctlr->auto_runtime_pm)
+			pm_runtime_put(ctlr->dev.parent);
+		return -ESHUTDOWN;
+	}
+
 	return 0;
 }
 

---
base-commit: bc71431221f5ba8bb33918399552636e059c2c45
change-id: 20261217-spi-mem-suspended-4886f5ac68d9

Best regards,
--  
Kevin Hilman (TI) <khilman@baylibre.com>

