Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457651;
	b=vJqNeiwpCbAfpc34gt4nYUgpe7hEqSdpCOX3HdVnM6weDOXK96n3E6QcKI09WB1POoKu
	 NyLYATr7GcKll0buF9Nil+kfgiBvpHE79bjDv0brXtNteJqMevs/zhpwNmHyhrS6fnUcb
	 0QplcSJwO/r0yVUm8CC3mfbkVdaivVTn1h8lKG62jJ48/XLn5SuNIle8BdRwx+io74Jmt
	 88KSZTKwJvsVVuKK12dbntPCtjTqRoTFTVFolJdKxodD8mJLwn2fNmuSR2phhlTSHw7aJ
	 9qflh2oo7/ml8vFan4WcYXyHDY4FV04y2X7bvD5Yg9yTvwRHMK+w/WrYVF1CFhQKb8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457651;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bCkjYOcHkaFTUFHJh1YAdWcKJeIoqksDc+veqV17qqo=;
	b=X/TtFxdNPxWcW+CEwVpaKPjFmwLboLICzLcYmieShN1+q7MsC3JaIUXfgJ1lYtHfG3A2
	 Q4KT+mpfvFKujx/kQIpvYHYmOChYql3xPsogeQV890hB6TMIg5A+1sHx8BXJGOHx1mNjk
	 rT5xIJFw4H6TYGORzwp6Sby55338jJTMk1zwfLCygD0LWP438GvaIEOQjSsu/qEnGsS6W
	 Q2AoePPqrlrW3nWNJJlsfuUTmJi72IHgViG8oeVRNTx12XloCn1omCfYxxVqWsVsa6rG4
	 LN2nPLBdJWPm45ILtg/7p2HZkCpMuwhfnBV13ka/k3mbaAvZ6z9utaj2bbdhWgzM3Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCJnIzAx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBE6606A329
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCJnIzAx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDCCA1F01562;
	Wed, 16 Dec 2026 21:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457651;
	bh=bCkjYOcHkaFTUFHJh1YAdWcKJeIoqksDc+veqV17qqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MCJnIzAxOmyqQ5Wh10uAFBLNLPP+S66Nh7ZB193c/3USVPz+KlsiPlauy6zT+AEIS
	 VI4MKkvmJTHSQg6PuB2+uzOB8I4qMpCbQMOnlbic2K3svMew27JpPylJXK8xu6jKVj
	 IuZ3P5O+qC/nY58ewFrF+UtnmNwcbwVDTYSlaVhrMZ+uS/5k2yPn3lnEj+O82aCjuO
	 EvgUEtevNP2jRCPRdnUr+hke1VJZDOyH8vhuW3ulAQCR+3IzCCcHhdsR9cJ9rQg/7q
	 IHFRt8oSzJ7mgQyW0YV4uIVnbQUg/UaQNNF2hqxePrQDD5bYuf+zzaYXh4lGSXG67t
	 VC/fk4JGStsFA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] EDAC/versalnet: Fix device_register() error handling in init_one_mc()
Date: Wed, 16 Dec 2026 16:47:29 -0500
Message-ID: <20261216214654.2070619-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121502-dodgy-ducky-ab0f@gregkh>
References: <2026121502-dodgy-ducky-ab0f@gregkh>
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

From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>

[ Upstream commit d34d54bb9bbe57c648f68819dd520995618eb196 ]

When device_register() fails, it must be followed by put_device() rather than
kfree(), because device_register() calls device_initialize() which sets up the
device refcount. The matching release function versal_edac_release() handles
the actual kfree().

To simplify error handling and avoid complex unwinding, split device_register()
into device_initialize() and device_add().  Initialize the device early so
put_device() can be used in all error paths.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Co-developed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261118142213.100581-2-shubhrajyoti.datta@amd.com
[ sashal: Applied the changes to the existing loop in init_versalnet() because init_one_mc() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/edac/versalnet_edac.c | 47 ++++++++++++++++++++++-------------
 1 file changed, 30 insertions(+), 17 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 9c886bf06a098..6013a2d276a65 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -767,7 +767,6 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
 	u32 num_chans, rank, dwidth, config;
 	struct edac_mc_layer layers[2];
 	struct mem_ctl_info *mci;
-	char name[32];
 	struct device *dev;
 	enum dev_type dt;
 	int rc, i;
@@ -804,37 +803,51 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
 		layers[1].is_virt_csrow = false;
 
 		rc = -ENOMEM;
-		mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers,
-				    sizeof(struct mc_priv));
-		if (!mci) {
-			edac_printk(KERN_ERR, EDAC_MC, "Failed memory allocation for MC%d\n", i);
+		dev = kzalloc(sizeof(*dev), GFP_KERNEL);
+		if (!dev)
 			goto err_alloc;
-		}
-
-		priv->mci[i] = mci;
-		priv->dwidth = dt;
 
-		dev = kzalloc(sizeof(*dev), GFP_KERNEL);
 		dev->release = versal_edac_release;
-		sprintf(name, "versal-net-ddrmc5-edac-%d", i);
-		dev->init_name = name;
-		rc = device_register(dev);
+		device_initialize(dev);
+
+		rc = dev_set_name(dev, "versal-net-ddrmc5-edac-%d", i);
 		if (rc)
-			goto err_alloc;
+			goto err_put_dev;
 
-		mci->pdev = dev;
+		rc = device_add(dev);
+		if (rc)
+			goto err_put_dev;
 
-		platform_set_drvdata(pdev, priv);
+		mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers,
+				    sizeof(struct mc_priv));
+		if (!mci) {
+			edac_printk(KERN_ERR, EDAC_MC, "Failed memory allocation for MC%d\n", i);
+			rc = -ENOMEM;
+			goto err_dev_del;
+		}
 
+		mci->pdev = dev;
 		mc_init(mci, dev);
+
 		rc = edac_mc_add_mc(mci);
 		if (rc) {
 			edac_printk(KERN_ERR, EDAC_MC, "Failed to register MC%d with EDAC core\n", i);
-			goto err_alloc;
+			goto err_mc_free;
 		}
+
+		priv->mci[i] = mci;
+		priv->dwidth = dt;
+
+		platform_set_drvdata(pdev, priv);
 	}
 	return 0;
 
+err_mc_free:
+	edac_mc_free(mci);
+err_dev_del:
+	device_del(dev);
+err_put_dev:
+	put_device(dev);
 err_alloc:
 	while (i--) {
 		mci = priv->mci[i];
-- 
2.53.0

