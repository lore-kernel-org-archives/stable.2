Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786622;
	b=S4edKKAhM9KpHna+ImDUJEo6QBGtgUrryj7JNux4s0ANub/IuCbKmrH4e90UTYjIbiQJ
	 As+fXfuyNqBNM3Y50v9gLRO0OlCgkhl0Gy8A4IMnqWh3ykAq75d+kDmLZfO4YCLSTfRYo
	 6j6gZCIv/uILeTwid0YNFwD79/FK/db6ugsaa25giX6BeegN25LzVpyFF/dzP1+n4W/T1
	 pqzYshDBC9VMZ01Yxox2bY0CGkk9q0x8M2KXpkAnnr5B18F+2B9YdNo2NntyX0flJ3ypM
	 fjarV1eNjLhffO4m1lyv5k9EmB/ARod6COVyk7XZG/W0UPHy1K4/CRLBrvGe5T76R4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786622;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FlUdHB4hLBl0IHeL1lJymr/ofKgbuPqcIRauXUIND8U=;
	b=ZIxr2KVKfPRa5JfmWIB8ojb6+6Zok2aESAY7Iu3nOKkGFcflmzOJbDALqw39xHHt99Gz
	 6nEMHB5l+AQUXGjL8KFsNuYnEW9bh9ePUQNnkQ1Wi7qjFE3F9b5nBSHgkOX767z3CWFBX
	 DTKOZ4aDNXWn/A4aH0G1uyPT1c+74oTAgvo070hidheRBxAsutExq9eXpo9PCmOj+PfnN
	 hrEF6/W/yAbYq0fFVb+YvWoQ4lFy9+ODio+zIVNunvrb0Vm9dLJwOQVPtZFLJSsTPSy+z
	 WnL9YQjQWWXqp/LDCS8Wl5QoVDiZq1Jzby1PNGi+1Q9ARUqCD00Aov8xILEA06o9Xgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XTUkWGae;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5207606A332
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XTUkWGae
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DBEF1F000D9;
	Sun, 20 Dec 2026 17:10:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797786621;
	bh=FlUdHB4hLBl0IHeL1lJymr/ofKgbuPqcIRauXUIND8U=;
	h=Subject:To:Cc:From:Date;
	b=XTUkWGaekrxsRgbIg2bSwMpmBePxai/4HObCsCnobB8yRhRHYJgb+jeuJZ91GWfu0
	 3uy2tOsbwQUVBZutVipAL/wEOfeuBYj+WRl7wj+K8NfMnSI2ptACdcvCC4GgJonD4B
	 7xKqIB/1Smt+6AVg+ni8DJfO1sBP54koK6ZtC2g0=
Subject: FAILED: patch "[PATCH] drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush" failed to apply to 6.12-stable tree
To: mohamedahmedegypt2001@gmail.com,airlied@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 18:07:05 +0100
Message-ID: <2026122005-shortwave-corner-dbbf@gregkh>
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
git cherry-pick -x 41f000256e9545e9a06aa412cc62e796953ce694
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122005-shortwave-corner-dbbf@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 41f000256e9545e9a06aa412cc62e796953ce694 Mon Sep 17 00:00:00 2001
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Date: Tue, 15 Dec 2026 23:32:27 +0400
Subject: [PATCH] drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush
 read

With BAR2 mapped write-combining, both BAR2 data writes and the
bar->flushBAR2 read in r535_bar_flush() target WC memory. Callers such
as nv50_instobj_release() only issue wmb() before nvkm_bar_flush(),
which orders stores against stores and does not prevent the WC flush
read from issuing ahead of prior WC writes.

Issue mb() before the flush read in r535_bar_flush() so prior BAR2
writes drain before the read is issued.

Fixes: 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Fixes: 5bf0257136a2 ("drm/nouveau/mmu/r535: initial support")
Link: https://lore.kernel.org/r/20261215193227.60877-4-mohamedahmedegypt2001@gmail.com
Reviewed-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
index 4aa347da9b88..a2ade31f055d 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
@@ -44,6 +44,10 @@ r535_bar_flush(struct nvkm_bar *bar)
 		return;
 	}
 
+	/* Ensure prior WC BAR2 writes leave the CPU write-combining buffers
+	 * before the WC flush read is issued. wmb() only orders stores.
+	 */
+	mb();
 	ioread32_native(bar->flushBAR2);
 }
 

