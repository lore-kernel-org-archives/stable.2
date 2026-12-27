Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411628;
	b=d79Jwv7dZ9iX4ZeTuaxuWewTAaWW0fHoYvMkef0nOZGN8bb52qSqfbvnrwphJ8BnoDaA
	 Z2siW9Np81j60T3yN0iEnJUG4STyy17JuD3bxnP9a7lM5OPE6YTer0sc6pRmcM4IwBR0w
	 hhgNJ4u+cjIG9sGe/mS/eZSB0j5r4gQOtdA4d/uXxTzXTpDWOem4eG2ZTt8zEqJmO+qbC
	 oXbEbmP0yl+057qk3YZgIzZ2oWdMw4MZNEHZvnnqb5PAEbdCGlwUWTte8R8WGRHqCZwoz
	 WOXJHNg+OKDGnemVM5D9dABbRWJE3/MbPawUSX7aRfnR9ZsDmwfze75QgEhBNYcpmRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WX8RsKbLmRA56ZiQqsIR2j7wZrKTkfWxxXu5RRja6XA=;
	b=dU5/ylGtNo3lFwYCC9GUNaYRH68h6Z1XwLWA1PMQHJqfMbyJqRAuqI8A8Z+F94A+KVEV
	 UZPClDuQU8e5NRM7groTOwWiAVgRPp/N12j8b1XhBgmOtsRkmr35l5gHksmGsYqgwWm61
	 6qlbhsoHc+35ZYip1kEfQLxj0VPSxA7yO37PKR2lwHg8fkAxTGJszmWNHzVlmQ4n33GIi
	 mb9JnNoXq7Q189rVVi4FKbhNVSZDViLLBTcQ05TfK+xzQYhK/FctXNEH/3ElQFssiEHgi
	 mOXNIzt8S+npSn1qagpyFS2ZNp+nnD6daLLfTW8kVMXABQKxOsKp+G6PvLNTsaWE1Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lx8mhDRQ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F54F606A689
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F54F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lx8mhDRQ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so43492215e9.3
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 14:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411627; x=1799016427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WX8RsKbLmRA56ZiQqsIR2j7wZrKTkfWxxXu5RRja6XA=;
        b=lx8mhDRQ6IhmhlXSMivWmfi8etCTpIc3HHdzD7Y7dqVaIsa7KB0kM82bZ0Hz4PbIR8
         Pvia7BOgp0R69uXxKPFbRo4ULV17Q8z89/L0mAePzqE+FEDVXIQNNIK8FWl5CQRQrjfG
         2KTPWnZo/lS5DbCk+kHgSjwsdeIF4e1kUno/UEe+jLWkPXyynT19PsxFuPHZj0LMY3vE
         dOLnt+WX0HPB9DJGmRDhsKAvPzS9s7iglZiZt6w6sjpbRFdQIBFUBZlK/cbxdnbVrILT
         tbb5f8i9opZ9p2FVG/5D/5QHjoyRqOAixwGWu7qn4TXhOLQHqV60tR1dXmE6nzHJ3oAN
         jLrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411627; x=1799016427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WX8RsKbLmRA56ZiQqsIR2j7wZrKTkfWxxXu5RRja6XA=;
        b=FoIocuslsR7WCqr9WdVgXGfe5WRqAI1HuE+uVKSPU3HA6DQm4t4u1A7c6stHn2VFpv
         3CgylnR/IPd9dLU5puQe1dED69WT1DPp9q8Ncuc2QeJWx1b0jlq4O7tJmils2rNsVya3
         ZFBOKFYfOig9+nRKfpEy5YtAzF0xaezWfuiJO7rT5QjP4y1XKNYKJetIi+LH1T9ONSCV
         y8suk5xK1I/vq8atWaB5N0VvoU+dzLeEC0TD5RHOukwNGQbfdB0gzT81NV1KpgEKiY9P
         cZUSUJnpMhmsF3e0VV4elviO/ArZISS7qBlQSD6jLwIGwgIa9xqaGX9F7lBPIE6G8vTl
         qmSw==
X-Forwarded-Encrypted: i=1; AL+hErFeAIIRj3fB5mq5iWuYLTZw2OOAwaJydIVYIH4mt0WcvsVY751Hjd9OhnCZAAtzDI0ZDpRMb7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwJmljjlhzDS8SQEaaIOTp8JRsJKDNkQqWvSizH5kqnm/cEUb+
	LMm3Llw56A1LHqDvAz0JawTDIEDjNDXKlXrBCZihRg9F9cNV7nylyrEU
X-Gm-Gg: AZFdTZdHWDw32tIYsuJ/iZKn1UtPp+zkcnP/QCdp63O6GdPyyj69Fq1hEkr7dtw4euB
	BuaDboy5dFKDrmAqb43oCCQB2eSE4239BnLWReZjG7bPH9hIc8e9GQqtLPyZOqjBP6xwYRB4XhP
	U50bum1hhbe26hNdyHENANvp6i5J8isU1wzIp23mA7jzMsbBgLcu++6QsPdekmY7JZ6AqnWfl+l
	SuK5Y56mqBS3T03R1YmRIvNoEGFzxWAzChSCSGk9DzjGKbPgvoHnvUNSrPr01c77MblI8NLJRT9
	YTwbjFn5QYnp7CjHDeILfCF+YKbDdg0cj0K5svErciK4g6naEFrAaVC+NDsxRQ+GYTIlqOLpt16
	lVwdWQbZiCz3/Eprth6oiStyGky/JdhH8bF6ehsF6ZWtVBZGCH3gMOYcLkioBJmnZIwUbs+EH0N
	36VBOPIJbVfo6eePJXNs2YkXQhn0UJxumqjEX9IW/Hj1x8uHRWEyTSvTa0mJ7fkZT1uUM6QhdFI
	SKTHVNoEz+FFDk/7cRnz0uYl0tZmbmwAF5xuXje162RiKmsGe5LFWUbiq0WaZalvU0kYZsWQTqD
	ZrlMZCwcVo39yJZCrDE1/wf2v95GeRw/HY2+TsaBbDrP1CV0Nc60uZvwJ59rTBxKG2If2pzAHo7
	uA1jKiXBoougj9lMmRVqTbhQbxU0TNdRjM/e3YXuslXqmmuO6oE2zq2jxpBpAyIPkVCjCDKr1QG
	xeu1OB+pgtGF0q432yIDAqeYGCgl5F5/lEtWqfKunK1i+tPeMGZmM=
X-Received: by 2002:a05:600c:4ecd:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdcf8b9332mr312441265e9.8.1798411626563;
        Sun, 27 Dec 2026 14:47:06 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:06 -0800 (PST)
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
Subject: [PATCH 2/7] PCI: rzg3s-host: Add LEQCTL configuration support for RZ/V2H(P) SoC
Date: Sun, 27 Dec 2026 22:46:53 +0000
Message-ID: <20261227224658.152862-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Program the Upstream and Downstream Port 8.0 GT/s Transmitter Presets in
the Lane Equalization Control registers before link training, as required
by the RZ/V2H(P) initialization procedure.

Fixes: 007c7304d80f ("PCI: rzg3s-host: Add support for RZ/V2H(P) SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 29 ++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 0be786a98700..313ffea6a57b 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -9,6 +9,7 @@
  *  Copyright (C) 2009 - 2011  Paul Mundt
  */
 
+#include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bitmap.h>
 #include <linux/bitops.h>
@@ -238,6 +239,16 @@ struct rzg3s_sysc {
 	const struct rzg3s_sysc_info *info;
 };
 
+/**
+ * struct rzg3s_pcie_leqctl - RZ/G3S PCIe LEQCTL configuration
+ * @offset: Register offset for the LEQCTL configuration
+ * @value: Value to be written to the LEQCTL register
+ */
+struct rzg3s_pcie_leqctl {
+	u32 offset;
+	u32 value;
+};
+
 /**
  * struct rzg3s_pcie_msi - RZ/G3S PCIe MSI data structure
  * @domain: IRQ domain
@@ -283,10 +294,12 @@ struct rzg3s_pcie_host;
  *                power-on
  * @cfg_resets: array with the resets that need to be de-asserted after
  *              configuration
+ * @leqctl_config: array with the LEQCTL configurations
  * @sysc_info: System Controller info for each controller
  * @num_power_resets: number of power resets
  * @num_cfg_resets: number of configuration resets
  * @num_pcie_controllers: number of PCIe controllers
+ * @num_leqctl_entries: number of LEQCTL entries
  * @autonomous_eq: Flag indicating if autonomous equalization should be enabled
  */
 struct rzg3s_pcie_soc_data {
@@ -297,10 +310,12 @@ struct rzg3s_pcie_soc_data {
 	int (*setup_lanes)(struct rzg3s_pcie_host *host);
 	const char * const *power_resets;
 	const char * const *cfg_resets;
+	const struct rzg3s_pcie_leqctl *leqctl_config;
 	struct rzg3s_sysc_info sysc_info[RZG3S_PCIE_CONTROLLER_ID_MAX];
 	u8 num_power_resets;
 	u8 num_cfg_resets;
 	u8 num_pcie_controllers;
+	u8 num_leqctl_entries;
 	bool autonomous_eq;
 };
 
@@ -1219,6 +1234,13 @@ static int rzg3s_pcie_config_init(struct rzg3s_pcie_host *host)
 						  host->num_lanes));
 	}
 
+	/* Apply LEQCTL configurations */
+	for (unsigned int i = 0; i < host->data->num_leqctl_entries; i++) {
+		const struct rzg3s_pcie_leqctl *cfg = &host->data->leqctl_config[i];
+
+		writel_relaxed(cfg->value, host->pcie + cfg->offset);
+	}
+
 	/* Disable access control to the CFGU */
 	writel_relaxed(0, host->axi + RZG3S_PCI_PERM);
 
@@ -2139,6 +2161,11 @@ static const struct rzg3s_pcie_soc_data rzg3l_soc_data = {
 	},
 };
 
+static const struct rzg3s_pcie_leqctl rzv2h_leqctl_config[] = {
+	{ .offset = 0x1bc, .value = 0x08080808 },
+	{ .offset = 0x1c0, .value = 0x08080808 },
+};
+
 static const struct rzg3s_pcie_soc_data rzv2h_soc_data = {
 	.power_resets = rzg3e_soc_power_resets,
 	.num_power_resets = ARRAY_SIZE(rzg3e_soc_power_resets),
@@ -2147,6 +2174,8 @@ static const struct rzg3s_pcie_soc_data rzv2h_soc_data = {
 	.config_post_init = rzg3e_pcie_config_post_init,
 	.config_deinit = rzg3e_pcie_config_deinit,
 	.setup_lanes = rzv2h_pcie_setup_lanes,
+	.leqctl_config = rzv2h_leqctl_config,
+	.num_leqctl_entries = ARRAY_SIZE(rzv2h_leqctl_config),
 	.autonomous_eq = true,
 	.sysc_info = {
 		[RZG3S_PCIE_CONTROLLER_ID_0] = {
-- 
2.56.1

