Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398760;
	b=ww4M0k27wcRqmcYwRDPPUJYx/Es6TdW/98nuRcdsNIxYAMgLbdCttEIonpi6IEyQub46
	 rgW1hLtyrlH3kj/OUWV1R34UQ9TYftlnegNdk2gMmXsw05sYWmL0bez/4c6iih1514HR6
	 n47isA5PF1iUDPK/uwp7UM++L6dgPhPbAepWEE5Wg3MLtQKKfzzp1l/viFJKEj0zBwXgK
	 BLL5sJZzkBNNfKJPMCaJ0dxEe7ym17CjgNgEneQH8eciL3uOi3o0P6lUNzdrwUC6VU89k
	 Fo2SGQTWniViymdpZv2UpqpkSQ8ccXrZsd01Tztt7oMHmPNxQ76YxavApztt4XXt3eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1Cks3Ah9Uf45rHKMQsKzOuxXYQtnqySM8Or/zxOLunw=;
	b=Fz+fnMoTQi++721ArfcGPF2UpYj+ujjlWFcnDe+FShQqGnUoaCdFhY6H0yV9JeRfbR6T
	 qhRNjF2553e6jvSxmsQqwnYSjo7EWVSPvyPQnKhkdxIZpEA6WUIAJdxDVv+ZMc7biuP9U
	 Y19pnjn/deSYZZyPHixDbHjdyqYLHnbFM9OIcXy3Hw5+qQc6yQx1O7kzb9owa1v40O2wg
	 PsWRxkp2A+wmy3lxJk8z0zkIVv7WyNTIvXwxZpKWpCpdPxqFNkLc0T7WNtMtbQPhyW041
	 no6S/TfwKvgTt5prrfqe/Zpw7hNQjann/TNOKph5Jr+NHIP7+ANj1ixErM6gX1v2Saw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSdlPON6;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF2C3606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 05:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF2C3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSdlPON6
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8629ef8613aso629759a34.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398759; x=1798003559; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Cks3Ah9Uf45rHKMQsKzOuxXYQtnqySM8Or/zxOLunw=;
        b=NSdlPON6v5OK42pnjx+33PdnWnmFfx46DAlXKWEBqd9rtOsqr2Rm0cIX0Gt2feEhNn
         oayOYIu0A/e9r+xT/CULBSlQm9WpmOhgq8IqV9nrsTpndATSoq42uzh6hlRXXtx9BvM/
         YqFy90HKo8G6oKQaThlwA6kbH0Wez6bRxz2K+4WWBPNuLbwnmg8hOC5XG2z+MfLTyj65
         FHYdcyf34Pmn55jNCaO/lWgaK6G2jzW4UWNWLNTN0UcGG2gV7N8UgZqq+myXXp/LHf6M
         YHQ5Dugda3kthowmbcmIGm3UwaUqWFtxQqW58wYcYANY4/2/9ZHBVZGi8Z+qc2fB6I04
         1H9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398759; x=1798003559;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Cks3Ah9Uf45rHKMQsKzOuxXYQtnqySM8Or/zxOLunw=;
        b=lttpYTLwR0tJBg2u/UgO0fkE0HO6Dzzmh4hFugveghda69TLSYkyCJOalusbS1fygF
         3Df+LbJVnlyXYjzHa/vBfq3d5Q6Rf2FknJOkf3ky+NpdpbUFYXiE8KcaA0RvnKKf0wl+
         5yw0M+8tas9pYb0ksXNLRUU8kF9GWavrd9qbmrsS6Z8FPE8zp/losRrF+8sK1/1iS+a3
         5NhjwmKRRhmwMd3ViBcHEJtGqS3/qM/TwNwozpq3d7aHfRxLpjMCHnIQGFP8ihb9tEvf
         7oOEWiX4b9OAdWGf+XWzcwvrbpPF7unBz8r7frmwbJsEgVuBCS8D4vc8074mnCGRVIf/
         1ALQ==
X-Forwarded-Encrypted: i=1; AL+hErHDdMLyUAjEOkTE8CdEuIeVN2/trfKYXRoO4xbm+2AC6RymZCuyN4tC56QCu40p6mV3ju9Sn0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIr7OX+Sh6Ezb8vTuryvCizKSqWWuG9/L936KpTFZ40IQcKlA3
	s3vRbfVtZj1brUiXz4y/IfA5DzCuPucDMX79J6knB/ROR3ydJLFETMJ44gcvX/f7z/w=
X-Gm-Gg: AZFdTZcYsqqV9gKAIXHFFexpsbrVpQ35PpB2tQIb//+gn277AqDej0Bjua8T803CCNB
	0TpoNIx9iSA4gEpqELwjQsufL5zgW8+7RJ2wcva4XGaGWCW6+1Qnx0F3XumtcU6hfvOutcs8IkS
	ypPSBCUbXG1kKBLfcQPgbnxPW0X+cpG6Kx0vvtlkMKG8jvLnci5r1PvvAxXtw7por5RWzsXISqC
	c2ERsW2j5ZKGAJEVxxVYP/C/FlkmOH5fKepvjRH0VNyUitOIJp2Etsiw+bNDU6OhTG3t+y9I4lt
	T6jlQH+mL1xN0fJ0zugcelfogzsHx3EO2c83ckCLuBNEGpLvyCNu1EM/OlNFmb9r1jgSMPZVHvy
	Ya5ffKi1fOk8subZ9k3mQ+P0gPqFqDSZ+QXptkS2825HRvzckVVSdKUNtcc9m5BfrWFevckqoR5
	G/r/JW2MvbXZ8nkFb4lGbqqDwYn/pSkrIOTtdietu7DAoQUk9Z6BjF2Vgrnrma4YDqiC9Ar9Pbg
	AtOBd1CjEYkIQ8gZV+IJQppIeAf8swLD6zwudIyIpQy2Q0CDQufEWZIBmsUzV3Qi15IgRHw2pM5
	Cnn8VKIgWRbClQqbnSlX5ZFfKtKCkccJKn9Aehs3mewniHvMGF45K8oqTPf9CqkNceOTdJZgNOh
	VZx5HIpUuMteNZ88vG+DZLnGCRa2w+sguwqU6yqNpXRanDJjWF9HIcJ7EETaSh8isoWNkVSMc4I
	cFTELh1GJIMtQnTYiZxuT8bRkrqEFAMRG3um4dSrBpJAp4sslQ+cOfph6A5r7xuBcNakYXWeEtR
	vQX
X-Received: by 2002:a05:6820:740e:b0:71a:de33:9236 with SMTP id 006d021491bc7-71f6da41e73mr1011723eaf.87.1797398758943;
        Tue, 15 Dec 2026 21:25:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:25:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:56 -0700
Subject: [PATCH v10 4/9] dmaengine: dw-axi-dmac: use atomic polling for
 suspend acknowledgment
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-4-ee1f07a2d5fc@gmail.com>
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

The pause loop delays after its final status read, so an acknowledgment
that arrives during that delay is cleared without being observed and
the caller receives -EAGAIN.

Use read_poll_timeout_atomic() to check the status after the final delay.
Keep the two-microsecond polling interval, 40-microsecond timeout and
-EAGAIN return value when suspension is not acknowledged.

Fixes: 1fe20f1b8454 ("dmaengine: Introduce DW AXI DMAC driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 19c19fb34927..5b9c20e78751 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -1219,7 +1219,8 @@ static int dma_chan_pause(struct dma_chan *dchan)
 {
 	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
 	unsigned long flags;
-	unsigned int timeout = 20; /* timeout iterations */
+	u32 status;
+	int ret;
 	u64 val;
 
 	spin_lock_irqsave(&chan->vc.lock, flags);
@@ -1250,12 +1251,9 @@ static int dma_chan_pause(struct dma_chan *dchan)
 		}
 	}
 
-	do  {
-		if (axi_chan_irq_read(chan) & DWAXIDMAC_IRQ_SUSPENDED)
-			break;
-
-		udelay(2);
-	} while (--timeout);
+	ret = read_poll_timeout_atomic(axi_chan_irq_read, status,
+				       status & DWAXIDMAC_IRQ_SUSPENDED,
+				       2, 40, false, chan);
 
 	axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
 
@@ -1263,7 +1261,7 @@ static int dma_chan_pause(struct dma_chan *dchan)
 
 	spin_unlock_irqrestore(&chan->vc.lock, flags);
 
-	return timeout ? 0 : -EAGAIN;
+	return ret ? -EAGAIN : 0;
 }
 
 /* Called in chan locked context */

-- 
2.53.0

