Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914585;
	b=GMfBc2G5A/H3ZKl6lbVJ2cyOPNEMYFJn18d2F5lufFpQTD6lBtQWrbk5UMtzGVM3yghU
	 dpZ1ALT0qCR4svB18YsJxtFcsF/xamnQ0UslfkdZtEl9B2goks4Q2Bpo9wSrpKcqVOYpW
	 URJ7ilIinedCbMDM+53DC3Bu7k67szja+SuGM76ffHxqYrIAq2Q4yDeG2wVuIn9sNOcpH
	 j7NvgSHCBtlemzqtk/ZChDephgJxefdI8JUK0UYdPB9MaTVJeqdr6q+areoLn5KdFmy7E
	 SuMN9wgXSz6fpDZxmpE7diWZedWIH2dtvF2JiDVaa3iYcKtxYIhNfEDTOfdkKNFsLzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914585;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iDlOyuAcBbfQrp6hEXI04YFGewlk4fTRHMQC6VurLzk=;
	b=QcryuPRLKbK0wrJt4wS6x1zjdOyU0XYTa8u7Iin4CNgiTEi3cJxLxtbIe9hqKtucDETT
	 m9YhCXy/bwm9L//ggZI0CHAQM8C5kVGNITCxJOZ3UhZIE/tx4eQCvJicGbWNyF4SR77TK
	 /h4UYCvq4ppdmb5IL/WXfhcsvp+txXMJqupRaSM4JTT1SvsGwSnNv8ehdzeDdAl9Q+eXo
	 I6+9wITTxZwEdlQRujBByf8r8gB0D9/WK7rVX19R1J4NKXvn1ES45Krqzh8PNvadPN4e7
	 ZIXYm/BFGn/DoXSTHmjXfs2xplnmrxHh//l9InGMlqdWhDYVUu7ohLKpU2ztlAw4K7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LH1QZBLJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56610606A325;
	Thu, 10 Dec 2026 14:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LH1QZBLJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF5381F0092B;
	Thu, 10 Dec 2026 14:56:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914585;
	bh=iDlOyuAcBbfQrp6hEXI04YFGewlk4fTRHMQC6VurLzk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LH1QZBLJ70jP8NkX5qUEdRQPlqD9RXZFvyuoaNNUMd0Udm2O0/gelpo2wLIaGC1lG
	 Tfu/hbeNMDPMiHrDOd/hoWbM0PNLgwqdScOflgyAjfCIFukpCS7mnYFoB443VAd4tt
	 5jy4ZugM553BsJtNE8oFa6fPIcMGHl98iXwRV+2esK6GIaK2Vo3ibZsVsBSERvssPK
	 uzTWh12aSdkUAJlwid6B3yqa7v4z33NbWWIT8PBfMwmezDp5/gwLiCwdNNo5uG/3pM
	 bn2iXEjMYrxoeHuoFq+47matCmxHQv9Uj377nSVCDsXe9n22yqRNGGIEXlgcrSO7ZC
	 lZn7eD0yw0MCQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jin Park <jinyoungp@nvidia.com>,
	Samuel Ortiz <sameo@linux.intel.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 9/9] regulator: aat2870: Duplicate regulator data per device
Date: Thu, 10 Dec 2026 14:54:24 +0000
Message-ID: <20261210145513.2606807-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210145513.2606807-1-lee@kernel.org>
References: <20261210145513.2606807-1-lee@kernel.org>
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

aat2870_get_regulator() returns a pointer into the static global
aat2870_regulators array and mutates its fields in place, after which
aat2870_regulator_probe() stores the parent MFD pointer into that shared
entry.  Probing a second AAT2870 device overwrites the first device's
state and leads to misrouted operations or use-after-free on removal.

Mark aat2870_regulators const and duplicate the matching entry per
device with devm_kmemdup() before registering the regulator.

Fixes: f7eb6c5e8e5e ("regulator: aat2870: Add AAT2870 regulator driver")
Closes: https://sashiko.dev/#/bug/linux-6f356dcb-fbbc-487c-8fb3-0f765ac5a4d6
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/regulator/aat2870-regulator.c | 30 +++++++++++++++++----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/drivers/regulator/aat2870-regulator.c b/drivers/regulator/aat2870-regulator.c
index 52c08e6c4803..326886371e85 100644
--- a/drivers/regulator/aat2870-regulator.c
+++ b/drivers/regulator/aat2870-regulator.c
@@ -114,26 +114,33 @@ static const unsigned int aat2870_ldo_voltages[] = {
 		},					\
 	}
 
-static struct aat2870_regulator aat2870_regulators[] = {
+static const struct aat2870_regulator aat2870_regulators[] = {
 	AAT2870_LDO(LDOA),
 	AAT2870_LDO(LDOB),
 	AAT2870_LDO(LDOC),
 	AAT2870_LDO(LDOD),
 };
 
-static struct aat2870_regulator *aat2870_get_regulator(int id)
+static struct aat2870_regulator *aat2870_get_regulator(struct device *dev,
+						       int id)
 {
-	struct aat2870_regulator *ri = NULL;
+	const struct aat2870_regulator *template = NULL;
+	struct aat2870_regulator *ri;
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(aat2870_regulators); i++) {
-		ri = &aat2870_regulators[i];
-		if (ri->desc.id == id)
+		if (aat2870_regulators[i].desc.id == id) {
+			template = &aat2870_regulators[i];
 			break;
+		}
 	}
 
-	if (i == ARRAY_SIZE(aat2870_regulators))
-		return NULL;
+	if (!template)
+		return ERR_PTR(-EINVAL);
+
+	ri = devm_kmemdup(dev, template, sizeof(*ri), GFP_KERNEL);
+	if (!ri)
+		return ERR_PTR(-ENOMEM);
 
 	ri->enable_addr = AAT2870_LDO_EN;
 	ri->enable_shift = id - AAT2870_ID_LDOA;
@@ -153,10 +160,11 @@ static int aat2870_regulator_probe(struct platform_device *pdev)
 	struct regulator_config config = { };
 	struct regulator_dev *rdev;
 
-	ri = aat2870_get_regulator(pdev->id);
-	if (!ri) {
-		dev_err(&pdev->dev, "Invalid device ID, %d\n", pdev->id);
-		return -EINVAL;
+	ri = aat2870_get_regulator(&pdev->dev, pdev->id);
+	if (IS_ERR(ri)) {
+		if (PTR_ERR(ri) == -EINVAL)
+			dev_err(&pdev->dev, "Invalid device ID, %d\n", pdev->id);
+		return PTR_ERR(ri);
 	}
 	ri->aat2870 = dev_get_drvdata(pdev->dev.parent);
 
-- 
2.56.1.987.g2ec0ab4260-goog

