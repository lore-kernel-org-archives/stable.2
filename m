Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747142;
	b=soYgSJW2afTlU658/eCsBpJ8Slg5Rv/ddfxcYNqlnBoIlMIKzUcWfNgmBIj+xdEOpeqE
	 +cV1iVx0klVUknpKB38Zq5PeX9IZVbheZy7EBfqVXt9/+KXAvtuCXZ3V+//+whULBHzI+
	 OGCb/6tBaqOCPG/uMGDoE5JYBsSSh5xqECDqNba+pakJp48P9XcnyCbZwTq+c4IpJv/Di
	 4C5cBQ1rwyZsLSbix5pmaSPp58u8PH6MJu30tiUANGPOOw6ciK2KBIUqai/sZXTPvCvYW
	 8FdyPqPHU86YQnOZABolgCUctX8uly8DUiZOAUvKWMDrdBI+tY2O6LpdF+z8kE8+RrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747142;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gbrU8gkQDqjYNj5pkZkGn4LnPEdnDMXy0mwhyA09jpo=;
	b=Rbzk4Y7Ur8jkkB7yTAsBidTCifd8eemrjz8a/cmattptaBNTeDxiAUZNs7SscCgg2F5I
	 S4Xf845RNp8jUjC6znPthqMjWUp65x3CWmX/CmiXNPArJVry2PXFKPQda9ZDykGaf3NJX
	 di56uuYAqHhUQkyQrPSz+hhLa3WjGe94OnwXxi08rQXoMw3C9M0mtdjZ53rHc3CWhTZPH
	 FI9wX90uGcLCJSEs5XSQSjiYS5TE5/PmQxmTWqtTVmnKmmonExHTdlDnWnS+woHqTa5uH
	 S5YEuoqLKJS+W2HBMCZpXb5UxGZHIAu1MHPCEMZvN7sTW8DMkTEMkgRODMdErTpE4uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=XIL9EGi+;
	arc=none smtp.remote-ip=115.124.28.122
Received: from out28-122.mail.aliyun.com (out28-122.mail.aliyun.com [115.124.28.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2146606A6B2;
	Sun, 20 Dec 2026 06:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2146606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=XIL9EGi+
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797747139; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=gbrU8gkQDqjYNj5pkZkGn4LnPEdnDMXy0mwhyA09jpo=;
	b=XIL9EGi+mlp9OeGMQnvV4i4CQfpQG7rqJYulp/rHIVcja+WsSxLGHD4Q0pwsYldmhQqAXDtfWUj6MXh64ZgvZRcIiirk1SDiTwEfHOEhKpKvkAOjknU45XtQNS1/y7vL7PpQq2wfCjFoh6NoY2yO3brIhsq7jIpKpR8J95mLKoE=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07790531|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.000513883-0.000157478-0.999329;FP=4358329902775037870|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kRxvJRk_1797747137;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRxvJRk_1797747137 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 14:12:18 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Justin Chen <justin.chen@broadcom.com>,
	Al Cooper <alcooperx@gmail.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] phy: broadcom: brcm-usb: reject phandle arguments without a phy type
Date: Sun, 20 Dec 2026 14:12:17 +0800
Message-ID: <20261220061217.1720847-1-liuc63@xiaopeng.com>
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

brcm_usb_phy_xlate() switches on args->args[0] without checking that the
consumer passed an argument at all.  When the PHY provider node declares
"#phy-cells = <0>", of_parse_phandle_with_args() succeeds with
args_count == 0 and never writes args[], so the switch tests an
uninitialized stack value from _of_phy_get().  Depending on that value
the caller may get the USB2 PHY, the USB3 PHY or -ENODEV, instead of a
clean error for the invalid binding.

Reject the phandle before looking at the argument.

Fixes: 49859e55e364 ("phy: usb: phy-brcm-usb: Add Broadcom STB USB phy driver")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/phy/broadcom/phy-brcm-usb.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/phy/broadcom/phy-brcm-usb.c b/drivers/phy/broadcom/phy-brcm-usb.c
index 59d756a10d6c..665d301b2aa2 100644
--- a/drivers/phy/broadcom/phy-brcm-usb.c
+++ b/drivers/phy/broadcom/phy-brcm-usb.c
@@ -183,6 +183,9 @@ static struct phy *brcm_usb_phy_xlate(struct device *dev,
 	 * values 0 and 1 are for backward compatibility with
 	 * device tree nodes from older bootloaders.
 	 */
+	if (args->args_count < 1)
+		return ERR_PTR(-EINVAL);
+
 	switch (args->args[0]) {
 	case 0:
 	case PHY_TYPE_USB2:
-- 
2.50.1

