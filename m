Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420514;
	b=IiSVSuA/JnskK8PqdjEnCvjaGzUPOXNIxbd6bN4SSYyaIXA6l1JfbuLD47CUyc0k+PuR
	 XLrhriQ0LDAKfKkDLKus/OCW6J/wabav6uFPo8Xb6uK5SufAc1xMDRo694qTVwAiWc0FC
	 7uX/r0HkbCIkKI1HLm0ypIcRvQA2U5vInDu057Z8AtZI4uwy6Vv++RKBEjtlBs9DmmqRA
	 lPJHKxqdxegPNH8wBalZlE2ko/pX8YvqiZM1uO+fOSN+f+Rh6e6xKdS292LKjCUz9HaiL
	 aRw9fkKxtsQN0tNRk7Z4NiRWDEYorJJ9LK6g2bBUq8aTrXHD09Q+LpZvQpijM5PgEzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420514;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5Ib+3kn5RBHpRzhDMly8bRoay6l/c1A3MSQsmCuuK1c=;
	b=1ZxZsuiBEb0XXUsUsrYSNoxnaMntd8Ojl4UBR6dJ1khjv9q/bPwLqmbqu9EVDKhdwppo
	 kf//9PTXrr/GpRwi1p9qJ2YjHA+uxhLzvg5V1tvkM98Ri6JboDa2DXGIGeJZGhH1wparz
	 dEa510kPJ79r9cnOrl0P1XAEwvJi2Y5r8dAV89XD4xbcumrmbEinVXXUodNAwWP4bH/TB
	 GjDNXkgfVJPof5KMyvqNHkyOM3OFYvk/5oOAjC0tLSADAgBBXxuEHXjsLjf3U4P1P8B30
	 FYWmv3P3mR0hdOS5Wu3z1VmOHGk9iSzebj4KJI8HFXJrH/eJRvG31zuTPKVcm4N/7Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y62jecaj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E44606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y62jecaj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 636071F01562;
	Wed, 16 Dec 2026 11:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420513;
	bh=5Ib+3kn5RBHpRzhDMly8bRoay6l/c1A3MSQsmCuuK1c=;
	h=Subject:To:Cc:From:Date;
	b=Y62jecaj0To+S8fEuUDEdVXvWGBC3LPOAhTkQgdfz+nCv0MQ4w66rVgAgyyRM+0Mv
	 MO9nM+YMvi3Evu/p1VLM/wUbQkyqnfeOLIodZJPEu5J0IDN4gexXp8oW5V0b981E2r
	 0NMog1VaPhyGNmJNuZIZTnDBYpkXwWHypi6c4wq0=
Subject: FAILED: patch "[PATCH] nvmem: retain the provider node until device release" failed to apply to 6.18-stable tree
To: james.hilliard1@gmail.com,gregkh@linuxfoundation.org,srini@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:44:56 +0100
Message-ID: <2026121656-poncho-cradle-bc47@gregkh>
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
git cherry-pick -x 9ac1ad9f9554c88ddfddb29f268387a4314575f9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121656-poncho-cradle-bc47@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 9ac1ad9f9554c88ddfddb29f268387a4314575f9 Mon Sep 17 00:00:00 2001
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 1 Dec 2026 23:26:50 +0000
Subject: [PATCH] nvmem: retain the provider node until device release

An NVMEM device can outlive its provider after unregister. Take a
reference to the configured OF node, or reuse the provider device's node
when none is specified. Drop the reference in the device release path
so the node remains valid for the lifetime of the NVMEM device.

Fixes: 1333a6779501 ("nvmem: core: allow specifying of_node")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-4-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index c54d57e4bb4a..be7c046b703d 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -569,6 +569,7 @@ static void nvmem_release(struct device *dev)
 	gpiod_put(nvmem->wp_gpio);
 	nvmem_device_remove_all_cells(nvmem);
 	ida_free(&nvmem_ida, nvmem->id);
+	of_node_put(nvmem->dev.of_node);
 	cleanup_srcu_struct(&nvmem->srcu);
 	kfree(nvmem);
 }
@@ -974,9 +975,9 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 	nvmem->keepout = config->keepout;
 	nvmem->nkeepout = config->nkeepout;
 	if (config->of_node)
-		nvmem->dev.of_node = config->of_node;
+		nvmem->dev.of_node = of_node_get(config->of_node);
 	else
-		nvmem->dev.of_node = config->dev->of_node;
+		device_set_of_node_from_dev(&nvmem->dev, config->dev);
 
 	switch (config->id) {
 	case NVMEM_DEVID_NONE:

