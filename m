Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419875;
	b=RzBSKwqmTWFD1+HmYHhBGmIvDqMXoBhWE6LTjTXyeMdDPhN9Fg89QnoH3Xp0A/iogyyw
	 vD6feLI2u8bKinqCQAQyrhcAnESFLwHnNaZzP2t4RO0pWJXALDMF8zrYNdF4we7UxKqIE
	 OuLmI+zDBR54GwaFgjcuMIpJqtlrnHmNsDLxch+/YYPYW1XPiVr5vU24zxanr2PBcQ+MS
	 3zfc5/Gxc5kCyHJmCQsnAmawXjQf2mb25vxY5meUhglizn/eDsm+mJgBq5QhWCBmWbDxP
	 iEs3BCOwTMzfeQy40HnT63id1mUO7SZWVdAR22bBIytRKIX1LPwBozawFgv9cUEKIiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419875;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VHuudUlYJR2wixc6m9OHOc3CpBngwDuSs25qMajiLRM=;
	b=dTehfsI091lmXDx0x7yW/RSa1eST9NbCHHBOu6sxRNV62xUBIsYOn0f61Vk4vv6B8j/9
	 nhne4lLnx41byab4RohHrXavF0LnzbrctnPNvuvUAW+3ggsJR7sf74aappwjiozvu3wCk
	 DSzzkY7QCcGhUfauSQtWOy1I00mq3ajrl8L4HLnQQSI5xVYkM1i/4J22NqkmfSOpO5mwz
	 QAqT5cylsnuZW4jH6G3sW7cpjNM9uUscNWGyXMCivFRCa84HE1IWh+SBR/tWwUe3aqeYR
	 cst/EHr2G9vCWrrBw0O2EC6I4q1LDb2T9ew3Vv47XLDDa5MfW6sfzzOWdAHRJ4+2jLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KWp5DChh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5193B606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KWp5DChh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 404FA1F00936;
	Wed, 16 Dec 2026 11:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797419874;
	bh=VHuudUlYJR2wixc6m9OHOc3CpBngwDuSs25qMajiLRM=;
	h=Subject:To:Cc:From:Date;
	b=KWp5DChhcbg6rTxw3LqSR9cPdTo3pMeYlSAGln5iezZupCQcKd3NybvS0uOVYyyix
	 4Z+BpKtn8CVcBxvy5LvMGgpodmwDHS9yf5unawp2y3tYH6xGlvPZ4AqanrSz315fS3
	 vBrE5wTGYcnLOeyNquPXq3IYOIHHO+RDQ0GTh5a8=
Subject: FAILED: patch "[PATCH] memstick: r592: shut down the detect timer on removal" failed to apply to 6.12-stable tree
To: mhun512@gmail.com,ae878000@gmail.com,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:35:44 +0100
Message-ID: <2026121644-delirious-basket-161a@gregkh>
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
git cherry-pick -x 3552d128d3d31c2102061e11cdac3468cf3bb592
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121644-delirious-basket-161a@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 3552d128d3d31c2102061e11cdac3468cf3bb592 Mon Sep 17 00:00:00 2001
From: Myeonghun Pak <mhun512@gmail.com>
Date: Mon, 9 Nov 2026 23:30:08 -0500
Subject: [PATCH] memstick: r592: shut down the detect timer on removal

r592_remove() deletes detect_timer before freeing the interrupt.
A card insertion or removal interrupt can re-arm it in between,
allowing r592_detect_timer() to access unmapped registers and queue
media_checker work on the freed host.

Use timer_shutdown_sync() to wait for the callback and prevent
re-arming. Keep timer_delete_sync() in r592_suspend(), since the
timer is needed again after resume.

Found by a static analysis tool under development.

Fixes: 632644227850 ("memstick: r592: Fix UAF bug in r592_remove due to race condition")
Cc: stable@vger.kernel.org
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

diff --git a/drivers/memstick/host/r592.c b/drivers/memstick/host/r592.c
index dc3de63901be..399873a61d1b 100644
--- a/drivers/memstick/host/r592.c
+++ b/drivers/memstick/host/r592.c
@@ -827,7 +827,7 @@ static void r592_remove(struct pci_dev *pdev)
 	/* Stop the processing thread.
 	That ensures that we won't take any more requests */
 	kthread_stop(dev->io_thread);
-	timer_delete_sync(&dev->detect_timer);
+	timer_shutdown_sync(&dev->detect_timer);
 	r592_enable_device(dev, false);
 
 	while (!error && dev->req) {

