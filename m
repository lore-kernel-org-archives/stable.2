Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686571;
	b=ZLUmve7NddGcFnUn2gakPBrKoQPt2iQcogTgY9ELvaXHxZPThaw0G8Hpd/ZqkC4lPXwq
	 aJ/SC33KYTUFHBnUVjXcYN62byNd8Qt9HF9Y+DKVjfCkTrofkl1eB6Q7XI+owDGObfVXc
	 trHxvWq/29Pj2Oah8LI8YuUJQUkznSZf+fH0fd6Yq6PZ09sKHX3QYjeSrElcKWo12hYHR
	 NbiCW3kBW7TKVjUjDJknZjt/uGGBAws2qcEvZDvu5lAW3XkhLXErlxyIpcqdtOfYbIWA7
	 8Du7HrVy9TK2teLQvVjK9nhTVR9rj9T8TihI/VzRjGzPfAID+m0yMUa0tUa8ZyxpbgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686571;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+1Jl6hijo88xUnAnigxonEXb/wfwoxKzA6XPDi3cbj4=;
	b=OVp4tUpYHnjSOdTCVIbG8lq1UkwAnftgOMkIICpVPW7TQGZ6Gg3LQJdyOBoI/aw2dcFf
	 G+IH2OP/I2MFwr5yeM0Pz3675MH3ZzxEMoBvUt6dPatfu5q94CF5aRS1jffTqDgDkYdtE
	 ennNNwY0cKg572a87ZGM979c+00Z5jW6OAF2fp52E7JQXJs9UKXi9p4S43MwWlLoVN+vV
	 oKOL5zDGbWHn6BHxIvI+wXdCs/6K0NjWz/w72DHBj38p35b9sRcIiPOVfmfuh8MuihqwO
	 ie78U7YaoNOjxlYsLVSvtbWTi/PiXmMEHk2+wc1/X1i/IUFko+UVLF0/T7A5TZLwqBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VQMYzWbb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69030606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VQMYzWbb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84BC11F000D9;
	Sat, 19 Dec 2026 13:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797686571;
	bh=+1Jl6hijo88xUnAnigxonEXb/wfwoxKzA6XPDi3cbj4=;
	h=Subject:To:Cc:From:Date;
	b=VQMYzWbbgFhFV0pNwzlkSEejZLQ5UWD8VitX9DyTmLUstlCGBoZVxbj4RryI9ob7J
	 5sDQlRW67enw7fTBRiC+kHhYDTHX+ARlb5zVg70ilk08LQ+1mtk6KWO+1JFPSfkCYg
	 Ep9Xe7SxfIryWWbwVP20Nxr/D0XEdP0+D7C6D5LE=
Subject: FAILED: patch "[PATCH] s390/zcrypt: Put the opened zcdn device in zcrypt_release()" failed to apply to 6.12-stable tree
To: yigejiang86@gmail.com,agordeev@linux.ibm.com,freude@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:13:45 +0100
Message-ID: <2026121945-hammock-neuter-67c7@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 1624c4127d3a9e846cd1fbf5afcfc48b90453461
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121945-hammock-neuter-67c7@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 1624c4127d3a9e846cd1fbf5afcfc48b90453461 Mon Sep 17 00:00:00 2001
From: Yige Jiang <yigejiang86@gmail.com>
Date: Thu, 3 Dec 2026 14:27:50 +0800
Subject: [PATCH] s390/zcrypt: Put the opened zcdn device in zcrypt_release()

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

diff --git a/drivers/s390/crypto/zcrypt_api.c b/drivers/s390/crypto/zcrypt_api.c
index 80435fd8e6ad..ae3b4b4babec 100644
--- a/drivers/s390/crypto/zcrypt_api.c
+++ b/drivers/s390/crypto/zcrypt_api.c
@@ -528,17 +528,14 @@ static int zcrypt_open(struct inode *inode, struct file *filp)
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

