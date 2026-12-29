Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549002;
	b=vHRodl7x6BXkbtTkNQA/1fq6f8bLISz5x9BgmGgFTaC2orJGhHEeVGugOfxgwMCWtTYm
	 XAnHg0lKu4snIdqR0XI8azXgttkjn7QM3JydjjwkR6oEaNbbZEdvRjKTb+XxYN96xO15l
	 JbWdbdMf8NywNiuxs9aIoq9DRPtl/ewintv8UbvmxDs3A1qpaSlkag595JfR/lbhxPXrF
	 2W0Qa3Xehp2T6fUu9IoiXlYnSP738hZTU28h6NWQolQt5Lit/dIDcE/Yb0Khs+tIVv8dc
	 A8GEfvy4XRaSRWek9sYRMnGI8c5fYJKzdHx4IosnFTTQ69UPdolqnHU56YJZgIaPEZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549002;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2b6csqXfOMLqCSvOpig0aeVo9HN7l8FV7tOP2Jnm7qY=;
	b=PUe/yTons1fSNXaH3K1Ri4/ToXljsaO7efO2z8c/3r+Fmg8Mt4pQDdLjssB5VVz3No66
	 wIquqId4aG9H2hPk1E6N4xsh1WWiRwRBmjAmjZUC2H4yOMyeTeDi8kkkLXAM8NmJsqpE/
	 ykCApYbo53Lh6rdPFN+Zk8EmSoXr791HNDcuN7M+WTu56V/7yfi6MWsfMH+Bm2lh0sTnT
	 YP/YSzFr7KoFCwSjowUi0Nifs8KEfKstawMGlDpRNi+ZAa9GRp1oP/t6YcIM4I/0tcf8w
	 XGgNj0Lm1ZOMMQYBQQbYxWrtAhkR00cbz1Nfc3xJ4Nuao7DN4uAK9aONEF9MOxp/gvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMftMu+K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9EC606A31F;
	Tue, 29 Dec 2026 12:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMftMu+K
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549001;
	b=oyecXN3f5a4d5NGVYP5vVi1AVK3UXzkVGCFPqqzQ5j5GoLnU+Rb2tc6K6JbfXwp0Z6pm
	 SRd0yr8TRzVPf2SqQurJfLo+i0YixCBX2EiCvS+CZQyNI/6AvSGBj0vNyes00O8h721R2
	 llUM6z4P6HBVk5hzXU3JKfwhVMa2/OR4bDObHwAvnOzhymSTF69DAEAZuOoDIJoglExGm
	 kGUuTmtDRkT+ip1UCC9VmfCXL3woqlivuJCvC8ABttbfh3Ok2ia9Kdyr4YkolDUcYSwEi
	 cx9H0n/o9Zhl4n9ZJE9I5hcb/kurbO8v6QHRrkEr5/U1J02s3UUIStzSlil4q1k9Z9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549001;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2b6csqXfOMLqCSvOpig0aeVo9HN7l8FV7tOP2Jnm7qY=;
	b=MkMQ6ebSclR7uFIqPKyS2xJa6nH53J3nFkdiBBfLwJJtSaMBPjvTXv8cah9SNQrcTKFT
	 OnM9eGwzufvp9Bd2L5LPURC66W/DJtvZEA7aoJlk//ciLL3afKgtYDvE5RZVNNmUVRgSK
	 2bUHS9wv4llfMdk0i4WY1XNALALrPyh4ogzPpTNrIGh6vwvEKCOZdz3joBMy07U94Nsa1
	 Vd64YiO5SyilZYouJiJ0keqoy/BjylsL+/XAdaT6E5jhsNxRlzwZPJ3xaHd3AQouVWy4r
	 T8KrvnuNLeK1WECgwLRYwfLPy0qK+qEOvcnBWLUpBgOhntz7ifaUdnN05V36SMdgIyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E3951F000D9;
	Tue, 29 Dec 2026 12:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549001;
	bh=2b6csqXfOMLqCSvOpig0aeVo9HN7l8FV7tOP2Jnm7qY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lMftMu+K/8CZK2wPA91q0cWMwriRekjpjQwF0U7Vm3DwUgzbbw8qQaCSxpY3gmCDq
	 3LEG3cawTypZICMDjWr8XlTtNM4F4n9/XlBhG4sldiN7MEaH66GR6bgKS3MJgUx1E2
	 lPpjtkDu5DL6xGc6dG8wUXXlFH6wUnXxMbZthqnJadiwsLSiLRNkb0ujOIfsXpMbOj
	 6ja1G0zsfSGz50rQh/DJAGqrlhnKldjEf+PSg392QMPeJM+TddDjXUo4Omb5iwwcR9
	 TuxMNugYVjIUkszh67iAK1j+vQJdE+GBpZ20xZGxxJbDg9k0ui7Elb6b1rGDztVFeZ
	 O175bhXZEvaaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 933325863F;
	Tue, 29 Dec 2026 12:56:40 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:56:40 +0200
Subject: [PATCH] accel/ivpu: Check the exported object in
 ivpu_gem_prime_handle_to_fd()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-p-17-v1-1-99fdb2829107@akamai.com>
X-B4-Tracking: v=1; b=H4sIAAeuM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3QJdQ3PdpOQkQ8tEU0MTc8s0JaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAJWEe1xoAAAA
X-Change-ID: 20261228-p-17-bcb19a51479f
To: Karol Wachowski <karol.wachowski@linux.intel.com>, 
 Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>, 
 Dawid Osuchowski <dawid.osuchowski@linux.intel.com>, 
 Oded Gabbay <ogabbay@kernel.org>, Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Arad Cohen <arcohen@akamai.com>, 
 stable@vger.kernel.org, Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549000; l=3313;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=PPU4AWRZ61LRhR8e+SefE6iH1HRrmCnhSHGBxtKGI3M=;
 b=T2h79UtC2ktyItendxc0WGziZyvSmA/n3x4WZ4u7KP+7AQoAHj9fvW1gidNJ0J8/uw8wxi174
 KNAbaWSg8YiBfd67zQGaupO4pw1ESFxPar56JrAP7Fhq3JBGiUij274
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

ivpu_gem_prime_handle_to_fd() looks up the handle, checks that the
object is not imported, drops the reference and then calls
drm_gem_prime_handle_to_fd(), which looks up the handle again. If the
handle is closed and reused for another object in between, for example
a userptr buffer (which is an imported object), the dma-buf of that
object is exported after all. Importing it again creates a buffer
without the DRM_IVPU_BO_READ_ONLY flag of the userptr buffer.

Commit 7dd57d7a6350 ("accel/ivpu: Disallow re-exporting imported GEM
objects") added the check, but it is not done on the object that is
exported.

Keep the reference to the checked object, get the dma-buf with
drm_gem_prime_handle_to_dmabuf() and only install a file descriptor for
it if it is the dma-buf of that object, which is the case for every
dma-buf exported through the PRIME helpers. Otherwise the handle now
refers to another object and the export is rejected.

Found with an AI-assisted code review (Claude Code).
Compile-tested only; not tested on NPU hardware.

Fixes: 7dd57d7a6350 ("accel/ivpu: Disallow re-exporting imported GEM objects")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
 drivers/accel/ivpu/ivpu_drv.c | 35 +++++++++++++++++++++++++++++++----
 1 file changed, 31 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
index 2c761a6aa6ca..b77b19c79f96 100644
--- a/drivers/accel/ivpu/ivpu_drv.c
+++ b/drivers/accel/ivpu/ivpu_drv.c
@@ -3,6 +3,7 @@
  * Copyright (C) 2020-2026 Intel Corporation
  */
 
+#include <linux/dma-buf.h>
 #include <linux/firmware.h>
 #include <linux/module.h>
 #include <linux/pci.h>
@@ -617,6 +618,8 @@ static int ivpu_gem_prime_handle_to_fd(struct drm_device *dev, struct drm_file *
 				       u32 handle, u32 flags, int *prime_fd)
 {
 	struct drm_gem_object *obj;
+	struct dma_buf *dmabuf;
+	int ret;
 
 	obj = drm_gem_object_lookup(file_priv, handle);
 	if (!obj)
@@ -624,13 +627,37 @@ static int ivpu_gem_prime_handle_to_fd(struct drm_device *dev, struct drm_file *
 
 	if (drm_gem_is_imported(obj)) {
 		/* Do not allow re-exporting */
-		drm_gem_object_put(obj);
-		return -EOPNOTSUPP;
+		ret = -EOPNOTSUPP;
+		goto out_put;
 	}
 
-	drm_gem_object_put(obj);
+	dmabuf = drm_gem_prime_handle_to_dmabuf(dev, file_priv, handle, flags);
+	if (IS_ERR(dmabuf)) {
+		ret = PTR_ERR(dmabuf);
+		goto out_put;
+	}
+
+	/*
+	 * The handle was looked up again and may now refer to another,
+	 * possibly imported, object. Only export the object checked above.
+	 */
+	if (dmabuf->priv != obj) {
+		dma_buf_put(dmabuf);
+		ret = -EOPNOTSUPP;
+		goto out_put;
+	}
 
-	return drm_gem_prime_handle_to_fd(dev, file_priv, handle, flags, prime_fd);
+	ret = dma_buf_fd(dmabuf, flags);
+	if (ret < 0) {
+		dma_buf_put(dmabuf);
+		goto out_put;
+	}
+
+	*prime_fd = ret;
+	ret = 0;
+out_put:
+	drm_gem_object_put(obj);
+	return ret;
 }
 
 static const struct drm_driver driver = {

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-17-bcb19a51479f

Best regards,
--  
Shahak Morag <smorag@akamai.com>


