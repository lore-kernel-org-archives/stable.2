Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248175;
	b=Phxjl98x/sV7RYI/nF19IzNgNDUEl+OM+2OHJnepaXbex/zJs0KdhQmBorQi076qLqlk
	 63L69+SbOjkgucWqrt5d/CnFBnNwuTAyUqN7NJu7rwmZx+1jgZmtcCfz+fLmQq/BKQ6Oi
	 We4AqYO41p3RLXSmkY0fus8kO6RNkSo629zIV6CdPVmOF3+8ZKUFwze9pliPIBgdsjTVK
	 50K6WdKaSUhH88wOssf+pmtgVnKWZdcUmefmSdoCoEaPOEqLV7DbidNFheFydvCPyPtmK
	 pobtJ82dbKRSNNeddCW4ENQJVa4vifPWNCbGWM9biLK4D1LctspfWCdOdRydCClaXxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248175;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JO7+qHwnwDw2P5MSOPwBG1k2Qrc8LUJB5yVGqMGJXc0=;
	b=gck9aNtKSzKyq55mmGgNUsH/XmsucOvifbKYsVqeThHZHeKG406wGaRnXgbRoK7oiaCa
	 oe3kfWwjj/w9EFuspEI2LSHZ1kzwxoVi8j3I4uSRdmAIdnMBtf4tEbDTbQ26bGKldA4pk
	 VfIZX4pFicmvVt03o8KHwlLQ365rBPUSPxORhT8OoLH/3L21H07dULoKUx0f5fk0Uc2YL
	 TAZu3U7X18bYZOiblcrNS7msEtbfYA4rhLk3N4c0T6/PMEgQ+cF+JkEsnqFB1F3rGWRhN
	 mYvZ6KXdyd9CuZZCpO8DUnEN5eVKiCM6Ot3TDcWRq+SrNIRPFYqNXqVhk9OyJs+YmaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmaE1CaQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD05D606A68C;
	Mon, 14 Dec 2026 11:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmaE1CaQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 032531F00936;
	Mon, 14 Dec 2026 11:36:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248175;
	bh=JO7+qHwnwDw2P5MSOPwBG1k2Qrc8LUJB5yVGqMGJXc0=;
	h=From:To:Cc:Subject:Date;
	b=TmaE1CaQZAL3NVV9IDCH2NvLnCYZBvH3FJgByC8xktWMtX4j1c1t1v3A4cEdyx1Xk
	 NaoeuuNPxFQNWzISg3Kf+B3XERUhe96bdM5iqS9OGudoUDatjLyX+roQBx+LV1o1TA
	 m8qW2y0n/opIRE+bL8hEKil54FR7K1vairXJs4lkxhysQJrHw7yxVYXS7nHolGDg3O
	 HKiVVb8xzK04GRdUxaERVV/io9Z1lcIBiWC40mIQeR4tJhUUMCT7WIwBeKa+4RfBw8
	 3o4nEbHbQKXAkfQfltfub36svV2F/fw2BlTwd0BuFdlw1GgD2pqr40iXnyTfrOIWPQ
	 GzfWEiz0AAX6Q==
From: Imre Kaloz <kaloz@kernel.org>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-mips@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: dwc3: dwc3-octeon: fix port power GPIO output select field
Date: Mon, 14 Dec 2026 12:36:10 +0100
Message-ID: <20261214113611.15066-1-kaloz@kernel.org>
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

The port power GPIO is routed to the USB port power signal by
GPIO_BIT_CFG[OUTPUT_SEL], bits 20:16. The cvmx_gpio_bit_cfgx union
places output_sel at bits 21:17, so the driver programs the wrong
field. On a CN70xx board the GPIO stays low, VBUS never turns on and
no device is ever detected on the port.

Program the field through an explicit mask instead.

Fixes: 93e502b3c2d4 ("MIPS: OCTEON: Platform support for OCTEON III USB controller")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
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

base-commit: 31c91301ab1b102861bc7e7ee422d88fa246b483
-- 
2.47.3

