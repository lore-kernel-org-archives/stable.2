Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355691;
	b=LlkvW1/DDlgmYBmwI0rkFEx+Zd209tgYRcMBcsca2N8y/1tO7izWYPdNmMVb4+AP9Vi5
	 D+nKvWg/+bzjaB7xrBZLkODKxhVf3WtYRnzqzP0X0Rz2WD4y/Lr1uEUkFpz3YFRKA0dSR
	 zHUstPYY6d2l34Mt+wh2HMwc7gfLE2Gq1sB8O/q//+2pj+Xcr5rFPZtc/3Mc+xXJ65vT5
	 bsT2DRtQF1rWbSFMT7TF0Cg+eSxYjH9TD3XUR43r4LsPtiA5jO6o6t4PZF9/EQ2/sI4/v
	 1awMi1umzVr3fN0dals2j5sEJAHV9yI470Z7lkCYv7YRYma4UDqAQsoTsk0kojuGxKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355691;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=p2aXqo5VXdWqLFsWO1qdcK4AHjX3PV4B4VbIphw3h9w=;
	b=WCk8fj5Qqh8cIyWkVVoomGZrYsc5FGtpr11oA5x+50bUZUq2mFFe38yLZZIzWA7EmwpO
	 K7aXN8D+gk5UaOHWNTuln/PB5Y9DUrrbzxDvcig7Ey2rWmcZJRHyYFM6md2r8Zz43H7zY
	 eQJrNtikJTagXbOL9h9B4eXz2xcSIRJa8GOCU3f9zQOfgE22vOrB5uRjShva6tg6/S+0A
	 QdZZwU5kyEuF4hE3WFCaqdyUYKZ2mpX6p6AANtt5u0GSK3dklAqgYkZKkqws8vaweJGdO
	 qc985hWef8arVH33OAxhAF4wMdLjQtYFumL0rG0jUc49CKWzkfqnEM4/UXIv22fGYUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uvmKWx1M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30004606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uvmKWx1M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2870C1F00936;
	Tue, 15 Dec 2026 17:28:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797355690;
	bh=p2aXqo5VXdWqLFsWO1qdcK4AHjX3PV4B4VbIphw3h9w=;
	h=Subject:To:Cc:From:Date;
	b=uvmKWx1M4VywPz6kIZLpspMK6YUBq2zk4CvjXZpsLHBk180fl8ESDz6Wiyu/dneOW
	 e+QC1NXxi7Q0cOWPTsyAWTgcW11c1jGPqFL8pUP9QLrI05oEgZwzi6YjpgVXZ78mUX
	 hJwYw02/GYFKB0uh92cyodkdVoc1Urw/VWZfPw+I=
Subject: FAILED: patch "[PATCH] EDAC/versalnet: Fix use-after-free in remove_one_mc()" failed to apply to 6.18-stable tree
To: shubhrajyoti.datta@amd.com,bp@alien8.de,radhey.shyam.pandey@amd.com,stable@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:23:13 +0100
Message-ID: <2026121513-visa-spotless-a8e0@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x a95cfe28d0d96b68826498aab90e494b9f6bd22c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121513-visa-spotless-a8e0@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a95cfe28d0d96b68826498aab90e494b9f6bd22c Mon Sep 17 00:00:00 2001
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Date: Wed, 18 Nov 2026 19:50:27 +0530
Subject: [PATCH] EDAC/versalnet: Fix use-after-free in remove_one_mc()

device_unregister() drops the last reference on the device and invokes
versal_edac_release() which calls kfree(dev). The subsequent call to
edac_mc_del_mc(mci->pdev) then dereferences the freed pointer.

Save the device pointer, call edac_mc_del_mc() and edac_mc_free() first, then
device_unregister() last so the device is freed only after all users are done
with it.

  [ bp: Massage commit message. ]

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: <stable@kernel.org>
Link: https://patch.msgid.link/20261118142213.100581-4-shubhrajyoti.datta@amd.com

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 9dcb38cf3ba9..729cf66c5c79 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -765,11 +765,14 @@ static void versal_edac_release(struct device *dev)
 static void remove_one_mc(struct mc_priv *priv, int i)
 {
 	struct mem_ctl_info *mci;
+	struct device *dev;
 
 	mci = priv->mci[i];
-	device_unregister(mci->pdev);
-	edac_mc_del_mc(mci->pdev);
+	dev = mci->pdev;
+
+	edac_mc_del_mc(dev);
 	edac_mc_free(mci);
+	device_unregister(dev);
 }
 
 static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i)

