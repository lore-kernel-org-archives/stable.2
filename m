Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703882;
	b=gbsuxU3Mz7+k8dAn7jhq2TMDWU1G7NtDvfEGwiwH7V9dwi9ME0aqae/rOJGMkQpy0USz
	 8oynzXBo1gc9NBghR1dCcOdRGZWOLLofR0bfj8HjonyZzfV29eOew5kDkLMdZp2L/vcUR
	 lTxyGoK4FUWTpjeNxhjNElZoe0YHiT2GNfmT/N7W6Vvqikuj2FVLVOfJE57msPGeovbjM
	 qGtB+gDusmhsIuoIWpWQYkPJI7REHvTiriit64BDleBXanijGG8QL97mTj4fBT99t8to0
	 Ws7rWwPTCxVpgTmBQnCPTI9P/DTVJUaRy8Q22M+N0PsFSe6EXsHJEMXiEqMKt/EhVRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703882;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mKry8e6jUHmpKujwneBY7B7AnnHUvOMHi9G9tSzJBKI=;
	b=CJqK/S6QLinv61XwcKUfWmXUvRnTsvmLOEIElzwtEIO87df3B2Do/LVWysJD72dZnKYS
	 rDLfnhfEbDt+LtYwysrhRnvOXSLjdXPXtvW/UFmF0EqsdfIO8BsJKW7RTZLUJWdnGHvFQ
	 FHSPQfBeW7avWZr3eKqAeI9pVsIPkJ7JhUIghY3i7zo5B9BNHTXMFNOXtJkPXg0YvMX99
	 a6Pl9lPfEFkyWFFmobfRHLzuDeiqZpX9Tjbd9VfJ8xWnlYkKJjfPzWN/Fp/BZDQp6rbdq
	 UfjiJV9MGVxX6ZFKQNNMMK/sB/dWU8JfxMPRlYLXcY95utvdRVO0OVrXcl5G2/EEYuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5lZIzfu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDE9606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 18:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5lZIzfu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D98821F000D9;
	Sat, 19 Dec 2026 18:11:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703882;
	bh=mKry8e6jUHmpKujwneBY7B7AnnHUvOMHi9G9tSzJBKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T5lZIzfuM5YjvxrDWqpVxj8dH8Mx+FKPsnSR5u+tcMRD1Wgd17qs67K0zF9favL76
	 wl7KvjjG+cSg/opI4a5zZbOKJKRLgvexzBhut6ZI1io6DwPkW39WCRmhMqbVYOzh7f
	 +llNNHVeqYHu5EWMYMEPgp+ZZRzfGk3ecSpIKXqL6t7+1ccB0M61RfnNGlKSldZuvA
	 qyYqej3wOvn3qAkH0bPwscKAPKVvTwMOTZkBEfAVcFNMiM/pd0YtXQ/Am9PUfrSlcI
	 RM3cTtT+VsN8Ss/uAsJPEmbuFlVWDvvK5L0O4GIYlgn/y7mziTWDCIkH/LJLELIl5s
	 X3GSOroymbJzQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] s390/zcrypt: Put the opened zcdn device in zcrypt_release()
Date: Sat, 19 Dec 2026 13:11:20 -0500
Message-ID: <20261219181053.859110-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121947-footless-asleep-7071@gregkh>
References: <2026121947-footless-asleep-7071@gregkh>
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
[ sashal: Kept the changes to zcrypt_release() inside the existing CONFIG_ZCRYPT_MULTIDEVNODES guard. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/s390/crypto/zcrypt_api.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/drivers/s390/crypto/zcrypt_api.c b/drivers/s390/crypto/zcrypt_api.c
index d0e18a0806244..9745af432c205 100644
--- a/drivers/s390/crypto/zcrypt_api.c
+++ b/drivers/s390/crypto/zcrypt_api.c
@@ -565,17 +565,14 @@ static int zcrypt_open(struct inode *inode, struct file *filp)
 static int zcrypt_release(struct inode *inode, struct file *filp)
 {
 #ifdef CONFIG_ZCRYPT_MULTIDEVNODES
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
 #endif
 
-- 
2.53.0

