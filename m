Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384177;
	b=URxX52fv8UDtyQu6QgzPR+3mqrXBwpdU85Qs3fXoFNkmCACDiFWOxNXS46XRl6r9aPQx
	 q4wvIF9vo5ktC0DRh0UrgGR4FvodIoh4E/M77Pc2O5dNw93LrM5fGDOcbX47Ph+m0ieP9
	 roEHXH/HeWgf32YN9FKn69KSkWFIIKLTD1vwhLvcH6QJjgRA6OnJehhgSQtM7o/IKZqFO
	 MKqbIe3rVzuotLi8Pp6MQS91tw+McfZtMQRot8RgnC863OUD58BoIzisFg16ldwY9nhXd
	 rhh3Qy3g8GFSntuR4eetv/++UkE7xWQmpQKQZArEqqgAKbiaE8dw3PZqNBJEgFDLBsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384177;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xXc2ErE+j6PZi4dBomcz5B86l3qPmc6FjFbm+ZGq9Mg=;
	b=XL5ips4iC5HmVyZyQKz2yW14CFJbzu5OUXeORM6medER99uns0CynXmAe8CpBZH+HEmj
	 0dxohKRCnhpYV8cFFtZ7CJ8CiGE2CUoxX9kPVizUWW+pVMjNj+i+me/YKSBwoMnj7ArUr
	 lWH+JPHJ3jOJYcBPmmeWB3h0kBd9pKChiUWt3eMlqbmbJq9jqc6XAeqMrY6yb7QGDhSLo
	 HIMaYrZMPjcZw11tZGfXOdNfqFFKFdK/tEzxBDrFpSl/xyzEcyM2FmZCePjPRSvjFEmzj
	 Zos/pdBSQrPoHVgHx11VCRTHoyaRqmjwvwcnrCrVoVtsjmqV0b78p+Oj3t7ajOBRSnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwgz6Jj1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A00E606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwgz6Jj1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D22D1F01562;
	Wed, 16 Dec 2026 01:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384176;
	bh=xXc2ErE+j6PZi4dBomcz5B86l3qPmc6FjFbm+ZGq9Mg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nwgz6Jj1VrU855s2G/qa/lB+k1kd+qKQvKevhvCb6CeYxt8miQE4KVqZDevK7Ib7w
	 u/m0XQ0WmGK3J7VzwRxbgNCc3Gp3PnJZhnrdxEL0I72W0c2WOyx+Ox+/Bh8NmwmcE+
	 HhexEsjJZaBFGdYs6kVgcwqpuonJqYdGFrROyeGnVtJAqUMzj2ZX2Acm2AfOcwG+CA
	 j28UV56S32ivcQY+W7Zv6QUDGs/l7oAUxu3Fa6G0v0mkFdAAtjY5J8p4KjIV96Gy3z
	 uYIiGxoZ1uQk2UH3JLHUX006vwR6FpyvJevgIMz+Q0DHuNJYrMbU90GLCpa6/rMkG4
	 o7tBnGUOwBERg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Praveen Talari <praveen.talari@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] spi: qcom-geni: Add shutdown callback to quiesce hardware on reboot
Date: Tue, 15 Dec 2026 20:22:54 -0500
Message-ID: <20261216012225.1315888-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121514-ruse-geiger-feff@gregkh>
References: <2026121514-ruse-geiger-feff@gregkh>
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

From: Praveen Talari <praveen.talari@oss.qualcomm.com>

[ Upstream commit 3958b39fa5b76d692ed548ce6c7c563f465ff8fb ]

During system reboot, an active SPI transfer can leave the GENI Serial
Engine in an indeterminate state. On VM-based platforms, if a DMA
transfer is in progress when the VM is shut down, the SMMU can raise
context faults as the DMA engine continues to access IOVAs that have
already been invalidated during VM teardown.

Add a shutdown callback to suspend the SPI controller and abort any
in-progress transfer, ensuring the DMA engine is idle and all IOVA
mappings are retired before the system resets.

Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
Link: https://patch.msgid.link/20260818-add-shutdown-and-panic-notifier-for-spi-v3-1-8b62c4bc2d21@oss.qualcomm.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Stable-dep-of: 5bb070e3f968 ("spi: geni-qcom: Fix sub-byte transfer packing and length calculation")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-geni-qcom.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-geni-qcom.c b/drivers/spi/spi-geni-qcom.c
index 6c57f8309a3b2..c65c1788325d7 100644
--- a/drivers/spi/spi-geni-qcom.c
+++ b/drivers/spi/spi-geni-qcom.c
@@ -1066,6 +1066,13 @@ static int spi_geni_target_abort(struct spi_controller *spi)
 	return 0;
 }
 
+static void spi_geni_shutdown(struct platform_device *pdev)
+{
+	struct spi_controller *spi = platform_get_drvdata(pdev);
+
+	spi_controller_suspend(spi);
+}
+
 static int spi_geni_probe(struct platform_device *pdev)
 {
 	int ret, irq;
@@ -1241,7 +1248,8 @@ static const struct of_device_id spi_geni_dt_match[] = {
 MODULE_DEVICE_TABLE(of, spi_geni_dt_match);
 
 static struct platform_driver spi_geni_driver = {
-	.probe  = spi_geni_probe,
+	.probe    = spi_geni_probe,
+	.shutdown = spi_geni_shutdown,
 	.driver = {
 		.name = "geni_spi",
 		.pm = pm_ptr(&spi_geni_pm_ops),
-- 
2.53.0

