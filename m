Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655269;
	b=SBhYnB4jv5Wo1iYpx7Kztt81+BxM4BrV8qlS5E0vNrEgbfK8fYOLIsG4g2aPRXHMcnTQ
	 dnpkp3qoBxqW4RQfaf6iyqplfGS2hM5yCmbdHcvm7kM1rYZewVITJ1I+3VUXg5sJdP+jx
	 iKzVvFndl7OKOrNu6f9q3+DILSJ1bVg+V/9q6jNZWEvX6GdaUzTffywmALKeU7O5A+OPe
	 MlFc48oHS/4oPNZPy1x1Lk3kbKgBs+egS8TthOUbS3xmn7RD56gsFW0DAxq3Pu4VBHOX2
	 X+9EmQzWL3vOe8UHgLBwEqspJEsxRi++pdBHTjiqZTeTvvCj4zTRLiGY0UCK6a4vzAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gyt8wVmj6XHM920yNDNubetmGnutFkCfQxH5E/rAtOw=;
	b=KmwaokoGUKukvwBj3hjlGMh0sVjvITWxps/tbUFsWrvCWJR6A5u2B3XlUeL/EIz/By+h
	 vxz2mReQGTJK+w+bUUrwBoo3Q2t7T8PEV3Ld7AsfCsNpsVekO3xRC01R4M/gZMalLxDQx
	 v1klMhc936SuWl2NAZKuf7DIcWURgy1cFNfewNrwoXJ2KBUnwMbxN5Ikl81ZnamnXm5k6
	 +NpVB4KWVjhhYvrJQnu08uWQ3dPAIh+k8cvjLeehMRUh7A9qasQzUG+qcTKZw8MI47otE
	 8KyLvphKekWNFJTgWKy6bcUpdRawcgwW0+bsE/L7/8rbxTS8MVH/i7JJmbRBGdPk4DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqBSiTN5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53473606A337;
	Mon,  7 Dec 2026 14:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqBSiTN5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 709E51F00AC6;
	Mon,  7 Dec 2026 14:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655268;
	bh=gyt8wVmj6XHM920yNDNubetmGnutFkCfQxH5E/rAtOw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IqBSiTN5TJxSaobeRe+eLFwCRD1Mk2y0VCF/3R/HdDhRcBffTh04I/tPathbgziSn
	 sv8dDApkbIpdypwPAknP1F0Z8OVoL4+qu6RfsZKoPx2me+bjZfsFwxkkkrUx3RO9x9
	 HSlyZC0mk5Rs5JDkAVUiBLwTgUif9twjIgTuhRx7ANldrQRU0TOsIA4IWOzFY5dgXw
	 u1lCdUuriNtT2GXNzX1hNIlFgP5aRRutaddj5aW5lZgBzo8sYv5K9fFvvSneIIdYV1
	 zaBuDaxPqD0pjcV6unynwZREA0rXja+2BGRiMUPpPfSRMCxNeq+YbZ5KLzRQCeM0G3
	 EGyxGxC9WHzaQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Rick Wertenbroek <rick.wertenbroek@gmail.com>,
	Le Moal <dlemoal@kernel.org>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/10] nvmet-pci-epf: Fix deadlock and use-after-free on failed read commands
Date: Mon,  7 Dec 2026 14:53:21 +0000
Message-ID: <20261207145416.3697979-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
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

nvmet_pci_epf_exec_iod_work() waits on iod->done whenever iod->data_len
is non-zero and iod->dma_dir == DMA_TO_DEVICE.  However,
nvmet_pci_epf_queue_response() completes and frees iod directly without
signalling iod->done whenever iod->status is non-zero, leaving
nvmet_pci_epf_exec_iod_work() blocked forever on a freed iod when a read
command fails after nvmet_req_init().

Remove the iod->status check from nvmet_pci_epf_queue_response() (failed
nvmet_req_init() calls already have iod->data_len == 0) and skip only
the data transfer in nvmet_pci_epf_exec_iod_work() when iod->status is
non-zero so execution falls through to nvmet_pci_epf_complete_iod().

Fixes: 746d0ac5a07d ("nvmet: pci-epf: Do not complete commands twice if nvmet_req_init() fails")
Closes: https://sashiko.dev/#/bug/linux-4a7ecd8b-3e40-4577-8454-a188f26fef21
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/pci-epf.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 32c149d60d1d..cd97f77d7d16 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -1248,10 +1248,10 @@ static void nvmet_pci_epf_queue_response(struct nvmet_req *req)
 	iod->status = le16_to_cpu(req->cqe->status) >> 1;
 
 	/*
-	 * If the command failed or we have no data to transfer, complete the
-	 * command immediately.
+	 * If we have no data to transfer to the host, complete the command
+	 * immediately.
 	 */
-	if (iod->status || !iod->data_len || iod->dma_dir != DMA_TO_DEVICE) {
+	if (!iod->data_len || iod->dma_dir != DMA_TO_DEVICE) {
 		nvmet_pci_epf_complete_iod(iod);
 		return;
 	}
@@ -1658,11 +1658,10 @@ static void nvmet_pci_epf_exec_iod_work(struct work_struct *work)
 
 	wait_for_completion(&iod->done);
 
-	if (iod->status != NVME_SC_SUCCESS)
-		return;
-
-	WARN_ON_ONCE(!iod->data_len || iod->dma_dir != DMA_TO_DEVICE);
-	nvmet_pci_epf_transfer_iod_data(iod);
+	if (iod->status == NVME_SC_SUCCESS) {
+		WARN_ON_ONCE(!iod->data_len || iod->dma_dir != DMA_TO_DEVICE);
+		nvmet_pci_epf_transfer_iod_data(iod);
+	}
 
 complete:
 	nvmet_pci_epf_complete_iod(iod);
-- 
2.56.1.915.g69d5ec7298-goog

