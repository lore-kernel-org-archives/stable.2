Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796196640;
	b=a3cP99zM0mOXbF2z242laUdcsHCbbQ5pa3ojt68XDxQko47I6sbxsmGE13g8IvyJG1y/
	 uJBAW4UxEZ0px+lTLfnzaP6c2MkUXrKbNHna1dPwjOHFqgvpEPrMP+FuAZCcbW8mmdjNJ
	 OvsN2v86Rmy3kDXvquICSXapEHjvdFacj50o/OVinWgD7f0dLoqedopmo2d0GJLu1vrlr
	 M57oXr3Re9Drk4RXVqLBMutn1mBJSOXNiT91gBb8vllqGYaKL2391xTYyAUwSN6r3OvmL
	 mvOkTho+0JNowlC9KD3Yf1SlbL5lu9GR5LtErPA/UyurPaCBO6ykIOzkTbji5FkwiyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196640;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yR7aSyH0YA2C2AS+6Ys3lVjOBz4p9Dpu8+K2DZ+hWvQ=;
	b=DDFPk/gsmtss200JXQgUio0bAgPfT2rHm+yBkOTaBs+2hXTHcRiL3YF7vUL8QjxdWoT6
	 4hO33QYZlfRc7lzA3Q7oi0BmOgG3cEdt2XJExRmEa6THnIBHNHr+0b6jixQBfU6bQMB9I
	 VZV7WwkxShKWoEkJDoluRRAaYBcundx5/9AFm85iFksKWTMMnJ/8f6AHqU1oVTxRDC7Pu
	 88vKsTv+dTIBWGl4OfggZjEfRRB0xAaWfFKRdRDGoMcsdxyLTWu3JNo3iBlasf11bsUF9
	 2FUb1hKp88yY3YvizkwOI3i/T7IbaWvzY7SxTbSWtq3p83a+k6Z6cy6qpJVOCTEBOvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZidGnJiq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB25D606A323;
	Wed,  2 Dec 2026 07:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZidGnJiq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796196640;
	b=hygZ0Lrm+V25I9JATSulTOEJnijgcn4TPJx4WEBxaVBE3+FybV6PLcWeUDJyDIrOCy1p
	 OMSN7gDrG6Qrx4lcXYvB9N6cIXcVhk5rOSSSLNS95+mTCFBMViZvfSN8h/UwSE2pZsa/x
	 LUd7JbyfGfpyQaqdb4RnXGC1TJzIDhU41ahaCnpfOrmfcOAf/Hbi+tIxFx/aie8Iwflbd
	 Z+hgub0sQcfQMK3XT/C7wlKkEexa/zrHru/2dnH8tx07z6xwX+QvEU23rB2f9FzP/lf4q
	 cnq2BcluZiw6bw+7PDe/VaR7b0JolVTeaMRRgiC5z8i5F6oylndX0tzl8A+Q/SG42zw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796196640;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=yR7aSyH0YA2C2AS+6Ys3lVjOBz4p9Dpu8+K2DZ+hWvQ=;
	b=jaRsraUswjGCuLW1+0hLKIKmMiTRbv/XJcq3h4/5cR5mDVNcQRi/YVrQSc4JD2sCbhMm
	 b7BVJvKg1KNqd+gvl2CiYHRfwrFU9MATn/nHIPa4EXYTDQKEBJOdiNlcC1JNxEII1uKN1
	 hlR29coG4j8+rGuAxjg3vnPx2GsjdiI1V0z8gBE66sSNFqkUNScEDOdb780CFZXVptJSt
	 iGUhhKIxGe2jfRWI1AS0yNkZQPPSI0TeJSmyUNQz4e/6W2x8QmE0VmfoupQsEMzUBYU8K
	 eHgkdeIQKWumiZVwnwV/UiwIyUIkT/CXQJLSl/13S8NEM8C/kp30FwQ9iryG3CF9S7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E2C921F00893;
	Wed,  2 Dec 2026 07:30:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796196640;
	bh=yR7aSyH0YA2C2AS+6Ys3lVjOBz4p9Dpu8+K2DZ+hWvQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZidGnJiqA+VmWtoAZUYdlKdCLbdWx4UM8GORhvfj17UWj/74NrQkKVCXB4OXA00Xy
	 jT9eJnaLwVetqaF9zWegYiNsdaDVztNDVcHw7gy+0SyyFR61wgzzRcNn4HwBQH8STS
	 bUgIo0qCUPV3bYYrUANJjeFZipShxdMkuS9fZ4TGfkmrnp2JDj6S16j/+LNNRLIPuP
	 22gy2D+yQArzemk0uV1rxeGdIaOyLQqIO20QuHI5TBsCl9Un0tsufW+6raRlXUbAfe
	 RfdHr8m4Git4Om10T9ETiiH6a7KPq8inJEqq7/UQfdVtlK8QA46le4n5ZsOyAlpiwX
	 Njf8rYGLiVJXA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 40CE64F2D6;
	Wed,  2 Dec 2026 07:30:39 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 02 Dec 2026 07:30:37 +0000
Subject: [PATCH] arm64: dts: rockchip: Lower the SPI flash frequency on
 ROCK Pi 4A/B/C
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
Message-Id: <20261202-rp4-spi-10mhz-v1-1-1aaeeee61442@iav.lv>
X-B4-Tracking: v=1; b=H4sIABzJD2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKFbVGCiW1yQqWtokJtRpWtuYG6WbJFobGRmmaIE1FNQlJqWWQE2Lzq
 2thYA1NP5PF8AAAA=
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Stefan Nagy <stefan.nagy@ixypsilon.net>, Dragan Simic <dsimic@manjaro.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2878; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=mQfz5XksPxkM/3p5lYr4bYSQ+5uPH96rDXeoV4fJAIU=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNn8J+XOGp3YuHFj8EOreqYLh+42+qo73XA1DFNVuR55i
 +2K/eq6jlIWBjEuBlkxRZYJhzRuZSy5+tffw/wBzBxWJpAhDFycAjCRH80M/1Sb3//fE7/s0LYY
 tmMhanFnso4cXGU7vVo1Ore7Jfqk6XxGhrZgTd1bZ28ULfNIP3238fzxnpYUDtXzrLt/fDzXKLZ
 9FgcA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

On a ROCK Pi 4A (XTX XT25F32B flash) running v7.4-rc3, reads from the
SPI NOR flash come back corrupted from 16.5 MHz up. With clk_spi1 at
198 MHz, three reads at each of 9.9, 12.4 and 14.1 MHz match a 4 MiB
test image written at 9.9 MHz byte for byte; at 16.5 MHz every read
differs from it in 90k to 450k bytes, and at 24.75 and 33 MHz the JEDEC
ID reads as ff, so the flash is not probed. spi-rockchip caps the bus
clock at 50 MHz and divides clk_spi1 by an even number, so the 108 MHz
now in the device tree becomes 49.5 MHz. Raising the drive strength of
the SPI pins to 12 mA, or setting rx-sample-delay-ns on the controller
(5 to 45 ns), does not make 16.5 MHz reliable.

A Helios64, with the same SoC and SPI1 pins, reads its W25Q128 cleanly
at 24.75 MHz, so the limit is not in the SoC or the driver.

Go back to 10 MHz, the value used before the commit in Fixes. Tested on
ROCK Pi 4A; 4B and 4C return to the same earlier value.

Fixes: fa16d7a820e4 ("arm64: dts: rockchip: Increase maximum frequency of SPI flash for ROCK Pi 4A/B/C")
Cc: stable@vger.kernel.org
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4a.dts | 2 +-
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4b.dts | 2 +-
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4c.dts | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4a.dts b/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4a.dts
index 32d6bce5e3d4..f2530339593c 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4a.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4a.dts
@@ -19,6 +19,6 @@ &spi1 {
 	flash@0 {
 		compatible = "jedec,spi-nor";
 		reg = <0>;
-		spi-max-frequency = <108000000>;
+		spi-max-frequency = <10000000>;
 	};
 };
diff --git a/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4b.dts b/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4b.dts
index 55285c7c6e54..672ff0b1eb6c 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4b.dts
@@ -37,7 +37,7 @@ &spi1 {
 	flash@0 {
 		compatible = "jedec,spi-nor";
 		reg = <0>;
-		spi-max-frequency = <108000000>;
+		spi-max-frequency = <10000000>;
 	};
 };
 
diff --git a/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4c.dts b/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4c.dts
index 5dc5505b58e2..12d4a4d95783 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4c.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4c.dts
@@ -49,7 +49,7 @@ &spi1 {
 	flash@0 {
 		compatible = "jedec,spi-nor";
 		reg = <0>;
-		spi-max-frequency = <108000000>;
+		spi-max-frequency = <10000000>;
 	};
 };
 

---
base-commit: 3e016cc87fb9ff7b4174f9338cbd31314428c1a7
change-id: 20261202-rp4-spi-10mhz-7076c8a3269d

Best regards,
-- 
Igor Velkov <iav@iav.lv>


