Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699405;
	b=l3VpH0Usk77CDojUNp2PiOE8Emhfb/icTDFWG2W6Cc13Ms98g4e3AV5nzvK7jnsxvGXG
	 qvEFOHoKrRcMlnrkhLwm+ntJ7aogvkrI12J0b2wpL7ORanE12pqv2Lz+K2iaxtB9MwHTr
	 O1ykmcuSwveb0IFWOgvo+E01INEI55xNEM3kR9WT145DUnP1YMqdZ/COJd7UAtEmmI4c1
	 SQQknacSdX4r38p700DLkcCvRcFWCe0zs8goAC6tsluJaHmlH+jcDZICFMJCDwcKcFv6F
	 UYmWZteWofVK6X+NfkbhxHTD5lbiNiJTtOQMfZ7rSBsdmQUjjvPXQh7hH2KOgSFGGLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sz2TaYYWBi0h4bOoW5+bgSaH8cpNTuK6OkIIOOkDmKU=;
	b=i11Ds/tAbRCHiGuITl98zSj0puXOVNg8FS8Wr5rpsWf7JdoqTC2dVHdf1+TWrrCKV0Nb
	 MqWDCJ1+4NRaAqGQYY38/2ZCs+NsuCBn2dSRRwh3fe9tIGme5+xfEDyBCvFsGl0Blr5CJ
	 Og0z1C9r8vHl8FKQkQtgDBY6ueusOopz1suIRgk2e45GGLFXiJNjztzNNZGUt4GQgggt7
	 XYlZDCTfh4eM3yd5mE+7aiGC/HEIrPkFJvFcW1wYmBcEC5czRnjp9rQ0fRCpIg+p0ND31
	 urcNmSS8mwzzm8VcSF9S4hfCL76ZJkKOfNt1woBbcwDtvbkvLIV58oPDSA9A9HVGtcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8Nl8UGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DA8606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 16:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8Nl8UGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 816231F000DA;
	Sat, 19 Dec 2026 16:56:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699405;
	bh=sz2TaYYWBi0h4bOoW5+bgSaH8cpNTuK6OkIIOOkDmKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n8Nl8UGE1GNVMauCuQN+2vhIzsF8wul/AI2dgHcxgihGcQe+I6jab7fkB+pzxd9KM
	 O6ikMu1X9bGQXu5nEupw+238uqO550leTx/PlrvtxHOtRqWkdzDO4ZjYeUdFdbafSe
	 ElLMSRDd5rCsVdgab9KTy0nfl5AtaciChrteGXBTIVTGEZ3Kl1FeVKsQzgx0T1ZfoB
	 xwg5IdofDEp9xegMxk3EwZ5KRm2rEhrHU0T/DJl4A0IdlQMeu0kAhEgHXPo5bJ2E60
	 Ml+MqYpmrdHBc3k56G1bMojEFOIAc9K05B68RYRfdKWlNIJZG01POyOuRkQcoZQuXN
	 MO/7OiYxX2w/g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] s390/zcrypt: Put the opened zcdn device in zcrypt_release()
Date: Sat, 19 Dec 2026 11:56:42 -0500
Message-ID: <20261219165632.186137-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219165632.186137-1-sashal@kernel.org>
References: <2026121945-hammock-neuter-67c7@gregkh>
 <20261219165632.186137-1-sashal@kernel.org>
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

From: Yige Jiang <yigejiang86@gmail.com>

[ Upstream commit 1624c4127d3a9e846cd1fbf5afcfc48b90453461 ]

zcrypt_open() keeps the device reference returned by
find_zcdndev_by_devt() and stores a pointer to that device's permissions
in filp->private_data. zcrypt_release() instead looks the device up
again by its devt and drops two references on the result.

If the original zcdn device is destroyed while the file is open, the
lookup can find no device or a new device using the same minor. The
original reference then leaks. In the latter case the replacement
device also loses a reference it never handed out, which can cause
use-after-free when it is subsequently destroyed.

Recover the originally opened device from filp->private_data and put
only that device. The global ap_perms pointer identifies files for
which zcrypt_open() took no zcdn reference.

Fixes: 00fab2350e6b ("s390/zcrypt: multiple zcrypt device nodes support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
Reviewed-by: Harald Freudenberger <freude@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/s390/crypto/zcrypt_api.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/drivers/s390/crypto/zcrypt_api.c b/drivers/s390/crypto/zcrypt_api.c
index 4491f3f2b9d25..edf1c8a724560 100644
--- a/drivers/s390/crypto/zcrypt_api.c
+++ b/drivers/s390/crypto/zcrypt_api.c
@@ -525,17 +525,14 @@ static int zcrypt_open(struct inode *inode, struct file *filp)
  */
 static int zcrypt_release(struct inode *inode, struct file *filp)
 {
-	if (filp->f_inode->i_cdev == &zcrypt_cdev) {
-		struct zcdn_device *zcdndev;
+	struct ap_perms *perms = filp->private_data;
 
-		mutex_lock(&ap_attr_mutex);
-		zcdndev = find_zcdndev_by_devt(filp->f_inode->i_rdev);
-		mutex_unlock(&ap_attr_mutex);
-		if (zcdndev) {
-			/* 2 puts here: one for find, one for open */
-			put_device(&zcdndev->device);
-			put_device(&zcdndev->device);
-		}
+	/* put the reference zcrypt_open() took on this zcdn device */
+	if (perms != &ap_perms) {
+		struct zcdn_device *zcdndev =
+			container_of(perms, struct zcdn_device, perms);
+
+		put_device(&zcdndev->device);
 	}
 
 	atomic_dec(&zcrypt_open_count);
-- 
2.53.0

