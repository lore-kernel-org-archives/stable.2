Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933273;
	b=q02cohKuAMQ7ewxzFMVc4UPP+wF1gkJFcM+F18C+Dsc7G0EGX4At9cGZFXBZgdTE+6M+
	 mWAULuCH7WCZp51vRrHLb5arrd8IW+HAITBpV45Tgn4/Ga9QVASaJzb4t65mYI1aYYBin
	 PBCBF6qUuM2yFm2oIGed92JAu69jCtGb2++oxG9g6253l9ooFE5dr7AYJZWHT2P93G4q/
	 7smPjbdS+LUgcvxDwxNJlpxdxsNwEs1nz0PoNfimYCXIiG5yXeckVHUEM1FdTbLcDHL2d
	 OVbxyUiYatj8OsH/uhhRZxmrfJbsAc7YzAazWxYZod0KpYr56gQaM/Fo7jNgXyu6ctA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933273;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=siGPB/DclfTTuQEc6LRTMgAqLN1ZE6KH4reROPaX1/k=;
	b=fVrpCVNiXd8TWrcI3RFP1DQN5ZKUT5rlx4jBRMzKHpTwLGawfjPSY+/JQ7R61dcTmKn+
	 ZTAXSKB47D04M3uO8KlcAAk5mamjz8uuEJFcoxoAob9LsjA8LZI6JYCXdSoALQqSwiKVu
	 hgv5ELXQuJXc1NkXfifK/nzv8sgULKliJyfuJJt5kVimzdtMeam4W7wH3DTZ5VUY47dF9
	 DYSQPQi1pHkwpkTy4nSGLnxFi84xr9kP8zGCvZZHwFy95c8psHxa5/EsOEKT1hlTRy1Bx
	 dM8W554FhoHRSv7zVGUuaky1ScMwQSKYtfEf0rqmkCvHiB/PXXNu/O8K8TDm5jX1FnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVAxbF08;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36B6606A680;
	Thu, 10 Dec 2026 20:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVAxbF08
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 837121F00936;
	Thu, 10 Dec 2026 20:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933273;
	bh=siGPB/DclfTTuQEc6LRTMgAqLN1ZE6KH4reROPaX1/k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mVAxbF08ykSSFUxYoIxbEOZnjUYU7DL81xeZ1pnoiPmZ2lG4VgCdZaXCxJLnKgtbV
	 K2LQVxkh6OaBgmDhl8JIR7p1lcm1S42AMyLLpi3eILMVfOn92vEFbXyYansqZh2Nhc
	 WAOJFEW6oLH1IWoEMQyP9Ry4sR+RFE4ZWn5JeeWyVamZeBBoXT2h7l2mgmniLYraa5
	 R2k9xNq/2pNltqSP/nmKNhQbntdl/IzCNLGlP817szlsTLMah9wl5M4dGfvd4UH3m5
	 MOElFlznA2i8okoNaqhJQUUTYD0Su5krYRpf0D11SAOEuN+0CAVPYMCAuEUnmhpKGO
	 dsS0OQgTVeqnA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Raju Rangoju <Raju.Rangoju@amd.com>,
	Philipp Stanner <pstanner@redhat.com>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: [RESEND v2 03/11] dmaengine: ae4dma: Unregister DMA engine in ae4_pci_remove()
Date: Thu, 10 Dec 2026 20:06:05 +0000
Message-ID: <20261210200719.3541000-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210200719.3541000-1-lee@kernel.org>
References: <20261210200719.3541000-1-lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ae4_core_init() registers the DMA device and creates the descriptor slab
cache via pt_dmaengine_register(), but ae4_pci_remove() never undoes
either, leaking the descriptor cache and leaving a dangling DMA device
registered after device removal.

Unregister the DMA device first, so that no channels remain available to
clients, then stop the per-queue completion work, which may still free
descriptors into the cache, and only then destroy the descriptor cache.
pt_dmaengine_unregister() is open-coded here because it destroys the
cache immediately after unregistering, before the completion work has
been stopped.

Unregistering the DMA device also removes the ptdma debugfs entries,
which were previously left behind after removal, pointing at freed
device data.

Fixes: 98f5a4432622 ("dmaengine: ae4dma: Register AE4DMA using pt_dmaengine_register")
Closes: https://sashiko.dev/#/bug/linux-10d41112-e133-4bc5-8e53-b3e96592c70d
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Acked-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

RESEND:
 - Collect Reviewed-by from Frank Li and Acked-by from Basavaraj Natikar
 drivers/dma/amd/ae4dma/ae4dma-pci.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/amd/ae4dma/ae4dma-pci.c b/drivers/dma/amd/ae4dma/ae4dma-pci.c
index 8ca34d4457cc..53a667ac9474 100644
--- a/drivers/dma/amd/ae4dma/ae4dma-pci.c
+++ b/drivers/dma/amd/ae4dma/ae4dma-pci.c
@@ -131,8 +131,14 @@ static int ae4_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 static void ae4_pci_remove(struct pci_dev *pdev)
 {
 	struct ae4_device *ae4 = dev_get_drvdata(&pdev->dev);
+	struct pt_device *pt = &ae4->pt;
 
+	dma_async_device_unregister(&pt->dma_dev);
+
+	/* Completion processing frees descriptors into the cache, so stop it first */
 	ae4_destroy_work(ae4);
+	kmem_cache_destroy(pt->dma_desc_cache);
+
 	ae4_deinit(ae4);
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

