Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560659;
	b=g2qq7Cn2vpCPrqz4HJF83CyXlH3ION7dUlQ2m352UxvNXgMc2ZC0998Rs2t+68BJXwdA
	 x/Mno18LI9UdpFF+1rLaiUmIE/z/beKcZtfclucavyThPq97pVhou2615cLzVlIzs29Yc
	 a96pKCfjGz1104Q9PeMCQEKtxRuZpUNlbMdJVTqotjV+gfx4R3nXWBfHRfj4oLF3tV4pd
	 Ce64JKzDuzBDq6NWCSiyxFmfWPi5onAO5Eo//hNjbml0+/IEuf1w7onA9AT4EhnlIFDMu
	 fPZDyhE/i9cxLv2Jl0wXhqZxsa6T+Oi7oEYFzTdR19ZgSvggvDQdEZI84VfdST5yLhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560659;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6axvKYK8wkQdOPvLJKz6PA+xbhjJuGkKKIAoTyeY/iU=;
	b=qJrOMgG5vxy+VZeimamfDTvHhsiZ5bOmfso4EoQec2GJZQcVlTttmp2aWF//sEAzuTWb
	 mA07yQec91koL2osfmNadpEAn2xpjSLU9ouXO6Xi+vY+ghJcx82LPd/DOL0YiuwCBzvFi
	 HW2xN7R52KMQAEji14aNgRFuITEDH9H5T0QNaIPegdDacfFcgMqmLiqrNIUDkJKRumEqh
	 WZDqmRQkVMIAEMIz/ESIk5UsaUtxh5snH3P4+gDp8KoUZ1mhF/owYZBOrXHZ90f7KBntF
	 NzPgrZZGQjMNggrxZs37zxbGPHzX0iD0yJPaLWDpEREZ59MINGWPyl8Jukj7xzT6geA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=PFcCvhXW;
	arc=none smtp.remote-ip=115.124.28.50
Received: from out28-50.mail.aliyun.com (out28-50.mail.aliyun.com [115.124.28.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3EE60A2617;
	Fri, 18 Dec 2026 02:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3EE60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=PFcCvhXW
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797560650; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=6axvKYK8wkQdOPvLJKz6PA+xbhjJuGkKKIAoTyeY/iU=;
	b=PFcCvhXWSB1eSIZ7PET16j43RSo10vYAYeC3kkXp7LyiaQXnt8pnCSn5o7jUHbhYpo4QXcHoNUx/fJmutfi4VDYW8kQMr7fmfywZw7TcZV1ZxMunNMb0mXkYqx8gOqEgK0u/SlzzLTAzuREEZ2kmQp3+NH8FXk943labwlCC9Bc=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07948492|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0242083-0.00816166-0.96763;FP=2547335715006406278|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034184;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kQZqvPF_1797560649;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kQZqvPF_1797560649 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:24:09 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] pinctrl: qcom-spmi-gpio: bound the bias lookup of the debug output
Date: Fri, 18 Dec 2026 10:24:08 +0800
Message-ID: <20261218022408.137034-1-guozh23@xiaopeng.com>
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

pmic_gpio_config_dbg_show() prints the bias of a pad from a table:

    pad->pullup = val >> PMIC_GPIO_REG_PULL_SHIFT;
    ...
    seq_printf(s, " %-27s", biases[pad->pullup]);

The pull field of the register is three bits wide, so the value read back
from the PMIC can describe a bias the driver does not program, while the
table only covers the values it can program. The value is used as an index
without a check.

Print a placeholder for a value that has no name.

A userspace copy of the debug output with a pullup value of 7, the largest
the three bit field can hold, indexes past the six entry table and is
reported by UBSan:

  runtime error: index 7 out of bounds for type 'char *[6]'

Fixes: eadff3024472 ("pinctrl: Qualcomm SPMI PMIC GPIO pin controller driver")
Cc: stable@vger.kernel.org
Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c b/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
index 922c27177b5a..fc520d5f542a 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
@@ -708,7 +708,10 @@ static void pmic_gpio_config_dbg_show(struct pinctrl_dev *pctldev,
 		seq_printf(s, " %-4s", str_high_low(pad->out_value));
 		seq_printf(s, " %-7s", pmic_gpio_functions[function]);
 		seq_printf(s, " vin-%d", pad->power_source);
-		seq_printf(s, " %-27s", biases[pad->pullup]);
+		if (pad->pullup < ARRAY_SIZE(biases))
+			seq_printf(s, " %-27s", biases[pad->pullup]);
+		else
+			seq_printf(s, " %-27s", "unknown");
 		seq_printf(s, " %-10s", buffer_types[pad->buffer_type]);
 		seq_printf(s, " %-7s", strengths[pad->strength]);
 		seq_printf(s, " atest-%d", pad->atest);
-- 
2.50.1

