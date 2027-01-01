Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798840823;
	b=x1ChXFKWRCuvqA0PgyMVVhIMbPWptHEWTULVHzMJchENiWQ2PxUgvVdj1w/FXst9xwx8
	 LRzASahtl7dY45NXN3tWF+KKf7LCUamaI8s6J+Er/Ts5JNllhIEaws4OFdWbdR7fO/QuD
	 wMq/gsdFqBb+9D6PvpEPIYebQGnXMVaz0PWBfrtCNN8Jqw2AmmKFY6AhwLt8zbRxNu4aV
	 f24hs6YrLPFuNA+Bu75KczAxMCG2vXSJjkojoqunxARbp+c/kpHBCU5jP4VW1GsusvcWD
	 lHK71HuaFvVmXHV4NN+rD36afdO2+HTEPl9UdvObtWH8PCZPpyGcDSHI/cdmOcgj4UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E3wX+wpCruEU7epvVO1TvFuzhH59ty/ym0BmhWADaKg=;
	b=1hy41TcOBR3diUFTonGJbMUl8/U7VZRMYRUeTYhykT4gfEWTZiXnxxeXLoyg5z3BFP41
	 9hen9laYiljvwup3XVMbtWFvwbFFh2zzzq/vzcSDoy0MyLOelIrydaL44TmlK4xbxw8qd
	 nxc2WRxVeWkAM6s9PxD9cGcpFY3Up8JHE5Z1760/9uke+cHENefSiH50Y4hbbLjA4+/P7
	 ZgdC938AsWqZj0Zmyqot4peh3uUmhzPWum01D+mpELSaYKdP1o7gQYgs4IykvMmJ9Uo/R
	 7XKFYoZuNJFkxCVMMbKmK2vF9pxRU43yaP8sC0dpxef3K7agiizGQ8X8P5uvsri8FCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppaIp5xn;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF400606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 22:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF400606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppaIp5xn
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso58001835e9.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 14:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798840821; x=1799445621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E3wX+wpCruEU7epvVO1TvFuzhH59ty/ym0BmhWADaKg=;
        b=ppaIp5xnmCzu11rZzcOqy0qWULVzVJ/9o6snIUHXELq4Luj+W5vofDbJGEJlS28w/O
         elXqPbzVFXhNvGAQQPIONy7MXEwlNn+/Hg3FVKP1wJds52btWkSmOTR+68sgisfyOaT7
         eSv3Fs4tM6zymff3kwd/T5Reh/h5cd80Hyevm1pnMh+n4yksVqz+B0TG+8iA7ozHis/A
         500+pJvmcO8604RYhfkHBBA7V+TjXF4kOm46Snyyiswh86p+uYeCiHba92ySxSMJi/KC
         m1H3C11n1Og5QZ16yGWEGQ9FqCUxbxdLKnOXVxj+kGpYNqbwMRZ5JkwnN3XTsTZJdTRu
         OYYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798840821; x=1799445621;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3wX+wpCruEU7epvVO1TvFuzhH59ty/ym0BmhWADaKg=;
        b=fuyjHMuwLjuvlmcPLlEXdVa7Vg8aZP3P4H+W4s6ai1HfbgySgOpCu7MRaHjA6jPTt/
         S5Pna9E0H3JKNjZG9ddCkbiR4elcMjoc+St+14yP9M9mqJqCm5ObrcbgvK7V2MUQZd/A
         ct5v3YDiUG8Vq+1NaCXoWFUVmNvxwp+26CM1kEoD8hF2Fvwj3hqZse+VtnMUjTPLPg0J
         9z3pUe8LVyj0fNLm1ey1ykpoVZUx4fpUKrMDHL1Ie8Ebp8yvFSwnH24rsJWtGeHUTWPx
         T36IpTrCtPlOjM49Nwongk2SHv7uty09ZVJ4tqOoSfY3eXASYiZSAlGNmQyaonuSYPrP
         siGg==
X-Forwarded-Encrypted: i=1; AL+hErFVcYKC2IQV6bLsDUuTCxiXjYIjEGiPOyyl7Gg5+ED7vKFqZQ2smcyKm/d0nxe0ICo+WISmNmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPs69tftP9ssodpUzloLOYcD4KdUfc8SLdLYvcxnIJyQF4wmB2
	jN3LBSZZPX/a7/MmBnIxPggKB0eob41oqSwsdQpoybg7ylUKkb09hrbk
X-Gm-Gg: AZFdTZfSEoSZ7Y/yLauyz0/YqE3/NmPr50gpZ1I79W9Dws3+cubUWNVuPGzHCa7kb9Z
	8ze/KkRH9mEjHxI/eTvGWZwxIshe/ipoDYRXnAbT32jaTlgOtgKjeWn3X+JgRyzJkXlb1s3yMIa
	vIzMgAjc/b1lc1dEkfcL9Rdn0RVOau0v5mcPqzCMA1sp6aGgGQygVDM5VMPU7tXyrUO9JG6svGw
	jTuE8Mmq8g07uYIxOiApAkkOgSedeXPJ6YBRbhawvWFUiDvfaQmoqMRu8SPvLdRkeyMwcGZ5K8p
	qkKwZ9hHsiMzkQqzKiV1hN0Hs44r7F599cGycmXMtVE0PsrBAw/36mItVRh96yUb7bccPsumIHZ
	XwVn2kr9Lncu5xENzNw2QdlFi+8HZ5WKepYAhF6QcDB6gmxF3LcqZpC/hpOa7C5e4t/gn9ACrJL
	ZFgrmXJIa7pp88O4LgSMlvze4eiVNjhydQ2s0nRkwd6CRPvIJSxEYbeNBKXOHsr5OQVCXBPlWiR
	/RR0z9lJoP3q9mo3vEWPVL/Esewod6tpwxq1QPvQxOVLvt4geUlHSC0LicFylP5+gpa67naC2d7
	MwiECmODzAySsII2Lhew3pZZ8cLbRcWYMxxMZSOzUuv1d3ynD+9OeW2vQIAhcPp0QeiR1Cp7zQ=
	=
X-Received: by 2002:a05:600c:e41a:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bdcf85be78mr423822515e9.2.1798840821340;
        Fri, 01 Jan 2027 14:00:21 -0800 (PST)
Received: from localhost.localdomain ([89.16.219.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm697769305e9.3.2027.01.01.14.00.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 14:00:20 -0800 (PST)
From: Stefan Dej <meteyou@gmail.com>
To: linux-media@vger.kernel.org
Cc: dave.stevenson@raspberrypi.com,
	jacopo@jmondi.org,
	sakari.ailus@linux.intel.com,
	mchehab@kernel.org,
	jai.luthra@ideasonboard.com,
	hverkuil+cisco@kernel.org,
	linux-kernel@vger.kernel.org,
	Stefan Dej <meteyou@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: i2c: ov5647: Reset HBLANK on mode change
Date: Fri,  1 Jan 2027 22:59:39 +0100
Message-ID: <20270101215939.11543-1-meteyou@gmail.com>
X-Mailer: git-send-email 2.55.0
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

ov5647_set_pad_fmt() updates the range and the default of the HBLANK
control for the new mode, but not its value. As long as the old value
is inside the new range, it stays active. The lines are then longer
than the mode needs and the frame rate is too low.

Set HBLANK to the default of the new mode, as is already done for
VBLANK.

Measured on a BIGTREETECH Pi 2 (RK3566) with kernel 7.4, each mode set
after 640x480:

  Mode        before      after
  1296x972    24.2 fps    32.0 fps
  1920x1080   25.0 fps    32.4 fps
  2592x1944   11.7 fps    15.6 fps

The bug was found while testing the camera with the help of an AI
coding assistant (Claude). It also wrote the fix and a draft of this
changelog. The measurements were made on real hardware.

Fixes: 87b2b6cef208 ("media: i2c: ov5647: Add control of V4L2_CID_HBLANK")
Cc: stable@vger.kernel.org
Signed-off-by: Stefan Dej <meteyou@gmail.com>
---
 drivers/media/i2c/ov5647.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/i2c/ov5647.c b/drivers/media/i2c/ov5647.c
index e1120ca688..998a36133d 100644
--- a/drivers/media/i2c/ov5647.c
+++ b/drivers/media/i2c/ov5647.c
@@ -814,6 +814,7 @@ static int ov5647_set_pad_fmt(struct v4l2_subdev *sd,
 		__v4l2_ctrl_modify_range(sensor->hblank, hblank,
 					 OV5647_HTS_MAX - mode->format.width, 1,
 					 hblank);
+		__v4l2_ctrl_s_ctrl(sensor->hblank, hblank);
 
 		vblank = mode->vts - mode->format.height;
 		__v4l2_ctrl_modify_range(sensor->vblank, OV5647_VBLANK_MIN,

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.43.0

