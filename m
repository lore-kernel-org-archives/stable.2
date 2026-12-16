Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403353;
	b=besBpJmTM/onkC7K+A/nWvM+8SNn8l+VvGDFqPCpa0izN+Y2PtPmVZ7yeQXyhkJmhfJd
	 W85p9Jz0A6k/szjJ5CRar4zIFGLIBM2q9Bd2QNt9vlC/V18c+yJDIqkEyGR8gYltTtvCR
	 Mwws7DXLqywCHdoVlcZrTZnMkubSJL1eVItxpiBzeqbgR2lEGfEhtDm/jN5rHWWONlUUs
	 NQAOu2J3UGx6fu4YMMPs8JKIekP5i4S9q7/vMEPwEqc5+pNaFftIT0qxWOXf27GK7upBo
	 RsGuMafi8TKdltBO2dV+XsaXeRR8rqVGNCcjvsg9dSK00lgboBmdwrtaNhBg8e+hzLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403353;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UI0dxVWZJsWG4Jqx+U/A2bnCJCKAIt9TFtGAzyoYJiQ=;
	b=JjQdA8Fr1PSRvS1O65w2hldxuNgvyycVLx6BC38jFpCHNB8V9hv7SEnHkc4SrReK4wgD
	 17M0WCFz+j0DzNI+4H40TuwNBPROtZeiRQDwzrPK/BVlV2wL2E1nd/SPLUujNuEj4+8fh
	 /JlrkhtyeOlKjyTCp5taKeVayXfxs30AUC5MFlia6AZyyM+iLAlS8w0AKqSLl9QhBuqK4
	 c30bkE67+6rjld34a51ogkbZFltHekqJbhFu631wwNabwd/eMGR9mYiOIa42RLLLtA+UP
	 h9YBN7xMzKNgBhK38nuyDqXYdrtfh2zNfADVZPLLzLQqa7puujjxFRkeizDtoELVUeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=UaxSBl1f;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506F4606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 506F4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=UaxSBl1f
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 8E7F83F85C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797403350;
	bh=UI0dxVWZJsWG4Jqx+U/A2bnCJCKAIt9TFtGAzyoYJiQ=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=UaxSBl1f8cOF/Johc2RnMi4DHF/jfvIuFGAnjXe3Nysr98vu7L+7+NcMVRBd6gpIF
	 fJVw7QE9mdg7gRsyNOHHezAt7VSvWfWjU7EmHxdG7a6yp64wQHgv/y41sUyfe96vjo
	 geMQL5La+DJRldKx7wxKi5lh171NXreZnOVHWr86hTvBJGToMm9mvcuRLQ/b2Rd603
	 7YzkAkFeqXQWqJC6wZQRTsXTEizVvRMcNO1/HaafpRMkE2tL4brfXqE1uDPezkiYE6
	 aqTE+VbdIiBWQxlwq6IV0CsVGNaA2XEpodMPqKKv5MSiHk16mwt3/8t/gg2a1Z0xsS
	 qkit5AOawiHawMjJrtw2dkE1xYsphcGrXWJFudadts2xOi9xN9wgABnz0BiuHN/yH7
	 /RZLfb5HRu2Ebx0NSvc594vtXYSNxUAaRL4C1Bf04UPc/SvhaT/5x22vchue/XubB5
	 8InZBWuJfDfbKZNCRgqb7JIoHzFVr5zTnoKvp++2SaihDQf14Q++HV/JCP7uisiYbv
	 u5lTGlbRFPR+rKLpLAS/K822FtSuyE+HkGmaD64djwTQxoY6nv9VeTtfUhf5ztvFBP
	 TPLBJI6Sh7P6gTWqu4MVKMcIyVEsUzpHNeYz7LYJithovfWfYNAyWy0HHX1NKtP6ZN
	 Qs9Khnkuo2NxHkTqhnVJSuo4=
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so1401777a12.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:42:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403349; x=1798008149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UI0dxVWZJsWG4Jqx+U/A2bnCJCKAIt9TFtGAzyoYJiQ=;
        b=eMZ0kfQvtau59LfpD1skVaNLaoxVycdsWuMB8e1Da3XNlpIBhoitoxmKk4+POlySSG
         vHw13sgMS+E0vs5df504PbN2UCNcF9ioaxdYWkogqg+uH4OUmW9bmGXHl6oWcMbNRqIo
         3pRkyDLdE9oBRlwTRKvZsJ7e/wJfQ6fwvfU0IB6XEKDbcvsJl4DedD4YcSLJ50ZWiEOK
         qLgL4amVTolSFm0GI7ObPp4DhSQrcZmtUwziMhky0c2EkC6vErzWMA6C6ZcrLAJUK8YW
         7LGwKYt9R3Ia6EP2zxMlyb6twmTwyTLKHf3JCqLRfRGBlM9s+06BWpMw9d/FfK0SyQpx
         bmwg==
X-Forwarded-Encrypted: i=1; AL+hErEBvfYdSrkwBox8sT/HDNUj8E0L560SMK2JWBmRavJdwBnsaNmyhv9nMHT+0d9w2kK8LmKAN9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+3/wzcKsCt+LYTYJZoYQ28ingCUmctWJP22R16jo/aLBCkQCR
	kSH6AWCOpkQU19GG1sBEGgjpoIHzKuwMCs8Gkf1OZ3ricDlPIG3yCTJFwy+GkmjVa9OpdYsSDAW
	kNNB9azwD1lxYmhr7KY6erCgcMXN0kRcF1wjTvREgJC4T3SMoHdmkfMdocmAZnSX7lSYyQYp7/Q
	==
X-Gm-Gg: AZFdTZc7z6Cg32j1Da/dU/aICEp9RF3073qCYa9AHRFE0KsTUxVOc0mXT2wVZ49rbWw
	jm+n0noPf6dYL+4yldTI4HZJGp7OhvlzUVl+MtdSc02IhBTU/bXFrIoPp9Ig0ne8MnPTCGXr4Oq
	n2FAe9FlSvOl1kWmOBpcJ5RHzrcCvWX8tAqJu0pUMFZ+5TEpWVRgu7pl5V7CQht3JG0my4fr8m3
	7T5jQ+JsEmQv3drogpL9pfSJk7qMFbbOWho2dXSDTlwUHkY71ozm/RwnKIuDKXBWmjPgrtWq/qr
	WNSJTWDv0R48Pj+HWGRPBO6zpszrB9OeqCRtFuPmDEfR4U9VYqALSC3boukHrd+XtIH/c/qr86w
	wyg4XQCggrYEx5qwkQILDsgeEbWqGHt1OCEMAtKYSgvr4FATpQFTvRTin9ZXpJMG8mMRONQ==
X-Received: by 2002:a05:6a20:e212:b0:41d:6ec4:cfc8 with SMTP id adf61e73a8af0-42860194c21mr1345951637.60.1797403348953;
        Tue, 15 Dec 2026 22:42:28 -0800 (PST)
X-Received: by 2002:a05:6a20:e212:b0:41d:6ec4:cfc8 with SMTP id adf61e73a8af0-42860194c21mr1345931637.60.1797403348488;
        Tue, 15 Dec 2026 22:42:28 -0800 (PST)
Received: from ZBook.gateway ([123.208.39.53])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm1404372a12.26.2026.12.15.22.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:42:28 -0800 (PST)
From: Changwei Zou <changwei.zou@canonical.com>
To: alexandre.belloni@bootlin.com,
	cminyard@mvista.com
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	nmydeen@mvista.com,
	changwei.zou@canonical.com,
	stable@vger.kernel.org
Subject: [PATCH v2] rtc: m41t80: Write the time after kickstarting the oscillator
Date: Wed, 16 Dec 2026 17:42:20 +1100
Message-ID: <20261216064220.1777049-1-changwei.zou@canonical.com>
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
M41T8x gives a wrong result on some chips. To reproduce, on an M41T83
with no backup battery (here rtc1), remove power long enough for the
oscillator to stop, then boot. At boot, the driver reports
"Oscillator failure", which means OF is set. Then set the time, check
that the driver took the OF path, and read the time back:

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
  msleep(4000);                /* let the oscillator settle     */
  write(FLAGS, flags & ~OF);   /* clear OF                      */

The write that clears ST uses flags, the value of the Flags register
(0x0f), not the seconds. With no backup battery, the Flags register
holds OF (0x04) and BL (battery low, 0x10). Reading it after boot,
before the time is set, confirms this:

  $ i2cget -f -y 2 0x68 0x0f
  0x14

So the seconds register gets 0x14, which in BCD is 14 seconds, and
the seconds that were just written are lost. By the time the RTC is
read back, 12:00:14 has become 12:00:18.

However, there is no guarantee that the oscillator is running until
OF has been cleared, and how it behaves before then can differ between
chips and situations.

Fix this by writing the time registers only after the oscillator has
been restarted and OF has been cleared. The ST writes then no longer
affect the seconds, because the time registers are written after
them, and the 4 s added to the time accounts for the 4 s sleep before
the time is written.

Fixes: 1a7ed2fffbe3 ("rtc: m41t80: kickstart ocillator upon failure")
Cc: stable@vger.kernel.org
Suggested-by: Corey Minyard <cminyard@mvista.com>
Signed-off-by: Changwei Zou <changwei.zou@canonical.com>
---
Changes in v2:
- Write the time after the oscillator has been restarted and OF has
  been cleared, instead of before (suggested by Corey Minyard). The
  rest of the code is unchanged, apart from dropping a redundant
  return.
- Reword the subject and description.

Link to v1:
https://lore.kernel.org/all/20261215123342.120479-1-changwei.zou@canonical.com/

 drivers/rtc/rtc-m41t80.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/rtc/rtc-m41t80.c b/drivers/rtc/rtc-m41t80.c
index cfab27aaa518..ba023fdfb0d6 100644
--- a/drivers/rtc/rtc-m41t80.c
+++ b/drivers/rtc/rtc-m41t80.c
@@ -259,12 +259,6 @@ static int m41t80_rtc_set_time(struct device *dev, struct rtc_time *in_tm)
 		buf[M41T80_REG_WDAY] |= (val & 0xf0);
 	}
 
-	err = i2c_smbus_write_i2c_block_data(client, M41T80_REG_SSEC,
-					     sizeof(buf), buf);
-	if (err < 0) {
-		dev_dbg(&client->dev, "Unable to write to date registers\n");
-		return err;
-	}
 	if (flags & M41T80_FLAGS_OF) {
 		/* OF cannot be immediately reset: oscillator has to be restarted. */
 		dev_warn(&client->dev, "OF bit is still set, kickstarting clock.\n");
@@ -295,6 +289,11 @@ static int m41t80_rtc_set_time(struct device *dev, struct rtc_time *in_tm)
 		}
 	}
 
+	err = i2c_smbus_write_i2c_block_data(client, M41T80_REG_SSEC,
+					     sizeof(buf), buf);
+	if (err < 0)
+		dev_dbg(&client->dev, "Unable to write to date registers\n");
+
 	return err;
 }
 
-- 
2.53.0

