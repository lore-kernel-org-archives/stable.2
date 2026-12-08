Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751656;
	b=oozKDagZIczyFWhoYRE1+Aqdn/IE9crpKt6MXjeDrJ01Qkzhnaa/VFmVqIXOrn1yVdJL
	 LMpU63R6IZ7h65xyJMwdI5JYVOLATZpEmn/kdTPFnzui8IxJ6m/gYU+Swx45gPm/kvzoa
	 e1vpmPgP5mx4ozws7hifIjdmud22zdrTkRsOhlOsZrE/uT/kOYt6zyC1jKA/tTAHsyf2w
	 sGhEleoiZRySpo59JsMsfhdiIwmYmCbygPJuvUmW5BEJKTaPeVM1vuP++nv/wc2Mjf8XZ
	 ClLMNOC3jH5CqUOujoO17J1V5ipIXlCbV5ktr3KDoIicpAlwAcWq/3VZMvVqk4aNBhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U+6eMo3y/GZoPEDAMwACA6lIedbFRC8n504HHMJscC8=;
	b=I6RZHGc/qtsFcHaH5t7Z7xzJOfwRkhz5GzUpn4y6OO7/XHc+w1h+JmGzQxqZzHqHht/C
	 OQE37W7H8As47XKgNeEd2pTyKpmJDomEitU2+6G/hNKjUs8cD+70zDHFUq/e4zk9B7Nsf
	 8R68qGkMiw/FOzWyZaf05VTx94ei4LliS4P+UU8j6pdCNvhkIhy/mHgpMaxrkAWhfiQsB
	 IsDrsZDqgvrWzct+GDI9a32/bqbAA7pkS6baYZIg4vmcdZRJyYchPtz6B06IviORdtHTB
	 7JwPVV6M85/DoQLPMu6mUFDZ7JncglFgsFUnia3TAhJtqTb53UUzIFd4ISZ8rURniWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylhOHs1H;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E4C606A689
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90E4C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylhOHs1H
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso3214580a12.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 09:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751656; x=1797356456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U+6eMo3y/GZoPEDAMwACA6lIedbFRC8n504HHMJscC8=;
        b=ylhOHs1HY1iOkGJV8IPniu3he+zJH2059RKPjKB4L1TxDuc6tVVR9Ob9hoU/0NrkmE
         EQJ2jkVJ3FecDla08++TWwOGxr6IDdD9rPx1k27DKQWWYScIDo35PlVHJZET2oRzMxyu
         efdsg49JI7+jT2szLKXtqDbzgqIXTAot7B6fDwSjzChm9u9H26nfHTICVVNTCX0Nvb4S
         e8iKJlEffDlf3lx4N/wRVYCSQHl4fEFlw4UwpEJ1/H247i2sW5MCoP1Uzadh1IE2pL9l
         35gs9E1LdML+vPTIZ+jQScGELPEWWdAsJZF165pKw5ES6BZqdwoYJ6RBUKVTHvc/ZJAk
         jftw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751656; x=1797356456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U+6eMo3y/GZoPEDAMwACA6lIedbFRC8n504HHMJscC8=;
        b=JFXyD6kZZ4UuNNYqKoJY6jTsRsNoyr5SZ+udoaHvaXMVqZxN8PNNGJ30o6NWb/WjrT
         /1ZqNkMj67AZWr1CGkX0F+Fz4LFw+r1N2gejVwRrkKRhRlZteqNNZWApeqlgg4rxkD5G
         cX5Db6uLVu6SY25vs6TLaiidbuzBo6p06/Ww8HUGJZqFb7CPyJvPl/aAaQjlYleEtV1C
         ZB7WEfAa8R6HzUJUFFYsAFJfMRA8gW8ZS+ll9Gt+RSnO882q1kYgnrSTt/gcdyXsqEpQ
         PNzdbQkc4C3PKeBeyz6Jafpl7u2U+QpdlaNnNTBkn0dm2n0VaIg3EDb0wQ/JbidoQpnU
         i2SQ==
X-Forwarded-Encrypted: i=1; AL+hErH2Z071H03ABuz5mWs+SvILbKci74UyugUBxVkO9nJvDNiQF+rg/m9nDLJ/W1ldvfdNscJCt2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE++3uo+dd+Cj8Vwk3iIjcqcgfaquoce5NBLivLrKCWCFP7wMU/
	k1iNDKcEMVuJJd6LTmzKkPz1/bWOLF4xsVeQiwxKMi7isOCPOaC4BIk=
X-Gm-Gg: AZFdTZc38JjS8/isZ5iqO/Mt3e+ak9qp8iAbJY5KeDXaUCIZcdWAgIpYXp6oArHMaUw
	c17GLH4RKBf0UvM2iJyeYzKxmV9xx95hGuE4f03EEzeSOXqdjpm9kpFD4rcW/faTTdcMZyk6Dh5
	bRJ/Z3VpL5JF2shguc88G7NMzjMUF6uKOlC55ssyFhOBXSF0Sp2weySjMffDApzOxBfsGclP92F
	B5e2AOCa+zeIFyihWfp8AdY9QTBqsEfSHRgRFwbjuOSMDjXdnVGjdg6UsyPffY/sJ8p+Se+KWFe
	1UEiJwrTPjL5NZbne20bSBw1YuFajZd4Ktb/YfdblcF03DnULDqDmLUfdgWcjKuS/cRT64qddxF
	fGajmMrPxUMA4osAYZOIdJRd4pIy59afu/pOPbzLTN9TPzeuT1o+Mgb9YYLxr27eEVcmyVG/z/8
	rIaWWlDgazKmVZSx7v+pNW0FErj3i91tZYPyA9zPkKDhC+MbNIa5dRKbOgzPV2HlbpzHF/6mxIS
	gG7KJ1H9OfH/8Zp/3P3CzqCC5pWlR5/fXh166qwmLhkA8714lKfY5UtXpjSNAsJIreyzVNYgoI+
	GI75SzRzg3qYhtbGeaa0QAhxiBbHrmkunVu6jvsgw5ZnirFjhCueZ3A/x000CoCtsCOQ
X-Received: by 2002:a17:90b:3a48:b0:3b3:c930:35c7 with SMTP id 98e67ed59e1d1-3b86f38ca9emr309229a91.27.1796751655730;
        Tue, 08 Dec 2026 09:40:55 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm70903155ad.76.2026.12.08.09.40.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 09:40:55 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Vinod Koul <vkoul@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/3] dmaengine: ti: edma: Clean up channels after dma_async_device_unregister()
Date: Wed,  9 Dec 2026 01:40:46 +0800
Message-ID: <20261209.dma.179674684729.76181.9303558247913646915.2@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
References: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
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

edma_remove() calls edma_cleanupp_vchan(), which takes every slave
channel off ecc->dma_slave.channels, before it calls
dma_async_device_unregister(&ecc->dma_slave). The unregister finds the
channels only through that list, so none of the slave channel devices
is unregistered: the dma<N>chan<M> class devices stay in sysfs, their
chan_dev->chan still points into ecc->slave_chans, which devres frees
after remove, and their per-CPU counters leak. Once root unbinds the
driver, any local user who reads the in_use, memcpy_count or
bytes_transferred attribute of such a channel reads freed memory, and
a rebind fails because the new channel devices get the same names.

Call edma_cleanupp_vchan() after the DMA devices have been
unregistered, as commit c9c59da76ce9 ("dmaengine: fsl-edma: cleanup
chan after dma_async_device_unregister") did for fsl-edma.

Static refcount analysis identified the problem. An LLM assisted with
code review and patch drafting.

Fixes: f4e0628ba37a ("dmaengine: edma: kill the tasklets upon exit")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_OF=y, CONFIG_DMADEVICES=y, CONFIG_DMA_ENGINE=y, CONFIG_DMA_VIRTUAL_CHANNELS=y, CONFIG_TI_EDMA=y (object only, no new warnings).
Not runtime-tested.
Trigger: root unbinds the edma device through sysfs (or removes the module); after that any local user can read the 0444 channel attributes.
Allen's DMA bottom-half conversion also touches this driver. It changes
how bottom halves are stopped and leaves channel unregistration order
unchanged.
https://lore.kernel.org/r/89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com

 drivers/dma/ti/edma.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/dma/ti/edma.c b/drivers/dma/ti/edma.c
index b44af93f912c..cd457b33c965 100644
--- a/drivers/dma/ti/edma.c
+++ b/drivers/dma/ti/edma.c
@@ -2569,13 +2569,12 @@ static void edma_remove(struct platform_device *pdev)
 	devm_free_irq(dev, ecc->ccint, ecc);
 	devm_free_irq(dev, ecc->ccerrint, ecc);
 
-	edma_cleanupp_vchan(&ecc->dma_slave);
-
 	if (dev->of_node)
 		of_dma_controller_free(dev->of_node);
 	dma_async_device_unregister(&ecc->dma_slave);
 	if (ecc->dma_memcpy)
 		dma_async_device_unregister(ecc->dma_memcpy);
+	edma_cleanupp_vchan(&ecc->dma_slave);
 	edma_free_slot(ecc, ecc->dummy_slot);
 	pm_runtime_put_sync(dev);
 	pm_runtime_disable(dev);
