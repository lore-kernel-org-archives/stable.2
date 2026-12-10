Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910508;
	b=nCxbFcogSZAfDyNsLh/nW8U5SDAv3G1VWdZF97v7P8IJbwNSq/CnLLBdn7nAlfeD1pUL
	 bjoWrh6A3ym1Mt7Q3kmeZZwZlVy4eKGRcCFZUZp6eCJMElRgJpKRwAGG7n3j5wVzp3+QV
	 77XywNbOKZ57cioJBcBaKHUB14hmfXvasFBGJmbs3ttsUuaQ8JptXOX2mpQy347ihdUpe
	 8S9KmkBl12xc17sV2+61qQGeBeKicIe9ymRBsa5CoJ0mrS0eG8iN65HcGCH7wg+DxYGxO
	 9/yrblR4qlRAUzCi6x2oVPV24yZrWdI32iIXmG2eZ3aQRSxkMTE4PuKiXWCdrwqQJBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ig383HMVOJXHR87fP4QY3NOOL+EHXY9KYVEt+zuvnQo=;
	b=geGDF3U2DVEO2FM9Pfxs+P2Ev582PZzlrNHWcCJ3ZulxPSO9EQYxvU2X+T5Yj6Lnh/Df
	 rjCk6HXkPvmeeTRnToo7phsjnVQxD5MO9EznRUV+r+VgE2J/ZHWPqxJ08cWf7t+3AYiQi
	 JQlSEhdSO8Mu8/ybF0U1Dgvnz7Za9bh/BPweM3JkN600TNqU31V3aD0ELbz/TJdbF6yIc
	 hDetv0Z8qHx0PjWZVOPwhfjw1RUlHfg+zvf+II5o+g4YwhcU3gBWW0FB2ngbbPn1kZXZ5
	 5KLVa8O6uGseAFKiHqXsQE+LGkfM4m1sh7IC5G++ZJcreM+pF2TQPNLBKa05EM8w/bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7B25yAw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8750606A31A;
	Thu, 10 Dec 2026 13:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7B25yAw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B87551F00A04;
	Thu, 10 Dec 2026 13:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910508;
	bh=ig383HMVOJXHR87fP4QY3NOOL+EHXY9KYVEt+zuvnQo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H7B25yAwYaDye8vVDCJ3yko7mtD+HD//H/Xcc0g4zWRYdIClPTMB/aJ0EHUVkWKy4
	 Op1MWRChaZ5vp3qnElrKnLR33Dn8M+8Fjhz0YXMHOFC6X+SHRhk6cOJvLn7JkrtfEj
	 4kEDXBU3pEVnvDYQAYX/NdTfve1nwuP2WzvJ7KTiO8hnpvJ4DpSf2r25sNZtSsXCDx
	 GUrimFNvIWimwpHCDQqo2O8zK64UydnyTiGbVE0SwVzQ+fpFu19NyW+B1Z4AyV+603
	 7e54YEmV7+Vgvw901e0Sclp/JRvBEAqNfiPPu03l1B864S7oHgoSe5eMxHE8Qbp+ma
	 tu3kb/ejkzxNA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Etienne Carriere <etienne.carriere@linaro.org>,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 9/9] nvmem: stm32: Avoid OP-TEE session leak on unaligned writes
Date: Thu, 10 Dec 2026 13:46:29 +0000
Message-ID: <20261210134717.2443039-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210134717.2443039-1-lee@kernel.org>
References: <20261210134717.2443039-1-lee@kernel.org>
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

stm32_bsec_optee_ta_write() opens a TEE session via
stm32_bsec_ta_open_session() before validating that offset and bytes
are 4-byte aligned.  Because the parent NVMEM device registers with
word_size and stride set to 1, an unaligned write reaches this function
and returns -EINVAL directly without closing the opened TEE session.

Validate offset and bytes alignment before opening the OP-TEE session.

Fixes: 6a0bc3522e74 ("nvmem: stm32: add OP-TEE support for STM32MP13x")
Closes: https://sashiko.dev/#/bug/linux-b95e4408-6d2d-4b55-a422-f96cba011647
Cc: stable@vger.kernel.org
Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Patrick Delaunay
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
2.56.1.987.g2ec0ab4260-goog

