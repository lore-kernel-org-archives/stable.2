Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294567;
	b=PJ5d7S50K0JvFw16ZtFzOVFaTVE4QtFl0p/5VK6YAq2O6AB0A+Npwz5GtmCMC7N4DTu6
	 nYq6bNCTP+juIa71u8l6rSyubHR9vHy5w3xcLOpN0pNwCM2WK5KtcVTZjIq/9+pd2i3Gd
	 86+I8GJDloCWUfNbg/DZVaWEWpFPgihaf1wIs7ZuSUaWewOX0cJSezHFel/1xITKErkft
	 4GMMPM5hHzUa8bm2C3zHE374QH1oWd9LuGYO2Fwclnrn2679g9tdS5aMCi+b/bffm7tXo
	 PLVR+CAFSKIO2XBsQBV+KdN0GWpxDD9qCPRPCCD0uMy6B27CVhdViJ5UVwnTvUZlVpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uMjdYHLifjHTrutwSwJOvpGMvTRY0UofBzMcqnnEzeQ=;
	b=IvuNXE1+blUqsLyosFOeKxNuXLsm930urH9aH39hTfyVano+j4JXpu1uwevQHvGnlclE
	 oSdyGbenNXonRIsSgKKovbN6GkqflMAxxmmyNF91I6M67HYR1tPqJxa5/9x6WFs/niKFu
	 dSbh7mWFUz7te5yjfEVuxMasgZdbu3kpdST7g8Lxqjd6gS4swMZp8Djocqi/w9SwFTbqg
	 1XHLiQIyUDgZHUARjPlz42HePLgG3uZbKuO0wybT5cMiS8JKf7PGn/pDMYzEAEjg7Edwe
	 yn3UswhuYknVL4jOSCZfDXnXsDvH76un7KMSzVX9KKPZp8YXLcHA3WjN9HkrEVWWyJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7a8qRsz;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE22B606A338
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE22B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7a8qRsz
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso5960225ad.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294566; x=1796899366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uMjdYHLifjHTrutwSwJOvpGMvTRY0UofBzMcqnnEzeQ=;
        b=E7a8qRszUmLXtuicTgohQfO3sMCGyb7myf10UfipCHknV6zQfA5ilJz0qGpdmnH3mw
         ReBc8w5z8PzyxDJseuJ72bvPye3vtuK+ue4vo9CsctArsaKCxwL5L7vN4c2oSUmhOkCx
         zhDOo80Rn5bi0lbDxiC+7WBSv4HgeM9u16qKmBfCdvTRyOQnJA6cfbIMVq2oJ4Hdfrap
         biQxcu3eKA1JZdDaDt1ooaBZsfy/Dxyl1iDYtfskbnyQlc/dcsS1iEyo3sZ/ns4D/u0t
         FFj/uI/oAhjq7QA6YR4jMDhenlrJwrOHntF7tedkGV0pv6JJ9LB6iybmjIJH0Z5QxByC
         FYmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294566; x=1796899366;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uMjdYHLifjHTrutwSwJOvpGMvTRY0UofBzMcqnnEzeQ=;
        b=TGsFPpaCIjLmxVO1Fl2C9Tk+yOLZkkx73Zc9xPjj2S7sUBtPKxSilA8FhpaEQ8nvki
         y+C69h9g9jEbVo1d915r0+hJ31yc05j3yUo18BsH29098YmG9jRCJvDoigfZQGAwy1Lx
         RhCSYeTHWT77bIvPZshbeXlxwtMVZHKcfEs351apSN0RBIGyPvliHfJ/vnRBibV16hbF
         fGb5RT2QCgWXoZ5BU2IbyE3dN9MGCsaQZ5t7rB0RL+2VWkAY7PN0g2JHT2D/tPJ3+fZ3
         1irvJhTO9Zrb5otWETBCWDVaE0EyXJ6J4P/3su56r7mcjgkSC2ZzH3IYhVTqLWcwl0SE
         5VVg==
X-Forwarded-Encrypted: i=1; AL+hErHNRaa01E1eaMnp8/U14y569qpK7QKCjQU6e3Ljf9SW3qfksTyun07ZEiZZMJGHB7VjLPBZUCA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uMTivoXOIO2cJGBWdXzJiYXlA7mFoACUi5Y+4qgQD+1ERcoGv
	KPF+kPJ/iUCr3NulPOt8BIVZFyVC630yEFC18psiQU1T+BclESv24zs=
X-Gm-Gg: AZFdTZcd3F4HvsgmX4daNeakRvjE0XYa98gCdyIyrLZJfV8GD8TKwQg17WnuweAxoSZ
	tXxjYaYRWSxObBLKycQKHgJ22DqcAqQdkKECRYC7MY0vzee0mo05jIhnkx5q+UhaeyS7U0Tl8J9
	e7hZHHTd/0J8GDVqOouQFglZZiXUgMeTGuxBZEfJv94gIKahjr/dqUnod4GbJMka2i5GxwmHni6
	v31aURGiFPYcfbYtGU66WHpbTkdqSIJBAg1nwY6XM57uOT+BQg7UcCmWEgUoS4EywLE/zFEziZV
	sg+3H29c0ucVnWzyX9FaTgBPTfNfq6/ifreW2SndKvDjIHmCMldfe8nF/dPDwO2bZAgwuS6cmAP
	V6iQk2dqV/6HfeQ7rvWFYfBBPb+IScc+GIeyFqVaF0qyojyAVg9I9ciY8UmMMsJnpdWVIdpFYBI
	/5Gd98fxoZYV1QUjMOaV7/g930vpNPED95eKzYx4akDbA2MTYDWYakm+tyUNH/MH+XZ171f7Dau
	/7sCP8Um64L+IwMATnlFtYx6LNmA66jEohmWajcx31oyx29u9VayUm6rh4DN8mv1/e/AlXtRS5z
	TQXQ+Y9ZnVckqb8MvJ6p5FRGuJ70z3dJBvh1AnekzeLZNjzILWBdoiWyQb0a9+mRHUPg
X-Received: by 2002:a17:902:f685:b0:2f1:3f2a:d2a8 with SMTP id d9443c01a7336-2f1970dbf05mr13669135ad.29.1796294565957;
        Thu, 03 Dec 2026 02:42:45 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1542d2db2sm60132705ad.36.2026.12.03.02.42.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 02:42:45 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] PCI: mt7621: Release port reset controls on probe failure
Date: Thu,  3 Dec 2026 18:42:38 +0800
Message-ID: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
X-Mailer: git-send-email 2.50.1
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

mt7621_pcie_parse_port() takes an exclusive reset control for each
root port and adds the port to pcie->ports. If a later port then fails
to parse, for instance because its PHY or reset GPIO returns
-EPROBE_DEFER, mt7621_pcie_probe() returns without putting the reset
controls of the ports already on the list. A failure of
mt7621_pcie_register_host() returns without putting them as well.

On the next probe attempt, of_reset_control_get_exclusive() for an
earlier port finds its reset control still acquired, warns and returns
-EBUSY. mt7621_pcie_parse_port() only treats -EPROBE_DEFER as fatal, so
probe continues with an error pointer as that port's reset control, and
the later assert and deassert calls warn and fail.

Jump to remove_resets in both cases, as the mt7621_pcie_enable_ports()
failure path already does.

Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on linux-next next-20261109 (630059a5a632).
Compile-tested: arm64, GCC 14.2.0, W=1, CONFIG_PCIE_MT7621=y, COMPILE_TEST=y; baseline and patched pcie-mt7621.o, no new warnings.
No hardware or runtime test was performed.
Hit when a later root port's PHY or reset GPIO defers (or its DT node is malformed) after an earlier port took its reset, or when pci_host_probe() fails.

Independent of Sreeraj S Kurup's "PCI: mt7621: Fix reset control leak on PHY initialization failure" (now in linux-next as db7c929526a3), which covers the mt7621_pcie_init_ports() path; this patch applies on top of it (checked against next-20261111).

 drivers/pci/controller/pcie-mt7621.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/pcie-mt7621.c b/drivers/pci/controller/pcie-mt7621.c
index 79f973f8a605..2e5f42cbefb0 100644
--- a/drivers/pci/controller/pcie-mt7621.c
+++ b/drivers/pci/controller/pcie-mt7621.c
@@ -495,7 +495,7 @@ static int mt7621_pcie_probe(struct platform_device *pdev)
 	err = mt7621_pcie_parse_dt(pcie);
 	if (err) {
 		dev_err(dev, "parsing DT failed\n");
-		return err;
+		goto remove_resets;
 	}
 
 	err = mt7621_pcie_init_ports(pcie);
@@ -510,7 +510,11 @@ static int mt7621_pcie_probe(struct platform_device *pdev)
 		goto remove_resets;
 	}
 
-	return mt7621_pcie_register_host(bridge);
+	err = mt7621_pcie_register_host(bridge);
+	if (err)
+		goto remove_resets;
+
+	return 0;
 
 remove_resets:
 	list_for_each_entry(port, &pcie->ports, list)

base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
