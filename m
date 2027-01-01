Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762806;
	b=YvkSMZdrvO6phqJ8jFKauVUZWMJzV6R3TZMMi3VKiAAB6XU81Y+GBfPRwxvxxIGXoVgx
	 y4Br00D240HjCe/ehXxSLj4dcykeJp+apjz+12dbl/eisO63z7ii05iXfRhrs8lPrvvOn
	 QW7Mx7gk6E2L84QsvaVOlyWjm6OIZ5wDk3TRInqXa4iF9kjzwyXYv3yWdwZFVWGLEoFaB
	 XwM/s2Db4ZR798WlvnIxgBna/DeAcgL+5atxloN5qHSgalAKZL0p8sEgAp5lC+XPwEL2k
	 5Izak1lwlmELQerhgJ1Hvtj6/uRmc/u2G7c81YsX4Z1z3B0rqzrOEk9+dBMjEQZz7KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=24IdwrS9RIz4oCN185y05bP5HvM5mS7OstXj2vMuFdM=;
	b=BQfKCd/qBXr3g9CVwjv0aw2eoxHzB7SQi26NZ4NpkvXfDSS3469FN5B15ZCHTXhOyQ7X
	 n1UGEgDcykx0N5xF0dMWt/ZYVExqKGDpqku2FfyZbrpaXcxMW8MjWEXaQP1oFLwN5nxuP
	 52mKE59QREjvs+XWyZ1hlb9nwHy5OAAHaF5/EyBwrpOf0nciWb/B7mpiecEYY45Y8g71d
	 eKBLgGgKDdswRnpZBP9bi+rtI/WIp76pF4ZMMDpWq3qmZM7/nv/HBzWhxXqbX7L0XkGcH
	 Fe1b9ePdS97r8M+bw3sN+pjNbrz2NadxmGDJyvq5s3atrkSHbNy4dpftTAzc6Yly2RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BAJZTD/Y";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A54606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A54606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAJZTD/Y
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso5433476f8f.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762805; x=1799367605; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=24IdwrS9RIz4oCN185y05bP5HvM5mS7OstXj2vMuFdM=;
        b=BAJZTD/YUHEGEktUqK8y912TSoglCYV5g3ckRokNfGsOvtIzMx+I9vIqLu/hXTQLkL
         8WbcqpyatRJib6cWAUY8JboinmlZdXq0Q3kZE83B1IvSRmHahaDO+18fNaJ01PTj/mgb
         wqaR7jIpXZrKwI2SJb2cPl1elNjTRy36hJrb1U4Yh1ZJ3h61QfDHtQ/nLBo270cXDRJR
         4a0YvLIQr0wm+T9V548bb6fxTJbwHnjk7gE5/nzVomHzp5yNBuG7VQ9eMkPF80Va2eua
         vlyHLOLqPkzeHj2rIkcQsICeB79ylfQ5/F+/KUSdDeR87KfbOkmDbaDEsNieNkWDybdV
         u2Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762805; x=1799367605;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=24IdwrS9RIz4oCN185y05bP5HvM5mS7OstXj2vMuFdM=;
        b=gKr5lNruVeiHHTOjYjqnVuojmnYEKFDFt4vvgER6UImlh5jGD8V6XNEr2p7sTLBksn
         Wo/G7SP6/0U8HkMxybTodkFZ/nNJiLVECrhoAt+aXtONHD+kHV1viu17eNE45oEo9S0r
         KJHZYMx/psS9yyWTlhjCc6lPgR+c2nt2062AvW9T/rV4l5gAlv3aKgTmTkVIEzEDuPXt
         NWGhBDiKUwzac4gstRBdunI18XTDbn2fVmdmgXY30dl0TLnxUfAZWXRTrMKjCoDy/0hE
         K32xYBk0Lfbd6gUdxI2rCMMYAdb52HV+KBwYNf4Vuq6gW7Y0YhGJsaqVfwJqQeUzPuHA
         Exug==
X-Forwarded-Encrypted: i=1; AL+hErFux6+J1DfYKOv/0Z+pxCox8TJ4e8AaFIYW5cD6jPg9fhmBnZMLYqdjUqIF4H5J66lopS698f0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZhF9JXhzFoKtiJZ8dEt2+Uw1Zq2Fk0LXpmF3kTQvitGVzVbsL
	qLCyuI8aLPsONOAyPG5tCA0yrSgP/lhl+WcX18al3AwupYusxA2k8Acj
X-Gm-Gg: AZFdTZdP7aKEeopCuh0RCmXdBdBNVbGRIB+uKmZHcgEQd4Y6UyPNU00gak6Iu7XLtRM
	t57kU57KwOTEcCDvjViSkzE3VNgXy3bLB2LMm7GmUiyMzd6rcEisc7I+Uex/vmMxWRdwmQ6Ch3h
	A1A2WeXvnJwXjSM0BNtPvUtGCXSgpMftbVB1daHGKGeMhScBJSda5bstfV8YaEi8ToxKBk/ZENX
	KKR+70yWsvv16yNesX0V5vWwlmUmOFPpUooA//DZfseIBgssj7UTbM/PzAXlA9IDPKXR4vyEZi0
	+B2ny+sMVHHD3BL6l/oMmLx71oDCf6YpBYmfMy7F1YFYD78GyM6yucYGBAceZUo2A99UXqGWL10
	9cWXdF6P0gy0EcLwjgytyJJtdFlU0I9fpKjSgYo3mgI0L9c1wb/fV1IflALLfGO92CleOeDiPfG
	yYRwNWBjLvcvEVv0Bhveuc0tnqYcZGj1Nd3f2z1EysVVX0vgXJUl2NTuZKXSgR3RLNvdY4lFlNN
	HvcHoqaZblm4TAnkrcQW1a8gdL+98Ef/KetkJhi7VE5VN2idhEy8DYMqn3Y6QkEgrvtu/+Zwjzx
	MK6g2aXYpUR1zZs/S+WETFkiH/RuHbnp4gLW94nyxmVhX13OD6bOtPhRYg==
X-Received: by 2002:a05:600c:524e:b0:4bd:c0f3:c05b with SMTP id 5b1f17b1804b1-4bdcf8c9abemr508911035e9.12.1798762804890;
        Thu, 31 Dec 2026 16:20:04 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm994453755e9.5.2026.12.31.16.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:04 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/4] media: verisilicon: G2 decoder buffer size checks
Date: Fri, 01 Jan 2027 03:19:57 +0300
Message-Id: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrB0w0bSlVxEXJp3oiGjJJCKId
 zety+/B+w8QCkwC7+KAQBsLr0uGKgtwY78MhPzJBl3ph9K1wjzGsOJIm8PIM6FNXtA8X8Y0tjG
 +spC/30Ce93+37W5LshO5+IvBeV4ug3j6eQAAAA==
X-Change-ID: 20261231-hantro-hevc-tile-bufs-578554b45f0b
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Arun Iyengar <aiyengar1990@gmail.com>, linux-media@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762803; l=2203;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=fSGnzMwAyK7WMkGmqTBX5qg1WoTsZwOIVHY6Fh3LroU=;
 b=wMy4RgUItUjX+quuFnF6JNeADWoKjlAc8FZBTqIO4QA5/OeEknWFSTZeWxl2f0aILD8V5nYBC
 8cVeDKrtMFTDYvzBrPvNz4FiIXz7nPDTwY9SQ9VIekXU6P3YuwMe6Gt
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

Three places where the G2 decoder can be programmed to write past a
buffer, and one unchecked allocation:

1. The HEVC tile filter, SAO and BSD buffers are reused as long as the
   number of tile columns doesn't grow, although their sizes also depend
   on the frame height and bit depth. Same pattern as 958a92eea8
   ("media: verisilicon: Check every VPU981 AV1 tile column buffer
   before reusing them").
2. The VP9 frame size is not checked against the decoded format, unlike
   rkvdec and the AV1 fix 02b3ccdb74a7.
3. The HEVC SPS size is only checked for NV12_4L4.
4. hantro_hevc_dec_init() loses the result of the tile_sizes
   allocation (new in this merge window, so no stable tag).

The overruns are device writes; on i.MX8MQ the G2 core has no IOMMU.

For 2 and 3 the check uses the decoded (reference) format rather than
the CAPTURE format, since that is what the chroma and motion vector
offsets are computed from. ctx->ref_fmt was added in db300ab0e9d3
("media: verisilicon: Store reference frames pixels format"), merged
for v6.14, so older stable trees would need ctx->dst_fmt in its place.

Arun, Cc'ing you since you're working on the CAPTURE size checks in this
driver; these are about the frame size and the auxiliary buffers rather
than the CAPTURE buffer size.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
arm64. Not tested on hardware.

---
Orkun Emin Sarı (4):
      media: verisilicon: hevc: Reallocate the tile buffers when they are too small
      media: verisilicon: Reject G2 VP9 frames larger than the decoded format
      media: verisilicon: Reject HEVC pictures larger than the decoded format
      media: verisilicon: hevc: Check the tile sizes buffer allocation

 .../media/platform/verisilicon/hantro_g2_vp9_dec.c |  8 ++++
 drivers/media/platform/verisilicon/hantro_hevc.c   | 44 ++++++++++++++++------
 drivers/media/platform/verisilicon/hantro_hw.h     |  2 -
 3 files changed, 40 insertions(+), 14 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-hantro-hevc-tile-bufs-578554b45f0b

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

