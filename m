Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612453;
	b=1k8sEgNziDDc0bbZ1cb6qsJMZ23wbJEOHY7pIXZqzBeRsonVKHpswuhVIbSZJ226TIMP
	 u1a5nOmt2RGsYWRkTiH/n6QgfAYkX2RW+zIKgPLNOdG82TTyPGkA8FTLppQv4a8fD49WV
	 yXuIBchV9no+pf8g52BxPyzf0pjg8/2pPYQ19Ab9YMgUB8NYVhSiYYsM2IHzO40luaJkI
	 6tid0fK+dr/IHl6wBMv8D2+y/uSwbvpaO4Jyr+1f7uwuMwfsD1JeZhcOHyDSsCh5Zhzg0
	 Tb6b5yTJOTyCS4Rl+USA6PmRDfO/vlYAQrRgXtltZpAzD9kYaJLCM/4iLDVsdEldMWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X7Duga7hERvR6+CDtHePhNAaDJhX3BZx8FNdRdBfL5Y=;
	b=fThb0+0g7j+/5yuNjaUVOWJnnWjwveShFhayJAOvzNx0W5z7QSzd7hAOL1TV3F/owGgQ
	 yiAyFmSvLiyduSZeKT5dpqs59dgBpBsUnzdG4mV3WdFxLf83Wk0uJH7B0PDUkqstJP9EE
	 Aau8O8ELFXkI4OtTTeoYtBEo6Ou2dhCgApz68yxLc8Y3KXemzmZfMp9g+i5sn0IVHelTw
	 JpRYo3cO3vnmro1YKnkPh5IdRjUngFoEiLjJyrIYNH1Vr3Gn4obz1sENzBXrrCK65taR3
	 io+10yNeU8d+XB7VFD+BWcqicCuyQs865L6otT8Vnv/gPOzQqKRTZBkWgHbGSr1GfqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2Qe+AaM;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6077B606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 03:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6077B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2Qe+AaM
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5f67966adso24129347b3.3
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 19:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612452; x=1797217252; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X7Duga7hERvR6+CDtHePhNAaDJhX3BZx8FNdRdBfL5Y=;
        b=D2Qe+AaMLu2NZL6j/6NJgB8MgQ5cMkJAcO/8Z4j3EDfjf3Nu72R83PMkFJ6qLHPVe4
         eJioOw1+KMqkyCyXE6jvlMwHFW6fqZl2DS7SgGFKgez7eW7fRyu1uUk+GJrRIp1WwUv5
         5DN5MgDjQ0gLfrvcwj1hGKs6KFX2GGTi6REypck60LTFEmvX7qH7ayj94VG0GFbMkW8y
         A1Qo5sT8Ul0ptnWKYtEZ35d9Wvef34HYNsUvJyGQuCZYW8RC+zcWd+b3JeYX6eAUVXqm
         PTO5m0iIS1ry/gbcTefSprStapGpFVyJvuE3jpF3PWyCUS6LSmBEEJ6OpkOGDS279DHy
         Z7UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612452; x=1797217252;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X7Duga7hERvR6+CDtHePhNAaDJhX3BZx8FNdRdBfL5Y=;
        b=KmOqQbL1GxXcmt6OSNex5ezCaMyDbjc/xT0PxVzEBaTreMtfqlUB6EPV6AszmAsQ5P
         9nZqHZ4gt9/4XSkrm0rF/KgIXR0NzGaix2YlgpuQ/sJ/wKPe2+rAkft9jWX86jHC2bqA
         aEO77BKGWvOpKP8XoEnSIilMBcfFIPapdSgNZJlnVdqks9E32ysYUCsiS+mV3GS9pD5E
         fWCKJyWMkBNovzmeGR2wqctMpb/jD7QMB0Tgi/GK0OGWT823Y/hb2WYeN64hL4F9bPpr
         urReIZkhHDy7zBdjUNGD318jN53mWWLYIV+xWJoF1vEjWY75FUksyH387tMuPriqQ97D
         SZ7A==
X-Forwarded-Encrypted: i=1; AL+hErEdEHIBuc5BMyAlxMKkIkFpkkySgD2mI4WTF2VBJr8seItFXhZyruekCWrSrbj3hg4uBJVMxow=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1qNqTGDkEXipYgg0J4UVvkuiW/KpHQFoWLX5IOESW/gFufiFF
	2PpuA/fen1/Tzh/2NoGnyfeFaom70+AxpVtXOOzjrl6Kh/H1xV2/BrPk
X-Gm-Gg: AZFdTZchio3vmlHFIR49vqmGbRsjxDtS8T45UQoWEqEFGQLPqEMObd4uEl3URd1+i9O
	V1r/PiDXLClW8r1lMBTrR06dc68kpdIhORQSQg7icMg/cngq//fGK9uPdcBw/JpsNsyzgeSSkTb
	JWdtZ/B83VhvJQYJgp8SJ+lL/Vij0SRISYxOJXBvZnT5ZWLJb9lwtgQqkFAd78vUX7VtfXoVAZR
	KTUZuVcixKzUmXRz0bqOOkXNud0xoWU9bIM3ONK4wIZhrcIOb+0YMGsbvjzXHB2BQoyLQe7Fnd/
	mkAcC7TLucHX/VVrS7WGlQ8ie1Mg0eVrW7gah4wX7CcutstV/iceeutKpMn9nZyN80EwGcfgDXa
	aYQ9vsieq/5v3LGA9syCE1zsfVcwq/VIMRFp0B5SfISi88fVa4zDEefJha7aqhf59s8CNTXjPBN
	tYo29bp+ccOOhZHZjfui9XRgAKQX7Vc8UZv8mZ5TsHSkHY/Qp0BEgseFl8g04yOdEbyq5r9MN0b
	hpYTscv4modZuEKFxF1eL/GNi2FAB5Gs6licjcJtqKeDnwVYK2X437sWTRRaffN89717fJrV6Vs
	U5/OaxJ05aUtT0UGldpei2nsgJ96q+nU5c78lON7RQrnd+69HEGhwpNe1DtC9PewBa37XHS6c98
	KUAmd24F4czfb6ByjcP5CikYqY7NlL7VkzZnzze/y3A==
X-Received: by 2002:a05:690c:c96:b0:8b3:1fab:fbdc with SMTP id 00721157ae682-8b660de5d2dmr41404287b3.64.1796612452157;
        Sun, 06 Dec 2026 19:00:52 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e12321sm39271827b3.44.2026.12.06.19.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:00:51 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/2] drm/nouveau/tmr: fix the PTIMER rate on pre-NV41
 PowerPC Macs
Date: Sun, 06 Dec 2026 22:00:50 -0500
Message-Id: <20261206-nouveau-nv04-ptimer-v1-0-15ec82782c51@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB1IhqaiVyldxDi2UzBKYoIg3
 r1Rl2/x/w6Rg3CErtohcJYosy/QdQXua/2HUYZiIEVPralBP6fMNqHP6oHLKhMH1IpM0w+uNWS
 glEvgUbbr+nrfjqn/sVvPFRzHH3R4Z6h3AAAA
X-Change-ID: 20261127-nouveau-nv04-ptimer-10257bdc9525
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Matt Turner <mattst88@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1186; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=8+gu2kYItUZqwcrOoow9HLGSUElBr5qS2nckHgtGGl8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLFFJNEHEzYDrjlyzap7rcOsDb7Y5yvta5nsuPJbLNnh
 gk/9/h2fGRhEONimCmmyBK3XpFlVtuOpT6npX/BzGFlAhkiLdLAAAQsDHy5iXmlRjpGeqbahnqG
 QIaOUTxETo9BI7O4uDS1SDetoMghL78ksSQzP69YL78gNa8gvUAvLTOtJCMjv6g4FWiEXl5qiam
 ro5uRoYGJpaOFmZOFo6mJs7OToZObo6Ozq5ORpbmJgbOlo4mrpTkDF6cAzDVpuxn+u1xR/MchcF
 xE7LGq88MbIQybxI5H7ivIeKk/w5p9956FpYwMM58rH5rW9MjgstzrA5P9nsp77Pzud0+hp/G3D
 EvZkmP8bAA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Apple's Open Firmware leaves the PTIMER NUMERATOR/DENOMINATOR at 1/1,
and nv04_timer_init() keeps whatever firmware programmed because it
does not know NVCLK. On PowerPC Macs with NV04-NV36 GPUs, GPU
timestamps therefore run several times too fast (8.35x on an NV34 iMac
G4), breaking GL timer queries. This has been broken since v3.7, when
the port to nvkm disabled the NVCLK calibration.

Patch 1 decodes NVCLK from NVPLL and programs the divider from it.
Patch 2 corrects the units in the PTIMER debug messages, which say Hz
but print kHz.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (2):
      drm/nouveau/tmr: derive the NV04-NV36 PTIMER rate from NVCLK
      drm/nouveau/tmr: fix the units in the PTIMER debug messages

 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c | 50 ++++++++++++++++++++++--
 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv40.c |  4 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv41.c |  4 +-
 3 files changed, 51 insertions(+), 7 deletions(-)
---
base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
change-id: 20261127-nouveau-nv04-ptimer-10257bdc9525

Best regards,
--  
Matt Turner <mattst88@gmail.com>

