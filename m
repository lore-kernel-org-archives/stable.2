Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420522;
	b=PEI5CPKDCdBVsxMlsns2L+gr7gsAilSQpYTgsH8Pnudd2fw1SBkl/aWqpr9sZ/+aYbd1
	 Y4s8a3J4v2dqclWZMETHaK0U/XakEAsJsYzVZFVci1crIbbkvrIW0zAGFPHf68c/Ks7ri
	 8KsWplzgkutG/gYFWvBxtH7M5Xz64Hl/YTcqbE3bKjNoA6voJPr2kEHF9shB+VmBTNbuL
	 Kp8sc6/BEJF0IWib0RbRPIJMNcwx76xBn2j5XE3JaerBc+3azHv32lCNQaC2iZZ7Bd/Kh
	 D/vODcUOeTkEL77nsMWyX/Xswf7x1BlMJKC1A8LlK8wOi6yE7fK7c9wI4fAe0/KYVWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420522;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a8es2zm1hWmxjA47gfBjSndP+J4RifjT0joArsDQc2M=;
	b=PjUkTuyZv4LjbLR3VM5nIMDlSvkHrvlpdY84plzz9wTFj5G3xilOfDvOhEGDPvoV/SZN
	 km5A3oa2G/9Ls0F0aRn7pwN8yRWxYv0ycCNxTH/e/fjWC7F0nA7Rcwrm3lYgSzQ0CMaLY
	 gkFEIfyLOut4v8yUsFZodKzy9D2SXRGyGF5Gdos/puPJindGpJh6wLeSVn2yH/eUIW0Eg
	 fhqlGLbUH3FwDQ0K2XuXWWJUvkPmyORj28c4u7jc5DG7nAltMkvnQy8A0Vc1WLAnUUZDR
	 KJtql7GJpR0IKln4ElYrRWdySGvAMREebLEjGearvh1uJXCoS9Bcdf7EHNfXUmMUsag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zovw9nNM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE13606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zovw9nNM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B09C01F00936;
	Wed, 16 Dec 2026 11:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420522;
	bh=a8es2zm1hWmxjA47gfBjSndP+J4RifjT0joArsDQc2M=;
	h=Subject:To:Cc:From:Date;
	b=zovw9nNMCBNT836uolJQYY4yn0sBvn+Ha7g/YgR097mtCRJ9UsL+3hc64kuofIFUf
	 NKENTNAWNrr6GuwNI3/guHfYUfUmvLJPLifDtAM+LFnRLIZer8opGEdsKn7n8X/fXd
	 S93ehYGzzveS1j9v6zKd8c75mdtc09NT7m57NANY=
Subject: FAILED: patch "[PATCH] nvmem: retain the provider node until device release" failed to apply to 6.12-stable tree
To: james.hilliard1@gmail.com,gregkh@linuxfoundation.org,srini@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:44:57 +0100
Message-ID: <2026121657-brewery-kosher-92f0@gregkh>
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
git cherry-pick -x 9ac1ad9f9554c88ddfddb29f268387a4314575f9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121657-brewery-kosher-92f0@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

