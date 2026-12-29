Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798578498;
	b=ly5jI8AuBJMFp3ysfDSnax6kObmp/vw8iGCHp+LeiCP1szWA0swvnI3mvpCWW9lBUlIe
	 GOtEZaemMJBCirjWV3lTTRKwCHD+tR9CmrDThnVKME+UQ6Wycqz+tS6Ghnk7sT+3jLIUa
	 dwQIdaSimfgq86s2dOIaPSKdVvrKZPuT5kYQuQQkfCcG8kIgiMDBhCdePjAdrgDyz8w+n
	 COU/4YSY8ZAQNMi8T48BspKK4vuhynX01GtW1pugphUQdKV+zDq5hX+d+uFHHtds4r3xR
	 cydW+g8I1JwUW8/lEFMFWF2x9mNYjqGtXbMutT0S4osEOvdtW1uFBHTe2TMYHhOYcag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6S/lLexdJiwV0PsXzIT1hL4FqIeZR/EYncslQ/TZpeY=;
	b=MGLfH4K/wJ5oZ/q1lJMIPN7hbVQkiu/4bHqt23GVOh4Tnwq6b2UAL9TFF2c+PNAzIl/a
	 bmdY1cDYOQr+UWSye8XMQSOInWI54bbIUSNaWifUP5i7QX/QJUepqOy/I0r9DPvQkBGut
	 K44YjEGo4I7Z1fhsKAR3+TCpZtC/l19TdnRciYCsiydHjzQdnP73S8SYqfrv5eDGJiGl9
	 ymHnXdsOYW052RMj5gDslMcgWwE/uhcrBBEKD60WgcmQ2s9KnRV3Glm2ZQnqVrRQlLwBS
	 WIX8k5nGUP62E0o2SXdoQ/Vyn7RXSW8Pcsl5HGgveaKNveBzTVXilaxxLpHLnseM91w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a0DDhjB/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D22606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 21:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0DDhjB/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso63745475e9.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 13:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798578496; x=1799183296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6S/lLexdJiwV0PsXzIT1hL4FqIeZR/EYncslQ/TZpeY=;
        b=a0DDhjB/zQ6LD6JAif2DJwtD+HcU9YABnjxPabTCKmGxyE1s7Tn5hhihqJHbUpBbd4
         3x/sllx3RiWTZnmVq+V1g4JelaN+kpvOHxTF7BFaQYYykrL/vDTBwTxFatKIRzpoUfzU
         L9l8hGu36HjkzADFlHJbG4UJXdGzl/YF46Mbzq4zB20gg17CGwbqaWBE1kFuQXg5mgjx
         eeXKEHujYL0NJdd15XAmX4h2nk3S4XyskW+aDdS7Uncmk2V0QUweaz3kOul8GXk/QD/7
         SNQCzOsocTBqTuk+daY5TqACddbWp25x/bJsX7T0oJqlBLaOIu/c+8wc7bU3cM6WSz7H
         oVHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798578496; x=1799183296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6S/lLexdJiwV0PsXzIT1hL4FqIeZR/EYncslQ/TZpeY=;
        b=wIA6ZApyLPF3iM1kPr4sa4jkEwn8cwybA/d61zTqGXCNdf8FuWeyxflw7nw9P16Jut
         QV29WVNrmrph/wPTA/yO637ZY7kBu/pABt/gKGpsKDiDevRUc9Cp/dj8Mmc79Hw6d2VI
         CAom5mRNHCym8JT6NDA9DOsOPBMWpcorIu1upFqDnNy4rVRPAIoSznbyaVtzLQW3oUeI
         KHWO18pZKL2AraZ/kQRZkBfDXclqSv4Rh0n4/FWbPgZV20dwNbidqoqfm9mmHRvuQWak
         yAtOOI38DRw5NFvEFDsH3OKEW1xa8YoJr0V9l6CNNRS/tDp3Zg6o6KvGz30MgN5UMxbS
         5j9A==
X-Forwarded-Encrypted: i=1; AL+hErEtveCnkm9T1ivcf3u19xWE0QAK/utRFqx5Rq1VQX0U9knwcuub8BxYvad4Xqt/FWQCjkxHls0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWFe/OddZsrXlZSZRYQID+QpPZbo+K75LakolycWJ1g0t68CRl
	9C3wjHbRRhW/l9pAt8Qu+CYbEoG1zo7EP6pShoF8nSBc9ShY1OLrZYLMix8rrty1
X-Gm-Gg: AZFdTZcI3pGabL/hlQqx1TTLuMS3ORBo2up/lzSqHaxJw6DFp7exCEOodpj8/MB6PUM
	Q0gQbp9wXk83etViKkBow+8aVBSBKNrjzdhglb3uFl6m77Nk82INILruHIL0Vf8a2tHVSqOsctR
	6ggNS6qS0lOr2lVMlXzSfj/sIgBKtzUqf2hH40PDWg4AzEYIxCOmcS3aWoNot7zklvAaAPyDEkq
	iKEjSCHCdnDNmFd2lQf3FjXUoawUrp2ak+bEHLfaoyHQGPVqcHuB7yP2dCjtW5eUghfs3Yket4k
	eH9SiIPQBeBIFGIIHjHvCoEeaHSeaiuUJsZuAG4H4FNZRHHpghoU49ePhbCeu4NXTxfSlud0BOj
	7j8X18PVsVUvotGmwxne5Y4D6jxlAWvETpVoBc0DhGXJpU5w0cBcZTA7hTpKpu5cZDlBnWfQR5w
	64uO6Fpy0GLUYRU6quH6y5w9y/TDqd4jriC9/sbdzhnDcmHn3m+brPd7J1eDLc4Q2rxo5y7kG/3
	AUrGwClemWW2BCjIEivhsOcGXGk9m8YaAlBKDkYZlyyDb3hoYEbbR0nb1kwt9ICd82naqiM4Jd9
	i9qDOd7GZ+aV0iPtngvM0x1CsQQ0m7eYz+XCz4cIpdZvW23izxOTVfstQ8ucIQZUc1ZbI5w+AC8
	STJ/Z6hLBPUwe+NQLDT/8AjmlLe/t/dW8sv28D0m6N5cHUstWPlPr846efw==
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a99 with SMTP id 5b1f17b1804b1-4bf39370d84mr98633905e9.11.1798578496119;
        Tue, 29 Dec 2026 13:08:16 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm66180665f8f.23.2026.12.29.13.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:08:14 -0800 (PST)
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
Subject: [PATCH] clocksource/drivers/timer-sun4i: Never program an interval of 1 tick
Date: Tue, 29 Dec 2026 22:08:05 +0100
Message-ID: <20261229210805.189766-1-igor.klochko@gmail.com>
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
 - The next start has no effect, the timer does not count.
 - The interrupt handler acknowledges the interrupt and programs the next
   event. This start works, unless the interval of the start before it was
   1. In that case the timer stays dead, with no interrupt left to recover
   from it.

An interval of 1 is what sun4i_clkevt_next_event() programs for the
shortest event since commit d21808328225 ("clocksource/drivers/timer-sun4i:
Advertise a real minimum delta"). The core asks for that event since commit
d6e152d905bd ("clockevents: Prevent timer interrupt starvation"), which
uses min_delta_ticks directly. Before that, min_delta_ns kept every event
at 1 us or more, which is far above the limit at 24 MHz.

Raise the minimum delta by one more tick, so that the shortest interval is
2. The start after a stop at 1 still has no effect then, but the pending
interrupt always recovers from it.

Results for the sequence above, about 780000 runs each:

  shortest interval 1: stopped at 1 in 31841 runs, dead in 31841
  shortest interval 2: stopped at 1 in 32379 runs, dead in 0

Fixes: d21808328225 ("clocksource/drivers/timer-sun4i: Advertise a real minimum delta")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>
---

Notes:
Validation and text for this patch was AI assisted.

    Tested the register sequence, on an R8 (PocketCHIP), timer 2, through /dev/mem.
    Other SoCs that use this driver (A10, A23, V3s, F1C100s, D1) were
    not tested.
    
    "Wait for pending reload before CTRL write" by Ondrej Jirman reports the same
    symptom on an A13. Waiting for TMR0_RELOAD does not help in the sequence
    above: 15393 of 15393 stops at 1 ended dead. The bit was never set when the
    timer was stopped in my tests. So this may be a second problem, or the same
    one.
    https://ratatoskr.run/linux-sunxi/2026/07/17318628/t
    
    An alternative is one more start and stop in sun4i_clkevt_time_stop() when
    the counter is at 1. It also gives 0 dead timers and avoids the start without
    effect, but needs one more register read for every event.
    
    Kernels before 7.1, and the longterm branches up to 6.18.y as of today, do not
    have d6e152d905bd and should not need this.

 drivers/clocksource/timer-sun4i.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-sun4i.c b/drivers/clocksource/timer-sun4i.c
index c2d04ab7c..9624b9ab3 100644
--- a/drivers/clocksource/timer-sun4i.c
+++ b/drivers/clocksource/timer-sun4i.c
@@ -207,8 +207,13 @@ static int __init sun4i_timer_init(struct device_node *node)
 	/* clear timer0 interrupt */
 	sun4i_timer_clear_interrupt(timer_of_base(&to));
 
+	/*
+	 * A timer that is stopped when its counter is at 1 does not count
+	 * after the next start. The pending interrupt gets it going again, but
+	 * not if that start had an interval of 1. So never program less than 2.
+	 */
 	clockevents_config_and_register(&to.clkevt, timer_of_rate(&to),
-					TIMER_SYNC_TICKS + 1, 0xffffffff);
+					TIMER_SYNC_TICKS + 2, 0xffffffff);
 
 	/* Enable timer0 interrupt */
 	val = readl(timer_of_base(&to) + TIMER_IRQ_EN_REG);

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0

