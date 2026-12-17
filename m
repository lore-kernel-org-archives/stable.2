Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512795;
	b=Ti636uWUwuAPAeOXv9C39MVmxB7TF0ca7vxq0fd3nkjSqeG79BzbzeVAm3dQdT5176R+
	 goOurVzNyx4tVvvTbRKH5cghP1IloqHLncBKwjSz32fAgEf8c83023Vp1XP8rgIRNwnzV
	 nC+lUJGOiFkV1iI5yaGPD1GmKFvQsShg7KwwMHOBi7Opifs8O2R/mvCT40bhqH5iYswSi
	 gkKhkTS/PJ3YcIgtCWocRMIHemdlHKBkNfFPNe04bkWaTyBRGukB91FE84bFGAGXIzYkN
	 +20IPQNl24MIo3Y/iMgi9v9AIC3/3JlHhzekuJpOex9oOCXJ9k85iS2Dj7CR2cjP3WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512795;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Eo9UYfh8j7KXt0Yp8sc0cMkRcrZJYp+xLj9rRooopbA=;
	b=vsxCCPviXawvIDplWVRARMzm8aD4MfxzxX+qPG/ntlrkVMPzyTBBP7ZB+5oL+qZZ+lXd
	 QS3qcv6kMxawfNSKDo6vQORhxmJPPkhfi34GDSMu+KgP9wvunAbMSgDw/98aQkJGfHqC4
	 JbY+ApY4qpKMOV+TTxNFRbeCb2dxHRrhCKaESNLOa7lZpuJzRcereEPtlrCnMHZXCCKwY
	 C03/pwueYAWht74sObB+pZtrFaRaLROrQHCVtP8v4ZLSaJKp2ItssB2LlzUfMPDveEGg4
	 KjpJJEZfO2O7mMLe49Ibj80KCKd1DZvSLwfCEWJPBqZCeWbepxnUrHNrIdgEn/UzSLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBc6P+It;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA53C606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBc6P+It
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E13D1F00936;
	Thu, 17 Dec 2026 13:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512795;
	bh=Eo9UYfh8j7KXt0Yp8sc0cMkRcrZJYp+xLj9rRooopbA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LBc6P+Itj9d3Hu85EQMEyJqnJdmSaZ9fDWOfSYMGhEpRoR2wNhOW5SqL2BRe2Epsc
	 wKTbyS/GHEp2bvRwK8xws96JRKaKSMBxlwjL8BeC/I29bhcwPjRyNHug8bvPqZXX5Z
	 GpIPczZpaGpBw34HDCl5skzyySFoP5SMQwg3s6GqcaW0TJLejXsfZccntAemL1rYDS
	 Kj1fI3YIZHBawxi6YEMEVMJ1/yFEkI1x7K2zx+tjBa2guR0RNquoeUBtM+aaY20qTJ
	 +sKx4djC6xUztqBs1dvNXSEHCvfN+rNKDPYI8IDxLghsubHaAaI46kgZ+lp0si52lZ
	 9qcclFo70wBlQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] Input: applespi - disable touchpad registration work on removal
Date: Thu, 17 Dec 2026 08:06:34 -0500
Message-ID: <20261217130548.2704979-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121630-oyster-pouch-9dc8@gregkh>
References: <2026121630-oyster-pouch-9dc8@gregkh>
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

From: Lee Jones <lee@kernel.org>

[ Upstream commit 22b19cf2f74af7e7135d2421b85c63b69bca3d3b ]

applespi_probe() allocates its driver state with devm_kzalloc_obj() and
initiates an asynchronous touchpad information query whose completion
schedules applespi->work to allocate and register the managed touchpad
input device in applespi_worker().

applespi_remove() disables the ACPI GPE and drains in-flight SPI writes
and reads, but never disables applespi->work.  If a touchpad info
response scheduled applespi->work just before applespi_drain_reads()
completed, applespi_worker() can run during or after devres teardown,
corrupting the device resource list via devm_input_allocate_device() and
dereferencing freed driver data.

Disable applespi->work synchronously after applespi_drain_reads(), once
no further SPI responses can schedule it.

Fixes: 038b1a05eae6 ("Input: add Apple SPI keyboard and trackpad driver")
Closes: https://sashiko.dev/#/bug/linux-bb2fd773-6c20-468c-a092-6814f008077f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261127145209.2884170-3-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
[ sashal: Replaced the unavailable disable_work_sync() with cancel_work_sync(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/keyboard/applespi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/input/keyboard/applespi.c b/drivers/input/keyboard/applespi.c
index 91a9810f69807..0c16845f86904 100644
--- a/drivers/input/keyboard/applespi.c
+++ b/drivers/input/keyboard/applespi.c
@@ -1855,6 +1855,7 @@ static void applespi_remove(struct spi_device *spi)
 	device_wakeup_disable(&spi->dev);
 
 	applespi_drain_reads(applespi);
+	cancel_work_sync(&applespi->work);
 
 	debugfs_remove_recursive(applespi->debugfs_root);
 }
-- 
2.53.0

