Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440215;
	b=aoEcQgSReBo+FxuuEShp+YUuq1F9YiBlFPjytOExxG//95SKFmCqLWnpTWUrzIxQeozl
	 ccjOf//QMmpkgwKj9z7yZpL0CyG/H35oe4TZnPaTsCi/9Wv3GWXdJlONEWX0xoD1I1crp
	 I25Rf0fZML3z5VbgN2w4ZEJLOCq8b56UrnnRr7lzDEfMIdq0X4/oHX8jflRyOF5U7A8cO
	 WjfDdXQcaGoHKbaXuq38kVN46sS0TmUqIWSBgFM77yQGVh4bt9turbzdh48oGuazxxrjO
	 4Vm+pDQisMqQghM3sly260f0Jrbcpi8t9MjvNAOXeFvrKzc2/t3scbkZ+xx7t2Q3CoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pPot1cvysRROgvoxvcSbbuedUz9H7lxmeWDbKmJI2ec=;
	b=mnheSQwgp35gsVOmmvEQingXqgIpxKzRid8QtyAmK2bfyUeMYdFEV5K45Ak5f+dRRHDm
	 ln8pkO1beMx/N4XL3LYzqK0MFGSYVF7IVVtadj9ykSFrXCssqqRHMEniCBgdaLIWYEQUQ
	 et/UE9SDLmXKZYq1k+kjKkq9wipSl9MeacodVHlsiJG8q7LnVUZ1DDX+w0eJGQrLeqOS5
	 8kE0nXheKvBVCdBNtSPhsOQU7VIupNCf4CQTPu1SBmbrsX4mJrmm72NJgKMycOTl9sWzs
	 +7B5RtWFYK+6WOSx905fElX8AFo7CEGxW9WXAY1+0T9f+WME+7qeyh9AFNMMZdJWclw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iR5OAOSn;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB5B606A685
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB5B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iR5OAOSn
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f554371927so27740585ad.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440214; x=1799045014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pPot1cvysRROgvoxvcSbbuedUz9H7lxmeWDbKmJI2ec=;
        b=iR5OAOSnhfypXnba558izFV2Nvuxc7ZD7s+dNzEir+EmY6JIPir2gxnWc6yE2wMJ2D
         JFF10tVkDcKXLuuZc0SoylMSOq3MZ9klbFvCJZTJoP+1KgoeNugb6k7sG7/ANN3vvg9t
         Kn7m3NSe3jjQ11xsUMmlitsDT22//jgSCym1vnxQTRyOFkmD50oGNOoXUvo9LVgzCJXR
         +1m7mg5B40iIfcEzTwwRARHfmPNmWR/T7yv8X3PePzWqViSC3siyog3QIIZRhGCtvRHa
         /AY/G12BHTxwbOfG3Q61mXX3wfqzNWpKvXrDtBo8yX5nfhFvibJV59EQVWtpTNeNy1z9
         lwug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440214; x=1799045014;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pPot1cvysRROgvoxvcSbbuedUz9H7lxmeWDbKmJI2ec=;
        b=a/+vxy8LaZgDOm210Lbf5aq9dJOTsC4heDjzj8RDy+iBQatwdW5F6mO7buRRNlHpg7
         YATKIPKeiawXlwIPje3K7NYKywm/VT/50535i2MZD8uPVRJpLF1qAOJqfQRNpe/HRFe7
         gobxgvjgC+KtI0DQQW/u0DDLQNFg4I3PvJWX22Rfzbj76uA1e8xqHRRBQiXPLMabtf92
         ZKrdYSbyMglwoiYd6bktBHZPyanm/jR6HegBMv8ozIcYL5QezPywGLRIE1vQ/fkK6fuH
         e0+cDyhK8+R+WlvAOs+Izec45fCKNBso0Y6BDvhDWznC0nR0vCxzuMKIU2DQW6NPg6gC
         Dnzg==
X-Forwarded-Encrypted: i=1; AL+hErFZiT014q4xojeLeCulGhgsjTb2S3AZ/+FcXqodjtoKnAHlCDkRbKqwOKKdg6YKYClGt82KNmw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVWtf+agsc7NU8SEpeYJ6zrf1HsB59EIlo/IdUscw+KLYHLZla
	ZIywVxmxNaW0I6bCUU5hyiaxdKcJebdklvIJDoLZnNAKOUXGBku+sHVY
X-Gm-Gg: AZFdTZet2BHZAy2q7/DvDQgT8JrxnsPv6deErZUszRZoIZowWaaQfdEKzjoJlpQd1UW
	cMsfb/O78AL5pbgr9hi9vUtJZwX4hcC3ZWY1ZgDE2hsASKTj3RlhdYdGENWHLF/dow6ouiJdiPW
	Ea/HGV/Q0nPeH/V4GxdyclCocKp07tMxxEToKxyiBhSYYM9pP9kaopSVzAUROcxl8b4uvbQ/+c1
	67+WRW395nOcynTJCOR/H69OMozErsPiyqWrNs+ftAozt5eG5AyNXBMpaaRr+o7cDklPuVS0pbo
	LonTk7c7r+a3kre5QSst1NBwtjjClTWtvxIFvBYBx4DqnozLeoI1c4T9g5h5wDl5EuEdvnb3dC8
	VjeBay6Py+6X/43foaaBPX91hUCmOWDcRUkSJ9nLK1fsFw+1K4MvRMMoKkN7yL2Me37Cwpt7/Co
	tJVjNITaAYulAdGOVQp8PtoLBvxPPwxjm5eOQqUC58APzFtw+YhvS17clYRdtp7lvfb7Aqf032t
	CHdCOnrkPhMwp5xjBoQkb+IdowkIGwSRnt5B/wYyJnZVXKQlT9lLeu0pGcP5N8dP3aHD9GDEBoI
	MUF5ibSr3U5MV5Y2nTrzOrLFKUaWEnRTJv4Jjvz3KnGtCEBvKuxhdJpjAT7LJUrjkmOuiFac
X-Received: by 2002:a17:902:d4c7:b0:2f7:15a1:50c9 with SMTP id d9443c01a7336-2f77215237cmr127023955ad.23.1798440213931;
        Sun, 27 Dec 2026 22:43:33 -0800 (PST)
Received: from localhost.localdomain ([140.112.16.130])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7d62760dasm53968875ad.45.2026.12.27.22.43.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 22:43:33 -0800 (PST)
From: Wei-Chia Hsieh <jia930222@gmail.com>
To: jic23@kernel.org
Cc: Michael.Hennerich@analog.com,
	nuno.sa@analog.com,
	dlechner@baylibre.com,
	andy@kernel.org,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	l.rubusch@gmail.com,
	Wei-Chia Hsieh <jia930222@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iio: accel: adxl345: Fix volatile register list for axis data
Date: Mon, 28 Dec 2026 14:43:26 +0800
Message-Id: <20261228064326.88032-1-jia930222@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

ADXL345_REG_DATA_AXIS() advances two registers per index, so listing
indexes 0 to 5 as volatile misses the high byte of each axis (0x33, 0x35
and 0x37). regmap then keeps returning the first value it read for those
bytes, so readings are off by multiples of 256 counts (about 1 g) once a
high byte changes.

List registers 0x32 to 0x37 instead. This also drops FIFO_CTL (0x38),
which was listed by mistake.

Tested with an ADXL345 over SPI on a Raspberry Pi 3 Model B+.

Changelog drafted with Claude Opus 5.6.

Fixes: f184a095c855 ("iio: accel: adxl345: use regmap cache for INT mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Wei-Chia Hsieh <jia930222@gmail.com>
---
 drivers/iio/accel/adxl345_core.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
index 6c9080d88c..89dff80274 100644
--- a/drivers/iio/accel/adxl345_core.c
+++ b/drivers/iio/accel/adxl345_core.c
@@ -319,12 +319,13 @@ static const unsigned long adxl345_scan_masks[] = {
 bool adxl345_is_volatile_reg(struct device *dev, unsigned int reg)
 {
 	switch (reg) {
+	/* DATA_AXIS() indexes axes. Each axis spans two registers, 0x32 to 0x37. */
 	case ADXL345_REG_DATA_AXIS(0):
+	case ADXL345_REG_DATA_AXIS(0) + 1:
 	case ADXL345_REG_DATA_AXIS(1):
+	case ADXL345_REG_DATA_AXIS(1) + 1:
 	case ADXL345_REG_DATA_AXIS(2):
-	case ADXL345_REG_DATA_AXIS(3):
-	case ADXL345_REG_DATA_AXIS(4):
-	case ADXL345_REG_DATA_AXIS(5):
+	case ADXL345_REG_DATA_AXIS(2) + 1:
 	case ADXL345_REG_ACT_TAP_STATUS:
 	case ADXL345_REG_FIFO_STATUS:
 	case ADXL345_REG_INT_SOURCE:

base-commit: 440601bacbd62b066707d2ed517be311be9874d0
-- 
2.39.5 (Apple Git-154)

