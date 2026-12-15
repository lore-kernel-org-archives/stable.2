Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338041;
	b=s7Nskiu+AoGvu2+83IejF9vwXHWgKprM/HtHtsKmQDfyjZhoi1xJjC+h3UkeTcLzg3Dx
	 pNPooLQ7Wu97wXoraArWcG5PMYDY+Ur2BJBqw4sa2Nikyjb3Z7NYmFXL/wn7+2lBE+tz4
	 fNM6EX7CRoEjHksC8Vdb1fjYRVvyMTqO8kYdZoDcb7cMzMkjxo+TsR2MIN+7B6FpUn/bX
	 hkN4RYiaOGDI1TB3SUYULNlq+I01Q/pXTIoSoC9LsC4tJWLp+ipYFVYrddxj/Duy1j0Jq
	 dJeB1ZxFVn3lbXfNLRmWcAwkwnaWmqtd0VoOwRPNa1ZcIHQ3IdE95uIawBpWrL4DCFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338041;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CW6KdBM8ewlcF1hlKaT/2jH+6UoZzRo2C/yhIGs6imE=;
	b=dVy3WWp8zCs42CBFnwVyvxwEuiP8rddLRGDock0Q1SqdZIJIWO9HEzvjZEab0NkWGzFC
	 L0rfPTYvoDysa7l0CfuK1mk1vJVLibucDwqOXPSVJ7PXIIKwZdCOwGn+18cj7G3Luyk5K
	 kF/fd0zcVA++jga44lXGH2+rmw+mD0zfwUEK+8Tjngo3a/7e2krUtcyfhldTLdQCzSwob
	 HP9rfZSs0lh7XfZWLLXQoq0QHbRaOq14tVsxZ/MSICJl8NkQvAsIOFu+MdC9816ecH0aL
	 Pw24eKrv79eJGg1XhAWTGZkX0ouGtjKmsl9D3O9liIwz44sdAJyA93bhAM83o0cbZjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=APRGQch5;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B84606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=APRGQch5
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 9D8083F6E8
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:33:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797338032;
	bh=CW6KdBM8ewlcF1hlKaT/2jH+6UoZzRo2C/yhIGs6imE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=APRGQch5O2rapKHRZHAAoEJEz4iVcqT+8JzHKUxOT7GISSAgy4NTqiXKYMamu1Hb7
	 USttGbdtE8ZdijQDzK60vgwkrt9fOTf0W9LwB9XEa505o/R6YKgm1oF8eXzTjsC8qK
	 ZlDMOEYjwt/aPbGO5v8k9l2ix2/RWPvfa/9pJuR4iWXKz/FvhG0Ix1q5nOv1Gi9rjs
	 iHqSP7gfpBQ1Dle6Y7d5K9Ls5Lc2MvJw3HD+SHQhkT7VWQbAH256S3Im3E2rUtLgh1
	 r9qGt3sl6pNo0zZ7G3tGdXBJXINYeokB2Xuz5USQaN9vGIWWnYih0qt3J0vLRe3524
	 ns+7lqEn7qPuBD2v2BIXvvNb3hqzUTd129VClE7IjJQroLLpLbzr5AEoJSuD4s2fS0
	 Eghp+8xk2MxwInyUe3dU6iLurn3IXSUstPtcKVZ3apIPxZOrVAEShnVMt3vYmHp2W9
	 WQjFYcvC8ExZWbXdFp1EZlsyPPqIsWY/OzXCAXgIEyU0tR6YdBXoqDdXcQPvFzJi/S
	 Dtpxj7xgvT2MC/4oZPzk95QX0KWGT51j3s76XwDh990GKB7O0HFK9Gn9obiOJb6WO3
	 YXyjrMU1OI6QHyrw3CQWGwkapMSEiZMQNQxu5KfMPMWhwQy2K0uz5iDdYLdQgGGfYB
	 culiPvcUADplkQ8Dzj0t5DLU=
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so880289a91.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 04:33:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338031; x=1797942831;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CW6KdBM8ewlcF1hlKaT/2jH+6UoZzRo2C/yhIGs6imE=;
        b=piiNNjww30ZRWbtN4HokAF7M/omAasCFHs1UWIU/jkkWMF7YB+mGClNRfLfFXHL3G5
         25pd91q5ul00CitxrTy3cbt0A7R3tK+gYmGOIkvHcc7OGuGzfdSuvywqUq2h2FiqLa9Q
         n+XTLNYeP2WmR7xJST+2secZL5P8Motz01Mqn4En+S2YWlrR0BsLDyi7XWEi62qohAKC
         iR1EkMlnckTN2iGQFJlDkkHtbBPX/Lg7i6eia6UAhiCgEW9wGQTCFq0uyojYwl5xaBLQ
         tZALZ5KBwudnzZt+kVJh+GIOAJdX0Tw/YRmqdW5pa1YE7ABMhPM/F+/MgmwyV3pqhd7X
         e+aA==
X-Forwarded-Encrypted: i=1; AL+hErED0EP4UCsqGrGYnXIiT958+4eTRv4Ere/74xfbzkzCtnfeANtENCZa0o+id8+cRX5BNmXP7ZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuc2NdkREkB47HKcn2yFgP/mApdvrejU7iuMve9Pmh+y8I688Q
	uGvrabymfrrsLULOhT/OZM0Mpx30VfIhq4yUGRF6mVtGRMjgMWpOCZhFU57T7etO28+GZ8MbTDg
	hcWSDpsoiD9Y7itdDg2UOBvMZV7tuCYL1mUAZxpEyvIBzobuzRm9S2wDRH2mLtncoGlQj4zW3Uw
	==
X-Gm-Gg: AZFdTZeoBSWu52SCR4I6qAWpefRrTmDEem+SkdCvVPQuTgzoBHLp5+anueYHE7zkHlL
	IvyQShAVyQDAJ7G9zg62ZAQ58FNvJcWVY4wU551i521xHlpbKYa4dpofus4oEGW+hYJrdVkbEwF
	iKv37A8+A6fMKvdJu3g9Y/zaa79afe2BWFoq7jvfvdyyWC+e+zEsFlUAkxU91s/Gs6qDexOfz8X
	R6RW0lIfwUIzWUh9pgW8C4/+TAXZbEsi5QdayGKNVrqDNj7kap3OSyemrgEKqcqgRMryZGhIBCt
	b21xhSkCndoS22+4eYnd2kEKOD4uuMc3VTJPTPYxgeAtRBqOHm1cysyRQyYE2LW69kL2DzvqVkm
	YURCbxWygId1gPFFFnB8A4O93OsI0dsvxtjNnywKUkAEbc1HAhpMr5UJ4Jh57TnHHjVfDSg==
X-Received: by 2002:a17:90b:44:b0:3b8:b7c8:a863 with SMTP id 98e67ed59e1d1-3b93135911fmr1950894a91.53.1797338030746;
        Tue, 15 Dec 2026 04:33:50 -0800 (PST)
X-Received: by 2002:a17:90b:44:b0:3b8:b7c8:a863 with SMTP id 98e67ed59e1d1-3b93135911fmr1950874a91.53.1797338030302;
        Tue, 15 Dec 2026 04:33:50 -0800 (PST)
Received: from ZBook.gateway ([123.208.39.53])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba5881sm3976608a91.10.2026.12.15.04.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:33:50 -0800 (PST)
From: Changwei Zou <changwei.zou@canonical.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	nmydeen@mvista.com,
	cminyard@mvista.com,
	changwei.zou@canonical.com,
	stable@vger.kernel.org
Subject: [PATCH v1] rtc: m41t80: Fix the time written when kickstarting the oscillator
Date: Tue, 15 Dec 2026 23:33:42 +1100
Message-ID: <20261215123342.120479-1-changwei.zou@canonical.com>
X-Mailer: git-send-email 2.53.0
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

When the OF (oscillator failure) flag is set, setting the time on an
M41T8x gives a wrong result. To reproduce, on an M41T83 with no backup
battery (here rtc1), remove power long enough for the oscillator to
stop, then boot. At boot, the driver reports "Oscillator failure",
which means OF is set. Then set the time, check that the driver took
the OF path, and read the time back:

  $ hwclock --set --date '2026-12-14 12:00:30' -f /dev/rtc1
  $ dmesg | grep -o 'OF bit.*'
  OF bit is still set, kickstarting clock.
  $ hwclock -r -f /dev/rtc1
  2026-12-14 12:00:18.237742+00:00

Why 12:00:18:

On the M41T8x, the seconds register (0x01) holds two things:

  - bit 7:    ST (Stop). 1 stops the oscillator, 0 lets it run.
  - bits 0-6: the seconds, in BCD: each hex digit is one decimal
              digit, e.g. 0x30 = 30 seconds, 0x14 = 14 seconds.

Because they share one register, every write that changes ST also
writes the seconds.

When OF is set, m41t80_rtc_set_time() does:

  time += 4;                   /* add 4 s to the given time     */
  write time registers;        /* RTC = given time + 4 s        */
  write(SEC, 0x80);            /* ST=1, oscillator stopped      */
  write(SEC, flags & ~0x80);   /* ST=0, seconds = flags         */
  msleep(4000);                /* oscillator runs for 4 s       */
  write(FLAGS, flags & ~OF);   /* clear OF                      */

Step by step:

  1. The driver adds 4 s to the time it is given, assuming the clock
     will not count during the 4 s sleep, and writes it to the time
     registers.
  2. To restart the oscillator, it sets ST and then clears it. The
     write that clears ST uses flags, the value of the Flags register
     (0x0f), not the seconds.
  3. With no backup battery, the Flags register holds OF (0x04) and
     BL (battery low, 0x10): 0x04 | 0x10 = 0x14. Reading it after
     boot, before the time is set, confirms this:

       $ i2cget -f -y 2 0x68 0x0f
       0x14

     So the seconds register gets 0x14, which in BCD is 14 seconds.
     The time is now 12:00:14: the seconds that were written in
     step 1 are lost.
  4. The oscillator is running again, and the driver sleeps 4 s.
     By the time it is read back, 12:00:14 has become 12:00:18.

With a good backup battery the oscillator keeps running across power
cycles, OF stays clear and this path is not taken. It is still hit
whenever OF is set: when the time is first set on a new board, or after
the battery was missing, flat or replaced. Without a backup battery it
is hit after every power cycle.

Fix:

  - Don't add 4 s to the time.
  - In the write that clears ST, write the seconds that were written
    to the time registers instead of the Flags value:

      write(SEC, buf[SEC] & ~0x80);  /* ST=0, seconds kept */

With the fix, the same test, with OF set, gives:

  $ hwclock --set --date '2026-12-14 12:00:30' -f /dev/rtc1
  $ dmesg | grep -o 'OF bit.*'
  OF bit is still set, kickstarting clock.
  $ hwclock -r -f /dev/rtc1
  2026-12-14 12:00:35.225771+00:00

This is the expected result: the time read back has advanced by the
time hwclock --set took, about 5 s (time(1) measured 5.1 s in a
separate run). This also shows that the clock counts during the 4 s
sleep, so the 4 s compensation is not needed.

Fixes: 1a7ed2fffbe3 ("rtc: m41t80: kickstart ocillator upon failure")
Cc: stable@vger.kernel.org
Signed-off-by: Changwei Zou <changwei.zou@canonical.com>
---
 drivers/rtc/rtc-m41t80.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/drivers/rtc/rtc-m41t80.c b/drivers/rtc/rtc-m41t80.c
index cfab27aaa518..24bf9e87ff74 100644
--- a/drivers/rtc/rtc-m41t80.c
+++ b/drivers/rtc/rtc-m41t80.c
@@ -229,16 +229,10 @@ static int m41t80_rtc_set_time(struct device *dev, struct rtc_time *in_tm)
 	struct rtc_time tm = *in_tm;
 	unsigned char buf[8];
 	int err, flags;
-	time64_t time = 0;
 
 	flags = i2c_smbus_read_byte_data(client, M41T80_REG_FLAGS);
 	if (flags < 0)
 		return flags;
-	if (flags & M41T80_FLAGS_OF) {
-		/* add 4sec of oscillator stablize time otherwise we are behind 4sec */
-		time = rtc_tm_to_time64(&tm);
-		rtc_time64_to_tm(time + 4, &tm);
-	}
 	buf[M41T80_REG_SSEC] = 0;
 	buf[M41T80_REG_SEC] = bin2bcd(tm.tm_sec);
 	buf[M41T80_REG_MIN] = bin2bcd(tm.tm_min);
@@ -273,7 +267,8 @@ static int m41t80_rtc_set_time(struct device *dev, struct rtc_time *in_tm)
 			dev_dbg(&client->dev, "Can't set ST bit\n");
 			return err;
 		}
-		err = i2c_smbus_write_byte_data(client, M41T80_REG_SEC, flags & ~M41T80_SEC_ST);
+		err = i2c_smbus_write_byte_data(client, M41T80_REG_SEC,
+						buf[M41T80_REG_SEC] & ~M41T80_SEC_ST);
 		if (err < 0) {
 			dev_dbg(&client->dev, "Can't clear ST bit\n");
 			return err;
-- 
2.53.0

