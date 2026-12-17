Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521890;
	b=sKt7nKYh1eCfC41FQoXkMWEpejEG9mq/4SVAhLaGmgU65RdoAFhjNNpHZFXc3kIGS4ng
	 ycFq1HLbVdK7ZSUCUVP/juuoUIaHfXRgtjggnWk44U6TSecm3TrvI0IOXRRgtFp1OeZA2
	 u4JDBl5QHnsUI5Hf83qcHyIEuiNShU6Dt/8OW+6oaGLyXgE76aECqM4sCJkKY8Nc4+1qh
	 PBnWpsJissHms/vbrbGnG/fvZb1dZmIDeDOysoWjgHO1UEg40xISfylTSG8mB51atztuA
	 2x4Sda3px2xi8cJ0WzFF211rOI8LqgqTw5xl79b6OEMeovIDBhVSmWCNIXZDCNyPU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iITwsrse0lIN/JHFizreKgZFPH+VNFbq46bFEgU/EhA=;
	b=T9e3UA3GpCve8IVkNMmQg/ENsCCThIR8zVT1jVcyJF4fXvrl1TlP9JGvANqq7crg8c/Y
	 9yvqsPu3ELpOdsx57AsDmJKnZUoc7YB+y9iz2a//S499Zv94Y1kYY5nSgDTF8rmZ/uHpO
	 vwnR/aH1i2WnvcniAduvoYTH+EBhhZoH4QmR4IokFqMHqcGdusKM2Z8UtKO2S37KkoF13
	 BtHT9fMpSiC0IGbCBwNBf1+odFMSIfgHH+ciB1XI4o2ZY2Ra7wPSnxuN2Gp/+AWrnuiMg
	 dEk91V5qihnJW34hb6L5ElS7C/SgS3RQKa8gx4FUipgRFvPncnneae1By+D4M8/wbEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHPTQCSF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB06606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHPTQCSF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE2141F000D9;
	Thu, 17 Dec 2026 15:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521889;
	bh=iITwsrse0lIN/JHFizreKgZFPH+VNFbq46bFEgU/EhA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nHPTQCSFYv2HW1sHh5xJUAIQFGGT7CIiXi1rPLFJ06tHFw3VAjWPBM8KVYa+nGnV9
	 HQAEmFyTTm7RJzJ57npZ1nUTNRXMH36POh98yUDiYMOum774ba7Fg1VVZtOPzeaGbl
	 YjbQ0MfptHQI/H2hYXancgtsbnLlFbvIlgS5xpCXplRPpNkAU2PFFldm8c8E2ivS8p
	 29UKwvY1nyvLu2qo9VUhyOmL3PoH4Alc1dZT+ps0zdO2soisSvxo2dFnhoiFUM2I4n
	 5M4OQG2tg1n0awSoG/h8gnQLQufsK78Ocjdtj9rSJIGy1gQjx3ktHvk1a9ZXhHKvgb
	 CUdmOUtl4uMQw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sanman Pradhan <psanman@juniper.net>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] nvmem: core: reject reads and writes beyond the device size
Date: Thu, 17 Dec 2026 10:38:07 -0500
Message-ID: <20261217153718.3168832-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121605-dugout-radiance-8085@gregkh>
References: <2026121605-dugout-radiance-8085@gregkh>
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

From: Sanman Pradhan <psanman@juniper.net>

[ Upstream commit ae35ac13e1a527e9daae791598cbb1c11e0026f9 ]

The nvmem core passes the requested offset and length to the provider
callbacks without checking them against the device size. The sysfs
binary attribute is bounded by its size, but the in-kernel device and
cell APIs are not, so a caller can request a range that extends past
the end of the device.

Add a bounds check to nvmem_access_locked(), the common entry point for
device and cell reads and writes, so out-of-range requests are rejected
before keepout processing or provider access, rather than relying on
each provider to validate. The subtraction-based test avoids an
offset + bytes overflow.

Fixes: 69aba7948cbe ("nvmem: Add a simple NVMEM framework for consumers")
Suggested-by: Srinivas Kandagatla <srini@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Sanman Pradhan <psanman@juniper.net>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-10-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: Moved the bounds check from nvmem_access_locked() into both nvmem_reg_read() and nvmem_reg_write(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvmem/core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 788111fb3495e..96136a90a8ca2 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -146,6 +146,9 @@ static int nvmem_access_with_keepouts(struct nvmem_device *nvmem,
 static int nvmem_reg_read(struct nvmem_device *nvmem, unsigned int offset,
 			  void *val, size_t bytes)
 {
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return __nvmem_reg_read(nvmem, offset, val, bytes);
 
@@ -155,6 +158,9 @@ static int nvmem_reg_read(struct nvmem_device *nvmem, unsigned int offset,
 static int nvmem_reg_write(struct nvmem_device *nvmem, unsigned int offset,
 			   void *val, size_t bytes)
 {
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return __nvmem_reg_write(nvmem, offset, val, bytes);
 
-- 
2.53.0

