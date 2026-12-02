Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252613;
	b=ku1S5K3JmlG6FOy2dLI6I4Y6/o2ftPpte4Ysag0J2RS9S3ZVyPv0gNzRoPdrK8Lgvt9S
	 iscJPrxPgBsersOxtNNgI1S3u3FZjTXpjxwLjGi7iO2QWTG/kHkS0C/M1XzSqVBT5ragt
	 iORcw/uhyqDc0c0NytOgIGMGlyZOCWRUo7rOI1DaUQDEnSQNNU3nMvgXtnqAosxjoOi67
	 SbRWu5WigkNDOaQNHeDZeP1vHMsg5uHzKaxRavr68j0Houfn0z4fXSpGv0/WRIlnp9vPM
	 dlCfToH6dcGz5WLJ2ZVMZzCdGhOR+/vK7I9V71qjUuDpFtAg1T2ZCfdUf/T6MQvjF+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lQIXKgfw5Tc861Yh3ggEBqvCfz597aQMM2frFNhzB0o=;
	b=NThj7vOerFKGKjJJjhR5yUC57YXXLzaxpNmvYv4kJwMrWEwS/FmI557kXddexsZYgXhc
	 qIR9YmpsmVW0rgDgnyJCYoB8Xv1tm2qRsNVQ2sIZeUmER/ovtyomgZByUgSG4ST79BQ6p
	 Lgz8GGL87IZvZ76WEFFmDCScTA1MNvDQZuZOujt6pxOKHgo47N8ASTCT2BuRvcJ8a+5wC
	 yBorEXDuyIVIlRe2X/o4hEnXWW4fEV7v1l9OE20sOkqz9m4nAmuRIKOajji0Kz2yXm/zq
	 lDSCo5opwlpYInIpB7IvPwzoowqIqq7l6OFwJDBpAkmGJGuYg8qUtdnJqVI0qCLxT6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JidamSwU;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92451606A683
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 23:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92451606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JidamSwU
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3048642f8f.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 15:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252612; x=1796857412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQIXKgfw5Tc861Yh3ggEBqvCfz597aQMM2frFNhzB0o=;
        b=JidamSwUw772kmTr10ZjW9ksikTNlLW/mka9GINWlPL2+Y1t5tjojtFCh810lUsrBm
         yvC/nJfWn3rNlg9JRWiJmZ6/sI8MoV0gJqa06nPaTPCKjyaj6rGrhtbt/o8QoXwpZqav
         zCIdhLQWmEM9/clc9Oyc0svB4OpdrA0hdUrW2pQDuPCK/rUbkUByrgW0n0/mvbqs0KmJ
         fr/y04Xuf6tyhkfBT7XgSxVpRTENMGS5rD/ri8B4SiOhtYiwXGjBp206BSY/hCU3YI5c
         5SyX1F7cN8ZF2548DOe2zyhc3SaiAr1+N1ePronRXCGEHjOpa7+N/FSwMFDN2UEVzkvR
         6skg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252612; x=1796857412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQIXKgfw5Tc861Yh3ggEBqvCfz597aQMM2frFNhzB0o=;
        b=0oAt6NS8gbGY2B9rd8Ss5Iv6jXsbYmgFrnflkYle1WSBkZInCLzliohRMX9wJGF62W
         /EJElAsw0OsCiPTjXLzR01oBLKu4xYzturT7D38ygH2DAkcCG1JsWYA3xRftPYpeCwGY
         sR9qAVBILDw9unfj8XEuZtZh+wiskz4MBvBKZN6mAX8BQlgnrriL9qOua68h4WxgazfN
         E49C6G1R2f07wNthxzl9cn25knRK59bPTu0SlN+D1SRleqexAbT1Ra885c/0xUhjt9o3
         /nISgEGh2ab6SCj1YLToK9GVlwYivRRtaw+SlGqHNOQnJXiJ1Njee/ka6WRHlar/LqcM
         ZMkA==
X-Forwarded-Encrypted: i=1; AL+hErGxPwmoLac68bYMBbZewY03WZlr0soxr0fqvzDqqYCu26wP/SsujEzVO53qvinDHdnXNBmigpI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cLkI2D5G3n5SY8sWwj+XguaIq9BHVVucTKCBPMES8inhmgRiN
	yw6ffIUGQECC4LBG5yj981HVELYsiUdDADj6hErKyd1qk0hVk7ej4HJH
X-Gm-Gg: AZFdTZf1qnhT87QW6GyKcWwbINv12syJzvjc0BQq/eeRPZY5IzP/hWoe64X8hOdt7On
	y7IlKc+WH/PF8ls5rbRO6tBz3hMfc2fTcAncfvWKpypzDg1x3zJmQDKRUnrncPSBh90AMqA6q/v
	2zYgbdW1syciE/NLEYH/X5D7Ag2GeezeMfHyrqjkAdZx3Px3+82pv16h7VKe40h/scNkTekAezq
	7BtgepWVUjKqFpSKnh5+wDHspZM+NAmkgY7DQo15XAUR3+qbKFtOG6i4o4OuSHdi+e22kga2qI9
	dduiE2xbgqdCV7HJOWpySlii4vQORmtUH44HdiEA9KIyy60vJDA5R0aBGmh+yAnFP3BYOJS+tun
	rpZkuLZntr0B9kn6aVGIEdHrZlirO8VRcCOk0CH+aWj/IzaflgLihYIu0ues0QS0jRtQ6xNItwd
	XjDSY1ZkTkoq1r2CQlKTfhXViYIGGTE6HfXBQc287X2qn0OhnXhW6s20loXPhHI0oDcOyTifF/3
	Bw0Kz1LItJo1wJ7CtxKykhpdyjVNGyjkeBI8GS0/mnJvywWmm4J0ABFOTnhKGi4238EJ+7wYfSL
	U156cnJNwxq0gZ1APbRm1vbiSvtJx9wXaGPID0G7hEVNM8uPiQ2obGq1v/GOvg==
X-Received: by 2002:adf:ee47:0:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4abb514608bmr63497820f8f.23.1796252611894;
        Wed, 02 Dec 2026 15:03:31 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:31 -0800 (PST)
From: Gianluca Boiano <morf3089@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>,
	stable@vger.kernel.org,
	Gianluca Boiano <morf3089@gmail.com>
Subject: [PATCH v2 3/5] media: ccs: Store the format set on a sink pad
Date: Thu,  3 Dec 2026 00:03:00 +0100
Message-ID: <affa20f865cd641d8fb38a72762594360f487ab3.1796251498.git.morf3089@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796251498.git.morf3089@gmail.com>
References: <cover.1796251498.git.morf3089@gmail.com>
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

Setting the format on the sink pad of the binner or the scaler only
updated the crop and compose rectangles of the sub-device and its source
pad, the format itself was never stored in the sub-device state. Reading
the format back returned the one set up by ccs_init_state(), i.e. the
size of the pixel array, and the selection rectangles, which depend on
the size of the sink pad format, were bounded by it.

Link validation then fails with -EPIPE for any readout mode that does not
output the full pixel array: the scaler's sink pad format is the pixel
array size whereas the binner's source pad format is the binned size, and
there is no way to make the two match from user space since setting the
sink format has no effect.

Before the sub-device active state was used, the active sink format was
stored in struct ccs_subdev (sink_fmt) in ccs_set_format(). The switch to
the sub-device state dropped storing it. Store it in the state again.

Fixes: d8bca3ed1d70 ("media: ccs: Use sub-device active state")
Cc: stable@vger.kernel.org
Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/i2c/ccs/ccs-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/i2c/ccs/ccs-core.c b/drivers/media/i2c/ccs/ccs-core.c
index 1cc435085..a4af27de5 100644
--- a/drivers/media/i2c/ccs/ccs-core.c
+++ b/drivers/media/i2c/ccs/ccs-core.c
@@ -2275,6 +2275,9 @@ static int ccs_set_format(struct v4l2_subdev *subdev,
 		      CCS_LIM(sensor, MIN_Y_OUTPUT_SIZE),
 		      CCS_LIM(sensor, MAX_Y_OUTPUT_SIZE));
 
+	*v4l2_subdev_state_get_format(sd_state, ssd->sink_pad,
+				      CCS_STREAM_PIXEL) = fmt->format;
+
 	crop = v4l2_subdev_state_get_crop(sd_state, ssd->sink_pad,
 					  CCS_STREAM_PIXEL);
 
-- 
2.56.1

