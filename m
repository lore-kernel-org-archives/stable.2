Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286396;
	b=ZRxnlF0I3cRG/ufjeZ94SHYRc+P/ED5Mxhj4KwQncbHXf/U7UDvG8n4zY6pfaF2dqf0N
	 +GIG/nebO1YbZxzNsiTum7/WIV74DnBHOnUqWHSZoVV+vtUEPeHy8qRTnva8t1+5u8FjU
	 FBrDfP1fKxEvEcrpqBIuGC5BL3Qtlsu6scMKrK5TbNkJtVOYoKHJ9+j1RyEuo3q/fVv7h
	 sSBXhEg6GG7t0d5SUGTGok8rPJVMF8C0fwU2uFB5q5pNRBWza7Of65iQgvSYhZxf860LU
	 hkloGoPP5uMPpv0eQ7GGA3ax82wiBze0ITsOoF3cWj/+hyZQBgndb1B6+RBaKFf6NdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286396;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oxCjKHPknQxJ0lBdEseis/WgFRsnDlZEueXp+r2PMrU=;
	b=03E8ajiyuJjWTs5Ia8urvrlB1vrM1hyhPtgqx0frwPAV3Ru/bk3sr7PJ8MVEfqpphOHI
	 Xna3cmPcPiR07xgYbVF0DWB4T2uRWc619iq1A/hk5AyrNBgqxLG+cfcosluSwMg1i1xDn
	 d2NoJC21Qha19kAOazwtp8z0ObmwQHHwhAHvveAxMPN/W3DfpD3hM90oxcrpjg0Lx/1fv
	 gwUjDR8HlyR3SyT7C6+n26MegxOvMmzhT6RCH9nEvMvA9hzWQ5NpRQt47r6quaDbI2JA5
	 WMRWW9LFmHwpL7n+l1ZcMpxnz7srwz36cuUT2lGInWcXd+7cKkjcsFPJ7w1hyUnMh+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YelwwY2b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F8E606A6B0;
	Thu,  3 Dec 2026 08:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YelwwY2b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E77A71F00926;
	Thu,  3 Dec 2026 08:26:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286396;
	bh=oxCjKHPknQxJ0lBdEseis/WgFRsnDlZEueXp+r2PMrU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YelwwY2b11NKLiecX1Z7dvzME6YSzyGuI88s8kP7v5qVw5w6BU9974LoOQSv+PFJa
	 rs105xrp6Mb7tPUS5av5z3z9YFtfTJIwi0vc/gslvb9J2YSZCtfdT8FSDAuOZG/FDs
	 SSiyTBCkLOq2d+vWbeHQd89pzRkDF4T+yXyeiwPRG1/J+XbcKtSvPIqhbhwsuoos1g
	 VVBv9jbcB5bLgCWQKV7d6L4I86M+dXJAvaBqJ2gClkUlNLQ9Jr0LghD2Mn6jw6X7Su
	 rcdK2xnXV9RRuvCYpP05HRnsPjzNP2m4fKO1n0WKD3MXuam6p8bIV6mmuuE1z5P6Bm
	 FtGVskeVtcjbg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Etienne Carriere <etienne.carriere@linaro.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 10/10] nvmem: stm32: Avoid OP-TEE session leak on unaligned writes
Date: Thu,  3 Dec 2026 08:26:11 +0000
Message-ID: <f53e9d28b35c2d6d6564d651a87074e602aa7223.1796286324.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796286324.git.lee@kernel.org>
References: <cover.1796286324.git.lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stm32_bsec_optee_ta_write() opens a TEE session via
stm32_bsec_ta_open_session() before validating that offset and bytes
are 4-byte aligned.  Because the parent NVMEM device registers with
word_size and stride set to 1, an unaligned write reaches this function
and returns -EINVAL directly without closing the opened TEE session.

Validate offset and bytes alignment before opening the OP-TEE session.

Fixes: 6a0bc3522e74 ("nvmem: stm32: add OP-TEE support for STM32MP13x")
Closes: https://sashiko.dev/#/bug/linux-b95e4408-6d2d-4b55-a422-f96cba011647
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Etienne Carriere <etienne.carriere@linaro.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Srinivas Kandagatla <srini@kernel.org>

 drivers/nvmem/stm32-bsec-optee-ta.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/nvmem/stm32-bsec-optee-ta.c b/drivers/nvmem/stm32-bsec-optee-ta.c
index f89ce791dd12..7ffeaa4258a1 100644
--- a/drivers/nvmem/stm32-bsec-optee-ta.c
+++ b/drivers/nvmem/stm32-bsec-optee-ta.c
@@ -211,14 +211,14 @@ int stm32_bsec_optee_ta_write(struct tee_context *ctx, unsigned int lower,
 	int ret;
 	u32 session_id;
 
-	ret = stm32_bsec_ta_open_session(ctx, &session_id);
-	if (ret)
-		return ret;
-
 	/* Allow only writing complete 32-bits aligned words */
 	if ((bytes % 4) || (offset % 4))
 		return -EINVAL;
 
+	ret = stm32_bsec_ta_open_session(ctx, &session_id);
+	if (ret)
+		return ret;
+
 	memset(&arg, 0, sizeof(arg));
 	memset(&param, 0, sizeof(param));
 
-- 
2.56.1.911.g883d8bcb20-goog

