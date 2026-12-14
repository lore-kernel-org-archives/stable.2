Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217034;
	b=kdtLi/M3RAOGbTgMPIPyrs7fxUYRGy49M049DWQQcnF/oOeGO1AfDGbsmSWd2g0FQ1CK
	 gFe/bwiV/olFy+DtClWAZWczQzhFX04d/04CjAya6TjqvxnkXqwyFidKPCEAm3n+jd/LC
	 0UQViVFQfkBhXRZKp9LLApmJE/hlVNcfvg1rbeziFWea/LPp8LwSpZ2IhK5vuvlMytjij
	 +Wbj4ktwPMzZ1iyMcVoNAb3+ipWStJRSXtxfmhwVRa69UErOup1Smna9VdLaej5QGjc46
	 l7sjB1ioVuRccL/ZI3DXv89jeQduw4oSFfGQpi3ivE43o4iiAKQuNY5uyJ7MFc87xlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uumSyVYRBZmwUGlAEK1d/lRG1u6ZgYrOLuhJ8j7VhzU=;
	b=b1EjbGEktzlQo5DvnRe/qEswfzW5XGUQdHgPns7PSvAbnH6Vtk/CQi5CJxrrKJt1Bh+h
	 gZRiyfkLpOWzb2RHK+3DMUwbcCkU3txI9ICpZ7MvKGofbL3oancu/marU9p3GQ5jk4Z3l
	 qm9BNTdchI9KinJuzEzA1UDmi9bZBmdKUJJIOyvrxrFh4jc+5dp5NWg/l3sVwN3epqE5k
	 mrH1mDqt21HUAXmGdmkQbGHZW6MxG8pw18lm2U/5S9xWPZmWdt6kyX2j5X+//ghwiX08c
	 wUMKyvqM9epdcSmtOwG5O+CZpsWOJVzlyOblUFgQGQw5F1s2q9ECe4XY3vLzHDxYZoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnx4nHO1;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A27606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A27606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnx4nHO1
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f01f296937so24003015ad.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:57:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797217034; x=1797821834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uumSyVYRBZmwUGlAEK1d/lRG1u6ZgYrOLuhJ8j7VhzU=;
        b=hnx4nHO1qHyk4ZXp1fi0TKGxPaOVEe3xPUKLCSnxQj718iLNWVIxj8V2yOg+I0dLI2
         aM/JPsLSuxn/bVkCACs4sK0Cke8flQcWYoGf+qPOhu0mthIWVqJKGH64BILPGwlmAaJ+
         avSjs+Z1BWhlxDWEQ3PYEcK2bcn59uNDxe4eZZorTylb4xf12+sj9YU/T6YmslYs364d
         crCnK9n225R2CM8F9Za6w2XWQKfmfO/3Yw/N3nxSzjBuYUm6WjuhoTm3B2pmb7f/QKDW
         hkE/1XzHVtgzhZs8Zr8Qj4g7eLrhK54BWrWBZOy3l6Y+TX15/TCRlRrrfT9f19V+b+iZ
         hw2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217034; x=1797821834;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uumSyVYRBZmwUGlAEK1d/lRG1u6ZgYrOLuhJ8j7VhzU=;
        b=DbRlplsGEag8wwizdQ/tNF220kIt1MsJWc+uKZup44iFWdkkr0VRi/wMhiKLVe30GH
         uTtdwmPcgIySmW6DFGASWbb8Gb/eFPxDQWmrxC9F/X5tDK6n3kqsagep5LT2yJGs01ho
         yjM8/AztHgBfYo2f5huByZgSAm5zv66jx9GCofYqsRcHLqi6WixI1WR0UZ5FFRLem/Db
         E2tIvMev2ozeKzlbRA5g3k7m1FNoQUzQgpSmNljFqtD31bPQsnkxizQaPUqJPZ+ug6Nt
         rryqosx1Tt8BRjuD0nHJOPHodUwsIfNDoEAMzCZZMfU3q3WBv2M8h/UKe3PRYYPUfLHQ
         wozQ==
X-Forwarded-Encrypted: i=1; AL+hErGiWFqe35kbUnZ4yw9pbxSCRO87iN41FG88CQobTQHA2Q6rZGqkcLAaFv7hqSP9UW9oNvlC1JU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhBRn8CvYRidaaaB4RXe30BGtSIlmEIYoLcKY2v1FGhFKyCtvB
	79h8sd6Qdpz464oql1RtA0vIRBgTtPFpsG1soHEvu+rN0bN1spS1XGvq
X-Gm-Gg: AZFdTZcXQM6CnpFy+r0z2lxGzn0O8x1ZONE7oksWaNfIMlgVmpV2+HYGI3rCsDon0l0
	L07Bz+aL2OQh0Y73QB7n/AIG8JpDnRooTp16HAJ594ZefYabB/2yYAXeLsaW9B82na6E28Lmjlb
	6oB3vUf3fruzzgeWxH0ncHrB7hri3ITdwevtYOGB5OqazDdOUUE2bEObhCxPPaA0ljPDU86C/3R
	a8NFg91L1iUvkR2U7AOU4PbS0AlZpKKc3ymHmxoN+owW0X6nd1C2mU6UXLkZsxjQOnS056a3H89
	hBzE4HFdyom9R87AW4MFeuMq6loIoEK+mHHymF+P5cU0vFY7hc90fvezoZ60wxCCFUtG9TLCgPU
	AHLL1qRyNRSfMcOFVf8W2e/vtOq26y/rIc+BvhAwfX8iueqKUTIKXgUzsteuGkjT6eLhq6ch5Y2
	BXHUayhXO1uMkBD9wh98nYxfz4VXfYzIrUyWA7gj9++RlmeJtyeji+wpa0y2GZW1QrhxGpYCU/T
	7ja1s2YVVIFQ12UcAhu7WAQwB9l9HButo3SBwpvWwbUf9azPkmGT1C7M5PS9mpMEE1TQFg5XIVy
	I6Vu0EhC48t5jXWidf3ew8/FC/gq/P4q1M23fX3h5h8EGQ0fOqyTfCKGAS0dd9D/31xK6Yqd+yj
	jF3H8AgwJGmZ/irQ=
X-Received: by 2002:a17:903:2d0:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f49f559147mr42469555ad.37.1797217033760;
        Sun, 13 Dec 2026 18:57:13 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c320sm27625905ad.64.2026.12.13.18.57.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:57:13 -0800 (PST)
From: Chi-Wen Weng <cwweng.linux@gmail.com>
To: jic23@kernel.org
Cc: andy@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	benato.denis96@gmail.com,
	siratul.islam@linux.dev,
	linux-iio@vger.kernel.org,
	cwweng@nuvoton.com,
	cwweng.linux@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3] iio: trigger: Zero-initialize the pollfunc
Date: Mon, 14 Dec 2026 10:57:07 +0800
Message-Id: <20261214025707.2593757-1-cwweng.linux@gmail.com>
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

Use kzalloc_obj() to zero-initialize the pollfunc. This also avoids
potential exposure of uninitialized data if a driver uses
pf->timestamp without setting it first.

Fixes: 2837efdc7cef ("iio: trigger: allow devices to suspend/resume theirs associated trigger")
Link: https://lore.kernel.org/all/20261129001728.41b338e1@jic23-hlaptop/
Suggested-by: Jonathan Cameron <jic23@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Chi-Wen Weng <cwweng@nuvoton.com>
---
Changes in v3:
- Use kzalloc_obj() instead of explicitly initializing pf->irq (Jonathan).
- Update the subject and commit message accordingly.

Changes in v2:
- Remove the blank line before Signed-off-by (Andy).

v2: https://lore.kernel.org/all/20261211000816.2455201-1-cwweng.linux@gmail.com/
v1: https://lore.kernel.org/all/20261210114936.2437932-1-cwweng.linux@gmail.com/

 drivers/iio/industrialio-trigger.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/industrialio-trigger.c b/drivers/iio/industrialio-trigger.c
index 1078ffa8e06a..797fd8fb9a5f 100644
--- a/drivers/iio/industrialio-trigger.c
+++ b/drivers/iio/industrialio-trigger.c
@@ -372,7 +372,7 @@ struct iio_poll_func
 	va_list vargs;
 	struct iio_poll_func *pf;
 
-	pf = kmalloc_obj(*pf);
+	pf = kzalloc_obj(*pf);
 	if (!pf)
 		return NULL;
 	va_start(vargs, fmt);
-- 
2.25.1

