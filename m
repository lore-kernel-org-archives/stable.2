Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686575;
	b=T8s1R39i98+34Q4JFGswLCp1fmhS2ix39uI98nkihLLVJKEL1SWVYpBiL2R0Vc/HglOQ
	 ssicOIVhMNiTIvWQ21PUDXa8yzsmdlF/TNqFhhvKhl/jZF2zNg6kQy/N9vWKIo/5R1Yya
	 gcMtM3p3dzLn3blMYcoGXTfAObb13e5e6Up7ARJv9by+KKchjdnU8ze31H4UZWOLdnz9/
	 8U3L34Fp/Hhqv1NG1u+BjFFjz7DfUTM60ohtEyL3hFujn1PAbB/bmuHTIpxgkuM5EaOpD
	 lhYTqwXvJbdwSzMRbVJ5oElhfmpicpB8aot4tD0fhOeQnIU/Yz0rDs6Qruv2OwjMRjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686575;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=L4Rtb+ZB9uJEVfMweZhMLz2uEn4t2VuZo8Cc/2+E17M=;
	b=4nQMV9BMe+OMp5zv0VHskAryFMPa/elWZ8FM5+Mnf44C/mVTG5bUI1eLzkWy8orb0hrm
	 JEtoIXRUQfsxiBERKemIpS5sYJuVHaMSB5sySnRVXNYD7oU7pwGkNFHtQzTul9Cbmf409
	 AASRFOSdLDX1RtDCkSUH2u9L5ItszYmdmbZFbb8DeVT5Z4XnPG/ld86nT4Le/cSlQepv9
	 WFZ+6Lg2wc98fH+EH30eOmgZ3+qYNHYESe5SRr2BSf6/XVZAVfYIjU2MbiypvYwDMONOm
	 K8mKItKudwc1fyCWMQSagQUd4r90fGz3kPcAaZ/HoUikvuE+dWYwPDtpngH3sWq88eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r6H3kMMn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5549C606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r6H3kMMn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74F341F000D9;
	Sat, 19 Dec 2026 13:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797686575;
	bh=L4Rtb+ZB9uJEVfMweZhMLz2uEn4t2VuZo8Cc/2+E17M=;
	h=Subject:To:Cc:From:Date;
	b=r6H3kMMnedfM2KCbS9umF+jl2KtysHrQIfj4uco0odbOWsAPC0JAOhUp/MOQssmVa
	 EwWEKE5taJrtPtnVaxN0oQbwpwkHaG1YE2pSnenSnKj1oJ/iiOS+Mrubg4ELqyQk8I
	 Vo0MPtDCmcDJvm96JqM46k300h89bIsRaYUT+TgU=
Subject: FAILED: patch "[PATCH] s390/zcrypt: Put the opened zcdn device in zcrypt_release()" failed to apply to 6.6-stable tree
To: yigejiang86@gmail.com,agordeev@linux.ibm.com,freude@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:13:46 +0100
Message-ID: <2026121946-frisk-oversized-3e0e@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 1624c4127d3a9e846cd1fbf5afcfc48b90453461
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121946-frisk-oversized-3e0e@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

