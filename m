Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167642;
	b=tl5dqPDm1RpollODVcRxayt8y2hq9PKqNL+AtOApIwWCqFkgjhOEHL3Yckx9Lbev1UTa
	 oLbnHT/vu9Y99RNC9cjDDqVaI76EiBsRLbXuIa7ayWg7iJJSoeEsDdX5iMNr9CkwXSGPC
	 kwqn4U7HQNgl5+mrLhqD50SwUIfTKsJYrHkL7jfM9OeKtZoG08Jd43FX8Z7f+eMROycYT
	 fDgghJPsZ52p8KnhcRuxtYecl6VBVx6/hEf+5P6vKjAH72L2DtCekrTdeBWNNDliqO9nx
	 L2LfeiDs/RFDFQqhhkdGmVmqEBTcQ8soZnuJCAKt9lvSbjze8rjTyIi6kInXj55PCVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167642;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=puwlI8qsL8jKPXvbg6VrMM35gJMMATZkNPtowVv2VbE=;
	b=nUhaxB/5kqYSDuoCQTcIR3TQBei+xg1dlm12PUTzr7Vq9WSpKhWnJ+XucXkoVDKp2Cu7
	 olP+GgVoOloBy5E8aNdNao7jtN2DoBnufOL6urm1v+1QJVC+n1uz+/IpRxexIOg4z6UEJ
	 3edFwP7Vh/ZUFj5EJi1ftPV2Bk5GALQHhdIZUhyfd+Gb+YaRTLE/Jl9d2GeB3Fk7mYjvF
	 t0rVMqOqIX2poWq37QpFZhalmz67EYg3n0cW6FryG6vtM2zLxVzpuoEph3HsFdYUAwJDe
	 Y0o/A/YdIrLtnan/tg1cvfUCKgKb8jGI8kpptQTPrQTt8bz/PxAxfwJB0CF+520P9/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr3DztIh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB72606A33E;
	Tue,  1 Dec 2026 23:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr3DztIh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D58801F00924;
	Tue,  1 Dec 2026 23:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167641;
	bh=puwlI8qsL8jKPXvbg6VrMM35gJMMATZkNPtowVv2VbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xr3DztIh5IEckq2Y1Pd4PmlcmGs0OF9MbWXl4IG9/KJRPo2NwgMoSJF4DwxDCBqTe
	 1EtFDXxUguX4k/lpi7ahCaLt96YWBwsuyLjVYXu8QeqaRRH6PiorkeQEHf99Rjs//U
	 oMzj8DdepefV9Je8QnUEtUApa7vDOlW02zIvfne0rGYpKCi+vv+OkfaAa0iWg+W5vO
	 f8NNghJuovm1nTzo4tITHv4VMdV5TTDgANVZQGEnHm8XrE5MjFdH+o9Mm10CGyVjws
	 tH66HkFcD1UirRH1gzVn/WmbmfG9TRAHS1DPwegMzEX/dw0Jbm8Z9VJMjybmTrEJj9
	 708NAc2zQgvfQ==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Zhengping Zhang <zhengping.zhang@airoha.com>,
	stable@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 07/10] nvmem: airoha-smc-efuses: Fix the SMC function ID for eFuse read
Date: Tue,  1 Dec 2026 23:26:54 +0000
Message-ID: <20261201232657.537736-8-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232657.537736-1-srini@kernel.org>
References: <20261201232657.537736-1-srini@kernel.org>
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

From: Zhengping Zhang <zhengping.zhang@airoha.com>

The Airoha firmware uses SMC function ID 0x82000005 for the eFuse
word-read service. The driver currently uses 0x82000001, which does
not select this service and prevents eFuse read from working
correctly.

Use the correct function ID and rename the constant to
AIROHA_SMC_EFUSE_READ_WORD_FID to make the selected operation explicit.

Fixes: b7846af2e6ca ("nvmem: airoha: Add support for SMC eFUSE")

Signed-off-by: Zhengping Zhang <zhengping.zhang@airoha.com>
Cc: stable@vger.kernel.org
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 drivers/nvmem/airoha-smc-efuses.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/airoha-smc-efuses.c b/drivers/nvmem/airoha-smc-efuses.c
index f43c8c4c30ce..7ee8123490d0 100644
--- a/drivers/nvmem/airoha-smc-efuses.c
+++ b/drivers/nvmem/airoha-smc-efuses.c
@@ -11,7 +11,7 @@
 #include <linux/of.h>
 #include <linux/regmap.h>
 
-#define AIROHA_SMC_EFUSE_FID		0x82000001
+#define AIROHA_SMC_EFUSE_READ_WORD_FID	0x82000005
 #define AIROHA_SMC_EFUSE_SUB_ID_READ	0x44414552
 
 #define AIROHA_EFUSE_CELLS		64
@@ -35,7 +35,7 @@ static int airoha_efuse_reg_read(void *context, unsigned int offset,
 	struct airoha_efuse_bank_priv *priv = context;
 	struct arm_smccc_res res;
 
-	arm_smccc_1_1_invoke(AIROHA_SMC_EFUSE_FID,
+	arm_smccc_1_1_invoke(AIROHA_SMC_EFUSE_READ_WORD_FID,
 			     AIROHA_SMC_EFUSE_SUB_ID_READ,
 			     priv->bank_index, offset, 0, 0, 0, 0, &res);
 
-- 
2.53.0

