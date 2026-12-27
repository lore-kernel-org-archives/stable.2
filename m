Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411630;
	b=PXdhQ/4LvVd07+MUOONWDUq4Dx93jaRIytqTZO7DczJc0Ta8CrMrkjMpqta3lbu/45we
	 XxWZrY0nEd/aT8oWGnTv2UNfpgX8ZfMoX5i2OXozZQbT5Rq1ILnlJKeJnynVlXvkRrzVW
	 KhIDFxYRbjrumk6oweslsuC1nxGdB6yFSsHqOmO96mK6cjTdnk3gpAewKPt40gLCxTjYL
	 4r+WXrSoBTof/dgbPG5LmaheV1ERuWC6x7smv1vPCxjR306rq14reRUvRrf96eV0Y6NVN
	 LLbShrft5xDQ00rI3Qy6pH6OCNVvlXJexbPqkPydtJQ3YUNT3b7/LFeeNJyq16UedXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QukDj56k+plHih5vgdnQY1/Lt8kJl0jCyPZrkKGdy1g=;
	b=OsLnHUtM6g4bKwjhk8oIIHolbN9aNjqiVTK+uV1jUBj6RtLP9uFDu/+m0+jpn/NtnEWz
	 pPyQicont/Dq6HF2M5ZLxkeWPM40ittDz8x8fZ/X4m4aMZrwhlDcVPqQIGwkhv/TjAIB3
	 vjkNBg5Uc2SlYIOI06ruOj6TWyGM98+VTK9NcSYT0Wn7GivC4XK6UrYjsrdNsLDcJfRau
	 S9hV61ASRjN4ixozbli3Tada+IcovyKDW8kCpEatm64bi2OVOP7jXwyLPceqJyh8F11Kk
	 nRgHINfQgPvo+QCA1TbM3EgufVMPvVDQPDekConI3Z4Old5iXmIJZbmqezSA4KVKlEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6W1QCjA;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8DC5606A6AD
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8DC5606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6W1QCjA
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso40517935e9.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 14:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411628; x=1799016428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QukDj56k+plHih5vgdnQY1/Lt8kJl0jCyPZrkKGdy1g=;
        b=B6W1QCjAMFQcPqhyHgQTngTkq9lWUFIh0KIwBgEL6fC2bkFg9SZtmh9QF93uIK/O2j
         L0m2E+vS8u37CWi3TFUFYfrq1PB4/xkv2wWhOhCORHdUHs7Ohq/Apk7Sw5+MNElkV0/G
         z+YDtM1f5GotDYnbUThnUq0s8rgdhix4D9ud/cK36qZ5Y0INrapguaEa1aePzLJb8jbN
         BqRH+zIb07fNs64gMJIYUP+EhHRXjjDzgDbhNm6yRqyfUXyBaWJ0GfkUwQAh0n5Igzpe
         rmbgcjeowsSAnf4yo9OxKPLZY1pppqYoLkSK0Fs7/blJ39LEAnGtySvwy/eVZ2oFo1X4
         udiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411628; x=1799016428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QukDj56k+plHih5vgdnQY1/Lt8kJl0jCyPZrkKGdy1g=;
        b=tP4mUsmswORsZWtDz5mVvmuLpyi1nQwKt2i3Gp1y2os5T+OAa2VTzSsups8KqGcvKS
         zSj/vfsinIi3cNd1CQA3VKn3s20R3jnac+ZezVo7m0AFzn15cptv4Hozhn7Ei+RvXSzX
         X9zPlDMlufo0Oprt4cHDCZBTbfEUoyZWAT6rEIX9iG6AAy9D50jcQ21ISbHbQyRhxHIl
         xbicDcuHE2eY03nlJNtmOOsjsnYXBCTmG1wA4KcHJ8Sg8LB5nYGahNOU4vdJqv5DGvAC
         5IRWMXX034ym5WmoWzJFmRC1Fw7o8f8YHg8xDUwdybHdVrsUlEbD/KQgD03FF8Iaje96
         ODzw==
X-Forwarded-Encrypted: i=1; AL+hErGAf/nFySGvcLpfSl9UB2mEkwKtCp8hFaYG+yNNZiYwKJ8i+YHLIW5HFVE0FWWxweAExD/n/tI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWiwxq5WOxSgZlwXfyeWAAccrXn86JEnrYFw2vANMJ2YeSNGBS
	fVWx/hp0rqY9TZv1UrGABONraBEGaUbN9XSDuaY0AaaiHyN6wGuPefbc
X-Gm-Gg: AZFdTZch3SMfKM9Z7FvkA1LM2ySwzk6G5QmiFZPhkq2VDA15Oq13uJRvSTUccAVyDVD
	VUrb55ISz108EAVXjF7fhQgJjt5Kk/zQCorFG9ItqggqRZxl0bsMJsvxew2QT5a/TZqTrqfHp84
	n3Zi0T+1dxKsuHO7ayhxwaAuY33hjzqigXobnnnMGRVmhN/w+YOuMeaupu+XdJGBDDcBUmOuTif
	fkRG5cJujP98OEJ6yprfyPYeP/glPb0SLpgUExLuDBZxUyQh7is+uyuf95+sGA8CAwP6fQ8gfo3
	bHzJszwUceOQ1MGVVfKu977Tweyu3SCJxc7RubHwT1DqO3+DNjB5InH/pB5y8jtknmLuaWTBFkv
	sfnMQxhFD4qXxWjzv/k9rWRjM7EYDIs1BQs7N74g3eDbuqiMgnZROFdqVm/GNQUAtovAMCbYjwq
	nnN4Oj6WJmf2Rf0jMfAqPEwKuxak+wHC0tPMH283OUlY80IiCBxjLtBePx0Mahn5CJxw2E9cBBE
	+AQg1/JRd6y2gdwIvZF7+7DuP9cbujJ1KOfnmYjtcqH2sk9V0zwtfHc5zfz8stQ5qGpJAi6fWtD
	LWJ+ssSVw/6Pw6w/Eeiowr9XoXTC66RJEtdz1yZibRqqbIOcgTtmb6fvFoHFlB45SPDfYgECnNr
	aEXSzr1+pTAOGC449n6AKDlbBhuIbQuPwFui5Oif4FBAtKgZqAFtcBU05MAvjl+D9Qs+psQ++5a
	c/O8rN/UYTJG7oVX/ysyWpXLSGl5YVjw==
X-Received: by 2002:a05:600d:8492:b0:4bd:8348:62c1 with SMTP id 5b1f17b1804b1-4bdcf8b5ac0mr206450975e9.15.1798411628218;
        Sun, 27 Dec 2026 14:47:08 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.07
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
Subject: [PATCH 4/7] PCI: rzg3s-host: Configure RZ/G3E XCFGD10 register
Date: Sun, 27 Dec 2026 22:46:55 +0000
Message-ID: <20261227224658.152862-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Program the RZ/G3E specific XCFGD10 PHY register during PHY initialization
to apply the required configuration values.

Fixes: 8197ec49a206 ("PCI: rzg3s-host: Add support for RZ/G3E PCIe controller")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 1edffe0b90fd..551206bbb153 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -1392,6 +1392,26 @@ static int rzg3s_pcie_resets_prepare_and_get(struct rzg3s_pcie_host *host)
 							      host->cfg_resets);
 }
 
+static int rzg3e_soc_pcie_init_phy(struct rzg3s_pcie_host *host)
+{
+	/*
+	 * Enable access permission for physical layer control and status
+	 * registers.
+	 */
+	writel_relaxed(RZG3S_PCI_PERM_PIPE_PHY_REG_EN, host->axi + RZG3S_PCI_PERM);
+
+	/* Apply XCFGD10 configuration */
+	writel_relaxed(0x05dbb800, host->axi + RZG3S_PCI_PHY_XCFGD(10));
+
+	/*
+	 * Disable access permission for physical layer control and status
+	 * registers.
+	 */
+	writel_relaxed(0, host->axi + RZG3S_PCI_PERM);
+
+	return 0;
+}
+
 static int rzg3s_pcie_host_parse_port(struct rzg3s_pcie_host *host)
 {
 	struct device_node *of_port __free(device_node) =
@@ -2123,6 +2143,7 @@ static const struct rzg3s_pcie_leqctl rzg3e_leqctl_config[] = {
 };
 
 static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
+	.init_phy = rzg3e_soc_pcie_init_phy,
 	.power_resets = rzg3e_soc_power_resets,
 	.num_power_resets = ARRAY_SIZE(rzg3e_soc_power_resets),
 	.num_pcie_controllers = 1,
-- 
2.56.1

