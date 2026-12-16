Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420516;
	b=WHujxDMq1O8JCVd4ZtewuVnVR3KZR6svK/q32BFE8BpEp9Rzo2maZXj9bE0PV36+U/u5
	 ixlLNmKSKatNIOj2aQB89pJvBaUi5L9eIWsM43oZ1mhH1D7waNFkg125sKOOT1e+INEkn
	 2bzf/9uuP7KgIPRfCzye7BFEuIJS1rFxDV7CzyEAuYnxM7vc06XsRmbJkTs8Z6G3HJufg
	 /pRH/977DDSLHxouJzZovFTvR0OGPJz4fiLs68YQSb+u9Q+dx9HJBoORG5Vdh5CbsRvg6
	 srh90sH5QxpYgfp6r7kgH+6USq73cPNb01fWdI0Lj0eYV3ntCpAnk+SO2ZMOjlghBjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420516;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FHM/90C/p8vK60Wvon3qqXkQIs/IiMaPczfB11t04ys=;
	b=2hJK3BNOU2cmOBJsoNk2xn8bAhUlkkhjqeRGwYNwAE6n3ZHbti625aDlwvzvpobqqQe+
	 3DduhhnSG+9IjrQY5Xes07l6RE4fJ+DY8fg1wvxmrrFaLqZnemyXNcyUPmEHTBtYFQdrv
	 9WkJMFZwt2nlyS/wbH728tyh0TVpurHF+SN3xKWF6VKBQOn+jqHhllcpT5lKz5vf11phz
	 /EAPg3jW6qBU9UWDBdUElaF8BLx2kQlvJAE88iRIGotOEBhI8M13CRtVnSqYiNZN2rmQ+
	 BBYZOJrDpv2oFh03A3UsxbfXWNDaEaHbaaPdvJwBBmUQezs8Sjx2THdZTYdJpVG10fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B5vewoG7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3227606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B5vewoG7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336421F00936;
	Wed, 16 Dec 2026 11:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420516;
	bh=FHM/90C/p8vK60Wvon3qqXkQIs/IiMaPczfB11t04ys=;
	h=Subject:To:Cc:From:Date;
	b=B5vewoG7XteA/Lmk3Su1ucj00m+7qyVeLF6UaELQ8fJfeXdajdPm/57LKFCA5VkQw
	 mRlb4hzwwsBx27+2x9ZdnAI3RIMBVu6omWMgvYUbMs6W/pUhZcqeCDuh9L8XKXW0Yb
	 tzaX01Jt4adT4Jf8ndh4S4AxJDKpk0POUUdbYbCs=
Subject: FAILED: patch "[PATCH] nvmem: retain the provider node until device release" failed to apply to 7.3-stable tree
To: james.hilliard1@gmail.com,gregkh@linuxfoundation.org,srini@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:44:56 +0100
Message-ID: <2026121656-parish-knee-39c6@gregkh>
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
git cherry-pick -x 9ac1ad9f9554c88ddfddb29f268387a4314575f9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121656-parish-knee-39c6@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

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

