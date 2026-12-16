Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448276;
	b=CKmxQqDmKT9Iu3KqNJAOTEjIRyXEVspfU9pnej9XKrAQqYNGdC6WUIGWtqTbHUtTuvCC
	 RoR8oy2YwpAonjJyASABwuWyBs7NxCwOwUVccWK09M1hAldInjjjvnfdvVNWu0npGjcuF
	 c4od+2s4LT7Q+e4kqBbp3fGrYMX2sa8VMs5vlVWgQXgpncQ0R5o+s2hFueTkd+FbCNoe2
	 8DgSs2UZxb90nvj+CxRnLkC/C2fS7nJep0cSV7bmcBqLh/dxy6OLKBWEeegUKkDnNBuYe
	 H++RH/FvIc8PnbzKy/Lwk80GFU3VGdeayun3aIxcKabLt4nUWRBPOSv7qM6ZxGm9rbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LmKFwTjQ510aD0LAy0FwV3Cznmyu3q0RPU6R96RALqA=;
	b=yz596CdNzToBCLULWtlA9Uxagzzs2nbqnjDkScIHh0tNjoy/BOblO/q8ZZwzLcKCHMOi
	 AJ980Ih3drYTFSDeozkE8G7KbLg+MA1htlnlbJJRTXJfDD85ciIKu/OEy+wtOutP5zNyZ
	 J5PYKeo869cvJLQURcfCFBD5ELIPrKEh/MObPF2heVehBF3R4y94evW9BnClNqqqUgYJn
	 imwhDMl6+ZAuYy1hWeUyLKSyHaadJfbMrzQGGTXpApc1REuLew8vquHmk6E0IR8Mu3N/y
	 YUS5Vu0+bg6RXlxv2oNuJ1LePJoZYqvZrFTCOK7O4+7QL+7VzIBdPAVpX7scH1+h0XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YE6hLWTl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830BE606A320;
	Wed, 16 Dec 2026 19:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YE6hLWTl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB2971F00936;
	Wed, 16 Dec 2026 19:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448276;
	bh=LmKFwTjQ510aD0LAy0FwV3Cznmyu3q0RPU6R96RALqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YE6hLWTlC5V24GrJ3KBM9Fqn+39k7ptVRSlDUud2xP5665iDtCP2I/YN90WeeSDAR
	 AU9LGxi1MDfSlXNFS06Bl8FVIQyvquaWwLlBVVmYY7ePYfpvmKOz1aVqrmxwCS8/PN
	 IHKkTwsqaEvO+GoitdrP+ikx3Fm3wfxLqIs1QFamXMi8T7ndMUhvHtnHUhDNHv22ia
	 NRZwhJyxoBayjTNziB5MwK7nitwXlk8qBWnPGPLaTbSRM35Dymfz8W/rILCwrwkSy/
	 TuhHesDQ8kjX2OP2Y5Cd2CM5uWGsQc1M1OMeuU61F/reI9GYqKJ7rizXXgw6ktKI3k
	 YsuItqBEeUH8g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Akinobu Mita <akinobu.mita@gmail.com>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 8/8] dmaengine: dmatest: Avoid unsigned underflow in min_odd()
Date: Wed, 16 Dec 2026 19:09:11 +0000
Message-ID: <20261216191002.2963792-9-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216191002.2963792-1-lee@kernel.org>
References: <20261216191002.2963792-1-lee@kernel.org>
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

min_odd() computes (val % 2 ? val : val - 1) on an unsigned int.  When
val is 0 (for example, if max_xor or dma_maxpq() is 0), val - 1
underflows to UINT_MAX, leading to bogus allocations and out-of-bounds
writes.

Return 0 directly when val is 0, and abort dmatest_func() with -EINVAL
and an error log when src->cnt is 0 (before allocating pq_coefs on the
DMA_PQ path).

Fixes: 8be9e32b310c ("dmatest: adjust invalid module parameters for number of source buffers")
Closes: https://sashiko.dev/#/bug/linux-9e3609e3-36a6-4773-9317-c216e1791213
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Log an error message, return -EINVAL instead of stale -ENOMEM, and
   check !src->cnt before allocating pq_coefs on the DMA_PQ path
 - Drop Frank Li's v3 Reviewed-by following the code change

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - No changes

 drivers/dma/dmatest.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/dmatest.c b/drivers/dma/dmatest.c
index 2ae3469397f3..f66732eba995 100644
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
 
@@ -640,15 +643,24 @@ static int dmatest_func(void *data)
 		dst->cnt = 2;
 		align = params->alignment < 0 ? dev->pq_align :
 						params->alignment;
+	} else {
+		goto err_thread_type;
+	}
 
+	if (!src->cnt) {
+		pr_err("invalid source buffer count\n");
+		ret = -EINVAL;
+		goto err_thread_type;
+	}
+
+	if (thread->type == DMA_PQ) {
 		pq_coefs = kmalloc(params->pq_sources + 1, GFP_KERNEL);
 		if (!pq_coefs)
 			goto err_thread_type;
 
 		for (i = 0; i < src->cnt; i++)
 			pq_coefs[i] = 1;
-	} else
-		goto err_thread_type;
+	}
 
 	/* Check if buffer count fits into map count variable (u8) */
 	if ((src->cnt + dst->cnt) >= 255) {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

