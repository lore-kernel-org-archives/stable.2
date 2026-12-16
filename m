Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398759;
	b=m5kXXeqRyEeJwKwJCusfIVx9OHQqTBo8m9ltTsEVDdHv4aBwZLFbTVdTfjOi9HCQtcxp
	 H0HuiQU/3H3alFBksx1+3+MLt3C+FgR3UhQtxK2kaUWleQO6gMFuZ3hAjZ+0rz3FSAq+B
	 j98cY7flT2aFIOfwJNpWtAtcKDXhi9IatR1KJJ+PCzxZ2iE04E5jwnjEfTGEMO5L7mXwX
	 Cm/pNsTE3lBRbxJorMLPdrBxVm/moNizQoRGu2Q7wR/cX23zvcIVMOTxqZPD8JPQQjoFR
	 5EzJSM09T+ZEkHyc5EZF0zDG1F4roczxgZ9N2hXmeOex4Wmqs0YXQ/7U4TDFXihcMMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mWomCJHX9XSHxjnL7++FwRl6Obsw6pQote4cVfqZ3FA=;
	b=gJJE9hBLuQfHKnKOG1yZ+Lkgv69qSn0+tg92IZ4FjBrDgDKCd7fAsb7dz23OZJtOWW5J
	 rz4tiGHDBbnM1XVAXRpQ1Mfzmt+sztLASj2cNnnKpCADnWJ6qLg34h50M0HlHGhyKQmfu
	 W1AG3W+PCqJo8nhcsgwG2xTK/nxAR6g6gTE41KxQnoaUcm94JLSWuLZbIncsGXE17mVff
	 AD6b+8Fmcw6pdLitJxw8g57vXs+7rVKs/WDMWPBNKpWm9FaZaDZABGXtOKDNouL21G2G7
	 bmnN8iBUG2Z/0srgdKpOzTylk5dOrC6jAzwUHPQmOKeeVMLSOtz6T7BH3c1eYfJwEMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q02prgQ7;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB755606A69F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 05:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB755606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q02prgQ7
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86621a2b50bso64568a34.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398758; x=1798003558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mWomCJHX9XSHxjnL7++FwRl6Obsw6pQote4cVfqZ3FA=;
        b=q02prgQ7vVp0IWzFOj/HfqkUynnIPj845QfjiixsUMKF9bcWeUXBb3kKH+50bYchzC
         n2Y/BiGeIU66Co9/tEx5wUyn92tfr+LBgJ5ybR+vjPxOi0gL8Kr0TBobKqPjn6to6nvR
         KWvex8HUt+ugUikUQCK8cmTedEQjmxPkMe2khEDTxRwjqdStn49jBsmGCn3N+TAQYXlz
         d6FfQOUA8elBEewDKtR0xUAr9qbimTOXr9C3ewKPIVuNSElAV4k35fty8xiU+1rU3rWF
         ahelt8WCTZbuPlCKzExtL/RpQXF16slUw8K3ltCym9DIo0PABUZ+wZJc3dZ8QF47kY9H
         16Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398758; x=1798003558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mWomCJHX9XSHxjnL7++FwRl6Obsw6pQote4cVfqZ3FA=;
        b=okfooSrfY28EJ0aRlDYGlaITktGw7PLFmqqrMOz8E9eA53N0yiwo6kIxrA56hUbZB/
         32jBlwJTpaydcFS3bZPdqJhks1CxV3wphez/Weh9kkHzO0DQSEKZ+plBQRlHneQAwYps
         mS3oUapp/D7SwR3zxYSzQmN7P8Q3sq6/6iYqE7BiutRUYRzPTFYQlQSeCOliGUopBnca
         ZLpAm3Z/ojNYEGHJsxR4tnp+gSML8CBOf5xAtITcumBFYWuhPCte5PluWZRMhEFkww//
         e4mfQGJ+gP3zeeV/CBTVeFtunnJbtQsQ6TH9lcBDJ5/dBkc6k+DW9zJ43h6gd0mX+C4m
         DpGQ==
X-Forwarded-Encrypted: i=1; AL+hErHqoQLw0FpBQSBfRWeK5vbMu+J8tboV9XoGTJ2EcGRhGZjHN67n34P0T8a7BzfI4p5hDcP975I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwkzEWszKVeufu8zUZoZat13UneIn5hlAO38C0u0zCvbi6G+Bh
	WRACt2F2wMXwQeRVcCIST462ylsr+lWMuomChP5os1/i/XaZnEwIZG2m
X-Gm-Gg: AZFdTZcUhU2vp8QGRj6jjh6YZDRILA6AV2uo8YxATTHK1bWDt/nySU4P+/Yo3AuP/8I
	cqwCm6v1c0BopV1fGyxVTcpk8lntwwb4Nwi7LUfOvRGR8t436Kwvca5okaE2bfwAjqMB0PPsHtp
	umMICuQcCp2qZ60+oQBy36AI7/Shhsv0AEmIPbuwFrx9JT8vtsI64h/wOb7hR6tHhZ8NxMBtJ7F
	v35HJfTtxQhFIR95U1LfLkrW1jfY4SlHwZnKMqbR/C0vfTXCDAw5xK08Q9bqK0W/x+70okdI92R
	ISyatafHDuV+MHSMc06xzymhnwSv+lSvAl37LFo3AAorwUuLH4yvUo6cViB3rn8p3Edh9fvxAmO
	ENHgTOv7DixDaD80AYFGkGzHvk32jPNW49mM8aFe+WQzL7YIR+rIaRG50WPfYIE9wepvmE2krcv
	VIpySf4iZ8Zs7hCdNvY+QO4Ejb6Szg/xkm5n38RkkEeafy7ZQwwROjdG6B3gKFidKlvvemGv/5Q
	E3kGN8mvRg9adoxlNWKq9KJhbrtVqKnuBr0Y3yUOMcnSPxxuX6TpWFBrCheZr5f5OkJT8uEyFec
	QiwE0ePyfUtpbMipx7fx04i8RTLdmJ/f2rBUSRMaBnAB9O1h2aiU1XJgZvD0Qs9283i1gE5jhMq
	vDjqn0+6TtLPoZunh2LvKaFPcChcsctPuRdyVW2BocfC/MaVsnhzXrAOLFqPopXVLGqQbxhUBUb
	m3fz+gFP08ibCPohJLCkHeo+M7qbvB+n7yC5Yq93LpoihngH2W296Rktsbcxz6950x55NbEJqDd
	ohC
X-Received: by 2002:a05:6830:719c:b0:865:f391:4f3b with SMTP id 46e09a7af769-8661cdf02d3mr958802a34.5.1797398757847;
        Tue, 15 Dec 2026 21:25:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:25:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:55 -0700
Subject: [PATCH v10 3/9] dmaengine: dw-axi-dmac: retain descriptors when
 termination times out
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-3-ee1f07a2d5fc@gmail.com>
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

dma_chan_terminate_all() warns when the channel enable bit does not clear,
but then frees the descriptors and returns success. Its synchronize
callback only drains virtual-channel callbacks, so terminate_sync() can
also report success while hardware still accesses the transfer.

Return the polling error before detaching descriptors or changing the
peripheral routing. This keeps the transfer resources available while
the channel remains enabled and lets the caller retry termination without
treating the timeout as a successful stop.

Hold the channel lock across disabling, polling and descriptor detachment
so an interrupt handler cannot restart the channel between the stop check
and cleanup.

Fixes: 1deb96c0fa58 ("dmaegine: dw-axi-dmac: Support device_prep_dma_cyclic()")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 37 ++++++++++++++------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 44c188d6c437..19c19fb34927 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -9,6 +9,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
+#include <linux/cleanup.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/dmaengine.h>
@@ -1180,30 +1181,32 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, void *dev_id)
 static int dma_chan_terminate_all(struct dma_chan *dchan)
 {
 	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
-	unsigned long flags;
-	bool enabled;
 	int ret;
 	LIST_HEAD(head);
 
-	axi_chan_disable(chan);
-
-	ret = read_poll_timeout_atomic(axi_chan_is_hw_enable, enabled, !enabled,
-				       1 * USEC_PER_MSEC, 50 * USEC_PER_MSEC,
-				       false, chan);
-	if (ret)
-		dev_warn(dmaengine_chan_dev(dchan),
-			 "%s failed to stop\n", axi_chan_name(chan));
+	scoped_guard(spinlock_irqsave, &chan->vc.lock) {
+		bool enabled;
 
-	if (chan->direction != DMA_MEM_TO_MEM)
-		dw_axi_dma_set_hw_channel(chan, false);
-	if (chan->direction == DMA_MEM_TO_DEV)
-		dw_axi_dma_set_byte_halfword(chan, false);
+		axi_chan_disable(chan);
+		ret = read_poll_timeout_atomic(axi_chan_is_hw_enable, enabled, !enabled,
+					       1 * USEC_PER_MSEC, 50 * USEC_PER_MSEC,
+					       false, chan);
+		if (ret)
+			break;
 
-	spin_lock_irqsave(&chan->vc.lock, flags);
+		if (chan->direction != DMA_MEM_TO_MEM)
+			dw_axi_dma_set_hw_channel(chan, false);
+		if (chan->direction == DMA_MEM_TO_DEV)
+			dw_axi_dma_set_byte_halfword(chan, false);
 
-	vchan_get_all_descriptors(&chan->vc, &head);
+		vchan_get_all_descriptors(&chan->vc, &head);
+	}
 
-	spin_unlock_irqrestore(&chan->vc.lock, flags);
+	if (ret) {
+		dev_warn(dmaengine_chan_dev(dchan),
+			 "%s failed to stop\n", axi_chan_name(chan));
+		return ret;
+	}
 
 	vchan_dma_desc_free_list(&chan->vc, &head);
 

-- 
2.53.0

