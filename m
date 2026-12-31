Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749034;
	b=NL4yeuIvJfh+9vKuNL+6uBaKEj0DuavziZtlAkUHFeD91OnFp1GEc6zeifjLGHFd5kFx
	 dc19OAI6G8IhtmSGI+jGTFeG7Dkg0BnjgnNGoYLPhvLoTw1Marbu9LnAVCkVLucG4VvWF
	 LmYQ3AHRAKeOQHmInjHnfQ/GmPqvY/+6M9W+ItEHIKpZS9Yw9UTY/llJYLKAJUXQ9Cn9K
	 rzUXA9om/RxputCFmGmVfwp/O1SGgY8u4BczkUjjx5XTakNC7OD8dVKNBLYvC/Jj/rCk1
	 axJo6S8NbP942U4Lqbd6Kd0j0Ag3uXD0PdcE+o2TvFFbrWGGyChyQRzon9QgNizPz0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IVgRw1dYiWFt/vGhBl/a0LwYhY9p8YZhNsWPCrIcnY8=;
	b=O2SP2yVwpQ/H9zWGONE4wwHuuczFUJbs5o3hD8O8VQbmcOyUNyfv3RGIHCawIqPyYG8N
	 9Hpk63p4TD71YrS8LFcwgB+zuDKml01mesUZna6slyO1mH8AMzSNhC0wjKzrEY+ZInogU
	 neKqcyjochFnvpob8zDOB6O+VnERscv2dYWtgg3DhXW9ka3mTiA4jp3psCTVi39lFuhE5
	 enYcG4ViaszchDme88eEedIJKAjsHx/3F7uo0HiyNclLUaednUHiUSz9nY7TYSf43eW+T
	 FjNJOS2v6kpcB1ZgD0gISjQiD/tiSf2AjkKElv8e1xFB8si48irY2kncD2I3C1+39Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFjYEeZH;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD5A606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD5A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFjYEeZH
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce3f051738eso4895348a12.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749033; x=1799353833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVgRw1dYiWFt/vGhBl/a0LwYhY9p8YZhNsWPCrIcnY8=;
        b=qFjYEeZHQCWuYaqrz60uL6liV7uTdqA7UP+DBGWARIW2OKRn17TKv35kPU5Sw77jB+
         EMediBhXnMmeFtqoEESpebfv+ago6mDfEz32v12hHGuFcWyI2RlJ+1EvsAAVYGiS83vw
         X21+jVDIhA7aKKriWJHgaXBYXdTcEtwUQ2yf3QInrEltfhNEvv6A3jOC6V1pjF26gwHx
         jWPA4bffZCILkQt/O6IQGnUGUAqY3zLA8z6e2MthL0jZkEe4XGGdgjLZydMJjm2KOSdp
         /ciH/WtO6RvUL5FG3z7VPQ0RvYFRrOEKvgzS9lDw/cIsjMOyhN7W5GA5c5zQaNHYhRVw
         AYUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749033; x=1799353833;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVgRw1dYiWFt/vGhBl/a0LwYhY9p8YZhNsWPCrIcnY8=;
        b=r6XHu9b9hAe+9xgy3Fk779Bfal4HiTlWxlTDVRUsCxQmN3mkRioQdhNxBtB4u2GeO+
         EJXWL+fRUvLjPSaXKTeYL5cAy988rWO2VQEUJbme1dM7iCSsX9njG7rRvfL4l5mUlbPq
         81a2ektp4FRs34LMrQawF9YHaZfJECghuLf9yrBwrLhHYNI1ZFnfz+WV8mGpAvYhFNFh
         LKdKI5/AWGJPiqHnlMMLytMSgngfpUnjdBn8/4lROpGpD0o47VRoOtL+SRv1Ixn37LtN
         1lzuRyyvEJ0gR7J+POr3G6TXZLLR+vPwgQACUisJl9NjtyujmlJYLcKDdfF6nI+/yby9
         ZanQ==
X-Forwarded-Encrypted: i=1; AL+hErEKne2TZStTOQ/DqeBlEW9YJrF/NERSvSxf4LuquLnaLVy/sr8p4MrpQ35x/Z6LPt7eXz3PZrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGBgxxa45KW3/ElGpTjzOzyPHcI7ybHsTfc3abgEwOBPrmD1vS
	8KFbds9fWfEA+O4DN1SVIDDUFJXLJJxLLJPEvV4I26hjF8I2jbenqiTW
X-Gm-Gg: AZFdTZehbxX95XIghYA9+Kwh8yJqTWCqUE0UuN0TBXV1HCrwn0Mp8JOtcR0PtKFW1Hp
	/KlZcVjRGQWIfMV6M1LQSgpz2R9qmN/8WUTWghyiOj+WUDMqeOdAYPJkclAtvIDNCE8J2RsCvqO
	Of6LFXGJNH2v0bqV1jimxunPNeXWE4cCo5Dg7e0xre8NANnrN48rlmhEvoMVMacHCk73Ba32DQt
	Dr4I1/lGUpdCtpLZ1mD+bN7AfhKb+EUrTrcwiZFLbCcYuuKzfVMt+z5jWrKaAs9SxapYWwveiiT
	sxVVXlmfk6BAfabLbPhC4LxLXJy0OdMjJ+7ESppEJU/VDAd2TWr1JuBxTazzEXiMECW1jiljGeq
	oTZ33y5OF7ZfqSS3WvIEGjSHmGMoIUropELnaNDbmH2wJdnjTXlmpnzVcIhza12N/W3ocQTDtGq
	caRD8PcLGc6HZ+Yn20ucZbH6NOfKiJzGInpBD/xBan5FjEXJhJkiQarXGZoo2tA8uvVfgjnoog2
	Mpl8/Kx1A8vQZ7JeYV1ItWBIrNAi2/0ptDd3WjWK/MWAM/XKn/rCoDXiHxy5WN2AGHaL3jqgnXo
	fCulhL5T5jjLd36P3EsTjAlEOBqbEuhBVPoe
X-Received: by 2002:a17:90a:ec87:b0:3bb:e710:32f9 with SMTP id 98e67ed59e1d1-3bbe710343dmr20238711a91.27.1798749032783;
        Thu, 31 Dec 2026 12:30:32 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm16769313a91.7.2026.12.31.12.30.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:32 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	linux-integrity@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] tpm_tis_core: free the IRQ before flushing free_irq_work
Date: Fri,  1 Jan 2027 04:30:27 +0800
Message-ID: <20261231203027.3227386-1-0xbeac@gmail.com>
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

tpm_tis_remove() flushes priv->free_irq_work but leaves the shared IRQ
registered until devres teardown.  An IRQ arriving after the flush can
schedule free_irq_work again, and the work item then runs after the
caller has freed priv/chip, dereferencing freed memory.

Free the IRQ with devm_free_irq() before flushing the work item so no new
work can be scheduled.

Fixes: 481c2d14627d ("tpm,tpm_tis: Disable interrupts after 1000 unhandled IRQs")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/char/tpm/tpm_tis_core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index 143ef16..43d64a6 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -1047,6 +1047,10 @@ void tpm_tis_remove(struct tpm_chip *chip)
 		interrupt = 0;
 
 	tpm_tis_write32(priv, reg, ~TPM_GLOBAL_INT_ENABLE & interrupt);
+	if (priv->irq) {
+		devm_free_irq(chip->dev.parent, priv->irq, chip);
+		priv->irq = 0;
+	}
 	if (priv->free_irq_work.func)
 		flush_work(&priv->free_irq_work);
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

