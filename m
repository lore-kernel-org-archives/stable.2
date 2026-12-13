Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181027;
	b=X75braBE+DOTXxTeGYMRdh+RctgOKFnwq9W7Txa2k5XU/FnoSUofCfalJXtqWV+j4wnM
	 o1LLDs99NcEwWnjvnNgmmU6IaUThjp7uHwXxYFG8XhRFPLsFfeiB9H8/2sie2moxgnGPK
	 vgWzfJ/rv0aYvMmaviaLdOOy4vn69e6lboYkIbAm/u9W/B2d1GWWdrDiQdRw/Povz7WGD
	 XBXik/X6oLVzneUuDy8czv6snALFG1zloX9816U3C8OoVOpndoCryAvn2HLJ70J9u5hDW
	 6bx4HE9gIeiIirXQMjI559APmXz5zi13OJ8AWZj+BPqjMIIgie8bsFuGO1+IVFcbi/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IzAqtc/RfX5rSf3ZAJK7HpktRpjO59TzR9Ed0zRtoe8=;
	b=Mt2y48h/NAuxhLmFqSENjpAxeNOlzKmf7vVdYt+EYNGifu8Ims3o/YrjDzck6V044KV7
	 e6Mu/S4G3Z+Nar8zdIbNGMJYz43o+o1C5tPUIPST0Z4zjKqypbfOhixaB0WtkYI2NEyeB
	 ipmCirHI1A3eI0kFx3G0BvshRGtGJt+5vHh3UFY7nckFt1UplrHxbMpQyfvmTpuHlIPWK
	 jJn54htAHEaVk2e4SmzsXDq50DCQeDgWpnszHLyoyUCqKfGfr9m+0Dx+Ylj6oL4/bxho9
	 tE91hqItIN5wnjNY0IYJ7dxVMJYBLW+FhJ1zSMT2JW0LWECeGG5jN4XsdtkQv6SjxiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W8/zHvJQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA937606A32F;
	Sun, 13 Dec 2026 16:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8/zHvJQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E9CD1F00936;
	Sun, 13 Dec 2026 16:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181026;
	bh=IzAqtc/RfX5rSf3ZAJK7HpktRpjO59TzR9Ed0zRtoe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W8/zHvJQ4e+BhYV/xLezdDpUgiQAoNmdNjLwPghFSNOmtPwfHxNINarOvUfyE42P7
	 4Wy3bBxOq1WrQBGffDxMCbQTw7UA088Ji+Vi1d3kmVtlZdGGS8+DekaYoVSxM0+Urs
	 qo/mdmbxbom5/0rEfBE+z/aOrYZ6gU1w0d7qQCCBM2HQp/bp3IIH5+uCOivs68Lnma
	 XmH3fu9HS9facS2tkgG50/cJ46TlMuXzJSrn/DHs+2XWvmJp86QjKXj7rXPXmYs9wb
	 n4RjZxooRYaqDOhFt3AW5cgFYT7Hp1ocKCmjx2pXFREgFTkFAK6uASMClajbCDyK4U
	 v72GiCLq8JeIA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Akinobu Mita <akinobu.mita@gmail.com>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 9/9] dmaengine: dmatest: Avoid unsigned underflow in min_odd()
Date: Sun, 13 Dec 2026 16:54:49 +0000
Message-ID: <20261213165545.3432049-10-lee@kernel.org>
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

When either argument to min_odd() is zero (for example when a DMA device
reports max_xor or max_pq as 0), val evaluates to 0 and val - 1
underflows to UINT_MAX.  In dmatest_func(), this sets src->cnt to
UINT_MAX, which wraps around the (src->cnt + dst->cnt) >= 255 check and
causes dmatest_alloc_test_data() to pass 0 to kcalloc() and dereference
ZERO_SIZE_PTR.

Return 0 from min_odd() when the minimum value is 0, and abort
dmatest_func() if src->cnt is 0.

Fixes: 8be9e32b310c ("dmatest: adjust invalid module parameters for number of source buffers")
Closes: https://sashiko.dev/#/bug/linux-ca967586-4fc1-47a3-8616-4a9d21fe7455
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/dma/dmatest.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/dmatest.c b/drivers/dma/dmatest.c
index 2ae3469397f3..5f768bb9a29f 100644
--- a/drivers/dma/dmatest.c
+++ b/drivers/dma/dmatest.c
@@ -457,6 +457,9 @@ static unsigned int min_odd(unsigned int x, unsigned int y)
 {
 	unsigned int val = min(x, y);
 
+	if (!val)
+		return 0;
+
 	return val % 2 ? val : val - 1;
 }
 
@@ -650,6 +653,9 @@ static int dmatest_func(void *data)
 	} else
 		goto err_thread_type;
 
+	if (!src->cnt)
+		goto err_free_coefs;
+
 	/* Check if buffer count fits into map count variable (u8) */
 	if ((src->cnt + dst->cnt) >= 255) {
 		pr_err("too many buffers (%d of 255 supported)\n",
-- 
2.56.1.987.g2ec0ab4260-goog

