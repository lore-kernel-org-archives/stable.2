Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933287;
	b=HkJJMuXiF83EhSMrSIPFVpsV5KYVdv8oONqdaE2TSpquD6k1jqw6t0efcs7m86khJVaB
	 9XWsApmCP+8k7bN0+UwCx4jYAGMX4Wtv3xp9XfVm1LJvy+9kHWIfLZ6FtoGrVpHgg3ZO5
	 RLoWFanNYZwiNNpJx35stOLhUxExn3LURsL2Ctppn5UB8+IvFVSArPtsQPSaf8uwYhoYB
	 a4j7aBk+jkfbMbr2Dl0ntfz4XJDO/zfXRfMUF5xwwjkeziEONN6djwrDmOoyAwJZ4aRFU
	 f7m3sxiK0lZUW6CZ7VeceEgBY9n98B9VdaCuHsOgkxthUZALl4BzZSBR8K4/Jz2u0vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4PUeFKsgi+pHHFT4meKZoXHAnjHrnsAIqgri1q4BrAY=;
	b=3cJDUEa6En8rmhp6ejzzmlfoFGhmKpBdbxowsjjp1gc3S3TvJ0XTnfJzaYnp24BhNfFv
	 lNWwn8RZJL7G9BvoQVi45hTmxBuAwm9b9puSZrPFW6sUGXQdVnSz3zQY5P6oH8gEkErB5
	 Isy1PyeKKjwbOh9NNyvuPL+epx9sNYyfv7xMktBGyEsjHLanVJ7vMCCz18kU+0+kUToaJ
	 CRGWvQu90bBudthKRzL9lHuurdXEmxZRckOfHJwINqsuR2FgNZeLlq9v8P5cIJlW4QAnt
	 pqUrxuoPatfO+l5AZnbnXeNAldzau2EMFLVEtstrQ+cAQ622VfjBc+clNAy2+9XQ8dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a8iv0t/Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D237A606A680;
	Thu, 10 Dec 2026 20:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8iv0t/Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8E991F00A07;
	Thu, 10 Dec 2026 20:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933287;
	bh=4PUeFKsgi+pHHFT4meKZoXHAnjHrnsAIqgri1q4BrAY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a8iv0t/QYvfkHSB216H1KYsYyYQsa6ci9IEE15q/sIMxp/nBG0u367DUrIFtil0S3
	 L6mVPxQDGQawIDXIr1JmNY6gruceB17EBEBUsaLOAosjhwk2s9vNaUo62+Jm4u/mnU
	 tH2PRKBd1WEksPZ4C7V8rpTgnoXgyheTPnzJC2Z9QMi84S3XUcU7MUO16et7QeIMaZ
	 r2gKvSLWU7IEP1+pEkuz4csOwPXlOslzFQmr2A6YJVI73y2N4BF5ZE/6d09EWDk/Uu
	 JlkAgjbjzvGG1QH92jgyFKjmf9JczK6l2bJwz7ok+l3PqoP1oyLE7RmhgmBCe9E2MW
	 K0HKQR/6kvHaQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Sanjay R Mehta <sanju.mehta@amd.com>,
	Gary R Hook <gary.hook@amd.com>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 05/11] dmaengine: ptdma: Remove completed descriptor under vc.lock in pt_cmd_callback_work()
Date: Thu, 10 Dec 2026 20:06:07 +0000
Message-ID: <20261210200719.3541000-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210200719.3541000-1-lee@kernel.org>
References: <20261210200719.3541000-1-lee@kernel.org>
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

pt_cmd_callback_work() drops chan->vc.lock before calling
list_del(&desc->vd.node), racing with concurrent virt-dma list
operations such as pt_terminate_all().

Move list_del(&desc->vd.node) inside the chan->vc.lock critical section,
matching pt_handle_active_desc().

Fixes: 656543989457 ("dmaengine: ptdma: Utilize the AE4DMA engine's multi-queue functionality")
Closes: https://sashiko.dev/#/bug/linux-55f1563b-5563-492a-a291-1a5b772ffd42
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/dma/amd/ptdma/ptdma-dmaengine.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/amd/ptdma/ptdma-dmaengine.c b/drivers/dma/amd/ptdma/ptdma-dmaengine.c
index 8e2bb6868158..b1255bccb10f 100644
--- a/drivers/dma/amd/ptdma/ptdma-dmaengine.c
+++ b/drivers/dma/amd/ptdma/ptdma-dmaengine.c
@@ -365,6 +365,7 @@ static void pt_cmd_callback_work(void *data, int err)
 
 		dma_cookie_complete(tx_desc);
 		dma_descriptor_unmap(tx_desc);
+		list_del(&desc->vd.node);
 	} else {
 		tx_desc = NULL;
 	}
@@ -373,7 +374,6 @@ static void pt_cmd_callback_work(void *data, int err)
 	if (tx_desc) {
 		dmaengine_desc_get_callback_invoke(tx_desc, NULL);
 		dma_run_dependencies(tx_desc);
-		list_del(&desc->vd.node);
 		vchan_vdesc_fini(vd);
 	}
 }
-- 
2.56.1.987.g2ec0ab4260-goog

