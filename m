Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671243;
	b=wOe7bEsCkO+IUQp2A0SfWc5t5ePsNHuLngc+jbF71ibk/ulQB4SBfdSsoMKwBZ1ojpVC
	 Fp6blEyfqwLoCln2bZCDkjq04H8xvKhbOqnE3gSLWDVhrC7aOvEnnVULeP3fRP/nVZ+/P
	 A/y6jnPDCd0L/tY9VBhV5e6vDkJ+FMck4B0M2DhY0j61kuYz5fzmOBonJW6YtrYIes82y
	 rY6oJI5tZ5NKfPvoPqj5GOLPsCiSdrmX1gFRsFY9MHlxnx+JmBk7BCne2Mw+2+MoNFMfp
	 JuCZ3c4rCxmHEib6gPbksAkcl5LNf20AR9XjTFUhPAiJF5Z43MCbE+mLpq6KuYtYjKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=f6ZlZoPB69rJrcJc9fwq2kaJNO7WcriSLLQaM9hqDjY=;
	b=NIsHw9C4iOp8mKvYhT+KTu43nffeXZ3/V3Xk368gO2gz4OTeMSUPAehtyB5cgx2Kh618
	 Y1mWTnBfbBU1IuOSBIwwWCk0XkYXtv/dqw3GwTRt5okxrlHJTuAKKNLI7UnRQIpNvqm5h
	 e526DVKCOt5TAkR6NsDmnkgj3eG9UtNb15lpqLKhhSzpZLYT3UZ5gyIQb5d0L5dgagrkP
	 DYszVY8LaoQq5dWJvxyi/jHI91nC2TruTyh1VByx3Gp0H8rNu7Kt/hovJOaasS7vKzrTn
	 vTIxvZ7niT7d6ykuxcFM1F4m9wjNxDPH5kdEjpsZUr4NLzaE6Gp/LcDqYQ1gkSpoytg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYte6HPM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F132606A338;
	Mon,  7 Dec 2026 19:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYte6HPM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 888901F0093B;
	Mon,  7 Dec 2026 19:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671242;
	bh=f6ZlZoPB69rJrcJc9fwq2kaJNO7WcriSLLQaM9hqDjY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SYte6HPM6roF/W2xW+1mO9yA9+tmzQ3YxAtdXKdZZr+AV/29rAnjzOT/g+iS/caVP
	 exYDFzCcSfkCxwPS2SlasDDr9+/YlaquJwHXsqCvAiz8KkQCwXdFZIACRPfmyf12vI
	 t31tgwLdQiL9ixuqqeucxVUe8jWCln3EgwZhB+CBGm4/9JtS1tqm9/1ejFSiAQCIOC
	 elOEmN6PnpDdI39iI/hSeDfOeLNB4kO12vImjPIR2w4RJkH+nurzkfRXK+8IhoJjgj
	 sJzdYQrXgT4JsM/1TAUWm13yMGjnUzPM07q+WfzrkGPXJuJFysR7eW5b3vM88SJeeS
	 lDZfBHAg8y5Bg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Tony Luck <tony.luck@intel.com>,
	Borislav Petkov <bp@alien8.de>,
	Qiuxu Zhuo <qiuxu.zhuo@intel.com>,
	linux-edac@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 13/14] EDAC/i10nm: Acquire common PCI munits before DDR and HBM discovery
Date: Mon,  7 Dec 2026 19:17:25 +0000
Message-ID: <20261207191843.1919506-14-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207191843.1919506-1-lee@kernel.org>
References: <20261207191843.1919506-1-lee@kernel.org>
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

i10nm_get_ddr_munits() acquires d->util_all and d->uracu inside the
per-socket DDR discovery loop.  On multi-socket HBM-only systems where
no DDR IMC is found on socket 0, i10nm_get_ddr_munits() returns early
before populating d->util_all and d->uracu for remaining sockets,
causing a NULL pointer dereference in i10nm_get_hbm_munits().

Extract d->util_all and d->uracu acquisition into
i10nm_get_common_munits() and run it for all sockets before DDR and HBM
discovery.

Fixes: c945088384d0 ("EDAC/i10nm: Add support for high bandwidth memory")
Closes: https://sashiko.dev/#/bug/linux-533d6f06-1399-4901-929a-fecdd282b253
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/edac/i10nm_base.c | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/drivers/edac/i10nm_base.c b/drivers/edac/i10nm_base.c
index 87e541c3bf4b..cd9fbddfa3c9 100644
--- a/drivers/edac/i10nm_base.c
+++ b/drivers/edac/i10nm_base.c
@@ -588,15 +588,9 @@ static bool i10nm_imc_absent(struct skx_imc *imc)
 	}
 }
 
-static int i10nm_get_ddr_munits(void)
+static int i10nm_get_common_munits(void)
 {
-	struct pci_dev *mdev;
-	void __iomem *mbase;
-	unsigned long size;
 	struct skx_dev *d;
-	int i, lmc, j = 0;
-	u32 reg, off;
-	u64 base;
 
 	list_for_each_entry(d, i10nm_edac_list, list) {
 		d->util_all = pci_get_dev_wrapper(d->seg, d->bus[res_cfg->util_all_bdf.bus],
@@ -610,7 +604,22 @@ static int i10nm_get_ddr_munits(void)
 					       res_cfg->uracu_bdf.fun);
 		if (!d->uracu)
 			return -ENODEV;
+	}
 
+	return 0;
+}
+
+static int i10nm_get_ddr_munits(void)
+{
+	struct pci_dev *mdev;
+	void __iomem *mbase;
+	unsigned long size;
+	struct skx_dev *d;
+	int i, lmc, j = 0;
+	u32 reg, off;
+	u64 base;
+
+	list_for_each_entry(d, i10nm_edac_list, list) {
 		if (I10NM_GET_SCK_BAR(d, reg)) {
 			i10nm_printk(KERN_ERR, "Failed to socket bar\n");
 			return -ENODEV;
@@ -971,6 +980,10 @@ static int __init i10nm_init(void)
 	mem_cfg_2lm = i10nm_check_2lm(cfg);
 	skx_set_mem_cfg(mem_cfg_2lm);
 
+	rc = i10nm_get_common_munits();
+	if (rc < 0)
+		goto fail;
+
 	rc = i10nm_get_ddr_munits();
 
 	if (i10nm_get_hbm_munits() && rc)
-- 
2.56.1.915.g69d5ec7298-goog

