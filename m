Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648229;
	b=tcdcAdg353w5LEv1BJqbDgs3QAolarYgqrPosLn3jeJ1EAXibr0SvqPfhIIM6Ye/WWQp
	 YH4dtDJIO2eix6tx+oEcdlYun6WQ8tl6i5LFXBvL4ne5SC3ADegyBka75lOtBelyZOcr9
	 N2KXPb/6goVuiIfwNhSIPT3ENJr5v9hmDkzJUx46ps7vR/xF44eIYJuvskyuHu/8aeviY
	 FRtX4GxQzJ6CXHfnEOsQQBT1WPjqI6p+PkrXZeRZyP/ZIaY7y6dErSJPf0HV+aJIAQlRX
	 1U9IiG/77E6QNjk+P3YM6p5cULCCuzEBflqhAmrIAnpEX9tGrHAA5DyO1Y8ubyHft8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VZpe1OMtt2YWxm4yc5R+Lh/l4/gmQyT7MLl0+Ww7v/c=;
	b=jkanPArpw0b0qg1EV1RSLfyN7f+JNnE4rd89nZaHipPKEyOc7+r1WwYtl4U9IiujFS0D
	 Isxw0sxFeK0ZVMrXfE7+QUxqbI2edWgY/V3vYxOtByePR1xebiahG8lYTIfCZhVtpQixN
	 Bm0fx0i5e2o/LNg53ItYrX4UOIC9RexkWOeSMmWWWXuzyA97OevKGrFK0mocWgrgUaVyI
	 C/JamFZtsTqhu6RCx6vQb0Q19+Zd5LBHAlj4fSCMIL3bZH2pFCe/mb5QysFpHywlXoS93
	 ouPT/uQ+X+rSqxhiQ72ZNUrRCV8RWRjT1gYjIuAIqWygCS3iPUZ4ExF6383ho9NUppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVrkhtvl;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A256606A32D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 02:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A256606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVrkhtvl
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e62bd929acso1622796b3a.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797648229; x=1798253029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VZpe1OMtt2YWxm4yc5R+Lh/l4/gmQyT7MLl0+Ww7v/c=;
        b=yVrkhtvl7jK0s3MQhnxAaTq2afIWH/naNWGtYziMNrUn3eXiQiQu6TLu+J62WwkVtk
         y6tGdNwXlCwmX9puuirwT6JaEYnWFSdYaHU1dlaHVMLHQzATZZgd2Qud/iY+Fapmwbb9
         GpwLq7ounS87SNOC/f18k98fDyYPXm6tT4E63o9BKG/ZVQak6iXTXYHJ/1LpK+Jepi/p
         zCt9GEnANXCLKWPseivMrhjbSDAhQsfbkhCeO8fgGavhfFvaUCA3hiXEEIGrPYZVgSeq
         OxrTt/fEr4wLd5fRS1cEaTR77RGGqJIe2Wav9zDCqgGCBzckvNLD2P+Es/HG11kZ4959
         PgoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797648229; x=1798253029;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZpe1OMtt2YWxm4yc5R+Lh/l4/gmQyT7MLl0+Ww7v/c=;
        b=MLUbRFrXSi23CnmHEOKj2kI49oPOV6Hz/8ap/cnjTIoTEbwSw5kq962CU9RLVbTaI5
         m1Hf2mpP1yJJ8Ob4J7UeXdwJzdkI4Cl8bLUIUAAgqLs6dkXidu+RVgv72PTYTGMGmpJA
         U6GV7ajtC2tC82EzhjafvHg1798fKz+A3CsTd7o266CMvpAICGD2QdFHeDNI3pqLEIWY
         w908+fs2bDtmznZ53Bjj/I2UOWCYFfqQH2V8HhGLBf+iAFDkNV2dm4M8U4dXYS/Wr2jr
         7Zj0pw0HeM5XawxAwDfys6TE+li/K0MUSglgPxMFBOZrzAwOtNAD9BT1eYOFQA7mwgwJ
         vsmg==
X-Forwarded-Encrypted: i=1; AL+hErEXsoM7cVlbW62QdwmEtXc792Acj1BcVJRuZ00CUC+YVhywha548C/01qDF/ASl1ukUjtAn8Qo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGG9cB2KyLGC6zxmeCF6wzSh4q0EzSImjCrn+HdFtCumeouX0jh
	Q9MTgo7proY6w1jP/XYAMjcEDqfzMdRE0NxlPpn9PA6KEu1SCUMtK7VJ
X-Gm-Gg: AZFdTZeffqUc7RoBnJ0u4egotuUntXu5l6ATBlSegtQVqssmRUL+5WW5hr2bOBzjtX7
	2T0V1XIvroBbKJTh3LLGUeIxIWst2MnDKdsyzG1oKl2HUg9k8ulhNg3TOrozRt3rkCgHI6jiClF
	UJJlsWHmNClCG3l/FEwwVOkJ/0qMzUl5Pi08m6upqXaNonXAPNO3bIrUDgHrA/DtlI1E0pqI9hH
	gucDeUUsW9GPJZEdWYl2EhSAxZM+HDBVwUIG9XwAt6WmtOERIVWo6qZ+2DzMiHLKJeqy7wPROAF
	3cws2N0/2RV/1nV1AmO9V2wdb7ECw+EbiR0e/Yv75IE/bP6tSrOuT9Fs4t1P5xssQ8D3ZzplhGy
	UxBBBqqmYkTYqn8aP0P76eg/loA41YEXM+FTXjH8ZCyUy1HeT69OiZlXDmtc3GlFc9ZBX0bmzAX
	cg1EvL+fgIWa/QGVaJac8tICbe7mlHOGD++zNHrrxQPV/0kMMXz4eAC+x9AO4FFbsa+jb6zMN/C
	6Ee4NtadW7pfJcpXarooe0M1yQNnvecpKjq3tYzbc1dLFAnHmAq1cqvtNmNG3Qbzn8h9StYdZ+W
	IRG7LI7d4myilX8X+dLnb2wXbBRhD78xG1pVhWKNSMZxTE4KKSUsEuhDMUe+RxRah2XaIggUa4i
	sBOLt4As6dm4xPjbEBW6zrI33YnvzSQwPYiQ=
X-Received: by 2002:a17:90b:440b:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b9b38902ddmr441485a91.2.1797648228690;
        Fri, 18 Dec 2026 18:43:48 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n058152046078.netvigator.com. [58.152.46.78])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm3667419a91.3.2026.12.18.18.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:43:48 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Dawei Feng <dawei.feng@seu.edu.cn>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] media: bcm2835-unicam: Fix refcount underflow in unicam_async_complete()
Date: Sat, 19 Dec 2026 10:43:39 +0800
Message-ID: <20261219024340.2243100-1-0xbeac@gmail.com>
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

unicam_probe() acquires the baseline reference on struct unicam_device,
which is released on probe failure or in unicam_remove(). Each call to
unicam_register_node() acquires its own reference via unicam_get() and
assigns unicam_node_release() as vdev->release. If registration fails
before video_register_device() succeeds, unicam_register_node() drops
that reference on its err_unicam_put path; once video_register_device()
succeeds and node->registered is true, unicam_unregister_nodes() calls
vb2_video_unregister_device(), which invokes unicam_node_release() and
calls unicam_put(node->dev).

Because unicam_async_complete() does not take a reference of its own,
calling unicam_put(unicam) at its unregister label drops the baseline
reference held by unicam_probe() while the async notifier and platform
device are still active, leading to slab-use-after-free accesses in
async unbind and unicam_remove():

  BUG: KASAN: slab-use-after-free in __v4l2_async_register_subdev
  Read of size 8
  Call Trace:
   __v4l2_async_register_subdev
   v4l2_async_nf_try_complete

Fixes: 392cd78d495f ("media: bcm2835-unicam: Add support for CCP2/CSI2 camera interface")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Split the dummy_buf_cpu_addr DMA double-free fix into patch 2/2 and drop
  the redundant change summary, per Dave Stevenson's review.
- Clarify why unicam_unregister_nodes() does not need an additional
  unicam_put() when node->registered is true: vb2_video_unregister_device()
  invokes vdev->release (unicam_node_release()), which calls
  unicam_put(node->dev). Verified in QEMU/KASAN when UNICAM_METADATA_NODE
  fails after UNICAM_IMAGE_NODE registers: unicam_node_release() runs for
  unicam-image during unwind and unicam_release() runs once per removal
  (10/10 iterations) with no refcount leak and no UAF.
- v1: https://lore.kernel.org/linux-media/20261214171834.68328-1-0xbeac@gmail.com/
 drivers/media/platform/broadcom/bcm2835-unicam.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam.c
index e7c708c..6cb284b 100644
--- a/drivers/media/platform/broadcom/bcm2835-unicam.c
+++ b/drivers/media/platform/broadcom/bcm2835-unicam.c
@@ -2510,7 +2510,6 @@ static int unicam_async_complete(struct v4l2_async_notifier *notifier)
 
 unregister:
 	unicam_unregister_nodes(unicam);
-	unicam_put(unicam);
 
 	return ret;
 }
-- 
2.53.0

