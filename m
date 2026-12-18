Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589292;
	b=QABWR2XkRi5hMSULnOqDaDETnlEYun31+qiZc+JLq4Sz/hZJm53iUSHfrKejB/W2zXzS
	 OSUvp0PS57IK022YvZz6FmzQqiEbx34BJKuVaqRBaXKIVT2m4zy3V/RyEKryIzTDGlx+Y
	 2dVKx5/eCdtPEFSXJWZaMy0e+WENni5TFOSiAqCLK/jZ90nMVSh9CYMhoANHO8/bSe+CT
	 WfSjZhTvrgs3kedllJG5b4iraCZJJyZ/1iFX9JMAK8j/ZHLvNpsigZRVq50uwlOAfY4Th
	 AoVfWhIMTgXaHHiwAZsG4G+WlUgHnwk8ThLcjjIF82UOU32QXOXgwMFnpaqzF4UOiRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=2YIrjghQLA/rbVExE03EqLL/pR45XPgromt/ZM/vDVc=;
	b=PYpMN8LUw0XtmApZr5dtm1Nk4GlWdL/it3ruF4fXvSDB9Cd9HnFcLBsf/u6A8FD14Q4S
	 CrbbVYU1grsWkFOFK5cb8LpZV/MrcZdmIGHmz6qqrqP86/bp4ItqDlLANW+TTkle7GZ3Z
	 JjPwHMuZOMnD0cvau4xQsi4R1NxL1hDlBRIzs+7ePel2I0i7nHEfoBEedDSf2ivnrM5NI
	 4EonInJuCKM+z9gqKh3dFQga/zBxluQ37U8g+vT7oxKsxsCMnzKqu9Nlk0XhDkZ0sJYAn
	 b3913fmIJY41NkWTPZFWK5Fs7HgzzWAFYcWlU+XSOYV0eXmpoBrNb3UxJnBCie0eeqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t2HccLXz;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CE4606A33D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CE4606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t2HccLXz
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55ae474103so241161266b.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 02:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589291; x=1798194091; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2YIrjghQLA/rbVExE03EqLL/pR45XPgromt/ZM/vDVc=;
        b=t2HccLXzIi2jThMZMFSMeXRTzokY7GxbLXzCKGWpGxQbl+QmpmBpmU6c67f0kETbGS
         MvfpDHGG/PUbo73AxkboJX3UR6Ga+p9l989RPe6YEEF0O4QM2tXH5mVY6t3fxmfi6h7P
         t5JbcMDLtS/u9j0YrlIW1yj0iAVXSpb2ehoZ3OS0sdS/YurwmiTYmHxV08BkLiv4TMZS
         ocYNtel5hQDww06M/PDyBCaFA8ayFMT4hErLyHxvQDBJJ5QLt3P03Lfq4geEGV/PFPM3
         /c/u69ArC4He4gmyQ4MRCxv9G/aUJdfNKu8EFt36S5jtSouaw3MzFQ0VF/TZjPBBVX2e
         GBJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589291; x=1798194091;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2YIrjghQLA/rbVExE03EqLL/pR45XPgromt/ZM/vDVc=;
        b=nq+dQmnSRVVYatvTnjeye5LPZJKLhtsnRVkp+Mwxw9Nv6oH6Bv253FKs/9uLgjgVU0
         3As73CfemtUjZTza/f5vaagkRH/Y83awoKpJ9KWy87OccU3LfN6NeD7wwqWSV5iPMWGg
         y17bY0TpDA5uy+XkmrrDOCKCIHMNcawbxViKy/YOTtkraFt/z46x+3GuoUSpRe86y8u2
         wStpNT7/b/H20VtQSwb8n5Jo/i8Qpf/dHkbtyRAae5wqEe1en+D0UCraQRcyx0H1Fzu5
         qoTCN/Jiu9SgHQ9zsa9J+1BY0/Jd3HLEuFC/fC9qJxlfxd/sK7TrPBQhUqtfd8GBbM+O
         N5eQ==
X-Forwarded-Encrypted: i=1; AL+hErF+osWFg96GZlJmoMicS0DOZ8ExfE9VXP+jhlP8IFS+83eX0upwUyHjr4T0MS72R8TXA3a3cno=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYhd4H8Kqn1dakMtr4k6MmfdkyFpiu1rCppkzTNrAwSTyFK/sr
	3XQwVtAaykkB1AolWDAaA1dbjD0++0nu99TdNOc3qM6k9W+ou/Tt1dhsKICORIahlVI=
X-Gm-Gg: AZFdTZcaQGW+2oW8jv7ylWa6563VkwxbGhuQ8FjLLQzRaoq0iKBYvqxDCbMTb8cwVRH
	UKFwSrhT7SOubNlZVm0gTOnxY4wIZ+dw65v/lXjpKFsBiXWHoXWh2ft4Kbzl30Cp+5YZZr84zqC
	09U+oyi2qK1gZ8Wye/WaKQLxzp2NDPmVjWTuCeQYY2rfab8rnccHMr8raXyvKeL09JMnvFP9ZQF
	yC1z9nkLyKbNXnFZq2O+UmMM+VAbRc4i33EhY2FBEnZ+th0flAgTC8ZC7QS8HgXdMU/DwVThs8i
	OZljz7kEmHQE5VnmcwaQ5COs6HZX8MOlIt054R76AuTf7wZ9ykC58ZV1Kmeig77gniukbqRtsE8
	wVBeMapQKmyXPuTULztxdha9fIqfltkKyAT+fD7l/BIteNOQtkXf54SvEDYXemLC5ciO/PeOVzW
	dTmS72rNupsXs8S8h2Jujg3+Kfnh2oERRLPzjidaYOMZnDaRAlxIFrXsQPjpx9d4Gz+CrXK4ImC
	O/LNym4dES1L3GkbghnzHeRj5AQBaKG442EOeF/zbCscHfjYt5dZnb/LYk1KtfO+iDM/tRt8mvP
	FSoViR0PHjN4MTWJExQv8BGupJvIz5xWmddC8ZNNnACX7veHvsizlA6KcoE7Ule4zT6SYDwGSbK
	wd4tNJIO91v40iWRB52eCXBp5MRssjav1LVlrM56C
X-Received: by 2002:a17:907:3c8f:b0:c56:77b4:8893 with SMTP id a640c23a62f3a-c56a35c455bmr343525366b.23.1797589290841;
        Fri, 18 Dec 2026 02:21:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4d93sm252592066b.48.2026.12.18.02.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:21:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:21:29 +0000
Subject: [PATCH v3] phy: phy-google-usb: reset USB3 PHY before init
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-lga-usbphy-init-v3-1-62e0ba556116@linaro.org>
X-B4-Tracking: v=1; b=H4sIACgJJWsC/3XNwQqDMAyA4VeRntdhoit2p73H2KFqqgGp0royE
 d991csYbOT0B/JlFYE8UxDXbBWeIgceXYrilImmN64jyW1qgTkqANBy6Ix8hnrqF8mOZ2kUllW
 hyFpUIl1Nniy/DvH+SN1zmEe/HA8i7Nv/VgSZpqWSclI1aLgN7Iwfz6PvxI5F/ACY/wAwAagvt
 qp1Y6CgL2DbtjfVkHx18AAAAA==
X-Change-ID: 20261119-lga-usbphy-init-a624836eff26
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

google_usb3_phy_init() assumes that the PHY is in reset and that the
Type-C Assist (TCA) block is in its power-on state. Neither is the
case when the driver probes for the first time on Pixel 10, where the
boot loader has used USB before: the PHY is out of reset and
operational (lane0 phystatus is low right away, whereas it takes about
12ms for a PHY that really was in reset), and the TCA has been
switched to USB already (TCA_TCPC reads 0x1).

When the PHY is initialised in that state, the soft reset of the DWC3
controller hangs in about one out of four boots on blazer (Pixel 10
Pro, 12 of 50 boots), with DCTL.CSFTRST still set seconds later:

    dwc3-google c400000.usb: DWC3 controller soft reset failed.
    dwc3-google c400000.usb: error -ETIMEDOUT: failed to initialize core

In addition, google_usb3_phy_power_on() waits for the TCA to report
that the transition to 'no connection' has completed. The TCA starts
that transition by itself after a power-on reset (TCA_TCPC resets to a
request for it). Without a power-on reset there is no such transition,
and the wait only succeeds as long as the event is still pending from
earlier. Just asserting the PHY resets before initialising the PHY is
therefore not enough: the event was gone in 8 of 32 boots then, and
powering on the PHY failed with "PoR->NC transition timeout".

So, before initialising the PHY:
* assert its resets and drop the reference clock request, which is the
  state google_usb3_phy_exit() leaves the PHY in
* clear the TCA's events and request the transition to 'no
  connection', so that google_usb3_phy_power_on() waits for a
  transition that this initialisation has caused

The resets are kept asserted for 1ms. That is the duration that has
been tested, not a documented requirement.

With this, USB came up in 20 of 20 boots on blazer, and in 25 of 25
re-probes of the controller (unbind and bind of dwc3-google).

Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: RD Babiera <rdbabiera@google.com>
Tested-by: RD Babiera <rdbabiera@google.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v3:
- add Cc: stable@vger.kernel.org because it will likely miss v7.4
- no code changes
- Link to v2: https://lore.kernel.org/r/20261209-lga-usbphy-init-v2-1-295f8b9ca13e@linaro.org

Changes in v2:
- rebase onto next-20261208
- collect tags
- Link to v1: https://lore.kernel.org/r/20261119-lga-usbphy-init-v1-1-1de4e0e6b191@linaro.org
---
 drivers/phy/phy-google-usb.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 2acdb2b0e534..4d70b2f1cfe3 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -8,6 +8,7 @@
 #include <linux/bitfield.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
@@ -366,6 +367,25 @@ static int google_usb3_phy_init(struct phy *_phy)
 		return 0;
 	}
 
+	/*
+	 * The PHY might be running already, e.g. because the boot loader has
+	 * used USB. Start from the state google_usb3_phy_exit() leaves it in.
+	 */
+	ret = reset_control_bulk_assert(inst->num_rsts, inst->rsts);
+	if (ret)
+		return ret;
+	set_pmgt_ref_clk_req_n(gphy, false);
+	usleep_range(1000, 2000);
+
+	/*
+	 * Request the transition to 'no connection' the TCA does by itself
+	 * after a power-on reset, and clear the events of what happened
+	 * before: google_usb3_phy_power_on() waits for it to complete.
+	 */
+	reg = readl(gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
+	writel(reg, gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
+	writel(TCA_TCPC_VALID, gphy->usb3_tca_base + TCA_TCPC_OFFSET);
+
 	reg = readl(gphy->usb3_tca_base + TCA_CTRLSYNCMODE_CFG1_OFFSET);
 	reg &= ~TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL;
 	reg |= FIELD_PREP(TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL,

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261119-lga-usbphy-init-a624836eff26

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

