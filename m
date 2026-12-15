Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342197;
	b=MRaLS1hlmzty+ZTq3ghMXhQ5QNrRS0uqaLKQjjrVIfjwNcnEaypOF80tnjUWsfTI0wpR
	 qVbpIMJrBkxMLoLJ0e03c9XEUcnMPtgiEeKQXu3FSlr3qffMpSbh6ljGGfSLEdFUoYKJD
	 fDX9AciL3Y06MsJD3ShGd293PFvEFh+GKlIq4O8ixoBsvuOaDJcCjeB+lkLkPQBLp466t
	 HAfZf2/Ra/MXsncW/9U7XKg6eHKMlpMImpXvD1q+9ivbFVo0H8Wl5lDM/byAKK9djLeuW
	 aU+B1EKjk8hNwa/yrlUbGZDvHzbaWPVBBH5J/E8Psog8LC3jfK7Gdvs23wWqP5NZKjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342197;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LSvNvFfrPzWW4NBuDwr2Dmp1Hw+1eZ9FBtjG6fdVhH0=;
	b=icnKjUvPtZ5l/VJl5cxcbL8UQKA7N91yiWvFEFIOqyFm1KA1zSZswdyw5GMSmaE3GF51
	 aulT2yC0miQUv5Rdmi+xC1XG9zEka0upSdUtveX+NFZ3OOrrt7Q0qbA0abdssufXb9gma
	 yjnsQQjRDrfHlTgLd7pdbvblOOSJhfKs8ftvO5ZaYE0PQSMI9ziV1Y1y1eDf5C5NeL1tK
	 xS7s4RuAvTDIGPSF663XDo0bBg7xStNXZ2gQ3GFoZ8u4C03we/NflzMmBCGFReu+kannk
	 1J1xRI/d5c9/4hDpdF+/aJSIfBxVsWeSg3/wLNl6q41dUkdni30+2kwiEh/mOnuQRrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cPXKZFSc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0CF606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cPXKZFSc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3A01F01569;
	Tue, 15 Dec 2026 13:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797342197;
	bh=LSvNvFfrPzWW4NBuDwr2Dmp1Hw+1eZ9FBtjG6fdVhH0=;
	h=Subject:To:Cc:From:Date;
	b=cPXKZFSc1FzOX8cHqa2Nhee47W16msZKKcibXYtpdU1VlThjJx3Gnr+T04AeB38zp
	 qR++CHjo3gE4r/IXWl59CM4sH3Ylrqgt8dCYIX9RCerQxkPaGTnzTIm3WUG+BKDoFw
	 xdLqdYi7+BFiAVOYp8s5cnx4DuaIhzLMAitU8EgI=
Subject: FAILED: patch "[PATCH] scsi: ufs: rpmb: Drop the unregistered ufs_rpmb bus" failed to apply to 7.3-stable tree
To: stanleyjhu@google.com,alchark@flipper.net,beanhuo@micron.com,mkp@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:36:31 +0100
Message-ID: <2026121531-phrasing-treachery-210f@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x b1de2bd5a4d64d190156aa442c5295ce635f9992
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121531-phrasing-treachery-210f@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b1de2bd5a4d64d190156aa442c5295ce635f9992 Mon Sep 17 00:00:00 2001
From: Stanley Jhu <stanleyjhu@google.com>
Date: Thu, 12 Nov 2026 08:41:12 +0800
Subject: [PATCH] scsi: ufs: rpmb: Drop the unregistered ufs_rpmb bus

ufs_rpmb_probe() assigns ufs_rpmb_bus_type to dev.bus without ever calling
bus_register(). Since commit 36f35b8df697 ("driver core: reject devices
with unregistered buses"), device_register() rejects unregistered buses
with -EINVAL and UFS RPMB region registration fails.

ufs_rpmb_bus_type defines no callbacks and has no drivers, and consumers
look up regions through /sys/class/rpmb. Drop ufs_rpmb_bus_type and leave
dev.bus unset.

Fixes: b06b8c421485 ("scsi: ufs: core: Add OP-TEE based RPMB driver for UFS devices")
Cc: stable@vger.kernel.org
Reviewed-by: Bean Huo <beanhuo@micron.com>
Signed-off-by: Stanley Jhu <stanleyjhu@google.com>
Tested-by: Alexey Charkov <alchark@flipper.net>
Link: https://patch.msgid.link/20261112004112.3059801-4-stanleyjhu@google.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>

diff --git a/drivers/ufs/core/ufs-rpmb.c b/drivers/ufs/core/ufs-rpmb.c
index 11d2d8e789d0..6803f3e62d78 100644
--- a/drivers/ufs/core/ufs-rpmb.c
+++ b/drivers/ufs/core/ufs-rpmb.c
@@ -28,10 +28,6 @@
 #define UFS_RPMB_SEC_PROTOCOL		0xEC	/* JEDEC UFS application */
 #define UFS_RPMB_SEC_PROTOCOL_ID	0x01	/* JEDEC UFS RPMB protocol ID, CDB byte3 */
 
-static const struct bus_type ufs_rpmb_bus_type = {
-	.name = "ufs_rpmb",
-};
-
 /* UFS RPMB device structure */
 struct ufs_rpmb_dev {
 	u8 region_id;
@@ -206,7 +202,6 @@ int ufs_rpmb_probe(struct ufs_hba *hba)
 		ufs_rpmb->sdev = sdev;
 		ufs_rpmb->region_id = region;
 		ufs_rpmb->dev.parent = &sdev->sdev_gendev;
-		ufs_rpmb->dev.bus = &ufs_rpmb_bus_type;
 		ufs_rpmb->dev.release = ufs_rpmb_device_release;
 		dev_set_name(&ufs_rpmb->dev, "ufs_rpmb%d", region);
 

