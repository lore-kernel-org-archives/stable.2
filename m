Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054665;
	b=ZShoySaaCBiajXF2XHoLAHGn4gfC7MNl77SV7LDOJq/hs97BOQ/SJ0qaHVY2wUtQh7bm
	 od85URQG06u7OPlZ4F8DrdPx22HZmglqhrj96CmX6DdCiwTfqFaUylNAP5ajFwipR/k9U
	 xhVG5SuydYvQn+6M5N2GMb1rDqQ4NZA4blOz2pdQ9+/xkrrWRw4o3y/r2h0apAgq459MW
	 xCIKfxeL90P9Ik49ZzJR2v8xPwW9KhvZAb5bNIk/qfn3+sO7uSKD01pMZn8M/TPAaa+XO
	 BstTpYBk2Fx80Q3OrtPSpsJ8q6O5qNrk5QBeG3zKJ1PhHNt45xF8Uo/EXKbk1BYwHBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=G42l5Ksq5CP7Q5kLGpGMuC8xGFPPLPfRksImx/u9His=;
	b=3AtupMDKunxDgTguWPUcOLLfzzVlLeM5qvIa81AnNK+L8FsrZ0qNTaUPr+qvlNX49EO3
	 nju8VX9Dbl5n4HqmdS9S6up/2435wm+KvmAwzA2Z8aIzuUjMCt/tmcDGW5XVFIkYX+FI6
	 BqWN6W7+rsddOwAuijFPoyU7Jzi0nGNOcgztFlYLXQgBw6/8/kThQxH6Iuk6UWqFINDo0
	 yDoqM4Qd0D5sK6jL/9x+yI819W9mxaCvqFLUAKrYyaIb7xpbczAl9QAm/uNb/1MbTdFxc
	 uHvCT9WPrq17KfB20C8GShnfe/Ls7vFzVCKLo4dD50p7XloGFLlqd6KHj6BjzOX0T6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a3t5qnCv;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C20606A331
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C20606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a3t5qnCv
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1632435066b.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796054663; x=1796659463; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G42l5Ksq5CP7Q5kLGpGMuC8xGFPPLPfRksImx/u9His=;
        b=a3t5qnCvqNOfOjt8HN6M4PZibqdTJbZ22ePfW+adiEM7jx5xvh/CkHdNM9zPrDN391
         9QOpQ5hL4zAbkdQPNa7KhqgXDry5o/ogJqrb1H/vmUdqFskqdSeFfEzFYqz9zaITbJif
         u/Z8B78nkZNokn2WR+cbyf0KgX3qV1QkZIiuPKW3eFlmqA3XRDL9EEcwKkD1BqSO3KLz
         u829d8bv8dbmIqhd2c6Fy4pHQ3Zj6zQ6NURfJcx4tRlV6MlHjCIR/wS4JUdi8h0FvtcA
         P6jrvd9/LECWmhl86s2A+vWCk4zN8RphHqAV5lIQ4I2m0UYS1ldU/pVbOZifkzttxqyz
         dmqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054663; x=1796659463;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G42l5Ksq5CP7Q5kLGpGMuC8xGFPPLPfRksImx/u9His=;
        b=VkwgXI83ZLbumRI+9PsZNvFGtPpmaaQPGTsFKVbjaS+KJvJtpmkyGZuEPnPZkh867e
         ZpWW6uqrb6OoeMU0cb0WCuD+3UTJsYPzSqbwrspaWpYdus5yth+cY1ksmUS6FL7IILmY
         cllhUv/6PM0qcFZe1JmpPVUEFWTvP/KPmqMzY0N4ym2Cb5z0b85d7uVnlaDfyTz/p+oa
         Vg/97DXiUHNjYIHqoEdMbszeOUnRAkD3PFTj2nbFPC7ov1qaPO0vM0lCCmmcV+7pMqur
         RMf/dr/PT8iPrA72/atD46pYSSBfDkX3W4/AtIxIdUGFQ27Xr4X7iChZQLz5Qlp0qILN
         Lbgw==
X-Forwarded-Encrypted: i=1; AL+hErHgqj0nUMub+n1RLrU97EdRjk/6tVY5Pd08iqduQ8OQwYENWyx9thKsDkBC9pXSFVzetszrTtI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lstOaT87YbHYHFeQet7xD19+CGAw7Ucvo42bwUkgfiXZ+H23U
	zPw5RHgR92s+b2tx47Uc6T3SKS775l4H3kuMb6qIbdl/THhQ1X3/qBj/ASgBhe39WSM=
X-Gm-Gg: AZFdTZdBQUymGIHYfxku/hlfh/s6KF3dtBEzWrytAWsQIedZYy6BP5eBaIfrb8RBEZw
	pbLQJl04xDcbLgxzob2bzKVC/Ye/LRfitndW3KWNczwjKY/1HlqRRVz6lts4REDzX9Do0cRLTYU
	i1ANvnESTnqmi947SIyF/ukBPOaYrVENRZ64T39D7RnHvBvRdrZ/tYIdjdRLrDihptk7gxL2Huf
	+umBArjKCpl3BGRoMVUOlADB9qTX14WHAdrgOW1Iywid1isdj/OmcUPl5UqRUv1KubE1bcUHc7u
	hYd1eVG2vN2H7fYg7j5Gh16qIWHXZAVSdy044W30zjcldQJmVjdKcvEZPwS9uVKHbUcj7tYrqhX
	m5bQmzTbGbW8Jnue/3sF773y3BmYMJP5gRAHEQcXoPHVDCO8suyW3S5bLudFZ47U1V9f3w2zRVF
	zwb25NQVVz17UyPx+kc5txDCpHuF48XcIZWez2rR64f8NMufC6kIBav/WnluuboBBwHpGpWrNz1
	j62uBdvNtSN8Zu1v46/PhyOCQFac5X/LW/K6njRKMVfy75igzChnwwyQnSCIFlS7ftntEjMzl3v
	E5I4+VwWYTkd0BfxXftjfhzCmJqVuP8Bh2SXyBuQ/LjSpobSK7ycZea+ijz0BndeTu2RyyzEt4u
	o7lnLN9cHiwsRrXKyOQ==
X-Received: by 2002:a17:906:b195:b0:c4d:4be1:4197 with SMTP id a640c23a62f3a-c513aabb595mr2016621866b.41.1796054662675;
        Mon, 30 Nov 2026 08:04:22 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1166455766b.11.2026.11.30.08.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:04:22 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 30 Nov 2026 16:04:02 +0000
Subject: [PATCH v3 4/4] usb: typec: tcpm/tcpci_maxim: only complain about
 vbus when sourcing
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
Message-Id: <20261130-max77759-wait-v3-4-1ee9034dd228@linaro.org>
References: <20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org>
In-Reply-To: <20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Badhri Jagan Sridharan <badhri@google.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 Amit Sunil Dhamne <amitsd@google.com>, kernel-team@android.com, 
 linux-usb@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

get_vbus_regulator_handle() logs a spurious "Failed to get vbus
regulator handle" error during probe and stores the ERR_PTR in
chip->vbus_reg even when sourcing VBUS is not requested.

During tcpci_register_port(), tcpm_init_vbus() calls set_vbus(false,
false) before the PMIC charger providing the vbus regulator has probed
(the charger's power supply waits for the TCPM power supply), or on
sink-only boards without a vbus regulator. Sink-only operation does not
need the vbus regulator, and max_tcpci_set_vbus() already ignores
regulator lookup failures when source is false.

Leave chip->vbus_reg untouched when regulator_get_exclusive() fails,
return the error from get_vbus_regulator_handle() silently, and log an
error in max_tcpci_set_vbus() only when sourcing is requested.

Fixes: 0c8935642cb0 ("usb: typec: tcpm/tcpci_maxim: deprecate WAR for setting charger mode")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/usb/typec/tcpm/tcpci_maxim_core.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpci_maxim_core.c b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
index 2e6a8906fb32..736d01694745 100644
--- a/drivers/usb/typec/tcpm/tcpci_maxim_core.c
+++ b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
@@ -208,15 +208,16 @@ static void process_rx(struct max_tcpci_chip *chip, u16 status)
 
 static int get_vbus_regulator_handle(struct max_tcpci_chip *chip)
 {
-	if (IS_ERR_OR_NULL(chip->vbus_reg)) {
-		chip->vbus_reg = regulator_get_exclusive(chip->dev, "vbus");
-		if (IS_ERR_OR_NULL(chip->vbus_reg)) {
-			dev_err(chip->dev,
-				"Failed to get vbus regulator handle\n");
-			return -ENODEV;
-		}
-	}
+	struct regulator *reg;
+
+	if (chip->vbus_reg)
+		return 0;
 
+	reg = regulator_get_exclusive(chip->dev, "vbus");
+	if (IS_ERR(reg))
+		return PTR_ERR(reg);
+
+	chip->vbus_reg = reg;
 	return 0;
 }
 
@@ -224,7 +225,7 @@ static void max_tcpci_put_vbus_regulator(void *data)
 {
 	struct max_tcpci_chip *chip = data;
 
-	if (!IS_ERR_OR_NULL(chip->vbus_reg))
+	if (chip->vbus_reg)
 		regulator_put(chip->vbus_reg);
 }
 
@@ -244,7 +245,12 @@ static int max_tcpci_set_vbus(struct tcpci *tcpci, struct tcpci_data *tdata, boo
 		 * Regulator is not necessary for sink only applications. Return
 		 * success in cases where sink mode is being modified.
 		 */
-		return source ? ret : 1;
+		if (!source)
+			return 1;
+
+		dev_err(chip->dev, "Failed to get vbus regulator: %pe\n",
+			ERR_PTR(ret));
+		return ret;
 	}
 
 	if (source) {

-- 
2.56.1.839.g22a8290db9-goog

