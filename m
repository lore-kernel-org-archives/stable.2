Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846860;
	b=vvYVxolD9QLXtnEny8s4EPRCcIlxt2u1ZXSHz3c6PT9mOWcxMeqfN/osxckHqLDsz+j/
	 sX3rhFaCxOnDAIlN0+v35GSXxb7OBuQnUzZi7ZRAwzdr2FNwDedf/UK/HWqfXOK1SbD7d
	 nmpYA4PQ8TYGek4/v0i8GiwakpEa57I/nbBs3wsddEAeih/WMicMtpwL+eV64BL2UtrDL
	 GeV3OmR5MMlSP+kKZkFBbPRfdIkCLP5OJ0yBfR3kaOWfaPCSofL2qNCkMl/lWdIRgkwV7
	 IH3LjM/7mw8cX1rkV/OC6BdxwFdLZuMLPUd/BMFvEivZGoNY6+8REkQEp3DDZzoYbeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4r/0Ijd9P9uSNBAJf8XWDXLRfFUF3uLEecdLnWZo90Y=;
	b=wgDe+hfAIThlf+8135QswP/2RWmHYeTIli8jOo/Yk4xKwxmQgmJcjeKHCk10Ypou7qQB
	 1Zqsx1/VgN5yxWh48l2Tn8SVhylXxaPxPNk5ycKfCOk0LHX30uhInOeX4PhwryDIc4CPb
	 zxwZTMvu2UrMCOgJCLiVJM7vIJEg9d9R581l172/62365tiGQub82Shc0UKsvkLWUm6SQ
	 0yI45l4asEThGUwUnJx2MdqzHiHjcOqULGvJKyUGrHYOtKLBToulLRrepflrKr6grrF2F
	 2D1YqLbGIB1PDDUrtLEqzl2YoDfV4C5ccYnS27Gw2auxF57CHO4YjgXVr2aEiNpyxKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuNgwJkG;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3A0606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuNgwJkG
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f717c964faso8737985ad.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846859; x=1798451659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4r/0Ijd9P9uSNBAJf8XWDXLRfFUF3uLEecdLnWZo90Y=;
        b=cuNgwJkGmds6Tq9XhVoV7uJmH//HAdM0iD4Q+vqd5t8bmPVYVV5PUlnu5wLEQK3KC3
         2FYrIzFmrBf/C10G9uNXbIgaJ5sbbtabRvIxkEd4FkjQtpwNRG98Z3HnbtYnnD7Dbb2h
         aMQiwmUUYSjZEGTKsZCXmbviRZHZIp30GBTSd2STOLvbXaQZ4bzq7VAok/G2bXvRV1XE
         m/cGvdol+8NLSHoU4Ef2xL8OEnHjgHTxvdDOwNIOdp01kw7oOnnG0dowF5Td+OyHWTgR
         aoRex1EXFo5mtSnTHJtGtVk7PBd3GkCC29aV8utm3Za83PdNaRxo4xXpJadJLei/aAtQ
         13Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846859; x=1798451659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4r/0Ijd9P9uSNBAJf8XWDXLRfFUF3uLEecdLnWZo90Y=;
        b=UAlBL7PVY0oCuwYWxP0uKelziEvEYY6yA9hR11BAEN+gEWuVC0lPEyItyJcy/cXzmP
         ATCfZ4ws9ZpSZjJjNpjBTCqXZzj5rqAj+DQx2SxwUptEuiZTXR/qX7UTAwJViCk746HM
         mBSoiPv3b4ii0TmiWtILgQ5/Nuxsw+h9wkXN1p4N6l2lLAonJcmdh8m5SHCZyyxsMi/C
         TVkrhR68qv33JIVKUeFJ7HH6lnR2FHvzQn2qggd2QR2gk2dc1rXqOgBgtGtNzTUj6elU
         Vy6rxz/lnVIBHVjutbqht3Z9rN0MiXXPMYKnSJ54AnJXBnd9+nK7fbD+F3cgN9niojsc
         rLvA==
X-Forwarded-Encrypted: i=1; AL+hErHt8HJBDSGcozmBkkpehZu/tj7CSPuOS/HaJuL5P4bufha/gLAPEv8x3/IU11nOdT0tj1hs3Fw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDxlOmyODGjUCtDT8VKaRIF8/ex/7VClcGA17hBxHiUOJ4Acoa
	NqHf/L+5n54yhq0ZXaze1FIlolTW51iGc4iwapsxYH41MoyrZGDW6O/M
X-Gm-Gg: AZFdTZeGD5WNitmaX8M+NZIYkFl1ItnnGF9s8fg9WOKyA8TQPixFVeyBZwzpSJ89Asp
	5H+Gwe+W8KbUPp2K32o7cefTwJ+OFmFvn0FOF9k2bgb5b2tuJpt8974bpE0nwpyVPKgRjpfq4PF
	Y/fqycpbmkr2uPkfcawdRunFicEk0KtdFzJAU8/GISmFy80c4pmj3oNzs+a/OnPw+ivdCSQ/EQ2
	/0niPffE3UUWEgRcv9IBgcd2iZq0W2EyELmrm7H5URssjNVqZev/jxy9vQicl52nLLw6am3SL/R
	5t7F2Nxvpbjt71lLyL8yv5wMKOrUGfCSjKPP12tIpw1SVfOwDgMN8PK76lp2Kyg+06N7HhgAOzy
	OtAVAXhBZ7vnNPe/vJXrFFc+icUXtOHWIJzGBmNfpfPvKEUumDqpcy+FFqQ2BLcHSNf4IUJuS/O
	E52CgODelNzZHXEV6zE+N/G+MQEIL04sJhbTI4buudNcXtG0lIosvSSAtmjXFRlm/wB7hjgP7fv
	LlJ308RI6yt54dO1ui5kERWbFjL2TaDmOwLw8bmtcdJd5CZEXlCcxIPx+3Y6hmd6zoG+y2bs7hf
	VJVqkHZB1FUUvX+SH5jJODJU/v0E8niskf7pt8IqhWPI14pVfIKtP+kDU1oR+kjF5g==
X-Received: by 2002:a17:902:fc8f:b0:2f1:aae1:6e15 with SMTP id d9443c01a7336-2f58d219faamr52044495ad.60.1797846859188;
        Mon, 21 Dec 2026 01:54:19 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm4101655ad.41.2026.12.21.01.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:54:18 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	Nuno Sa <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] iio: adc: ad7124: fix divisions by zero in sysfs writes
Date: Mon, 21 Dec 2026 09:45:45 +0000
Message-ID: <20261221094547.68304-1-vineet789thakran@gmail.com>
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

Two fixes for the ad7124 driver. Both are divisions by zero that a write to a
sysfs attribute can trigger:

 1/2: writing 0, 0.0 or a negative value to the scale attribute
 2/2: writing a very small (0.000001) or very large (33554432)
      sampling_frequency

Testing: there is no AD7124 hardware here, so I ran the real driver in QEMU
(arm64, KASAN + UBSAN_DIV_ZERO) behind a small fake SPI controller that
emulates the registers the driver uses during probe. The before/after output is
in the notes of each patch. The fake controller is a test harness only and is
not part of this series.

Changes in v2:
- 1/2: clarify the testing table (Andy): 0 and 0.0 are the same input, UBSAN
  reports a location only once per boot.
- 2/2: add Fixes: b3af341bbd96, the 32-bit wrap predates the fractional
  frequency support (sashiko).

v1: https://lore.kernel.org/r/20261219164054.155340-1-vineet789thakran@gmail.com

Vineet Thakran (2):
  iio: adc: ad7124: reject a zero scale value
  iio: adc: ad7124: do not divide by a zero or wrapped sampling
    frequency divisor

 drivers/iio/adc/ad7124.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

