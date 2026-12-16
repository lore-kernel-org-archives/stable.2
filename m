Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448089;
	b=joJAhKrjgNnLr/WqbJWbq9yv2GY5KOoHGMtisUSml48rZMCxnfFtYwFoKZDyv+n/AmA3
	 8ukLCyBGpmNMLF6OyB43zH/lF/HIkWLwoc2oHNB6pMAIpY0oDDv5T9QizOaoj2XJTIasa
	 L8foF46ldK7waq9eRKumq+gNpxOY/pFmdc5FQl1O2CtAIHhfmVuA6EisWYyZO1v3YptGR
	 6B6wng4WeDVprntAnsPmLi2nDW9DkPWqS6WqjzJaHK3T3xAlK3cG/swS9+XPn+87Spab/
	 FRS3bHZGjHRMtHECrv6vztpRUJFEMgeYWd4bLzyItg2YPMwZJbdfUyTrPzv7NsEx5vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A/qBQI2BUgRKTQYLky58hqLtwy7fDWFyGdTDAk4de/o=;
	b=LH4MJpw/kXorOlk3FCysIpOpwtqYM69efr5jAWl2l/c2wWAVxCIwjykeoqEPG8R2BZnt
	 QrZF/ObnJZnlB7ekR5dVwZ4ySJoXR4tjpBi7Rfi3moM1uBJjwNkgJdNiyrfFsZ8EmLsn0
	 3/5OS/S0ajaxq7GgN6yiA3BiKG8Dc40aSBJp501oNSkSrILcStefdzZD8Pdlh96vDLoNj
	 c0bvI2ofXgixUoONKiquD8iC3fpeELQrRj7L/G4bF8SmwI64FM8mypiuCUYMkeVsed+5N
	 JauJGhhdr0pz0pS3QQiP37MKeZNBR8K2yM8QAVMLOFXMq6IiN83Kdp72O9UPOQcpupA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjSa9SB2;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CD8606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 19:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CD8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjSa9SB2
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1293281a12.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448088; x=1798052888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A/qBQI2BUgRKTQYLky58hqLtwy7fDWFyGdTDAk4de/o=;
        b=IjSa9SB20dq7KG47j6PKdCE1ude/EqmKGfipkhmVHyP93UhFFZ9+uII6dYdJCwc9YV
         JjanpIVr1p3xtPton16QJEjcG4ChEU2GqMTnWOwPrLy6r+FVUgkTYZIpnXkIDJ7oxY2Y
         S5TbdPGyqrw7f0GQpNiLSoBNB4MjbC+xQS5gLAq4NRH8keCtVs8vuqmD8nAvOk0ul5yc
         sNhDmLnJuONVhDgJ8WyTcULenjfc/uMUXPXrQMgeFiXWVCioNY5o0c8LMthSUZowBnK5
         YVkppWlF+wUfhCpv80WBWHxr9SRmo6kYxC3nKYHRR29jxUqac9fdWQV0hgMt8DyP7cTG
         f2qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448088; x=1798052888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/qBQI2BUgRKTQYLky58hqLtwy7fDWFyGdTDAk4de/o=;
        b=mGKN+ARyNYp5jEWsLEFnO0pwLn1xXQcbVq3v3/3GpAx9S15XXGuBqrFLtpeY2PbuAP
         Fqq445SLrrFUb+Q9WEcszbhnMsZyA9GmV9W8dgbbroB9VNM+/pNBbnU/wTjqUzujssnJ
         YXUM4ZfWN2TaRzTRjcIMyfJ5y+AShb7QD0gW+Zpw44ibw7ZYfT6MY/XX0NRXFy3K03Dq
         H1QGQDkhmOPE9WmKOoyT0UxMTThJjmcpZU5oKn48TvcLQf+RyAPe3kwuU4JUc+ewIoZu
         26q7N2sFjvZAhp1RnYYrr+kEYo/R9d4aXOE4DxE3mLHQN5MFc0LmAFb5jOsz3T2c3DoR
         O/mQ==
X-Forwarded-Encrypted: i=1; AL+hErFUl22bCffF+Xt9vXVcJmnNTG1SMkGNtjT++xJghrnkaieTXBKKmKMG9ExWixEJAF5SBN2Dxu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCYE3DSKtT7ncLwB0hFMbo82Nt5c9Av/wGy7/V5c/9KlK9xPLb
	3LKPg85qhHDKcw94V5/nI9CJ/0fZn5939zvUHXrhVoUERaeR8zdCU+xdMI8A
X-Gm-Gg: AZFdTZdMZDrZGPnAVMfuFZMjRd5YFGyA9PouVmXg7ty6X185MNcV53R/zyQxi6snYGI
	+pZf6xn1p+V889gy3yLa+y0V9+rAmIwXFpkGiIYv61aPzBGfa8Ay+YepVTBUWMBi72U3shWqILd
	V7vufhMiQlnj61e6ZIO2lAl+A368UwUTXqjTatHOtWtuPRzfU2AvVtphe5Q9m8hwPZ7gSrboZNv
	3Ouac4b6V30gh2vOuyPdWsjBPzXh8Sq8vwS+5AY++u8MwfSxOUG3IAbJDznsCnIyGHNuCc93udX
	Sph2VgzMs4ixUSwogEB2PiTUyiK6rE7vI7uRkJthraF9tPwON7sNKDl/b99tIJXUlvAgLgXnBT4
	yGOZOLiwA+8LhUSRG3/vIAteUMv1x58fL0sPKYWiZyixwo97fjPevPz5o0O/AmLB2DMYRHyTdRv
	gtzM7PNCK9W4InIvyI46J9OuVzU2IcSLX1W2r6tAoAYGdIhiXnBwj/y533YBwjLbYqFo9zVgOYt
	9LGPvuX911USgMp7XykGXouvTP/13OT3/YIbks1uH46oxktxSx/IzvBCuy+p9gQFEJQBRqZo8jR
	lvqtd7D6B6bFZSAT6CMRAt7+b5uca4D+YUSGrjso16Tbi1lulpM4osKPBhVsn32FTuQJUFYvJdi
	7jA23b9DxnX8kHg==
X-Received: by 2002:a17:90b:4b0f:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3b94c958bbamr2946611a91.41.1797448088458;
        Wed, 16 Dec 2026 11:08:08 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm11948525a91.1.2026.12.16.11.08.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 11:08:08 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: bttv: delete I2C adapter on control handler error in probe
Date: Thu, 17 Dec 2026 03:08:03 +0800
Message-ID: <rc-900-20261212-vc-444-858cf1e82718@gmail.com>
X-Mailer: git-send-email 2.50.1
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

bttv_probe() registers the I2C adapter embedded in struct bttv with
init_bttv_i2c(), but the two later exits taken when the control
handlers report an error go to fail2, which never calls
fini_bttv_i2c() and ends with kfree(btv). The adapter stays registered
on the I2C bus with its struct device in freed memory, so registering
any I2C driver, which walks the bus, or reading the adapter's sysfs
name uses freed memory. The RISC buffer allocated by
bttv_risc_init_main() is leaked on the same exits. Root takes this
path by loading bttv with an out-of-range control option such as
coring=4; an allocation failure while setting up the controls also
does.

Add a fail3 label for these exits that calls fini_bttv_i2c() while the
IRQ is still installed. These are also the only exits that reach
free_irq() after init_irqreg() has unmasked the chip's interrupts, so
an interrupt the card raises afterwards can leave a shared interrupt
line asserted with no handler. Mask and acknowledge the interrupts in
fail2 before free_irq(), as bttv_remove() does, but after
fini_bttv_i2c(), because transfers in hardware I2C mode wait for the
I2CDONE interrupt. Free the RISC buffer after free_irq(), so the
interrupt handler cannot touch it. On the earlier exit to fail2 the
mask is still clear and btcx_riscmem_free() ignores a buffer that was
never allocated. The RISC engine is never started and btv->timeout is
never armed before these exits.

Fixes: 01df530c2791 ("[media] bttv: convert to the control framework")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Yaohan Li's patch [1] addresses bttv_remove(). This patch fixes
the error exits in bttv_probe() and can be applied independently.

[1] https://lore.kernel.org/r/20261203085257.2392387-1-shunsheng1218@gmail.com

Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_VIDEO_BT848=m (object only, no new warnings).
Not runtime-tested.
Trigger: root loads bttv with an out-of-range control option (e.g. coring=4) on a machine with a Bt848/Bt878 card; an allocation failure during control setup takes the same exits.
Found by our LLM-integrated static analysis tool under development.

 drivers/media/pci/bt8xx/bttv-driver.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/media/pci/bt8xx/bttv-driver.c b/drivers/media/pci/bt8xx/bttv-driver.c
index 8b9ca59f9434..9004e49f95ed 100644
--- a/drivers/media/pci/bt8xx/bttv-driver.c
+++ b/drivers/media/pci/bt8xx/bttv-driver.c
@@ -3397,7 +3397,7 @@ static int bttv_probe(struct pci_dev *dev, const struct pci_device_id *pci_id)
 		v4l2_ctrl_handler_setup(hdl);
 	if (hdl->error) {
 		result = hdl->error;
-		goto fail2;
+		goto fail3;
 	}
 	/* mute device */
 	audio_mute(btv, 1);
@@ -3408,7 +3408,7 @@ static int bttv_probe(struct pci_dev *dev, const struct pci_device_id *pci_id)
 				v4l2_ctrl_radio_filter, false);
 		if (btv->radio_ctrl_handler.error) {
 			result = btv->radio_ctrl_handler.error;
-			goto fail2;
+			goto fail3;
 		}
 		set_input(btv, btv->input, btv->tvnorm);
 		bttv_crop_reset(&btv->crop[0], btv->tvnorm);
@@ -3433,8 +3433,14 @@ static int bttv_probe(struct pci_dev *dev, const struct pci_device_id *pci_id)
 	bttv_num++;
 	return 0;
 
+fail3:
+	fini_bttv_i2c(btv);
+
 fail2:
+	btwrite(0, BT848_INT_MASK);
+	btwrite(~0x0, BT848_INT_STAT);
 	free_irq(btv->c.pci->irq,btv);
+	btcx_riscmem_free(btv->c.pci, &btv->main);
 
 fail1:
 	v4l2_ctrl_handler_free(&btv->ctrl_handler);

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
