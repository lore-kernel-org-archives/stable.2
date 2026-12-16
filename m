Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405166;
	b=n3wOrUF9BYO/mfqxadcv9c81pFDl8i/PZR8E4O3paJGldLcXAng6DrcBKq2MzrnSetek
	 03hY/t/WE8e7PYH7RnJw8CDZUkMWdheYj3hGxJNNWQvJbf8YV6r0t2fs5LfXl85yRCfZ7
	 CaXi7cboOV2QzTyoAu3kia/nGXo7/IidImQ6+2KL768ltMMOiEntG6qzOxL+6pMB8nIZi
	 Sk5kqYBsZGaFz565ufAl3E6UxM6izHHuC1CQteG55zReorelHrFtNe5SUDEkVwTmeQ1Jt
	 t16V/K5qeVwrsYNfFM1zfCv76AUYx6Ht8My9YuSS/JIPiA4mcOMy3LqjhJRWulC7uLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ZreFAEaSXgRMUtHGjvlbeCOh3GJGkgtzAEQJtT8OLZs=;
	b=0uDmjK1A+rQIezud3XNygWjOIMLWFq2us2QtgGBCHJ6RVz3kdgwCuc3JLJXEg8h+QvQA
	 z2NNxu7nbsNU+0XLoMfnBrk0Azyz9oH0BXGJbNNijSCtWDsl7XrsMpPLzW8aEBHm+PbCR
	 sk40cCSarVmdfA3bOWiiaya7YNR86B/1DoT03vqmBjGL2LQEbT5MpfMN3j3KVYjGewr94
	 7saRYV44v7hWcS98wZkfUykXcdxo/lM8iMVPTFxM0LtzfVZN2cUiH88lCQ2gPlHPXlUTU
	 CAwr1NTHWp1/ROpRYhXLbWUuXYquQOkgQhdjrbvXYVmoQKkAgC36HlhyOAnvidaRJrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hd6mNFN7;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DF0606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25DF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hd6mNFN7
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b589050416so2130750c88.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405165; x=1798009965; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZreFAEaSXgRMUtHGjvlbeCOh3GJGkgtzAEQJtT8OLZs=;
        b=Hd6mNFN7TRwCijMsNSjo70UIUPo5kh/wj0RqvkIjNNulSGBBu/cv77+RpuEmELvuWv
         r8C4hSAgDHHzqmoh6+Rq2B047XDmprRsklX87kY5JfpEdI9+DSoC5uplRXhhxBJgJ/53
         Yph4qxYNa7Tu6VfCa8cpju23CGWvbwyIMjRAsfFwneGV6rfFErfjSBwNuZOO2aAwVJFZ
         ZZp/TmiPdz3BWM1AkJw60Y3VbIwJEaazF4Hc7cFCkRSPPc9XbGe4zD18Bk/XIg4Vq3yx
         7FX3Efq8nrKrXMVgh8odOC2sBgvlb/IWcvyKNQ0BAHJr7DLD4/cLaEqtWv7JcyrAS1dd
         bEww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405165; x=1798009965;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZreFAEaSXgRMUtHGjvlbeCOh3GJGkgtzAEQJtT8OLZs=;
        b=p87uS4VbxArAty0OsgdiatLz8AbC6Oi60X9MlQsADdfqHIjelO2i2rF/1GHI+hFDKU
         umX905JzOiKVy3hlpfcIXTSjc7Ya4+6XO3gbZvsrzSt+0+DyUa31sy7syNdZRA26LCe4
         Q8bOBnCVmyGXWd/mvRRIOEdXnJ/Vt8j5RpLkzLo2wWxhsKz5RSILiYs2tqdNYZ+JgoZG
         8NNePvOkFXoBDyteWHO67+S5MaUXE3e5NT5UxiFq9MikgY4Soxlbv4TPAhn38CBaSPn3
         A4B+Xfff7fRdiaLmV4deLrBewwAKAtyRXyESxGnc3w+lcnhfbBseQ9uqELvEA+FfDIWP
         khGw==
X-Forwarded-Encrypted: i=1; AL+hErGHKN+eiVloCbPk+QCwfoitZPlQJh6RoWXV9gnqGB4eiTW9NffhCGgnU2Yfh1AvcrWV0u4fQgM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqh5pgphjUk9jAPyBd6P17fqoysCJ+IUkM773+KELOSy4NBjoi
	cw7ebcXquVp9eESd/dB1HlEM3WmxNYxztU3Rja1rOFo7R9xWRZM6q4rh
X-Gm-Gg: AZFdTZczSbsHUKIH1j6MSGpBnqpZskk/b0gnz+DyFwSkW0Pw4abxVmVBHwQEx7KH1+9
	pgF0IQkPIe0g6yyetsmNoHuEYp66cINoO8R3lUxClhqpFjSO+ThlM9l3TXljSDT3BBgDjeclukR
	mlpriTnZ0N+XxhOAWvZdMYDXNhZH14dKkyI27ILym9rFekYI7R3QhMYtPtt2hXtkhHK63+Mkct3
	sw4M6cdE4q6W5lSbZuBwZZoy2uYzbtPYtDUhqAtCV3tl0dzCfBbSZiVWVqaAlrLrtUkQlTxr0oK
	Jy+O47Ixy8W/GpRYeJdcl+6DZNHaMKzqYrKt10o0EXEIpRhQGZmmxImQAv5MjuWpam4bksTI2yn
	WVgGaT3QgmmMoJAp2RQqiZUlZQrvbMkixhyuMZvrblb4+glCCNGMBT1iVV4sShxb4DzM0KAx/fc
	CcGOcreFnb+RS96+Xvp+YXXhYV7HbIR8+J42OpuldVJdqARo+i1jGv9zrpoXBKsqpDk6aL4vKcy
	aCYpwmAPhM4g03ZG5RSdjqpxIbNDKFIldvzSByUpgW71X8OxDcmVqc4hxgbvyIOsmHLKXZHHDUc
	uxh5aZzNjKsAj+DYbXadzxK1ZeN40tlhy3UrNa1RVBz31U9h6d9XkKWPqg44IivsSQ==
X-Received: by 2002:a05:7023:d21c:10b0:1b7:7fa4:6976 with SMTP id a92af1059eb24-1b8e1d60a40mr1435322c88.0.1797405165187;
        Tue, 15 Dec 2026 23:12:45 -0800 (PST)
Received: from guoguo-lecoo.lan ([2a09:bac5:55f0:1d0f::2e5:65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm9304470c88.11.2026.12.15.23.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:12:44 -0800 (PST)
From: Chuanhong Guo <gch981213@gmail.com>
Date: Wed, 16 Dec 2026 15:12:36 +0800
Subject: [PATCH] riscv: dts: sophgo: cv18xx: fix swapped core and bus
 clocks on mmc nodes
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-sophgo-dts-cv18xx-mmc-clocks-v1-1-61a82cafb181@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MSwqEMAwA0KuErA1Mu3CcXmWYRU2jBj+VRqQg3
 l2Yd4B3oUlRMQxwYZFTTfOGAVwDyFPcRiFNGAD9y7fOu5Ys79OYKR1GfLquVlpXJl4yz0YSY+I
 0+P796bAB3IsMWv/993ffD+TZgSZuAAAA
X-Change-ID: 20261216-sophgo-dts-cv18xx-mmc-clocks-eaadcdf2b798
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>
Cc: devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-riscv@lists.infradead.org, stable@vger.kernel.org, 
 Chuanhong Guo <gch981213@gmail.com>
X-Mailer: b4 0.14.3

In drivers/mmc/host/sdhci-of-dwcmshc.c, the "core" clock is used as the
SDHCI card base clock (pltfm_host->clk) to compute clock dividers, while
the "bus" clock is the AXI/AHB bus interface clock (priv->bus_clk), as
already done in sg2042.dtsi and sg2044.dtsi.

The sdhci0, sdhci1, and emmc nodes in cv180x.dtsi and cv181x.dtsi had
their "core" and "bus" clocks swapped, passing the 300 MHz AXI4 bus
clock as "core" and the actual card clock (CLK_SD0/CLK_SD1/CLK_EMMC,
which defaults to 100 MHz) as "bus". As a result, sdhci_set_clock()
calculated dividers against 300 MHz instead of 100 MHz, causing the real
card clock to run at one third of the requested frequency (e.g. 8.33 MHz
instead of 25 MHz).

Swap the clocks on sdhci0, sdhci1, and emmc so that "core" refers to
the card clock and "bus" refers to the AXI4 bus clock.

Fixes: 886776ca23f2 ("riscv: dts: sophgo: use real clock for sdhci")
Fixes: 06133f48a871 ("riscv: dts: sophgo: Add sdio configuration for Huashan Pi")
Fixes: b5cf65cc0fd0 ("riscv: dts: sophgo: Add emmc support for Huashan Pi")
Cc: stable@vger.kernel.org
Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
---
 arch/riscv/boot/dts/sophgo/cv180x.dtsi | 8 ++++----
 arch/riscv/boot/dts/sophgo/cv181x.dtsi | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/boot/dts/sophgo/cv180x.dtsi b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
index d2ec70fd515e..538bbacdf9a1 100644
--- a/arch/riscv/boot/dts/sophgo/cv180x.dtsi
+++ b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
@@ -400,8 +400,8 @@ sdhci0: mmc@4310000 {
 			compatible = "sophgo,cv1800b-dwcmshc";
 			reg = <0x4310000 0x1000>;
 			interrupts = <SOC_PERIPHERAL_IRQ(20) IRQ_TYPE_LEVEL_HIGH>;
-			clocks = <&clk CLK_AXI4_SD0>,
-				 <&clk CLK_SD0>;
+			clocks = <&clk CLK_SD0>,
+				 <&clk CLK_AXI4_SD0>;
 			clock-names = "core", "bus";
 			status = "disabled";
 		};
@@ -410,8 +410,8 @@ sdhci1: mmc@4320000 {
 			compatible = "sophgo,cv1800b-dwcmshc";
 			reg = <0x4320000 0x1000>;
 			interrupts = <SOC_PERIPHERAL_IRQ(22) IRQ_TYPE_LEVEL_HIGH>;
-			clocks = <&clk CLK_AXI4_SD1>,
-				 <&clk CLK_SD1>;
+			clocks = <&clk CLK_SD1>,
+				 <&clk CLK_AXI4_SD1>;
 			clock-names = "core", "bus";
 			status = "disabled";
 		};
diff --git a/arch/riscv/boot/dts/sophgo/cv181x.dtsi b/arch/riscv/boot/dts/sophgo/cv181x.dtsi
index bbdb30653e9a..f19e1fd08b19 100644
--- a/arch/riscv/boot/dts/sophgo/cv181x.dtsi
+++ b/arch/riscv/boot/dts/sophgo/cv181x.dtsi
@@ -12,8 +12,8 @@ emmc: mmc@4300000 {
 			compatible = "sophgo,cv1800b-dwcmshc";
 			reg = <0x4300000 0x1000>;
 			interrupts = <SOC_PERIPHERAL_IRQ(18) IRQ_TYPE_LEVEL_HIGH>;
-			clocks = <&clk CLK_AXI4_EMMC>,
-				 <&clk CLK_EMMC>;
+			clocks = <&clk CLK_EMMC>,
+				 <&clk CLK_AXI4_EMMC>;
 			clock-names = "core", "bus";
 			status = "disabled";
 		};

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-sophgo-dts-cv18xx-mmc-clocks-eaadcdf2b798

Best regards,
-- 
Chuanhong Guo <gch981213@gmail.com>

