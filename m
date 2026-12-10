Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903392;
	b=dw1HfUleKGMhF0I5XFt9VP4CWazrtO5ULofC9p4W9VzKTnhZW/5vTO64Tvj0R3a2fLbP
	 UeSy6BuFJ1mO5pwpXqj1UtmDDosJVL9XKgsDSs+j6nIJNtuh0g3HSuujOKq6R5XVLOdrJ
	 XmoMbB5MqoVWUBo3SL/i6jkm7viIDxoRlFPxS3/mu4QxetVLpMBR5M/+xk9PagEdNuz6u
	 OztojricWMBDW024p4IswCWG76QnVELnjBkXlpBIWDsLKVtDioB0fF/GGK6vxqo+xpis6
	 MwIkcN4NdYLaUri0qQrlb4YSi0gV+bphXN5eq2ugyc3NatjViVPYf+3dv71tcJov/Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AwrlCMncmGHxOQCfWu2mi98B9DHIVt0RMBxv/yUiAPY=;
	b=Jamaxn1wedH2dAJv6GhP/ZCUREBFUX+jJ8LJ7yqJkh06fsxiK8Y+eS4x+jVKCDnFz6f3
	 clWNnksQe9KdoSuZzNQwO7RJvk90+me7snZb2TlNzqvsLcCS9clK5i7p3oqz39l1Pfi/i
	 6SPzF/8I2mumdQS71aRcp06jkKr4pCUmLMPrmKAhytej8iWXiiiMXLLfcFi62Dt/9y3zT
	 y1R2m8p28ukUETR8UbzMy7qzS6noqk+GTA+S+ffF9Unqpb+7jR19ixkwbCIgYTDLyFaKw
	 onIUTJDeCevv4FMwXfOJUoLVKYeitHGIEn9BqnyXKlyieTr13THB631dcjc90FCtcHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdZVl7xs;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9D4606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF9D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdZVl7xs
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so1023864a91.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903391; x=1797508191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AwrlCMncmGHxOQCfWu2mi98B9DHIVt0RMBxv/yUiAPY=;
        b=YdZVl7xsPjYOtqioA+sDT3WmrgfzcZSUp4lCy+Ax8OWnJEIMQjuKHGPMLvvjRdsXyD
         0U/cCQ0lbEUW9JhUBC5wTCnPxiXmQDqhwOGnQeGTeKSrloNnAeC5QAvs2glJCAfQaKte
         h6yr5SdAbZa3KN9kN2yglVcJ8PtDC/XdZCgA53cys8PekBKnQ5t2CLlgvJZwB4ETHEDn
         zh3zD1SM5fTno1Yc8JCK6bgsNNLa+5gUY2hDE5dqMiJjYPTMagpWdaVuyAZtvspXUYxN
         CxjiYh8SQANqwfYag+X5jMLDkal9mUBbKsNDUamNqxbIACL4eUSkBQaVHp9q4cQNnm9s
         q7HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903391; x=1797508191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwrlCMncmGHxOQCfWu2mi98B9DHIVt0RMBxv/yUiAPY=;
        b=1ZGHgf1noCxBT/yUeVujTzloYG8LmjLmiqXEJ3+9Sb9TplK6PYYvUuLaOXYC38uriL
         tdLqGQlMXF8thYRfEyoNvNzjQSYmntyo4m+zbnXxTqJBCvl1PZYkHb+ztMofJKQl3f4f
         jwL6HYRSB6IwYeHFS/iitKUlyvlCJkJ5ostAff3tIciBUz3mjmDgtKl3Y7W+AxVGkx04
         0kc8rfDlcJEssdbHvKi1k1m0ExQ+wG3cQoprHKkcAjii0xgo+TSzZx8psohWCkhqNZIr
         sIaBXKSZ9prMeRGILrfrcR8VLlgGqYb1ditC9IKZA7de22Tf5hz+zUcMladlPC/coxMX
         YZrw==
X-Forwarded-Encrypted: i=1; AL+hErH1ikLbd1Eeu3kwPvZCHOR9gVvGxWs//k1jIRQj1vQaIvIxwb4KGSKgrMvJDiotXiQM/h1JjP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj0O4QbTcUfq07L+D5u4lPOD5t3g1REYeLvhYB5oFqpsbF47yC
	kVBh0nX8PKKuqsecyHspVY6K1OYKtwqE8MmLog9MipvbF+C5RPAurPOZ
X-Gm-Gg: AZFdTZfvz/cW3gx0lEJq148VsLGuRsztNEuSD9lFYw104j/MMa5ztaJV0/SQPC4JsPV
	iazqE0fTEoUopYOmfM9Gwqc9JX8B5R7rlIy6W4+DcPJmENpui/eyf/M7sgxoLcjXSPHAHirpHiz
	X8THSrXMR4qESs15tlPGwfU0u/jcMYI+RKAwHFb7SySjPzM6SbTeS1t4HmudLsCfyRYvnlS0uHC
	N2cKnhx/4jw8n8pLpxxggqxMB4ds1ybdZwq3rrWJO8zTfejbIeCIm4FQUpTfDoP9MrJWWp8P1zN
	6r0WMpKDqj+PCQ5HpZ6ILZXonDFHP5n4cq+FmSknt+io11PQvp+jrn9ZpbWA4YH51naSIkUCRva
	40or4qqXHcDBSnaZQTk6NjoSbkUwtT2nXzZ4DFogI8zugPbV4kDi6m8CFGHf1banMw76wJzJuFu
	AQ4gfi7HQ6KbdcMwSNK85dUYaXmLuhjPW/1ssCiFfdOTC3GBuhtvE5K6tMfy5zRaI/DFYqIrtfg
	QfSE8SNIkeufsyWm8Mrg/Z3P5WqWVmfG8TUEorYDx/e+DuR6g+fJhdA9FoCp00FltMDDb1EbXQ7
	+udybBtKCSImE4sqKAEMuDMoztJx6hMU7TMS1NMSxxivmNbV3Jc3hfg+rAdr68m7TsL86ngEeWl
	dEwaAmdG01FXFgNY=
X-Received: by 2002:a17:90b:184f:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3b86f6dc7afmr4773238a91.43.1796903391119;
        Thu, 10 Dec 2026 03:49:51 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0528746sm3141593a91.4.2026.12.10.03.49.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:49:50 -0800 (PST)
From: Chi-Wen Weng <cwweng.linux@gmail.com>
To: jic23@kernel.org
Cc: andy@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	benato.denis96@gmail.com,
	linux-iio@vger.kernel.org,
	cwweng@nuvoton.com,
	cwweng.linux@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH] iio: trigger: Initialize pollfunc IRQ to zero
Date: Thu, 10 Dec 2026 19:49:36 +0800
Message-Id: <20261210114936.2437932-1-cwweng.linux@gmail.com>
X-Mailer: git-send-email 2.25.1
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

From: Chi-Wen Weng <cwweng@nuvoton.com>

The suspend and resume triggering helpers check whether pf->irq
is positive before operating on the associated IRQ.

However, iio_alloc_pollfunc() leaves pf->irq uninitialized until
the pollfunc is first attached to a trigger. Calling these helpers
before the first attachment may therefore operate on an invalid
or unrelated IRQ.

Initialize pf->irq to zero when allocating the pollfunc,
consistent with the normal detach path.

Fixes: 2837efdc7cef ("iio: trigger: allow devices to suspend/resume theirs associated trigger")
Link: https://lore.kernel.org/all/20261129001728.41b338e1@jic23-hlaptop/
Cc: stable@vger.kernel.org

Signed-off-by: Chi-Wen Weng <cwweng@nuvoton.com>
---
 drivers/iio/industrialio-trigger.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/industrialio-trigger.c b/drivers/iio/industrialio-trigger.c
index 1078ffa8e06a..f4bfcf470713 100644
--- a/drivers/iio/industrialio-trigger.c
+++ b/drivers/iio/industrialio-trigger.c
@@ -386,6 +386,7 @@ struct iio_poll_func
 	pf->thread = thread;
 	pf->type = type;
 	pf->indio_dev = indio_dev;
+	pf->irq = 0;
 
 	return pf;
 }
-- 
2.25.1

