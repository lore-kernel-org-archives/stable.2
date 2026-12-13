Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180991;
	b=1uuB6ZNuyQ1vriPr5fiEA7IeJmRojcsKgjet67R0wf9xTxetN+ppOnj7yJ8YNPCGZqzB
	 LhMfEHxd7ef1NXHMe0T0ocQR39/SbUODDhR1G09qFqBUtFfU2bTSAR6VKnF9YVzOMaR6v
	 holqvjTciSiupylBTQvoni+nbWOEtS47EiuB0Mihc262dzeJGha4UuIOqbp4pDJt1u5eJ
	 B7mJxDVpednI7Eg+jeO7Q/jq86/6QAXSCaf7hdNdY1kmOTrh4wk8NdJOMrN8IR1gbROJ6
	 eQq0DIYjALgGflp5DJ1dMyjzFcD1ztB08bg6Mq5750BvrxUHvtX3pcB2NzP/XaXwccg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uUW8vjG1CUwqywmA5uO/ULITvl3L7OOBV4X8fE/zwVg=;
	b=VdsjSQsOSO1s5Ma38i7uixiRQdbXC9afq3ZgMDeG54f34iWqm+qxM6r2STLuzqMjmnWM
	 zxqJghkeoXXliY1QBoyD/z8cAAgFwaowaI+tAWDr3ZmPx/nVu7Gje4JTYch/d0x9wMFck
	 zpIFd0HQXHlTEewZ1q8p5j0bms2bsd5/pVey1vWKC9a0rvpFEnVsNWK7p95OB70808f0q
	 Rz0jLpcb1J7KVdkNlLHwJv/D/eThrlxja/CM9TmjQxk5YDWMdRnW2nhN5aVMcYc+A3DvK
	 u2dFxSAuc7iAdwneMQhSKb75ZElhQF454uH3mrCrbJrZSvtEhlzjvgvrEVmm9twXxhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ME1RVm60;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FD9606A31D;
	Sun, 13 Dec 2026 16:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ME1RVm60
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 898651F00936;
	Sun, 13 Dec 2026 16:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180990;
	bh=uUW8vjG1CUwqywmA5uO/ULITvl3L7OOBV4X8fE/zwVg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ME1RVm60deqXSV4hQ9GPhz1kFUP1S2najFuayaJesBRmPPaOTSPDKjC6kmPAuyvuV
	 MFOGCFvcuXn0dxXdmlCMre8dsckMDrCYluMot7K+Luiot5OTd0eebwzhHGHcpxJUEi
	 x+39/XHfo4LnsgUBltP52I5EJ0WcvIp8X1HPZECnoYsvQszAwRm5+CnsZA1zYuNHQb
	 CJ7MVQc7u9GPra6+FOZ8iFkjTuQihsMOYlTQoStM7RhL5WGUstoe3nacg1H3kvXEts
	 JzXWHPixmYEP9yRR++60ChghIlWdLoDjfYwOhwjcHssnsnKZTPwLom56lzzuX3wliV
	 Y9PK+JttGx9+w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	linux-amlogic@lists.infradead.org,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 4/9] dmaengine: amlogic: Destroy free_wq after devres DMA device unregistration
Date: Sun, 13 Dec 2026 16:54:44 +0000
Message-ID: <20261213165545.3432049-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213165545.3432049-1-lee@kernel.org>
References: <20261213165545.3432049-1-lee@kernel.org>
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

aml_dma_probe() registers the DMA device with
dmaenginem_async_device_register(), so dma_async_device_unregister() is
deferred until devres release after aml_dma_remove() returns.  However,
aml_dma_remove() destroys aml_dma->free_wq directly, causing
aml_dma_free_desc() to queue work onto a destroyed workqueue when
channels and descriptors are released during devres teardown, and early
error returns in aml_dma_probe() also leak aml_dma->free_wq.

Allocate aml_dma->free_wq with devm_alloc_ordered_workqueue() so it is
destroyed on probe failure and after dmaenginem_async_device_register()
unwinds on removal.

Fixes: b84b5197e344 ("dmaengine: amlogic: Add general DMA driver for A9")
Closes: https://sashiko.dev/#/bug/linux-c216084a-f89a-48d5-bdea-584522d1bdda
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/dma/amlogic-dma.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/dma/amlogic-dma.c b/drivers/dma/amlogic-dma.c
index 684121d13fca..791bd82743d3 100644
--- a/drivers/dma/amlogic-dma.c
+++ b/drivers/dma/amlogic-dma.c
@@ -620,7 +620,7 @@ static int aml_dma_probe(struct platform_device *pdev)
 	if (!aml_dma)
 		return -ENOMEM;
 
-	aml_dma->free_wq = alloc_ordered_workqueue("aml_dma_free", 0);
+	aml_dma->free_wq = devm_alloc_ordered_workqueue(&pdev->dev, "aml_dma_free", 0);
 	if (!aml_dma->free_wq)
 		return -ENOMEM;
 
@@ -712,7 +712,6 @@ static void aml_dma_remove(struct platform_device *pdev)
 		if (aml_chan)
 			tasklet_kill(&aml_chan->vchan.task);
 	}
-	destroy_workqueue(aml_dma->free_wq);
 }
 
 static const struct of_device_id aml_dma_ids[] = {
-- 
2.56.1.987.g2ec0ab4260-goog

