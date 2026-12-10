Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933335;
	b=hQ8Q1wKeQyh7t8d3i92DXYunn8KRnZrcrnvi1dUfdmPQdmc2Qsl66TqVMPgWLYVNCRSq
	 hwy/SlnRbC7TahjEfVllKxhT3R2DtLLoBxwFu2pYwDetnXo/mv/YCtBeLQqLsv2uRhS2N
	 k2lgpM4egR5PhnvbugR2wy+E/mqLCd5MpmjNJ0iryx5iGDJryZG5hHIFONbdzO5ze8zGW
	 wusG24BnzqnhBOV3a+fkfajpOuxv2TzP3AqS8HVVpLMEaiCqqr93fpxGoA7VvXsayZIL3
	 MnoB4fInH1B2s3xr9bYnmck5e+yaewbHiEc3IF0a21CKGRe+8XMJR4UkB4h+DXrVc2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S/CVfU/UbSbefNhoLodu4v1igpgOXqLQMKXW2rHhl/w=;
	b=0xgOQsLbGb/lqSV3MQQZgTbtzx59qIQdC4tRwEN+eSZtq4Nx+bys3LfN0x1nRUjYE3r4
	 4/7KAA5Mih9TFb9423Jappad9YFpL7rZWQW2PP4eUa0pwDSU3DkWwMvAX+xESxLcFlZ/z
	 voB5+7g409Ifm2ZGmYULKPk1XQN0NfVndTxbAt4oaJXq/g1o4gBC5eagU4C0a4hM3xBE4
	 7qkKiOn+eaGK4kXBq4FO+HrDGp8r61zlB/f8tGz1Dv9EgSG+yIltBCLymK/i9YIRbrK+J
	 aT7kbuI5HcQm3SxLnUbvYNn3DR2W7rPf4jAJpUvaHGibmlyBVCd6u/RhGo08Yujbi8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObMMMHzI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBA7606A33A;
	Thu, 10 Dec 2026 20:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObMMMHzI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE09F1F00A07;
	Thu, 10 Dec 2026 20:08:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933334;
	bh=S/CVfU/UbSbefNhoLodu4v1igpgOXqLQMKXW2rHhl/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ObMMMHzIBu3pxYCznZqnPkeYl7sJCwo+Q6aPU4zQrrxecWYhcDBZC0eYu+QSlXXL6
	 JLytAyVN0wltBhVcm4ZCSSflw+uYjfr0/bHXeLZ0ZP3CBaiIyfJIdRMllkAh8U0UYL
	 UGcu7I+fcQdHYtISmaetXGdrDItarE3mLGEQCmjqPxfTiH71PfBP3BYUQm3AC4fHBr
	 XotZidqTIFsGRYK/S2YKYGxR6N/4D5R97pojFVXppOIV4lodzHc/fzSx4QgSFTYqnP
	 NlGomCLmhKgXQ3zLSma8j9YCM2HAwzcog2CbvTPxhaS6p1pzlEnIjWtbh4dRGg3Jz1
	 46zNVEKNa34qA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Akinobu Mita <akinobu.mita@gmail.com>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 11/11] dmaengine: dmatest: Avoid unsigned underflow in min_odd()
Date: Thu, 10 Dec 2026 20:06:13 +0000
Message-ID: <20261210200719.3541000-12-lee@kernel.org>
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

