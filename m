Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686579;
	b=kq96+sXbgQ3o0+f4AqE2WqG5iy3Sf5/+oExbQr2efv1bi3BMUNEnL8hU6+CKMgNmaCu1
	 hH1d4bt7WeuL/LtIr4H7q+C/eoPZZDGra5sLfR51zuSNrLZipXCwhkcnPr6eToB1gFXmS
	 TTulcyi1SFyq1N6rwt+wKVcN2V5z+fx8gD6mXIJg9tFwDtLLU2F9VkKojJe0WchrR4kVB
	 sVZAgKko1N3j1R4bthb+n5u+JwPOQd/DufgD08ChYnysQrNGh1v6/3ng9JD7sOGTc6R1W
	 P/ui9aywpYxlqrtu1Xv9fZP5Ors8wkz7vPAm9FH6VDPp9yKn7JH8ceusVh4dgGqGLkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686579;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4UEG0WyO69RTiP2ioaMrNegM/IQN6pdh57wq4+UIswk=;
	b=rChav0ouBg5c5a8TrmR1VreS9a4uy2D3d/X6JXKoHTqCDzMPcmPp0mh2PYjklHnawirh
	 eeeAK/4cnbKu7k431keB375/e4bij1eRUJV50httdwmeAdL3ptHMGPNGFUHpdv5rPHBpo
	 bwZLGIMLgb9XFaR+IMXbQrm0Wf+1bvAroTmi3ijMaG4nnbVR44YI2p7JKGvfsnmvI5R5M
	 cSNs41SqHjyZmZjxW+P4xx7SDUiti0dO1G4hOQRruqGo5x+x15eXO+NVp3GfQtd+gEMRQ
	 iTyQXhLcdigZFJ/221jr377I8Dy+AaJe1bOOqils3/CPVKEoll4hy912Zg8NgY/y1PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gj59rzKo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7292E606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gj59rzKo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22C271F000D9;
	Sat, 19 Dec 2026 13:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797686579;
	bh=4UEG0WyO69RTiP2ioaMrNegM/IQN6pdh57wq4+UIswk=;
	h=Subject:To:Cc:From:Date;
	b=gj59rzKot5w+xsuQiBrBRRjkqzUtzIr2AXg/YJ3jx6G17+2DjM8tAs6Yxw8hpaSEg
	 DlAcDrl/BD/AVlIPaGmOM8AkViSufGsnubryIdmMFgnO+KQhrTU11IWBgTNnh3LlZY
	 /S4RdX4tD3B9DBKDycK2WnoXefs2THg8lmplovdQ=
Subject: FAILED: patch "[PATCH] s390/zcrypt: Put the opened zcdn device in zcrypt_release()" failed to apply to 6.1-stable tree
To: yigejiang86@gmail.com,agordeev@linux.ibm.com,freude@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:13:47 +0100
Message-ID: <2026121947-footless-asleep-7071@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 1624c4127d3a9e846cd1fbf5afcfc48b90453461
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121947-footless-asleep-7071@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

