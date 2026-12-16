Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398763;
	b=Nzl5CQuAaGgQWSOdOsQ0KvUtJAkf10Trj6XYthrWWUxvMmKcqt+BYU0zbpAoEBBT3Xw3
	 ZKT2iNeSvI6xn7DtQ8TlM2UTd0Cx+IMq6ajWVK7Y3FfjAS2VNyPUIum4fQ2YFaISFZkBz
	 mk3uY5XWGiUjRbghZ8O4WTM0GdBv3K5EG4nT8W1eniZsrksK+AQ1PxjY22MpKvQ8/lU3I
	 oDdPUQF0JAzn5RqOGsVNgEqzCINadydANMyBsyyimNGNrA44+B+FuePmge0+wG2OwcH0s
	 mXrLqnwBY0Sjj9tYmDQmnvSjrhT7yl/2h37aJjjvZymqUfI0i8ThWo1Kaa0kr4tiCig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Q3CHSMf5J1nMS4hq3C/Jc+VlcPRrCqrEJ9QnYDP0sak=;
	b=0ObFBsylIBBPNOdbkLDhPzAdeZzQTutjxn9QrwFznIi9AeG07P55KVdZa/M65qr9uTgL
	 e6IDNA6uR//0HK6zaebI8zf74izUIHrymA5Oq9XTMEc7MOLqJSD9/xQJWA7d3pYfVn6eD
	 r7M3lSZLULkD7D65e7Qyimbw4e9qSUQCLkf6gC2Zm1PD5O9Ys1E6WnhuDp84l8oLgrz2i
	 XpxQ9CBv0G5qnQNUZRTWQC1nZUlRDBqvm+A9U1Y8Qy4ft17F5retmcVHVgl3m7LH67N+E
	 p7Npd8MsvjXETJeLepZnOFhkUn5QWufb4lWmDEjEsHIvRpwOBCFthqcxIuRqKIpkbJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEJ5T8Vc;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DBE606A681
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 05:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DBE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEJ5T8Vc
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-843b6f8e2c7so1093756a34.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398761; x=1798003561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q3CHSMf5J1nMS4hq3C/Jc+VlcPRrCqrEJ9QnYDP0sak=;
        b=hEJ5T8VctyJxB2r2zCqwWyw+FLqkhJxicGtZItprvrY1DS3btNbvPN96E4TsoxVXhy
         T8Fxl5kTeyZIHBPYkA7YlNNwG3bcHXnoH6ebRHPzVOnshnuypw3WrRHDfAq/adH7VTlT
         hzhfx7Aeew4B6kvttzmZ2cyCoudMOFmo8IDa/pdejKbh6sKXMlkbccoBhns5K7QmEHvZ
         TkfTdru/MMvNZTbjgneU4yTlTp+kgoU5eWO7H+acHZhTYDX6mwSY60dVd6XadY2VKaFo
         bv4r16yVVyyO3JfwtQVVuRlSdUGbqF4IcS/uEmo2DSQtp6zWdKINF6VM+BQmPqMvx1uz
         Tb8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398761; x=1798003561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q3CHSMf5J1nMS4hq3C/Jc+VlcPRrCqrEJ9QnYDP0sak=;
        b=rOBojf4PnT90UOIDl16h+VA/TluB3xM0EbZbQkK1hvDHt6qJ0yE6Mgks7Rar8A4mzM
         I8iaJdW5OCtKboG+UJP/wspqFWGovn7MFl6yZzU+X2TNTXW6Y8bzxP/nl2iT4KgjniMf
         UW93SNPwaXcUpmHQWuHYcMI2K+vxpcNEEfNe2mflADRb+AJdiMeWL5EhEfnCbxxOj6ss
         rixig/OAXLWnz3GrDKuPzrkpK1o9E+gGlzpKRgMmDK5VN0mmuKwrc5DONcQVH3sJaBMw
         9RpB4FC2eWLRMNyB/pCdtJd3jHfLwVNMS91XMc5e9Mw9UD/TP2CRjYDvzNaoVO9JZouM
         xzzQ==
X-Forwarded-Encrypted: i=1; AL+hErFhX4u28lPs6Li1nUEyXSg+nLYSkgbCxFr+6rHRtvBAN0BDral7mATqd8Tyj+6ig1oxGoJZjHM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+10PikLsi6RhImQCzGzaMAbEd/rHYLC1yuav7GzmRIGQEkySQ
	nJVjKOPOF2mTPxAts8MaI1fxmGz0EBQgbG/EPKW1kWfMJJXNsjV6Refx
X-Gm-Gg: AZFdTZe7XH7TaTGGi7nPB59wQZESRqzFl9KzdhMpIM5CFbkbVhq4DdrPj0sRfCiXE8t
	/q2lAu+RlveIISQ4tWanG6BUt4U+z5s+85WqHBVNrEiCaUKC++m2m1JgMqQhHQ1woRLPxzPLZ7T
	QGiMrFItFx5XWzhLzb7cXMBrEkpVhhqGX4d/uUcMVekkp45Eszv8wrHUU4X/Pkx1ofrJvUgXLsM
	OIpkb/GiIBsEv9juX1ZiQ14gktgzT30ioZh54+LIzgZ4YR/LJGSJfvFl3frOlm8pgV+CEbF6kNf
	Tpby++4ozNRKWeofAHVZMV3Bmc7tCTK1ssIW3JczQLUnzxQDkN2plqZUq6AYmgbkGz0wf0I5L3B
	amY3+iLlouTnWzqu8R+Osh9Jl0o5/h0IqFy4cxT1dlL9cXBE1rpw5ns/KY6aCH+bGnyenuOzkke
	ofdR5x4kDLmrAoweMPMgoKqQS4Wmpm63nxiYYBG5iLvAw2lBLRDry0xcwbMojo8cBbeecuP7agi
	foedM/Hwt5nFYzJed90DLS+NYtwiYb6ihboUMc5+CVjtHJzsQargq3gO47u2QBVVndmm4ItIHss
	luuZLKZntaRFT2B8I1dB6QUOJMHB7g/oCiwwTLAC1hK/f/5Vx9fLbmEdX033PVzjvihXkGQzxj6
	BFw3A7xS2WFPzc955CR+lTvfKaUjVtxjGcYVdrlx8t99ntYVgeHiFb3PwxrN4wMF9nOfPiCHsoG
	WVRYZ4wjVWUStVBZhyDnfuS5ZDPvPvI4C/TzdJ+zHBWILNMDsTcPdFVJFwrGxB3Jij8nTPGosfD
	umudgGa/Ka1LG9dZblLkjW40Q==
X-Received: by 2002:a05:6830:3916:b0:864:4c58:7c97 with SMTP id 46e09a7af769-8661c7f34e2mr955947a34.0.1797398761335;
        Tue, 15 Dec 2026 21:26:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:26:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:58 -0700
Subject: [PATCH v10 6/9] dmaengine: dw-axi-dmac: retain descriptors until
 callbacks drain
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-6-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sergey Khimich <serghox@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Baruch Siach <baruch@tkos.co.il>
Cc: Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>, 
 Wang YuWei <1973615295@qq.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

Termination frees every descriptor while a pending period callback can
still refer to one through vc->cyclic. An executing callback has already
cleared that pointer, but still receives a pointer to the descriptor's
tx_result and can use it after termination frees the descriptor.

An error interrupt can also move the cyclic descriptor to desc_completed
before termination. Looking only at the head of desc_issued therefore
does not cover every pending cyclic callback.

After stopping the channel, use the virt-dma helper to cancel the
pending cyclic callback and collect all engine-owned descriptors
directly on desc_terminated. No single active descriptor identifies
all possible callback references. The existing synchronize callback
drains the tasklet before reclaiming that list. Descriptors already
detached onto the tasklet's private completed list remain owned by
the tasklet. Repeated termination preserves the retired list, including
when called from a completion callback.

Descriptors that a client has prepared but not submitted remain available
for submission. Channel resource release still reclaims any left unused.

Fixes: 1deb96c0fa58 ("dmaegine: dw-axi-dmac: Support device_prep_dma_cyclic()")
Reported-by: Wang YuWei <1973615295@qq.com>
Link: https://lore.kernel.org/r/tencent_C00D995A9F70206DFD1330DCB1222EEBCB07@qq.com/
Reported-by: Mitch Barnett <mitch@accuratesound.ca>
Link: https://lore.kernel.org/r/YT6PR01MB63707769A78186335441B06879D87F2@YT6PR01MB637077.CANPRD01.PROD.OUTLOOK.COM/
Cc: Wang YuWei <1973615295@qq.com>
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 05db8b191bd7..3ea291e8a553 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -1202,7 +1202,6 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
 {
 	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
 	int ret;
-	LIST_HEAD(head);
 
 	scoped_guard(spinlock_irqsave, &chan->vc.lock) {
 		bool enabled;
@@ -1219,7 +1218,13 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
 		if (chan->direction == DMA_MEM_TO_DEV)
 			dw_axi_dma_set_byte_halfword(chan, false);
 
-		vchan_get_all_descriptors(&chan->vc, &head);
+		/*
+		 * A running cyclic callback can still reference a descriptor
+		 * moved to desc_completed on error. Defer freeing the whole
+		 * list until vchan_synchronize() drains callbacks.
+		 */
+		vchan_terminate_engine_owned_descriptors(&chan->vc, NULL,
+							&chan->vc.desc_terminated);
 
 		axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
 		chan->desc = NULL;
@@ -1234,8 +1239,6 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
 		return ret;
 	}
 
-	vchan_dma_desc_free_list(&chan->vc, &head);
-
 	dev_vdbg(dmaengine_chan_dev(dchan), "terminated: %s\n", axi_chan_name(chan));
 
 	return 0;

-- 
2.53.0

