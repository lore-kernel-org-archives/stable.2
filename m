Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411629;
	b=JEgBoOqfA6CtHJMQTxgsLsRi5OIAEK2yO44vOZTEDmLWVvChtGA2RoRTOD2/6G4NU6w4
	 Z7BF/hJmsJdxE2UvWXiSHBl4D462WRuzAlzLRnMdR1ScjdlCw4kCzunVJVPDz8IkJS8iG
	 p4aEuqk7jXTGnUQe89qZvbqB6H0vChYl1KWc0k989cYWaNTlqOHXdTNfYIF9bKbixgBPK
	 jTn+gDfmvC53uXRNzSF2+uvvrRpBCv5DYUJP1E8P+Jz0gizZA6LDdcwaTe+oUvu1BSu91
	 lOw7dQJQYEW91JBmGoa+iE5Vu7ga/V4G45TCWl2cOZzNSldg70qcEGcgeCtjDDeG0ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/WPyJ3+ui2oSOjX8ac+BpfFxSJHK80v4PerVfpeZCKY=;
	b=gMMyoUq9v5rPfM8bWKDEoQzAGlJFkXemvbeYLL7/u5wTMllffEGd4oLlI9Eg/u5xyDx6
	 K8jK1NZ5+peo8q92D1CtmnIFyYHlwm89/DyWNvcrRRNG3sgfiWhQS/SMp3jouSjZWpp+a
	 srR21O11a1TzfyHd2BIsdqQgCSVWu/+cn20BN+BNbGJ9GyS+SOLooPrbpOnN+Q9V2SbIs
	 G6qSaje/3TF1/EmEicjQkAWJItE//IXkTcrkWYgVEmpPgV9P7HstdDraOBD7AwpcsLgpG
	 h1mE+2uFH8zqMSdTWeRtZ5CBQ+WVIN8TlgSHLJ6GYkdOn6BjP3WauyLtOQnuSDPQ3rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y48z0Wmp;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D599D606A691
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D599D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y48z0Wmp
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so24883955e9.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 14:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411627; x=1799016427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/WPyJ3+ui2oSOjX8ac+BpfFxSJHK80v4PerVfpeZCKY=;
        b=y48z0Wmp+RhhW5SC2QXKMDRj4sLSL6SZk2ltn0EGcF38kb51AFoG0JhC6J5Ec/4OsM
         L4A4/+4jMZaVhLJxGebV2Kn7DXpIwp+DKVXKxSoi9MT+TrNI68AHRdg1A0+rDwMNj/Qh
         DuedA20CIqD3GK13HDGOcdns+p6bkezvw8PIBAc4wB9h+QqdUsq88dZJYqXUWfTvmEs9
         c4AyEoyhNxdhJHVnrBTbnsaKivVjCiclV5I8vl1vWFh/su6F8aFKkmDSF9gmnUeaB1na
         b+6+P0RAIgjGbtJq4mA0yxU+Hv2hX63SlA7vguDfYTeR2W+fnoUzlN+VbLaaIAJMpq8k
         5Fnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411627; x=1799016427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/WPyJ3+ui2oSOjX8ac+BpfFxSJHK80v4PerVfpeZCKY=;
        b=df1YZoYkOyVcM4WdPOn1f9RXkaEuP/MiyQP0sCXrOBhSI08d6k3awr1Yf54VRowh6q
         MzaO7JhwD4MWj2PoDnTHjGWdKNNDVP6BvwgK63sY9uVyTe5G5odzpamEUu/i7c24wTAX
         XgHI5JNaQ/74gGuONuwOa3aZh+xmdlXpha6wnYUB7wUT+6EYY01v81YgLMdjd8UwYpgF
         gbwSfvK7CAM0O0tZjXH3Iau7ny0r1u/b9CEKpIPIqZPL7ZafCbZ3DOJnw9RUZb6r1c9w
         wLUEe4+N1yHV+HPHMIaj2Qo9WY+pvU9EaEx6klkCKy7pVthuH2tkJd9i2kJ3NOXBJAdd
         Ggvg==
X-Forwarded-Encrypted: i=1; AL+hErEU9tu20wQlo6ugOGxgiK0BZ+/7rg7aWBMv5pIyWcKgScGaRUQsSUsT7cSADbekleZK7cGkpkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjLeyhmakwUg/nviRklrO3XY2iNEvdKGcxBTA/LhHL5/+njgln
	+l3nASKN5ViN/5RQqliLRTKx7Q2QCXHoyQXabLHx6Qp2wXxm6eXJvwl29EI1iEBd
X-Gm-Gg: AZFdTZcH9EE2Bpx1pQYPoVviMCVJRpc92B0YH0bFMtkGoNWqNdAjqvvFVPeJzlrMQqW
	wRwb1Bn4fWGmhH+JWoZ/+7A3smR0a7odz3iSXMyYZHiHn9nSGtGBNnfLHWeDWETZVED+EmGDwmm
	g2CA/2qAKIQ9osNst6GGoaxoAgzax2r9PvvIt2eF8a9R7KnaL5D2baWuyzlM15Jm8YylKOGD57f
	NfZiPuoSCulkMcyTNiL77u4zLMPMd6i4pV7/U9K/olmTXRLbNsVs6W7zsHdoezbnJ1ubkY/EwBT
	Q+FNwWHxrArTxD75nLouOPMwR66q1RQV6iF6y/GEjzpX5BNGeoJcq+WcxI8BemufJ5fT608UyMf
	XQyAO9VVqDvwNjGgopI15J7CVqFoUPBmPOJElpSSv0wEpOhHYeFaXWCs+5XBMI5yoWP62Oo0Nl8
	x0/Crxs6v7lUIL7unufaPPx4joJiAsA2XKsgFgQvJwvBOQLTiqX9eac/2+0nVXvvXL1JsWa0Aa2
	a6cBXroJIzqwZQupHpkEATFBTEzCPf/Wzv5/8oBCCW+rW7mSEzSyVSyxzJV7xxsWaECwTq0BT9W
	ykrQQBz4lMQkwS5iYCRfYoJs1NgncaPAtMmiL+fJ6ek7SVq7IMuwciqDSKNeqffpvwOiykotULV
	RLqgdjUHNiNBrz9XmemTQ2dgGHipus/PXzFxU81nnTWH15fgl3wYNLiiLQrxol8qJx5m43SHTjs
	2O0I+PjHiFTWOj8alM/0Qaj0XgoQHPIQ==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdcf891a75mr296287305e9.5.1798411627396;
        Sun, 27 Dec 2026 14:47:07 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:07 -0800 (PST)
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
Subject: [PATCH 3/7] PCI: rzg3s-host: Add RZ/G3E LEQCTL configuration
Date: Sun, 27 Dec 2026 22:46:54 +0000
Message-ID: <20261227224658.152862-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Add the RZ/G3E-specific LEQCTL configuration for PCIe x2 links and
associate it with the RZ/G3E SoC data.

Fixes: 8197ec49a206 ("PCI: rzg3s-host: Add support for RZ/G3E PCIe controller")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 313ffea6a57b..1edffe0b90fd 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -2118,6 +2118,10 @@ static const struct rzg3s_pcie_soc_data rzg3s_soc_data = {
 
 static const char * const rzg3e_soc_power_resets[] = { "aresetn" };
 
+static const struct rzg3s_pcie_leqctl rzg3e_leqctl_config[] = {
+	{ .offset = 0x1bc, .value = 0x08080808 },
+};
+
 static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
 	.power_resets = rzg3e_soc_power_resets,
 	.num_power_resets = ARRAY_SIZE(rzg3e_soc_power_resets),
@@ -2125,6 +2129,8 @@ static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
 	.config_pre_init = rzg3e_pcie_config_pre_init,
 	.config_post_init = rzg3e_pcie_config_post_init,
 	.config_deinit = rzg3e_pcie_config_deinit,
+	.leqctl_config = rzg3e_leqctl_config,
+	.num_leqctl_entries = ARRAY_SIZE(rzg3e_leqctl_config),
 	.autonomous_eq = true,
 	.sysc_info = {
 		[RZG3S_PCIE_CONTROLLER_ID_0] = {
-- 
2.56.1

