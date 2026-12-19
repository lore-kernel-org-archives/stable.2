Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697566;
	b=Of6rwyAwgGKZm4chphlTFCKDDC0DKCEviffteRRTNgT7MF76c1mRHmBEXLZbXroXJoeO
	 ibNEW7/3DAKL53WDLTI32nSvhiyrgD0D6Jq+Wv11UZXz1LGWn0at263keKLKJPQdD495/
	 EouHmo4gFJAPvtcjTSj9XPRqGEyjJC2krnwyac+N0xDUda9RWUVX3bhuApTssjg4cdc+d
	 qkI1gcgd2QsqrhRxukSZwSfdn9Xop+qP5nNyajLnb+NT2shUlMGJ2DBpkg1PbWMLd9/u1
	 LW7OQh3KLhMONhx73hTxFyXDgLNwBYK/we+wDtZI2Cv+psrx4FO6HmDIFB8QT8GSWog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697566;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NlqjQhupopynvMFodbDQGpP2Jb3Iq1yLFqHpRWrrr0E=;
	b=WEUyhv/0G/MSS/8onOgZ7soj+rQkIGUraVlS7sIqhvBMPHF1ouygixaSJsYMcyJEEDmd
	 SebOJX7/TuF4DSBGseVknPHtYkqlIWLJKFjO0e4ixbrNK727VEI/ts4K72B0upzHjaHHu
	 dpDkcfzT6HAyQ45V2XehrFilNYXVWsgtgcICDQXF6kXRy3bfugAhfDTJvMx48x4zcXhDj
	 8Hizv0gvMv/icxUYGepCvVS8U8G0ebZvxWXhF/t4V8A2nfoHCg6Sf633tcAoYJaxeiQ9x
	 MoDtlq5t9QV+TMIBLB6uszu9AxyLW/GqdE+2CRrQjA4iheG0DHpq3dPh1L22bkLARZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifLEjCpM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFFE606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 16:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifLEjCpM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433941F000DC;
	Sat, 19 Dec 2026 16:26:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797697565;
	bh=NlqjQhupopynvMFodbDQGpP2Jb3Iq1yLFqHpRWrrr0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ifLEjCpMUruF6f2/CxlN63cW6hWzmcFvnwoDcImcGvPyjMCzMWgJwKV0mXBtTl2mA
	 Jch95GHDWP9r0/TjGcB6gzswMQb7XY73hh2/u2N3VKzVHWJ3b4R3kWm4oHBS8vwSro
	 9jXYGp1UtXjJkLQMeG4YAxXg/hLwgTvB1y9PK0HixzlYjPUTCaHdTlUCgIk67yd/SQ
	 Rl/E5P9Ww5c98PT7ZrWv2Dt6JtR7OTioUD7ax/XlGP01sV64MG5psAR3bhWyR2yz8C
	 hIPhX90NdQ8jxutMX2RKu0Tc9WeO/z2+2Go6GnD9Xv5S+HnXmicIeXxlaOevy4z8E0
	 VtgL1P0IjTHuw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] s390/zcrypt: Put the opened zcdn device in zcrypt_release()
Date: Sat, 19 Dec 2026 11:26:03 -0500
Message-ID: <20261219162555.4050942-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219162555.4050942-1-sashal@kernel.org>
References: <2026121944-abrasive-scandal-cbba@gregkh>
 <20261219162555.4050942-1-sashal@kernel.org>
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
index 261e0d0b5ca44..c1a0845529f49 100644
--- a/drivers/s390/crypto/zcrypt_api.c
+++ b/drivers/s390/crypto/zcrypt_api.c
@@ -530,17 +530,14 @@ static int zcrypt_open(struct inode *inode, struct file *filp)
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

