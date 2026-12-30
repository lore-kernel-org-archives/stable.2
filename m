Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656432;
	b=W8T8u/p6V6tDNkJf1PYrv7jUq/wWP9mlhFZXVMtBti9Q1Afl4BioxsKI0LhFYjDhOJw9
	 Dn2zfE3LL6pywS8tMAuKEy2lpxVweKjxJs7k+3OjzO5faFqGArgyQEgBPZj3AiamHFGWQ
	 owID23sb94MdeT3k1VG+n4GBD9XbHygUP0M800h9F57XeKBYfTXfWCW29u4qaWpwwXwDb
	 UZlCEZR22Yjmz+9rI5FinUSNFOXj55+hMluNtZUAaOd+a9KuaE/kIcFJVLHWxr52OJg0A
	 K41fEMAETn096jJML89jL9P4BgkjWfo46NZRDhsqCYh21SkfLzk0AWlz0CzxzcbHFtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tc3bKeVuDzD4Wx6j1ygVcQBXmk/VjoLIocbM4l8c9AI=;
	b=cPsFtIstFMfVyDGUkA/Y1jwdw5daiB822VaB2lkXBLqmKESVle0rOE4Kc/toYiGk4QuC
	 euiV7UgJ07mXa1Ae4hZ+KQ0H9o3+BUJw20ikI42+R+pYgWYDyEa07GQisBdrDF+aFQnQZ
	 YdbKB2GpYVBwYHjazt5yuJXTiEoINX24qeEO8+3mo1EexCM+hPpzJ+7KatNtuJ6yGLnjj
	 2IRWcAIt/v4m8X5AM34/yYEQlsxj6p9iJ+PbOEZ/hvTgwXSdalILZwFJ9Hv+9jJMbDyLo
	 NfuWNmrtqSd1H/j8X+oTwWco0USRmiIXDpW2stDudvyPR3+J9HiJAqmK6M93S/VRa/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYdsmVqc;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7E4606A685
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A7E4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYdsmVqc
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so58524055e9.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656430; x=1799261230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tc3bKeVuDzD4Wx6j1ygVcQBXmk/VjoLIocbM4l8c9AI=;
        b=HYdsmVqcPC8cbBEjSVp6Hv9cPQIANI4WC6FOTspr6BNmgaP9Nj7wzGHWr7Mkdt768c
         8ubRfxYOalMIygPN5Dt/M3nUcNtc5TVkAwxCQTdqFAUu5bxbrQWc8MYFBj++Es2+SM+A
         KZ3yK+ojwnMfJaqQsvDV7PdrPoyzZGDrGNNJa4BsNScs81itbv3bVZYjW9CHPAjQJ8AA
         sBOZM9KS0wothpKNMCdCn6OtzPZzSO3XKLx8s58/9pMll6obyz7aN4Yz8rmzP2MoLGRl
         020OJgxohXzLWi50PQi2OlqnVspIbclDCjjrL4tiyrQ/+r6YzNADv9ojq7TcESKVaH28
         Ezhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656430; x=1799261230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tc3bKeVuDzD4Wx6j1ygVcQBXmk/VjoLIocbM4l8c9AI=;
        b=eKbhoiz0rrAmRkh5BQ+53ycehj663TTD9hZmRY+0ZAbd5aIoLmJcqyA4mlLujdEDbI
         uPX8DD0xztK8j/xnmWidJIlXYBwLRtqhKlvaYZw1Ef260RrRRZTzHJ5eCYoOsT23ke6g
         okyOoEYmWAH3zJdANzVIgMyFf9dQyxeKxHQNvzwYJhnYsMVhRhuCp1qSPuOBGejb4qq+
         VQ6XocjH6j5/tp9AKxZN81pB8Fo/3dvVEf+4zbxP4zTnNFYU5UPvbYdSErIwmHztAs9I
         nlpqGCpKUT/x+AmERdPrawTw6gC5MYgqQIp0W/gQm1wk5lLh3vyCcLCtRsRDxnljiG1E
         NDMA==
X-Forwarded-Encrypted: i=1; AL+hErHGlyJa2Zz9rjfbiluQRggtApUnlVkxGRtPqNRZ+SZwdqwiOodOYlIIKqunknn4rR9Kt3GDcVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLsMH5DT+7uzGjC5VkoU0ViKeE7iQrkgrtTNpIo/fHXHXHQb1B
	0RW2A3ZlUxGSsuBvQ/u0eu4wWr89bYXejiQdxbXIQWoQohj8n0X2STcJ
X-Gm-Gg: AZFdTZeKoOgcBCBTrm53R3r/mt4TXEpZ4qQuHjt02mkQ+/TtmHndFihcCyW+JrsmCWq
	3KIWMUaxaxdwq1jpvcKJB5sKBqmEN/YiILhogDLmTgzjk+RFn1FNESP3F5qhgYL4zNoXm/DV0GV
	idYFsTK6k9nx7g4DWIYexBhwNXBU1hOdcCVVcaI7wL1uk7JS4AqnTMSW1xn9xxTLBspRPJcxQW7
	zkp00kwYFdQ8ZzwX7iPFOYJlpHhE6x35M+2QrQUi7VX4APgkHXDBVL+wzhFDZ2kFdrgfXk4ZJM0
	bBFtdDOe25ybNhwxe5FpeUdRZc2aT5Myh82ME4tLCWPltfXUUBnjxVLi5f5OQc4NdSpjjUzaN/r
	hD4pc+UhM5PtEyoDfzOOHFTvP5xM1FrDdB/O2UDjglGKLMSC6WDf6hDd74UxQ6M+eDds9apo30/
	iNqz2oiQK3PwVxLCQ6Iq7sYOHWSiXZLF6pJt8Nc8NWuysO9OHHJxvwk2RoHh38wnr30A5ojm25y
	fG/gtpwoLiiHFvVIyKyltjClM3zE6Ere/KhE7mf3J0oizJt5eqQq7Ofomr+6ymQ9Ssl+kV9UZX/
	nE/uxYxOTHpoaj+REexDuhyZ04OQM1x9TGkteL9vL5+L2j0vCTYI6/p44t3f59BuEqJZZZFgVAF
	lqv0OtnfaqmM2YZk1bTyRc/gmwNA78FS/pUAM1z9RgDY6Teo1kTKsmzb3DA==
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdcf8e36d6mr396553085e9.31.1798656430269;
        Wed, 30 Dec 2026 10:47:10 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm890199385e9.9.2026.12.30.10.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:47:09 -0800 (PST)
From: Igor Klochko <igor.klochko@gmail.com>
To: daniel.lezcano@kernel.org,
	tglx@kernel.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	megi@xff.cz,
	felixonmars@archlinux.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Igor Klochko <igor.klochko@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3] clocksource/drivers/timer-sun4i: Recover a timer stopped at a count of 1
Date: Wed, 30 Dec 2026 19:47:04 +0100
Message-ID: <20261230184704.226384-1-igor.klochko@gmail.com>
X-Mailer: git-send-email 2.98.0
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

A sun5i board (PocketCHIP) stopped scheduling during a long write to NAND. It
still answered pings, but every sleep and timeout lasted forever. The tick
was overdue and no timer interrupt was pending:

  TMR0_CTRL 0x85, TMR0_INTV_VALUE 238271, TMR0_CUR_VALUE 1

Tests on the unused timer 2 of the same SoC, with the register accesses of
this driver, show how it gets there:

 - The timer is stopped when its counter is at 1. Its interrupt is already
   pending at this point.
 - The next start in oneshot mode has no effect, the timer does not count.
 - The interrupt handler acknowledges the interrupt and programs the next
   event. This start works, unless the interval of the start before it was
   1. In that case the timer stays dead, with no interrupt left to recover
   from it.

An interval of 1 is what sun4i_clkevt_next_event() programs for the
shortest event since commit d21808328225 ("clocksource/drivers/timer-sun4i:
Advertise a real minimum delta"). The core asks for that event since commit
d6e152d905bd ("clockevents: Prevent timer interrupt starvation"), which
uses min_delta_ticks directly.

In periodic mode the start after a stop at 1 usually works, but in rare
cases the timer stays at its interval. Nothing starts it again then, as the
handler does not program a periodic device.

So the hang in oneshot mode needs both commits. The periodic case does not:
it is possible since the stop and start sequence was added.

The start after the one without effect works. So if the counter is at 1
after a stop, start and stop the timer once more.

Results on timer 2, as "dead after stops at 1":

                                before          after
  oneshot, shortest event       20825 of 20825  0 of 19091
  switch to periodic mode          16 of 27668  0 of 25083

Fixes: 96651a0732d1 ("clocksource: sun4i: Factor out some timer code")
Cc: stable@vger.kernel.org
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>
---

Notes:
    v3:
     - Change Fixes to the commit that added the stop and start sequence, and
       drop the version from Cc: stable, as the Sashiko review of v2 suggested.
       Explain in the changelog which case depends on which commit.
     - No code change.
    v2:
     - Recover in sun4i_clkevt_time_stop() instead of raising the minimum delta.
       The Sashiko review of v1 pointed out that no handler starts the timer
       again in periodic mode. Tests confirm it, but it is rare there.
     - Add results for periodic mode.
    v1: "clocksource/drivers/timer-sun4i: Never program an interval of 1 tick"
    
    This was found and written with an AI assistant: it read the
    timer registers of the hung board, wrote the register test, and wrote the
    patch and this changelog.
    Tested the register sequence, on an R8 (PocketCHIP), timer 2, through /dev/mem.
    Other SoCs that use this driver (A10, A23, V3s, F1C100s, D1) were
    not tested.
    
    "Wait for pending reload before CTRL write" by Ondrej Jirman reports the same
    symptom on an A13. Waiting for TMR0_RELOAD does not help in the oneshot
    sequence above: 10496 of 10496 stops at 1 ended dead.
    https://ratatoskr.run/linux-sunxi/2026/07/17318628/t

 drivers/clocksource/timer-sun4i.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/clocksource/timer-sun4i.c b/drivers/clocksource/timer-sun4i.c
index c2d04ab7c..5a477bcf2 100644
--- a/drivers/clocksource/timer-sun4i.c
+++ b/drivers/clocksource/timer-sun4i.c
@@ -58,6 +58,20 @@ static void sun4i_clkevt_time_stop(void __iomem *base, u8 timer)
 	u32 val = readl(base + TIMER_CTL_REG(timer));
 	writel(val & ~TIMER_CTL_ENABLE, base + TIMER_CTL_REG(timer));
 	sun4i_clkevt_sync(base);
+
+	/*
+	 * If the counter is at 1 now, the next start in oneshot mode has no
+	 * effect, and in periodic mode it rarely fails too. The start after
+	 * that one works, so use up the bad one here.
+	 */
+	if (readl(base + TIMER_CNTVAL_REG(timer)) == 1) {
+		writel(~0, base + TIMER_INTVAL_REG(timer));
+		writel(val | TIMER_CTL_ENABLE | TIMER_CTL_RELOAD,
+		       base + TIMER_CTL_REG(timer));
+		sun4i_clkevt_sync(base);
+		writel(val & ~TIMER_CTL_ENABLE, base + TIMER_CTL_REG(timer));
+		sun4i_clkevt_sync(base);
+	}
 }
 
 static void sun4i_clkevt_time_setup(void __iomem *base, u8 timer,

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0

