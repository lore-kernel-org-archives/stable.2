Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398764;
	b=mLN9lqdh8XcQ3mr/xD7fd+VAjNJ10RgyJiQPXny8oFgfviCyhlnYhd+IVpDMKdyKgkWn
	 1+kk601CzFOqKSif22p9pELJVsubqHxAEivWJYwmOCGxVvOpgbpgtMT5mN7FqX1yMuIOZ
	 nzcxwu/Zu1qbD7x8/eA+A8XxOlma+929fbC3p5EmpVVs+sKQijeAM1jquH20dH2db2eIE
	 Jn5whE90Yy52sV38RXvalEUdQSZUSLdScrW+1OLOoPlUEclKhrOKfp48nI4o0ChYpWWK6
	 iDcyr8kHFGxN7lxXvj2dDSbR7RKMJZP5KNkiAJAJ11dKnzRfUkFGcuJ3+LSd82qlk4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qE4UcDfJRWlKgXajJ+IHdj712XfCI+hL1bf/zEb9nek=;
	b=AdTCkI8jaTpCJ4cD+CERqHw5E1CrHyv/AKWjwWUloxLFOCF3ZyZ7UE82BlllXFnmJc81
	 YIeO971nsrOVPnAjf8Ozss81elNL9CKu3SGbGuNMdrEOZTsjopIzjEZs9NdqPT0Pithap
	 MYpP5mZ08J/DIRr5k6DpPUyBNm2S1aZtG1iMbOkJ4vew7OMUL3fbrAQNay5uc0nOkEWub
	 FkOmaA25pP0Xors2NDF4Q55cBveV4O2u7yUqzgl86yHwIQyrHcsCXdP3e+PlDsY/XSOKq
	 T57qwSor8hWNZLoMGFi7SudUs+okomICBnTpnk8QQkf5GaJjsMhB7QgSk4QggiTrCVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1k89wWJ;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D9360A2619
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 05:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D9360A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1k89wWJ
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8643d4fae53so648636a34.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398763; x=1798003563; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qE4UcDfJRWlKgXajJ+IHdj712XfCI+hL1bf/zEb9nek=;
        b=w1k89wWJr5iUNRlIVJFH1Eeq/VA4fLbEGHTybUC/Bx9YwAKrh4pjxawdj7glvZstFV
         +Y7u37IxXfon/p/J2YdRI7wxkdQNPkkH/vv6IPpl6FF3APAONJ4YG7Msu15w5IlpzttJ
         KC09PzgZm28Ot9qIO4izrKR0bc3UulgrbKGfRtVoLUnDBQNcpRJfE+xJgYCky0p9Yijq
         jOY9ICOed+y96vZX841SE971GGcPDfrJ25v5eVHRoHOs741xAiV7SN1ozvYEMPZV52IM
         OttUa8Sdg5Y3v2F1uaANHYMTfhWByVKasA3OyScJoUIibsnntaZDtTnA7IjUtdF9b3Nk
         x+QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398763; x=1798003563;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qE4UcDfJRWlKgXajJ+IHdj712XfCI+hL1bf/zEb9nek=;
        b=gDYGopKTGdUW3ZJeh4mGne9OhdDbiZAPm4XocCkF43gpBqNoOSL1aqGLUklbbC3VOy
         k7bxg5Az3Ojt7VIwxUqWVJtsI+juYj8Os8+qhNfM2hZxE6P2ReCJCulh/3tkfQc4S4Ww
         b+m7hZrElJGICksk9frC08zH1NB66p1m8sAyRqD2O4BQovzdYIgyOeVhuqnBPW54zi/b
         vD7Et6DvJXrfbd3o9fVVeZapY0ubU7kMavD7xqbk1ku67+UUpfB5FIWfb4kdCftoIrcv
         19WXvI1TOWXyxsSvB7UfEd9uZ+DStcgOkg++0nbvUgmnJMh6cmCFi3mtPonmwIqDch2X
         MOIQ==
X-Forwarded-Encrypted: i=1; AL+hErGWC6+E92xV6c8CnRNK+4PRQpFs6rDNWg90YDSq9yiFZem3GVgynupKSZVJjhlFbZDUkl1RiBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkN00ROcDrFLs+ZyaSSFXjlroh8bZNBHPtENiZ5tNQ+fTxaVAL
	Zie14WBvYOiVObA3Hsv16Q8MTCHXvKJWQ+7fx5oGbdl1fCBlyJFPYMiZ
X-Gm-Gg: AZFdTZeKPIMTf8Ql6tNa5ExNRer4fAUFhitaoukZMmLRXQ3ICI7BL29cDSJqslU9sBA
	TSG+FymfzswvqPhAmixlrFgllDWxDZV/G8ADFWmZLWMuALI7l2QNSncGhaUTPjkATJhX43+nmxm
	yFrKxMykW9NX23GY2B5MtYSfz5qQDsKCnFcb7rUC9cRMCB0IXk0vrjlE3yHBsSz/0RLnVjLi6YM
	ZmD+GE1SxlpetT9BcmauuIldiQjGhjd1NLxoCc1RpZlr/vzYkjRMREAki5lXUDsFp/aTkDqOu0E
	wyorMXOISOTNVBVqpf6I/oqxsdEDuoD9yIk2JloQ9RDobh34lXgFFBpdjvjxMAfigsgggQuO6Qq
	vaskoFH0QosaXAPeaVx5BPEv85I2qI25WhqE3Qj5efXEWfSy9TuKPzQ/pQBkf2BRM6P51/jFM/C
	7ycT3dwExQTMphJ7VgCVokScQqL0hRPY6f06P0IHtQFBtUpU1SKIyTGOE62NWlchZshbeYyVqaf
	qInD0AmCwsqfFOrULVfWGLlzlmXzRcNq3lgkcKqMOrEEcfTPfLmFKtqHgqbMArX8Wxfm6OlXEl+
	1SAlfqWQVXf8hSbFIUOjAgEcpYmNR1N/V1vtdno94m7Tt9PLSHXpraYZiWOqX10CNrdMFJCtPfB
	49b4zTwi/1DKSlfCGscsl6azkWYTmDals3E2PAbPcPR/+hzB4/WymaGzSGLysfSfKq33mvmA/6v
	k8PYMD35J6x/6s/NXBaqzrgV8xKSHU8B5pM0nz1VSNKVdWEtdxbONBNO/ZrzqVUlBkNePO9AQW1
	A3u
X-Received: by 2002:a05:6830:270a:b0:864:4466:cd0b with SMTP id 46e09a7af769-8661cc896c6mr865705a34.22.1797398763612;
        Tue, 15 Dec 2026 21:26:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:26:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:25:00 -0700
Subject: [PATCH v10 8/9] dmaengine: dw-axi-dmac: require an IRQ before
 registering the controller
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-8-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sergey Khimich <serghox@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Baruch Siach <baruch@tkos.co.il>
Cc: Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

If the interrupt controller is not ready, the DMA driver can bind
without an IRQ handler. Clients can then submit transfers but never
receive completion callbacks. platform_irq_count() returns -EPROBE_DEFER
in this case, which skips the IRQ request loop just like a zero count.

Propagate the error so the driver core retries probe when the IRQ
provider is ready. Return -ENXIO if there are no IRQs.

Fixes: e32634f466a9 ("dma: dw-axi-dmac: support per channel interrupt")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 61880143468a..676b6a277600 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -1524,6 +1524,10 @@ static int axi_req_irqs(struct platform_device *pdev, struct axi_dma_chip *chip)
 	int irq_count = platform_irq_count(pdev);
 	int ret;
 
+	if (irq_count <= 0)
+		return dev_err_probe(chip->dev, irq_count ?: -ENXIO,
+				     "failed to get controller IRQs\n");
+
 	for (int i = 0; i < irq_count; i++) {
 		chip->irq[i] = platform_get_irq(pdev, i);
 		if (chip->irq[i] < 0)

-- 
2.53.0

