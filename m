Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801328;
	b=wwXQ7+7Nv95rENBeGrK2X/jHKiCX02PLw6Op46O0UP5xYgqxUqIoD7xIkclXmCE4Vsa/
	 bN+m4ittAKezco2gUq63GxwI1nWjgPksMYdp12du+XzXFf3DofOdvoJTMVPAJZO7hKYt+
	 aeEnij/If/ZEjks+vECAaUxYAoDhoYOqckzdo60FNcwLZM9ars2tIR7nuPebkkSPFhCl8
	 Mw4c4XD5V6DssWxb3hVlulqn8eoyNQ8IzDk7/L2ZROwn0hh1EaBXBYV1DNBKesttrl4bQ
	 WTYj4wrflaJdF8mD8Nk4T+fHjo7/e6QWW/PxcLBktqRry3+Nt1rDPtfr6W9ZsuAaL6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6hmSMc/zAozjfZqubU6xEGRYAVdOwnacRoqyHnRVnlo=;
	b=OYYBqk+gKfl3L/V+0oeq0XnjCCkySdeCntiTm2tak7eyM7TlNe8g7n/AX4H15bBXvam8
	 FTVGul5PDpieb3e5xN7n967GFEnLXY+OKDA2PBUhn23OTr/J2CCa1T6Vt35hKON+ljK5M
	 Dqwv3jT5qlAGeFmC+0ZJDIMzBSNCJ4kcyd2+0OqQOr7aqKM/Y6q4PKE8pBEMEjafK43Qt
	 szE9kvztbHsKlQ0PtqE/IY3uUveAjOWqe47xCKo+1i0pzAog7uMJiax8SHUmiPUdOKWJ8
	 TDTrIIeW1bHxNbrgrlZTHaQzWaG1h5Gg1XSkHewFKz+mlWIAU2ytcBcH3T8KgrIJ72g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IVkvKhi/";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC55606A686
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 07:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC55606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVkvKhi/
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so299912b3a.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 23:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801328; x=1797406128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6hmSMc/zAozjfZqubU6xEGRYAVdOwnacRoqyHnRVnlo=;
        b=IVkvKhi/g0+TMQlA8kX0EUHNpOOWGuAvfqZFa4WIEQp5FXQcGuY3vauqEfJvwb3yB2
         qA5b1j2QKipywV3iJlirXXp7bDpMrbnEhl92Cb1uQFwhv313GvO49t5tkwnrFYMmZnck
         IlmzcISxwRT8btD6eFuPnT9+hj338ILggp/ma4Q0mgsMsMm33/6xx9UmVi1lFN4Bb9A8
         4iWwZPW8W+1Hr42I0yyvAV8GHstgWw3ITxnRnEGPxQkn0kQxir/EXuhtvuw6yr4ZAwgM
         Py6N5IDzu7CEcfFLVZwzriqpe8w1/q6pXF4mYW36+6ulXjVwqgbfhrP7fTBwdLSYaOsZ
         5/eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801328; x=1797406128;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6hmSMc/zAozjfZqubU6xEGRYAVdOwnacRoqyHnRVnlo=;
        b=LM9LjudvKManFvMGN+AyDKlFLGE0u+pVTZDA7NWVmvmoWykRFZVcACgplo5cBlc68t
         FIjc4ED17GNGDPZ2p7uFBO9iBZam2c0CqKiFPvjksUg0S91HdFQD5/09KvA/YSVPWpQr
         +yrYV/j+iKI4ZryE/173xb+TS3vcTUI7IaJKyTap8J78CgkeLkd0COhLxgqEGRVtmUH2
         sgCYE/bYB78gg7brXVntd9pqxlbi56jSCkhqx0ZuOnLSBp5igf1T/YwepMR8yFIHYOCG
         wVMYoKmFMKWNkIh9qgNxdbs4UIHw6rnU4t0eiT3wRXjYZvVL4oFBDRVi7Lx6NLHoDMZ2
         7ngg==
X-Forwarded-Encrypted: i=1; AL+hErF3draYwRZtqmXeanLSgemyky+TcsAQTPTs9iKzyM7KhvoWUD4NeMOFoJB+02wX5+khDXc0WWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgLPz6ATycHjmTij3lTJI7un/akTS49xy2xIUtqMsi550NJ/R4
	Xc7QKEjjhnEdisc6xstU5rNc8RIAWpXXuRYu6HNSGAuUI5ybzG3ntA8=
X-Gm-Gg: AZFdTZf7D7r/G3kqeMDyCFSv2/SZKx3+AOL6lempAq9IGBbmF6gqmZEGbEMMEOwWesN
	vHxFWGSJgfbMdvEUBNTjP7x7f4fezErUHJlW63h51nUk7qrbVhhufoFNRxTYCVQQynU49KHc9iQ
	6AxYVm2BN795hBl3WaNecQMbGfPOB9IZLS3GyJmKkT2aS9FNKTwd/dcbUpUmfPmPBSm3JKX4xPm
	yt13caR2kKAhZLOnGGoPlr//4a1KBF3QAeSODQA5Db5RFlxLaaQcmf4vsuDAKuN/wKuUsw53AZR
	Lx6HYwvVUdX2pH/1Ck0BnHarn2fSf6t1n8RKzH3LfmhtKrFjDsyxtgAiPAqGZJoZ+6eIkHn0Ww6
	JMuGX5c+9csjv4LMqsOrFXy79k2VKUuBVIMOrpyLc32M6tqSeoZnlCIUxZctDc/wDP+hYunpZe5
	qEos5ZV3buo/XXvD3PQG9HAYSCcRkJSMEiDT8FACJPMTeGFUWk77R9KK97NL7Vm8f70wLEPJzXj
	6Hn2L9S6O5o0G+vAFcyaU47cRg38oEh5+eG1NDW1zH1ZoBi3wK6qj6BVrpNUgu8YGcKrF85pKnS
	QrTO05LM0izQUjGpk4LLSg+sMGScdZZdfdxFYIDCx8XHoStmt5LgTkRF6ZuVFXIldE5irp0AFHw
	zWS5vMSk68VYQDQ==
X-Received: by 2002:a05:6a00:2885:b0:8e1:8f12:314d with SMTP id d2e1a72fcca58-8e4fb2cc83emr1874534b3a.20.1796801327456;
        Tue, 08 Dec 2026 23:28:47 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm1150168b3a.1.2026.12.08.23.28.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 23:28:47 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Ralph Metzler <rjkm@metzlerbros.de>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: ngene: delete I2C adapters and free IRQ on buffer config failure
Date: Wed,  9 Dec 2026 15:28:42 +0800
Message-ID: <rc-900-20261201-vc-459-d0712707e067@gmail.com>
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

When ngene_buffer_config() fails in ngene_probe(), the code jumps to
fail1, where ngene_release_buffers() vfree()s the struct ngene, without
calling ngene_stop(). Both I2C adapters added by
ngene_start() stay registered with their struct device embedded in the
freed memory, the interrupt handler stays installed with the freed
struct as its cookie, and the CXD2099AR client and module reference
taken by cxd_attach() are never released. Later accesses to the
adapters, such as reading their sysfs name attribute or registering
any I2C driver, then use freed memory. The path is taken when the card
loads its firmware but does not answer the buffer configuration
command in time.

Add a fail3 label for this failure that releases the CXD2099AR client
with dvb_module_release() and then falls through to ngene_stop().
cxd_detach() cannot be used here because dvb_ca_en50221_init() has not
run yet. The client is released before ngene_stop() because
i2c_del_adapter() would otherwise unregister it first.

Fixes: dae52d009fc9 ("V4L/DVB: ngene: Initial check-in")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_DVB_NGENE=m (object only, no new warnings).
Not runtime-tested.
Trigger: the nGene card accepts its firmware but does not answer CMD_CONFIGURE_BUFFER/CMD_CONFIGURE_FREE_BUFFER within 2 s; the device controls this, and any local user can then read the stale adapters' sysfs name.
Found with static refcount analysis and LLM-assisted code review; the patch was drafted with LLM assistance.

Guangshuo Li's November 16 patch, "media: ngene: Fix potential stale
I2C adapter on initialization failure", handles a failure inside
ngene_start(). This patch handles buffer configuration failure in
ngene_probe() after ngene_start() has succeeded.
https://lore.kernel.org/r/20261116-c29ba55625-media-ngene@mail.sdu.edu.cn

 drivers/media/pci/ngene/ngene-core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/pci/ngene/ngene-core.c b/drivers/media/pci/ngene/ngene-core.c
index db6796240bce..2bd261db5ee1 100644
--- a/drivers/media/pci/ngene/ngene-core.c
+++ b/drivers/media/pci/ngene/ngene-core.c
@@ -1691,7 +1691,7 @@ int ngene_probe(struct pci_dev *pci_dev, const struct pci_device_id *id)
 
 	stat = ngene_buffer_config(dev);
 	if (stat < 0)
-		goto fail1;
+		goto fail3;
 
 
 	dev->i2c_current_bus = -1;
@@ -1703,6 +1703,8 @@ int ngene_probe(struct pci_dev *pci_dev, const struct pci_device_id *id)
 
 	return 0;
 
+fail3:
+	dvb_module_release(dev->channel[0].i2c_client[0]);
 fail2:
 	ngene_stop(dev);
 fail1:

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
