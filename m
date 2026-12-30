Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615636;
	b=CFI5mHAJOl1MahWQjTMW16Bwuf0g3zesLByOz7Omf0tt+Bx323PG03PvmVjLN7CcMH4a
	 Mu1zMNKELSCb5u92yw039fMB/YQlALRdH/1B8ndjhHd8grf/BfT7j3SeKCNd1El8HxCjG
	 uHu6j09RuXtAoCZbn2g3ZL9sApSMjMOIxSVHwQ1/bL6d0oqzrk2aOMMpqC4K6HCPTX/IL
	 URmOp1o/kcKcrofcWTf7SauTn/yHX2JODuut9EplU2y56U14EbdjrkAvdnL9QWJaGdX76
	 +Aj2Y4fs5OUDb5RRtWGf/Ko4G+taMSjnYNZpNKJqFZkliDsyI2n/oKSBb0scnl8r5GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=126lBMxP0Z89UoGtv+5fvSPVkBtOtFvKxitWoqSJ6Xg=;
	b=fYe04jYYFjbSaMAIc+vXyqQHqD4mfDkUJoWIax5XeRDXOZzxOJ/RbfSCO85ZX33Gravy
	 645tSYmFA7IploA7H0OqhDoNcCYQ9weZypNAifGkAfvkKxSwEh5ZkusUWHiFrgh1Mbpv9
	 q4ZPvdoZDTJuSE7YujJIR4G1N1lq4KvgI1mDwyf4WhkAZpd2BDcIMLneU2h0sEKNijnX8
	 0Rot7rK4kWYox0uxTnQhnHUOC5uXTs2/cpBC5rcBGJSN9Q+MO5C6/Erw3bXljmVMmYMpL
	 9GTV3jVQRwqm3KiWbXo4VuVk+kuzEHlLiJhwFDy8j2SuxcCG2sBUcmG8IdR7/1uUGDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Er7GXRmV;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E14606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E14606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Er7GXRmV
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso48698255e9.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 23:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798615634; x=1799220434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=126lBMxP0Z89UoGtv+5fvSPVkBtOtFvKxitWoqSJ6Xg=;
        b=Er7GXRmV0tE5uhQPTCSr9kJN8PDq64OIW04t40aCWwFbdHcJRvmcHWWnjxVi3q9aHC
         hcpBwsG2UvyHug9ZGfnK/YxKWuozBK8EW7TCWLHCEY3lBxO3DRNlrWgiPx94ptLRbygK
         U/SiE7y2O0ugb932l1EZzxWxIC6GBIpChFn54L0GY50BlDwI+ruRlCuh8X0VplvS0Qga
         4UyBBg/1burojgELroX1lXP21QYaaYZZceios267D2Sx2ksQztFM7L4UKFeiIpaiW6n4
         2SJNxQp7L9a6V21Ev3SbXvYwikVQtL3R/cDGRSbL84lSDg2VFp5PIKUzZOBrniihqwNq
         /49g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615634; x=1799220434;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=126lBMxP0Z89UoGtv+5fvSPVkBtOtFvKxitWoqSJ6Xg=;
        b=zcVrgxQDY3lRfOSivWe3ionotJN1gcLxHYRQtGgJPyUCL91jqtONhuDCS1BertNUy3
         DclT9kRGCpoTL6UmkUL98qYwHFC1aI+aeduSjYnR3Vnr+oN/9Dfmx0MGPRTo8SBjrDAV
         4yacze6VmwirB9iSLLzuGxL070Ib4c6EEJnUCjyQCixZEQzjeJikiobMBNqK+ZIPpmQy
         BSx+O4930EPaj2tsZvCkuqH7o+G799lb1g57XuQma1hYgn6S1vBP4cyiZiriuBI5VgMa
         c0JNeta4iiQPlpoDzU9A5BpfMhGdAd6+BN26QSaOhRHv9h3Dr1a4O1yViDWK4e07v3rP
         6r+w==
X-Forwarded-Encrypted: i=1; AL+hErGa1UfLj3wY2ENKZoyduFSY1QfhQeOvqalEbkH94i6KTtULSLBqkuNdhGvF+Lbx+9GXbokx1Ik=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkC9TnOLuOHWoZEvIHf0ZsGa6KhifkQu9PRJivKmqD10dctDA5
	U+wkciZxxiTw31vqyIEbyJqnPUtMlqDytWjy839Sijy4ELcWystlh4KA
X-Gm-Gg: AZFdTZdWjzyCeV7ccHieLzzqKFtajbNXyhka/E8qWAhegZZyukbE24NWgTIdLl9+6+t
	Y6dYQEg/dXf1sYV1au/rE21lwFz2FFwiBhAC4ZNqyvNPT67zn+rQG95ihqoTTeF+0F1WK8KV97Q
	zvxn4htlpvAYKwtuw94olfHqGMeeEoyFPFdADf1tpBwWC1yOZL5w3xUhzqQoZcaPjL4iDIHDso6
	CFOiSQUBA2xaTveArNFSX7Yrwm0aKAg2XDsZEyi+cyI3PELT6nMmKSEa2T8g2ahPwetlM5hLYhW
	9RS3nr4j2jRX884fBuNwVHW5Bkn/+0CZnaB6922rqFCZfAVfB2hQfr2vB7Jf0GbSGifLxAfNPtA
	3LXsEeGT6JMlLcc5fSENjEcxxWQGFbEiJiij67lA5LRakrKvuJOsOf4aAicnsZhKfEgoh0/em/2
	ARWkZPS3OcKnu4RCn+/gwbsZHJzehmaoH6FbI9JRq0ha6kbcDwS7zu4PwyFV6lX0sK4QxtkfLdh
	16kUAz5wshZrk+zt+nmrUOo86YihLE9nr0PZeLy55/GnXGzTUZA2v+b5ZlfiL4MV8YAsyGfENov
	Jcz9ecwHSxMHWYhHuTpNL1uEGcufIa+fq/L6BCc93Cw7Z1216DEiqW54phW0BRuyItJxT6GIhUr
	ww3AvdUj0HU7Zq0eaCyKD/gPyS8yXL19tqZflH50dyNcT4WJpTXYormQPbHSzi+n3W/a8Vtbp6D
	neISA=
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr375080565e9.31.1798615633721;
        Tue, 29 Dec 2026 23:27:13 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm364913875e9.1.2026.12.29.23.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:27:13 -0800 (PST)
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
Subject: [PATCH v2] clocksource/drivers/timer-sun4i: Recover a timer stopped at a count of 1
Date: Wed, 30 Dec 2026 08:26:38 +0100
Message-ID: <20261230072638.197381-1-igor.klochko@gmail.com>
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

The start after the one without effect works. So if the counter is at 1
after a stop, start and stop the timer once more.

Results on timer 2, as "dead after stops at 1":

                                before          after
  oneshot, shortest event       20825 of 20825  0 of 19091
  switch to periodic mode          16 of 27668  0 of 25083

Fixes: d21808328225 ("clocksource/drivers/timer-sun4i: Advertise a real minimum delta")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>

---

Notes:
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

