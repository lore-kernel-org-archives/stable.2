Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419918;
	b=sdm19Yz2E47RA+e7ia2hR+kjZm/okD3NshvoYumX1QxxuEGWPg8dI+gqv41lfTDmZTkp
	 c88vIO/jnE+zMl/Z8My+B7sKYMkI1eW8Ng1oj5sjvNfn9wFOmz3Ut4IzZkXXIGyltwcbU
	 7QHKB7ucKCUIkPnJoGpYdv2MELiX5Gz1YEMFsFAu+Dn9h6gmXyJqm0uiLd9loBm97IhY1
	 H4lCYy269Ze2uLVxZVkgE86f0d0EnSgDX+WFT1o1/NB8dsRX7Eyaq7fP6d89VYGBzRihx
	 /uXOVoQyhaw+5C4AyAmr06yT7QWrL/OWrQVOHWnUQdhipngxN2XbdWVGqH5TeGgr7Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419918;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=l4+3cJusPKtedwH61bsYafvta014NpO9uO35g+WitFo=;
	b=n9JkMRZ1XAbnlvlkJt+Lmz3iVvTwqfgj3Up17M4iQzdNrmH0ywhnE/8uMD8jeXtxbwUz
	 W4cKqQIlweR/spmQhT9TpZO2naJdW+ssw4ftSx4IscpNoI/TwO+uG6oOh5gti6szv75Ds
	 A3578ST4nwsMHS9km0mAg8fptOfiexkrb2I9CxXIMXiHeHq5E0oHxczTGhfwIi7G1AS+k
	 4CM93rOpl6o9SHEYcM5dMZCoupppkCQYyuyUhE9SuIBTlmObsC5qnRt++KpCy/UIzyrt7
	 bXBL+A8ovGGYLjZv8GRBEED+YvsVNZu9gfp3wTcgZvTTcla3lELcRO+K7iSH9pAhjjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KEuNZCob;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC85606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KEuNZCob
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94F751F00936;
	Wed, 16 Dec 2026 11:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797419918;
	bh=l4+3cJusPKtedwH61bsYafvta014NpO9uO35g+WitFo=;
	h=Subject:To:Cc:From:Date;
	b=KEuNZCobALXZioQR43OvCBXHh5R5d9lgCyQkDWRC9BXTVji0NPbwVrhHzxgmEUYhx
	 astVyZGqeumMJv6LyQIMCQwOId6ciq9i7V9Wl+4Yfu95Lav5lazAK6LNzcFgPsV/Lf
	 r8AB7TtOQeHDlAXOx54XrGBLdE9HDSZUT5MWP7+g=
Subject: FAILED: patch "[PATCH] nvme-fcloop: initialize port structures before publishing" failed to apply to 6.12-stable tree
To: kanie@linux.alibaba.com,hch@lst.de,kbusch@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:40:39 +0100
Message-ID: <2026121639-uptown-copied-2639@gregkh>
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
git cherry-pick -x d2590da0412eef1b0d625651303bfbc117d06a3c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121639-uptown-copied-2639@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From d2590da0412eef1b0d625651303bfbc117d06a3c Mon Sep 17 00:00:00 2001
From: Guixin Liu <kanie@linux.alibaba.com>
Date: Tue, 1 Dec 2026 19:53:45 +0800
Subject: [PATCH] nvme-fcloop: initialize port structures before publishing
 them

fcloop_create_remote_port() and fcloop_create_target_port() publish the
new port in nport before initializing its flags, lock, LS work and LS
list, and do so without fcloop_lock. A concurrent del_remote_port or
del_target_port write can pick up the half-initialized port and call
flush_work() on an uninitialized work_struct and list_empty() on an
uninitialized list head. The private area comes from kmalloc(), so
these fields contain heap garbage.

Initialize everything before publishing, and publish under fcloop_lock
so the unlink side sees either NULL or a fully initialized port.

Fixes: 38803fcffb5b ("nvme-fcloop: fix deallocation of working context")
Fixes: 437c0b824dbd ("nvme-fcloop: add target to host LS request support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index a9cde536c33b..e0ce7c5d5ed5 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -1445,6 +1445,7 @@ fcloop_create_remote_port(struct device *dev, struct device_attribute *attr,
 	struct fcloop_nport *nport;
 	struct fcloop_rport *rport;
 	struct nvme_fc_port_info pinfo;
+	unsigned long flags;
 	int ret;
 
 	nport = fcloop_alloc_nport(buf, count, true);
@@ -1467,18 +1468,21 @@ fcloop_create_remote_port(struct device *dev, struct device_attribute *attr,
 	/* success */
 	rport = remoteport->private;
 	rport->remoteport = remoteport;
+	rport->nport = nport;
+	rport->lport = nport->lport;
+	rport->flags = 0;
+	spin_lock_init(&rport->lock);
+	INIT_WORK(&rport->ls_work, fcloop_rport_lsrqst_work);
+	INIT_LIST_HEAD(&rport->ls_list);
+
+	spin_lock_irqsave(&fcloop_lock, flags);
 	rport->targetport = (nport->tport) ?  nport->tport->targetport : NULL;
 	if (nport->tport) {
 		nport->tport->remoteport = remoteport;
 		nport->tport->lport = nport->lport;
 	}
-	rport->nport = nport;
-	rport->lport = nport->lport;
 	nport->rport = rport;
-	rport->flags = 0;
-	spin_lock_init(&rport->lock);
-	INIT_WORK(&rport->ls_work, fcloop_rport_lsrqst_work);
-	INIT_LIST_HEAD(&rport->ls_list);
+	spin_unlock_irqrestore(&fcloop_lock, flags);
 
 	return count;
 }
@@ -1547,6 +1551,7 @@ fcloop_create_target_port(struct device *dev, struct device_attribute *attr,
 	struct fcloop_nport *nport;
 	struct fcloop_tport *tport;
 	struct nvmet_fc_port_info tinfo;
+	unsigned long flags;
 	int ret;
 
 	nport = fcloop_alloc_nport(buf, count, false);
@@ -1567,17 +1572,20 @@ fcloop_create_target_port(struct device *dev, struct device_attribute *attr,
 	/* success */
 	tport = targetport->private;
 	tport->targetport = targetport;
-	tport->remoteport = (nport->rport) ?  nport->rport->remoteport : NULL;
-	if (nport->rport)
-		nport->rport->targetport = targetport;
 	tport->nport = nport;
 	tport->lport = nport->lport;
-	nport->tport = tport;
 	tport->flags = 0;
 	spin_lock_init(&tport->lock);
 	INIT_WORK(&tport->ls_work, fcloop_tport_lsrqst_work);
 	INIT_LIST_HEAD(&tport->ls_list);
 
+	spin_lock_irqsave(&fcloop_lock, flags);
+	tport->remoteport = (nport->rport) ?  nport->rport->remoteport : NULL;
+	if (nport->rport)
+		nport->rport->targetport = targetport;
+	nport->tport = tport;
+	spin_unlock_irqrestore(&fcloop_lock, flags);
+
 	return count;
 }
 

