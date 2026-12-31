Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746755;
	b=1L3p2m0XjSja2NtLDuEhc07Yzb2A/TL/F7XDxVD+PdV9ZIDa4VHYE4hI3nTbaITd4hmQ
	 FfRigVGI01CeOyFe00ydhPlc0FWVNvAY2mCbNx7UsB2EAH+WdOq8+KBhBg7h7H0KObDSP
	 CCfrKJIXayOZHsQXKmqnBS8N/7/eCS3IyZ9Tf8hvGFNzTNLSjiO0KFQuoYFeT9AyBSFj9
	 l04Iskyq/GpbT8lB4L53S5txXuWydfu9bDkN9d9btPpE95gDctLTQqg4zkyAbo5TMe3s5
	 5gq4bTmbFVUO3jxveeSMIcV0b+k98wlo+T++ZO3GGOan/zTqb6wMhHlDQwNq6IVALoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kXeY2YWU9EyxKNJv/+NlhK7qXHr6joPq2nLlZqL0EI8=;
	b=HtrlCdW29G89wwtOrqHacJ93V6jWD+y1AIJUvavexRm+M2K8VrHGYc4sChK3O2e+viCi
	 rHeFr10Om8KaK8rSc1WqD+Hu9v1yp9jmB8AYtpaj/TFooLk/TCf36MqNZ0pwRAkTCIiLn
	 ilueErcgWZB7B3UBfxJg2mdGX8oABzTbHI/1lEUImlBlE3decWz3Xc/zxm8kl0aYBJ+gr
	 lv+pGdwhAmvz7f9miGj7ILXPzH7GjTcbYJNzWxOVX9Zz9txq+h7Q8Jc/K7n4b9SBJf8y9
	 XK2tPP+QJu88dQVUnokzNTVdvSFxsKiQemYfeYbOfB8MXKv5Bt8N31AV7cCCHu0J4ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olMWirHN;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB8F606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 19:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB8F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olMWirHN
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so58504475e9.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 11:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746753; x=1799351553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kXeY2YWU9EyxKNJv/+NlhK7qXHr6joPq2nLlZqL0EI8=;
        b=olMWirHNGJkXxB9tiB5vQe2rUtuUOOnSz6VknblVAsAs0xCqglRUkkO8gUdtHldm4R
         k4EJ7v/6uriLdLXHu6FakIDPqJOjvVcZXj+QAWzhAnEUhcW4EXDyGgRUdC8TpZEA+Zf5
         MBQQGmQik8Y7Xo0FkksRbSgHfOtkRZKE3Q/DMHK4CYLIFTroIjAoSVmQxxz0M12SUmhJ
         pJm165mTg9Xr1UpVzNv5Et63xp17uTfRGhgRhTiect8YvkfubgJNxOfyisc/Cmie781+
         SwDnLDwK+sH4mTXdAa4bcpfpnmUYqFq7ltWfNzgHDG5vcVrHqHSCMb3wB3gX+EDrlivV
         8RZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746753; x=1799351553;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kXeY2YWU9EyxKNJv/+NlhK7qXHr6joPq2nLlZqL0EI8=;
        b=ZeZ8XhTk9qQAq1XlU5+bxqDpoOlqPDD7kaFUoEy+3HQqPMm9gLcHb0UW4N8zaBaNGk
         f0IG4/hEBfEvhl97/5I5G+pKcgWp/hoxQZE0sDkndFd+3/FqpbhN1ZT7uadtHhCcNnp3
         fEpAkraGRBNx+8hvGMdd9raU3+hFSktBEB6r7BO5XIi9K72tKulb3pabUfEMf0rZDU8p
         lky3+5s94wOOdFwcJXM1B5aCKep4jER1ancsDYcSqhWH+Cv4o+unZgqJ4sMisoV2oyMn
         lN8nilrv1i0RLVdsMFdSKfPsd3/TxUU4YN1v1bMveT4H2R0nM8zSIJV/q4Vz/Gj+gGL3
         u1xw==
X-Forwarded-Encrypted: i=1; AL+hErGckCvIJtLmZIVhCif/Mjk1QHC9dvo68qOjPcd2VTCVR/rRtxwApSxSIgTNhTUT1nZ5QGkbwu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPpthJN9MbzJ9a0BFeiMx7jbKcnj7C11/asGnZFr1FX6CESIgM
	KpVrr75eNGwq9RonkQ9soKkh7T3xp0wXnZnx/jKNr6cAAg4i/iwpT2I=
X-Gm-Gg: AZFdTZfpxauFWf9EqlvmI21leyu5zcB1Ml5I+OWB0veX0FHuuVoz+fnCAfJtulpooxy
	zNbGUn7sKHgdYlVsAEQ6GapGTr1tknTjlan26sI1Da7TNVTpvnCpKYczbOzXaIoAcf2UOGwXOSe
	mB0gKF6K9q/N4vgQ9vzVc9xVWOM/QmDuRm5zy0Hy+7LefQl4owLp76JL1CrQwsdlkA3yswyEerd
	8kDVNm32cYh4RpsOGXtt0HrESc2XTXJVtl+F+OJaC9pVdWVzm+VN2juu0m5LE9XThh6NwIa4uSL
	AzoTQlBIFLEcsRrwfB3t4jSkhvraWJXHqg/vJffxU1+9b+lMcVkOlXPAySWaOEPd5kgi9HjEjhN
	YwNL1xa9bgedsKVziu3MAMDG8RrGRLBS2nXjC7EoFCshWPrbZcLA/QUvfIzLl8VtEb4AlEN3oiM
	Gg8JKzGwjUgi0Ke5dqi1SAppuyInKV/NHNki7br9r2/uc87aOXmEdhprn0knySla/if6OItEEc6
	W0r+FVsIKCUMVHrbQbLB7QDtEspblEA6n/uJ9TJFQ40sRLqzT8tMVOPruc1D77nqWFgvzPOAZGu
	c5ph9HQFel8bwW0PKgQAGF4Jci0VY9afO/QUHO/fZw1243hisfcA3WPtGw==
X-Received: by 2002:a05:600c:8b6c:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bdcf8e8545mr466921675e9.34.1798746752589;
        Thu, 31 Dec 2026 11:52:32 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm778979465e9.1.2026.12.31.11.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:52:32 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>
Cc: "K . Y . Srinivasan" <kys@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Shachar Raindel <shacharr@microsoft.com>,
	linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH net] net: mana: prevent integer overflow in DMA buffer allocation
Date: Thu, 31 Dec 2026 19:52:22 +0000
Message-ID: <20261231195222.4076988-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

mana_hwc_alloc_dma_buf() computes q_depth * max_msg_size to
determine the DMA buffer size. Both values originate from the
hardware channel initialization. When their product exceeds
U32_MAX, the multiplication wraps around, allocating a buffer
much smaller than expected while the subsequent per-request
pointer arithmetic writes past the allocation.

Add a check_mul_overflow() guard before the allocation. This
mirrors the fix in commit 0c5517452422 ("RDMA/mana_ib: Fix
integer overflow during queue creation") for the same pattern
in the RDMA path.

Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 drivers/net/ethernet/microsoft/mana/hw_channel.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
index fb9f38f65911c..9cacbc76fc339 100644
--- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
+++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c
@@ -470,13 +470,16 @@ static int mana_hwc_alloc_dma_buf(struct hw_channel_context *hwc, u16 q_depth,
 	int err;
 	u16 i;
 
+	if (check_mul_overflow((u32)q_depth, max_msg_size, &buf_size))
+		return -EOVERFLOW;
+
 	dma_buf = kzalloc_flex(*dma_buf, reqs, q_depth);
 	if (!dma_buf)
 		return -ENOMEM;
 
 	dma_buf->num_reqs = q_depth;
 
-	buf_size = MANA_PAGE_ALIGN(q_depth * max_msg_size);
+	buf_size = MANA_PAGE_ALIGN(buf_size);
 
 	gmi = &dma_buf->mem_info;
 	err = mana_gd_alloc_memory(gc, buf_size, gmi, false);
-- 
2.47.3

