Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816041;
	b=ym6mHpKcsx6yXzfZdjOV1zCREfjYH0HLLt14cSznXW88C7zGthwIwwXuj+k9r+BfpGCN
	 50D2Vcy79BSHIbGyFW8Tc4Y6vn5gAH1DHu/3CbRQrV2JU71nIg6SgPk61YMBO58ONi+Xh
	 FEBoOj4yEfaC2PUX7KgCk3WhjMIMlr9h15mZuE3+c4eP+Hp3MTPgd2/fvi7rTckw+hZvM
	 bsPM3FQyyhESjw/AwvUHKFJuKu6jM3GMATshULi33Aw239w5E5q18Q/e+KlcaVh1+aCA4
	 PbM6y/8qZAnV8kgjV0UVeUFhdmjPCEsz3K6f0ffypGNCUxblrjTeQFSDipUcJR0c1fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8oCJQwFlO2Cgt4EcwYooM+BmgX+rsGCZBjApq398cNM=;
	b=2iuV22fV/Z5TeLspCAcZxfTGwM4CWw7cpFUEC+GAwCEyM5LOkWCOmTwCVcA195QVbq+0
	 ETBTEsuJHPCm4cNdccXXCqSdP7oe7B9rmo3AzXTDGm43YaKsGIZshuS7Dhk7pzIiQPbYp
	 8Vt0cLW7fBT+FYFajdRr49HJl0rHyPd7AXRkkE6WCf0BgxTtGCUwMJPw9ioDXyoVowslL
	 JKwM6BVw/1dvBV8jsLF9hbGmIvibQ0ofE5N12SqmYZBAHmYBkiLL6T5blU1LWDy2xroJR
	 zEzIV4eOlabWMZm3L1VTzo5bPDc95Mkk7k39SRYEAjOaL5nD5hKggJSkZrlYRq9oyTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dog9WURw;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E50606A32F
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90E50606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dog9WURw
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-924840cd914so6162856d6.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816039; x=1798420839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8oCJQwFlO2Cgt4EcwYooM+BmgX+rsGCZBjApq398cNM=;
        b=Dog9WURwaKHT+xvzbb/WenGy9Zo1GWAirxDYUQrc+ze14toAIWDnzb2UyJRV3mars4
         frb6xPwpLUt/i0ufu55i1piKPsy490Fd3eBq7lJlxCw8E4N5QU4MmABSzJWoGOzHn4aq
         q3JnPC31NbB9LZLfP+hBwjvgZn918piPa82ocLABzSQ1SHiUu3WDCS7Ceg33oTYPXPK3
         vmm9so/X4KE3qTeVbeKWXRRsLmv/o2Mt77mHbVVbqzFgPmpM5LDUhKC/3tPuP+PGRuGR
         ho/OIt4M9BpoHiVws9PKx7Ie96nwBklUUU3IR/oR6LjI8VsFdex/PWb+NQ/77uS52kq3
         jc1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816039; x=1798420839;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8oCJQwFlO2Cgt4EcwYooM+BmgX+rsGCZBjApq398cNM=;
        b=DuYrfvIqyTrj28ZDD8ln7I1EsbFDzVCIPze9xoIz7ZJCB7wHwUJjDocwZuM3EWLkdX
         PqtHwNQifkFDdjKQX0KzpV1CSp2kVeu3sT31g4KUh2X3VHux37rMeDMRHvkdp3XwbY+k
         yKq1rWKqD302ILkv88xjSoXZhKnFytzEQ36MAEeyErGQFNzjMgLOafOM/SgC4vIoly4J
         FMEMmzN1axfcjxr4uPL0LemDoAYJeB1v1Qf+OG0NrI7WQrWwRaL1Wvt+BzzYrjaNuuQ2
         8nTYlIbHWHhgeJ6xAJ3yHlilQSzFnikUmDyuH7Cb7wCCO+im2oZQwotFGQZI/aEsz3V8
         SknQ==
X-Forwarded-Encrypted: i=1; AL+hErFGbo5VDTZp39fYaO6i/wJnrUK7CCouh9q7GqFTRn6FjKihy/dtEI5UNVcF568KuyVu2EYcTzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeS0/BiUn18dzFh4FuGNC79K86he+GrjgIgPwWZj4mUQowutW6
	NAkiyRygFjJHESIYSsIZQOBiPvsEXmRbQivft+RYZRLnmuS7sM6jEtUS
X-Gm-Gg: AZFdTZd3sa4rhQB4/qyLKn1Va77V9Wvhsu6iHO9Kw9MSnygA1/hQHTOe8uHQgvhUv/j
	W1bTmjFQ9oQ1IaucfpZDrwVmo7i+aHSFEJruvEPuWu+t+kF/wzAvSlaIqSjp+AOd+j0X8SKKTnD
	D457qg7wDq/xM00XqcW8WiBA1krSRcXNZcLfQyVwdyjwqAwLxs5e0CJWxrZWn5K9Arkm3h9+ikv
	fBhEOZp8q1IH/rEMr+mDRdfhC5JlmQvPchtGPMyxtJWhZJTjEimFCXsvh6CntAF17v1hmNLZg+w
	B7fswEui+GByl5m+0ti1XIo9BYuzlFfcAyxt85NiiHVZm1PjVPQdbq4JlrvxoIspQyF8J1SCjmQ
	3+yBZjz3nw155w52LRHX8lwCJ7cvwjbyI9Fyxi62J0kqKPQsoAfvTw1pebXRzAl3a16i/Dox3Pb
	BLqn9vqnS3Wndkhji9kVRZ6y9okGIKUyLJA7hhGlrlgkEkdUj/VM9U2Sh4WqD7MDqoPZa86Vo9o
	mSqwG26r18vyzuvOoBypgWtmGQTmUGq2pP1q0hCPqYmlb8x5O2WSVSoOk2qlIFw5CcAjmRRXYOV
	+X4bfrMRTcA+Nxcx2nRnGp48fXLTJFI2E3UyCSE/g+8uq9tgZ9Yl9sEvEDiDGmDHv7nrpJw3zOg
	oJp0XbE8ZRFvCDUr/rpgAyXirL10JUg==
X-Received: by 2002:a05:6214:19c3:b0:924:4b32:c4d9 with SMTP id 6a1803df08f44-92471df9707mr120711246d6.52.1797816039571;
        Sun, 20 Dec 2026 17:20:39 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef40781sm42457836d6.38.2026.12.20.17.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:20:39 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] HSI: omap_ssi_core: disable runtime PM before removing the controller
Date: Mon, 21 Dec 2026 01:20:31 +0000
Message-ID: <20261221012032.21172-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Removing a port queues an asynchronous idle request for the SSI
controller, from the port's final runtime suspend or from
pm_runtime_reinit(). ssi_remove() and the ssi_probe() error path call
pm_runtime_disable() only after ssi_remove_controller() (and, in
ssi_remove(), after clearing drvdata), so omap_ssi_runtime_suspend()
can run on NULL drvdata or a controller that is being freed.

Call pm_runtime_disable() before ssi_remove_controller() in both
paths. It cancels the pending request and waits for a running callback.

Found by static analysis.

Fixes: f704e1103e05 ("HSI: omap_ssi: fix module unloading")
Fixes: b209e047bc74 ("HSI: Introduce OMAP SSI driver")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Should be applied together with patch 2/3: once 2/3 is in, every port
unbind reaches this race.
Compile-tested only.

 drivers/hsi/controllers/omap_ssi_core.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/hsi/controllers/omap_ssi_core.c b/drivers/hsi/controllers/omap_ssi_core.c
index d0269793d..ceaa71e68 100644
--- a/drivers/hsi/controllers/omap_ssi_core.c
+++ b/drivers/hsi/controllers/omap_ssi_core.c
@@ -536,8 +536,8 @@ static int ssi_probe(struct platform_device *pd)
 	ssi_debug_remove_ctrl(ssi);
 #endif
 out2:
-	ssi_remove_controller(ssi);
 	pm_runtime_disable(&pd->dev);
+	ssi_remove_controller(ssi);
 out1:
 	platform_set_drvdata(pd, NULL);
 
@@ -551,13 +551,18 @@ static void ssi_remove(struct platform_device *pd)
 	/* cleanup of of_platform_populate() call */
 	device_for_each_child(&pd->dev, NULL, ssi_remove_ports);
 
+	/*
+	 * Removing the ports may have queued an idle request for the
+	 * controller; make sure no runtime PM callback can run once the
+	 * controller is torn down.
+	 */
+	pm_runtime_disable(&pd->dev);
+
 #ifdef CONFIG_DEBUG_FS
 	ssi_debug_remove_ctrl(ssi);
 #endif
 	ssi_remove_controller(ssi);
 	platform_set_drvdata(pd, NULL);
-
-	pm_runtime_disable(&pd->dev);
 }
 
 #ifdef CONFIG_PM
-- 
2.34.1

