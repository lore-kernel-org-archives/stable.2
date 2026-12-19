Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701092;
	b=C13b6FDa6ctWqZma5+31NvFzzPEsXoHl9rJnMi10RlOoERyWVhP3am0ithQondmZH3I5
	 7XaEtOJQ7vPcFZr2zpJd8H1UxUT8G5Sc454GxxH2CPf73vNR25QD7yjCQ+S/FNW7h+akK
	 izRgXhexHx6C+dw2moSw6U1FGE90lCl0R1JynIrPy49wTFedIbgbGz/5kkOgWKVEKYEUp
	 D87KWcvLmMD23RbzlI4mckbKNDTyz9Gln7col+fxI63FqqNWMOmGUD+4eUH1/jCTz+x3D
	 ZScu/TC9CvpRCYP5/DNL4fE8AU8hCGAdwdhVR6BTnEz0e2xIRRyvSoK7jHUfwejs1dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701092;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BqNYYddsCZzyvtkizG8xLaUmfJf4iBYmc8LDrfPAUbQ=;
	b=Zr7AzSn7vMQzmtyT2o91EL49A8Texhf42QrG19s9fQFnqRP+9oqdA0Ijb7y93DPqGstK
	 YXsxnw2fp95AlJjLml+o+7HTdjBdmvdIDxokZ3uGzlskfe+wv3BdG/RD8TmfYQV6vRHk0
	 xdnqwECenjBAg7xf+B+JBZjkNfje9vfwfPw+yoNlmK7u9c+8gXuPDolUQ6a7yndwaCG+z
	 AxV6lLBg3sqPXFWN0y4J0ftW8UEhxT9t9ZkNLbxfsNxwVAxx49LcBt9SkrxN7voNjCWNR
	 RzoijLm1udh4Y9qdHTi6dfZEET8VFpT8WESC2YwKz3dq0YcRwWOmZRKyUAFWQtEjh+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7reYrTD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079B7606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 17:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7reYrTD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECC531F000D9;
	Sat, 19 Dec 2026 17:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797701091;
	bh=BqNYYddsCZzyvtkizG8xLaUmfJf4iBYmc8LDrfPAUbQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c7reYrTDYhYVCw97Dp4X/kY77pjYRc2O/KmwUNBhiTpfMB8sxuZXj+6HHqvnA/ONP
	 dTmwFOyko5JF401aSbSi7aZSIbfhNQWjW0/YHXYuixZgrEJU8KP6d77Bs68u42R/GT
	 ZuiH4rtBaXlWQd25CXsY7Ex+SmzfS7r2hVnzqRAyJR/xHWqc104wFFC2AGGNv/4yDK
	 AV6XUloGTsOBT9ja/6wz+vzaRtIclI2LZlJKEn+3C1uX8BGbDqSOOD9QG/tTyY2nF4
	 2VdB/5Ywb2XTKE849Ho8di412qtgPDhRKg3nLvgSW6OED57jl9FG4KG7ZcudvYKIXM
	 LNvv8DscSYioQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] s390/zcrypt: Put the opened zcdn device in zcrypt_release()
Date: Sat, 19 Dec 2026 12:24:49 -0500
Message-ID: <20261219172426.565976-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121946-frisk-oversized-3e0e@gregkh>
References: <2026121946-frisk-oversized-3e0e@gregkh>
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
[ sashal: Adjusted the patch context to match ap_perms_mutex instead of ap_attr_mutex. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/s390/crypto/zcrypt_api.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/drivers/s390/crypto/zcrypt_api.c b/drivers/s390/crypto/zcrypt_api.c
index d9d0d3887a88c..a0dc792e3dd8e 100644
--- a/drivers/s390/crypto/zcrypt_api.c
+++ b/drivers/s390/crypto/zcrypt_api.c
@@ -528,17 +528,14 @@ static int zcrypt_open(struct inode *inode, struct file *filp)
  */
 static int zcrypt_release(struct inode *inode, struct file *filp)
 {
-	if (filp->f_inode->i_cdev == &zcrypt_cdev) {
-		struct zcdn_device *zcdndev;
+	struct ap_perms *perms = filp->private_data;
 
-		mutex_lock(&ap_perms_mutex);
-		zcdndev = find_zcdndev_by_devt(filp->f_inode->i_rdev);
-		mutex_unlock(&ap_perms_mutex);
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

