Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673889;
	b=P1yFb78c3j7HYi/z5wzlacBuM152iIgjDodrBgz0mWOMEp3UDDYudhc7Blv7rpvzrXd3
	 /Nhp2Z5YIkTdhlUinYWoRKVd1XwAiKo9a37BqHGTukmKGmAvR/bPL5dEeryRwiwN1y01s
	 91PJ0FYv9Vhp0LeYG3DjLHR77kQ9KzfKqAI6CjeVnBo2mB0jGV57QABefLL1P+kpxZzU1
	 M+ky6m6HUbUM3SQwrNkFtJv/EVWz0M00Q3D2bUPcX7BYoRaEfamggGBWd/YkM0SgPJjaW
	 2aBBjetfIw2iydkMkkxcRLgba/pkVmV/KVMO4DIPKUKspCVofCCS75coVgOAF7OLCZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673889;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bcpkx1UYl9Z15EhfZUMBZn3t+nlW17qpOusMmp3OCYE=;
	b=gMKQHVxKp22Yvu3ntjo1Ff9/RbyJXoxLzfd8ppk4K5JLGSJ7IYrx8KfUwGnYCiEQjR6u
	 r0SQH0uTrZxNZS7CHsc8K+f08Tnim9M+te5CA2IquyBA+br6nlDHEm8DJvMmM7GKFUGni
	 3H4ZB5VP7WAprW3TlpFTFLDYhiTruyK4BDfiJGmkVMLrvOgQhZxCf8w9Gigjf8HTZKiG3
	 nP8R46UXLnmqXtxMs/tAYNQjmUsGf+SEz5XgZF+8xOA5LMG5CbWKm24UdEPGRszMaBAmK
	 QHxPKjUcYuIAK9rMKbS/XHHl51ljV8BdYPNYltXRpRgDmQokEYM7ofqJB8wOsFCHEAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CexQx01g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91862606A32F;
	Sat, 19 Dec 2026 09:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CexQx01g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2D121F000D9;
	Sat, 19 Dec 2026 09:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673889;
	bh=Bcpkx1UYl9Z15EhfZUMBZn3t+nlW17qpOusMmp3OCYE=;
	h=From:To:Cc:Subject:Date;
	b=CexQx01gME+NLBe10C33H/6YnhtvYolojaTxyAMR8xGznHbdzR+DPioyTvipUOJ0o
	 x0NpDDYSlGE2aLDRTRCsekU8PCvQlE/CRn2XuYZNfnoRgrMuJ7TMBOkDCngg9cVNGN
	 50ANv7OCt3eGDJ3X2LUEYe+rc8PVFuqZBUtPPfLp9goJ6bHKRlzxoIG2s7TVmJtmVm
	 bLICNala24BG5kw+jd0G/dZGOAphfjSMthZY5tv8eS68aZDqmNynXVvJWNVSvq4SdH
	 wtyDwx1NxjifDO5JQKdmaboyjQPSdVVw2t+9Pq0FHjpURhO1Dbp3d0BDE+N7y7JuoT
	 T6aYXQBoQVQFg==
From: Imre Kaloz <kaloz@kernel.org>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-mips@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: dwc3: dwc3-octeon: fix port power GPIO output select field
Date: Sat, 19 Dec 2026 10:51:25 +0100
Message-ID: <20261219095125.10134-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

GPIO_BIT_CFG[OUTPUT_SEL] routes the GPIO to the USB port power signal.
On OCTEON III it is bits 20:16, with bits 15:12 reserved. The
cvmx_gpio_bit_cfgx union carries the CN6xxx layout (CLK_SEL 13:12,
CLK_GEN 14, SYNCE_SEL 16:15) with output_sel added above it at 21:17,
so the driver programs the wrong field. On a CN70xx board VBUS never
turns on.

Program the field through an explicit mask instead.

Fixes: 93e502b3c2d4 ("MIPS: OCTEON: Platform support for OCTEON III USB controller")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
Changes in v2:
- Give the GPIO_BIT_CFG layout on OCTEON III in the commit message.

v1: https://lore.kernel.org/all/20261214113611.15066-1-kaloz@kernel.org/

 drivers/usb/dwc3/dwc3-octeon.c | 37 ++++++++++++++++++++++------------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/drivers/usb/dwc3/dwc3-octeon.c b/drivers/usb/dwc3/dwc3-octeon.c
index 0c221429f94e..6d5aa0c38818 100644
--- a/drivers/usb/dwc3/dwc3-octeon.c
+++ b/drivers/usb/dwc3/dwc3-octeon.c
@@ -187,6 +187,14 @@
 #define USBDRD_UCTL_ECC				0xf0
 #define USBDRD_UCTL_SPARE1			0xf8
 
+/*
+ * GPIO Bit Configuration Registers
+ */
+/* Output select */
+# define GPIO_BIT_CFG_OUTPUT_SEL		GENMASK_ULL(20, 16)
+/* Output enable */
+# define GPIO_BIT_CFG_TX_OE			BIT_ULL(0)
+
 struct dwc3_octeon {
 	struct device *dev;
 	void __iomem *base;
@@ -208,25 +216,28 @@ static inline void dwc3_octeon_writeq(void __iomem *base, uint64_t val)
 
 static void dwc3_octeon_config_gpio(int index, int gpio)
 {
-	union cvmx_gpio_bit_cfgx gpio_bit;
+	u64 gpio_bit;
 
 	if ((OCTEON_IS_MODEL(OCTEON_CN73XX) ||
 	    OCTEON_IS_MODEL(OCTEON_CNF75XX))
 	    && gpio <= 31) {
-		gpio_bit.u64 = cvmx_read_csr(CVMX_GPIO_BIT_CFGX(gpio));
-		gpio_bit.s.tx_oe = 1;
-		gpio_bit.s.output_sel = (index == 0 ? 0x14 : 0x15);
-		cvmx_write_csr(CVMX_GPIO_BIT_CFGX(gpio), gpio_bit.u64);
+		gpio_bit = cvmx_read_csr(CVMX_GPIO_BIT_CFGX(gpio));
+		gpio_bit |= GPIO_BIT_CFG_TX_OE;
+		FIELD_MODIFY(GPIO_BIT_CFG_OUTPUT_SEL, &gpio_bit,
+			     index == 0 ? 0x14 : 0x15);
+		cvmx_write_csr(CVMX_GPIO_BIT_CFGX(gpio), gpio_bit);
 	} else if (gpio <= 15) {
-		gpio_bit.u64 = cvmx_read_csr(CVMX_GPIO_BIT_CFGX(gpio));
-		gpio_bit.s.tx_oe = 1;
-		gpio_bit.s.output_sel = (index == 0 ? 0x14 : 0x19);
-		cvmx_write_csr(CVMX_GPIO_BIT_CFGX(gpio), gpio_bit.u64);
+		gpio_bit = cvmx_read_csr(CVMX_GPIO_BIT_CFGX(gpio));
+		gpio_bit |= GPIO_BIT_CFG_TX_OE;
+		FIELD_MODIFY(GPIO_BIT_CFG_OUTPUT_SEL, &gpio_bit,
+			     index == 0 ? 0x14 : 0x19);
+		cvmx_write_csr(CVMX_GPIO_BIT_CFGX(gpio), gpio_bit);
 	} else {
-		gpio_bit.u64 = cvmx_read_csr(CVMX_GPIO_XBIT_CFGX(gpio));
-		gpio_bit.s.tx_oe = 1;
-		gpio_bit.s.output_sel = (index == 0 ? 0x14 : 0x19);
-		cvmx_write_csr(CVMX_GPIO_XBIT_CFGX(gpio), gpio_bit.u64);
+		gpio_bit = cvmx_read_csr(CVMX_GPIO_XBIT_CFGX(gpio));
+		gpio_bit |= GPIO_BIT_CFG_TX_OE;
+		FIELD_MODIFY(GPIO_BIT_CFG_OUTPUT_SEL, &gpio_bit,
+			     index == 0 ? 0x14 : 0x19);
+		cvmx_write_csr(CVMX_GPIO_XBIT_CFGX(gpio), gpio_bit);
 	}
 }
 #else

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.47.3

