Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411627;
	b=uFEx2F5xS8inNnECkJHb79O40cQPawbRSYlMVGYqNA/CM+hPcM/JL5Ft6NAAAdbELFbE
	 Kp/5FF4Ts8SHGJn7vpUmNz1xptiv0prsw9CopREULpbb0w5L4owimnTR/NzxR4Wkl8fD1
	 xXsmV1c/VqpNaCUd8dSDu0OX6a4sUGZSubfE8uEnnr+DiIx6UsrWYaAfLA9BxV1VUvXPU
	 mvGL/Q4kzsxbjenGhbLoQkh9GOTw25hoDcW4jkJXnFIVWY4AXqCs2WQKFlyC6AqCBoJEt
	 Jr0yzXqnvqmLhq3Lxbw3oX9zAeEsS95BBLPu+oxkJDXKMN5p9qUzy9i3NGfWLmLqRhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mzv+f+ItpcaQr+mNUwiipoKtkP95YsLBNeJ+hToikYY=;
	b=GemSyrMYauLk7uvroEZnrIhrLtx1qIlfvDw3xySFJYT7BbgKigu5b53T3RV3Jz9yUOz3
	 ubmkVqpKS1AD0ieiyzJ5YKWzfRPh+A+x+A67ZmUKZjf49+SaZ4MCkC7I7MHz/eo8XhcCM
	 C2QE5npTvzS0NC8Ow9f62KFhZATL6woIhVbisOI0OBjl9OjBArTMb2v736ewxOnCtxaDz
	 Bvc4Vv7na/qm6Sx8277yG+8K5MWr7aZUKCOJ82J7kUb7EKlW2+KBGBuO8DkH0nd0ElKoZ
	 4UOR7wqdoqodoo0pPtkU6v9bKqHCUwj2fY36YuzhondM34f5593KSukVgkyNWY9MCQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXxxah8n;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0961C606A334
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0961C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXxxah8n
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so44015785e9.2
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 14:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411625; x=1799016425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzv+f+ItpcaQr+mNUwiipoKtkP95YsLBNeJ+hToikYY=;
        b=jXxxah8ntywSNObMVWxyygbIM8eI3DDV6Sv9eGjGOnpHoBtpwZlZ+S5KEYylgwKTBb
         fSFRMG4efiyf5k8WSSl0jPqqkZZzPPt0wru7QO19MD5PVh/XqU6pOBt+U5aVdihjb20J
         bIxncM2Ahorf3OLmOalprOhISvdZ73jUvtw+BCFNcD/hiLSl6pp+WD60dqn3iM25HqDQ
         UKJaF6WwtG8mXYRD7evA9nNBGf51WcdpPuTpQIGeWtAJO7PX4n414KhjH/Nn89xMq8oA
         +LGip80juAfXJtnAI3VrvSAOUAUEmD5xaUEfVJrZW5JHzp4D/WittW8Zb/Sj8VdhiwC8
         tWMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411625; x=1799016425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzv+f+ItpcaQr+mNUwiipoKtkP95YsLBNeJ+hToikYY=;
        b=l/RIEs8wPJS88Kc+uznpxdFl4kFnPVaj3kwxN18+NXCpQSLYgMoMhw8UWHEQbwkJvQ
         Qg2+UVRhqXyXMdi8FSGn4SCA7DT3RVsBqHLPoZu3MmpgKNz5FkwQ0UCzmTSf32ur84m8
         Ew9V5LjK4zsMrqEvLG7zStM2rjCVxLun0WWC0qxbHkpHrFTeRbiCdr9NoCtrtWDUJFsU
         A2FcrMjIT27+9dghw0gYwHnWXwSpjaNHxPtuFiH004epBSOf+6RUd1xsMGCJxz+LtBkG
         ING3Aw2EBW5N5LNtEubxEN59hVPl2mhIZYP79g7HxVlM87JIRgP+ee7nTMIXSPhviYzN
         zhWw==
X-Forwarded-Encrypted: i=1; AL+hErEZcCFbgFqPvVYpis3t0bvHnzCnaHr/ENkgsHwtIUAo4moIRDEmk9swMMS7DbwHytfOuqdxELs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFJwP4rtrk2JWBeo1v923RkL5OGNvS/0DigEobjF1Tu1WdzitG
	T46vv5whZa9w/4b8sIBUhg4HCHNIMTlr/ogv/GVfvkco9lvdufnGHxjd
X-Gm-Gg: AZFdTZeSnWHvGrKD+RHnCgkrKA8CGCsJci9Jtjx3nmIozRENRkW3XMLaTiCbrUhXJjE
	Zcp1bu7IUa6xqHLfGleSLwoJhYV7h6YwycNrdvz7KDR85tjUfLJKin7kQgRA+tYAh1IwxVcLa9i
	UFp4FnZ/io8uk0i4arnw2OcolDW9stKrs0BOCqxv42g+7YYIPFRtkgsEDcYhkqs9SmI4fNiSGM3
	kDJMasKerdpZyy/wZMmQYGQ2KE1IALinUThZ6q5wHgPTsD6cOlAAgxSdEPnV8ZGFR89MSumRycJ
	N69T2neO80J37AQBhchCR8TIdGtJ7sEq6y6VbrnPhOxHQ8nuNqtjB4uqgTLYBYxKTW2kkxUhkPZ
	F/IIV8JIEphmx/0fplQSRFJUtY3cPYBPwQEftkB113W1pXtKWurjcSEQId9Mmih6klwapaLzdxB
	otqO8KF2s18RE930BuI8EdCcVN+KZoLeWOYP4ojyNxJn05+16lewc5vYGqTfG893tcwyyMhAPFJ
	7sA+Ty0bA0ZyiheBahABlIqPbdMhcCrj1/PqQGZ9E/fmuPyVHRzN+hhcRMutCdyNnYnyQbchtQS
	lNNhTENl7KkakDafBZNI9q7KilVOTJeWS6JG0jZLadjTPcXwcQuoHCm5fwbKd9JXIBVb3bxNw84
	dA3g4CfHCPVbsR0swI/rPb+8PywextZr8dkuKKpm7C0kL51yaOzCm9Se3vKePZXQtDfAQlUr46j
	m8P0YeRk0l68d5otp6HnRhhYwuQWzpEQ==
X-Received: by 2002:a05:600c:8b71:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdcf8dca05mr280117005e9.31.1798411625407;
        Sun, 27 Dec 2026 14:47:05 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:05 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/7] PCI: rzg3s-host: Enable autonomous equalization
Date: Sun, 27 Dec 2026 22:46:52 +0000
Message-ID: <20261227224658.152862-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

The hardware manual specifies autonomous equalization support for the
RZ/G3E and RZ/V2H(P) PCIe controllers. Enable it by setting the
EQ_AUTONOMOUS bit in PCCTRL1 during host initialization.

Fixes: 007c7304d80f ("PCI: rzg3s-host: Add support for RZ/V2H(P) SoC")
Fixes: 8197ec49a206 ("PCI: rzg3s-host: Add support for RZ/G3E PCIe controller")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 97bd9f0128df..0be786a98700 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -97,6 +97,9 @@
 #define RZG3S_PCI_AMEIS				0x214
 #define RZG3S_PCI_ASEIS1			0x224
 
+#define RZG3S_PCI_PCCTRL1			0x404
+#define RZG3S_PCI_PCCTRL1_EQ_AUTONOMOUS		BIT(10)
+
 #define RZG3S_PCI_PCSTAT1			0x408
 #define RZG3S_PCI_PCSTAT1_LTSSM_STATE		GENMASK(14, 10)
 #define RZG3S_PCI_PCSTAT1_DL_DOWN_STS		BIT(0)
@@ -284,6 +287,7 @@ struct rzg3s_pcie_host;
  * @num_power_resets: number of power resets
  * @num_cfg_resets: number of configuration resets
  * @num_pcie_controllers: number of PCIe controllers
+ * @autonomous_eq: Flag indicating if autonomous equalization should be enabled
  */
 struct rzg3s_pcie_soc_data {
 	int (*init_phy)(struct rzg3s_pcie_host *host);
@@ -297,6 +301,7 @@ struct rzg3s_pcie_soc_data {
 	u8 num_power_resets;
 	u8 num_cfg_resets;
 	u8 num_pcie_controllers;
+	bool autonomous_eq;
 };
 
 /**
@@ -1445,6 +1450,13 @@ rzg3s_pcie_host_init(struct rzg3s_pcie_host *host,
 	if (ret)
 		goto config_deinit;
 
+	/* Enable autonomous equalization if required */
+	if (host->data->autonomous_eq) {
+		rzg3s_pcie_update_bits(host->axi, RZG3S_PCI_PCCTRL1,
+				       RZG3S_PCI_PCCTRL1_EQ_AUTONOMOUS,
+				       RZG3S_PCI_PCCTRL1_EQ_AUTONOMOUS);
+	}
+
 	/* Enable ASPM L1 transition for SoCs that use it */
 	ret = rzg3s_sysc_config_func(host->sysc,
 				     RZG3S_SYSC_FUNC_ID_L1_ALLOW, 1);
@@ -2091,6 +2103,7 @@ static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
 	.config_pre_init = rzg3e_pcie_config_pre_init,
 	.config_post_init = rzg3e_pcie_config_post_init,
 	.config_deinit = rzg3e_pcie_config_deinit,
+	.autonomous_eq = true,
 	.sysc_info = {
 		[RZG3S_PCIE_CONTROLLER_ID_0] = {
 			.functions = {
@@ -2134,6 +2147,7 @@ static const struct rzg3s_pcie_soc_data rzv2h_soc_data = {
 	.config_post_init = rzg3e_pcie_config_post_init,
 	.config_deinit = rzg3e_pcie_config_deinit,
 	.setup_lanes = rzv2h_pcie_setup_lanes,
+	.autonomous_eq = true,
 	.sysc_info = {
 		[RZG3S_PCIE_CONTROLLER_ID_0] = {
 			.functions = {
-- 
2.56.1

