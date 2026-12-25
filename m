Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186048;
	b=wsslD3w4hTsXubupRPCEXFspD9sY0iFVNIq/zVF43xt5dXtAmDQU9kJbh4Qzh/HMp2VY
	 q0tOIJkLP+DQzWAZQf/hQmC74GLkjB9bnoQTqt4jvWdDmbCmx5pG8yfdqeu/pB0KVDRHE
	 qeEeETXsUbd3SZJWa3+KwcdOnS6Bcq/8/d2I1uieniWRAZrfuL/z8uhFLRA9CrcCNMsyF
	 zhPko92l/w+m21zTYUoQzW2x1T4Q2Lf/vH2vpmhy+M4VDh3FHrm50R49X/e/t66Q0EiwM
	 uQHj3n5wY2AF1BDWqLJlNptWpMj8kmXlOyNIpWW/EyVOlGqiNrhTezgj+gM7YBALFiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186048;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GZ7sKRXw128WreNuXMSccTkSUbeMDhSro/4oEypOpuY=;
	b=w9ih/KhLfoQ1Jk1GwKAIXOFg+p8jTuAsF7ito76EhsOUB/N2X4/8ut8NU1wAFJS1++42
	 Eo3PXEg9KRNR/YHc8XDBpcmnIZS1ajgIXyOHKdjeBu4OC69Rt03y4FshAJqnR5icG286I
	 ekVJOgQb8QrEgbzPE0kO3idsCcoRwvBvUzk43kRdfR1BvWnrFHw1eef1TsS256xBOvFrL
	 offkFtZy0ar0SUm8RHl9XN0pZ9upKbCC9GR/6yUmFLOvH3ImyYsc5GP1NbIMxNHU+uTaC
	 bU8YI4XelY45Oe9whx6roC12B9vhcFl2mmXI9PDIgOpQFk4Iv59BaKEfIwWG9x+zFNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=c7N+UwjF;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5953606A31A;
	Fri, 25 Dec 2026 08:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5953606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=c7N+UwjF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=GZ7sKRXw128WreNuXMSccTkSUbeMDhSro/4oEypOpuY=;
	b=c7N+UwjFmkVWAIUH3hiVVO9fufpxacPNQeNqSHoLFYSIhHLhApWdB83g2MMTLn
	L1UAWWI0JnBmkY3EEYfkRqXQjSofmkPjEUMA1u2dneEOHtOqJmPQX2JVDHwPBN9K
	+9GPVZSacmld9JJ1yJQt6B/yjfrdMcXZhzB+wK/WGxJQc=
Received: from linux-media-ov8858-submit.eml (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD31SIVJC5rpD69RA--.431S2;
	Fri, 25 Dec 2026 16:06:45 +0800 (CST)
From: Sun Xiaoyi <sunxiaoyinjust@163.com>
To: linux-media@vger.kernel.org
Cc: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
    Nicholas Roth <nicholas@rothemail.net>,
    Sakari Ailus <sakari.ailus@linux.intel.com>,
    Mauro Carvalho Chehab <mchehab@kernel.org>,
    stable@vger.kernel.org
Subject: [PATCH] media: i2c: ov8858: Update the exposure range on mode changes
Date: Fri, 25 Dec 2026 16:04:27 +0800
Message-ID: <20261225080427.9c4ce4cfb9-1-sunxiaoyinjust@163.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wD31SIVJC5rpD69RA--.431S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw4ftryDWFWDCFWruw4rXwb_yoW5Cr1rpr
	sayF1YyryUWrW7Xa17Xw4xJF1Yvas5GFsrGr1vyan8ur4agr12yryxKan8AFyDKr93Aa47
	Z3Z0yrWxCanF9w7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcb18UUUUU=
X-CM-SenderInfo: xvxq5xpdr1x0hmxv3qqrwthudrp/xtbCzhV0tmsuJBWTDgAA3w

Switching from 3264x2448 to 1632x1224 leaves the exposure limit at
2468 lines. With 24 lines of vertical blanking, the new limit should
be 1224 + 24 - 4 = 1244 lines.

ov8858_set_fmt() updates the VBLANK range, but relies on the VBLANK
control callback to update the exposure range. The current VBLANK
value of 24 is still valid in the smaller mode, so the control core
keeps it and does not call ov8858_set_ctrl().

Update the exposure range explicitly after adjusting VBLANK for the
active format. Use the new mode's height and the resulting VBLANK
value to compute the maximum. Also use the new mode's default
exposure, as the old default of 2464 lines exceeds the new maximum.

Fixes: e14d3ac81bd2 ("media: i2c: Add driver for OmniVision OV8858")
Cc: stable@vger.kernel.org
Signed-off-by: Sun Xiaoyi <sunxiaoyinjust@163.com>
---
Tested on an RK3568 with a two-lane OV8858 R2A using V4L2 subdevice
format and control ioctls on Linux 7cd8495c0f16 with and without
this patch. A temporary bridge exposed the sensor subdevice node.

An ACTIVE request for 1920x1080 selected 1632x1224 in both cases.
The table shows exposure control values in lines with VBLANK at 24.

                  Maximum   Default   Current
  Before             2468      2464      2464
  After              1244      1232      1244

Additional checks on the patched kernel

- With VBLANK set to 100, switching to 1632x1224 preserved an
  exposure of 1000 lines. Repeating the switch with 1321 lines
  clamped the exposure to 1320.
- Switching back to 3264x2448 raised VBLANK from 20 to 24 and
  restored the exposure maximum to 2468 and the default to 2464.
- At the maximum frame length of 32767 lines, both modes reported
  a maximum exposure of 32763 lines.
- VBLANK requests one line outside each mode's range were clamped
  to the nearest limit. TRY left the active controls unchanged.

Runtime PM reported the sensor as suspended. Streaming and actual
exposure were not tested.

 drivers/media/i2c/ov8858.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/ov8858.c b/drivers/media/i2c/ov8858.c
index 97448fa75a26..7f9ee57f3455 100644
--- a/drivers/media/i2c/ov8858.c
+++ b/drivers/media/i2c/ov8858.c
@@ -1416,7 +1416,7 @@ static int ov8858_set_fmt(struct v4l2_subdev *sd,
 {
 	struct ov8858 *ov8858 = sd_to_ov8858(sd);
 	const struct ov8858_mode *mode;
-	s64 h_blank, vblank_def;
+	s64 h_blank, vblank_def, exposure_max;
 
 	mode = v4l2_find_nearest_size(ov8858_modes, ARRAY_SIZE(ov8858_modes),
 				      width, height, fmt->format.width,
@@ -1443,7 +1443,12 @@ static int ov8858_set_fmt(struct v4l2_subdev *sd,
 				 OV8858_VTS_MAX - mode->height, 1,
 				 vblank_def);
 
-	return 0;
+	/* The frame height can change without a change in VBLANK. */
+	exposure_max = mode->height + ov8858->vblank->val -
+		       OV8858_EXPOSURE_MARGIN;
+	return __v4l2_ctrl_modify_range(ov8858->exposure, OV8858_EXPOSURE_MIN,
+					exposure_max, OV8858_EXPOSURE_STEP,
+					mode->exp_def);
 }
 
 static int ov8858_enum_frame_sizes(struct v4l2_subdev *sd,

