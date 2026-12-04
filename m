Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351201;
	b=loB9TU/qYIbZBEEplg++mjvb1ZdbQowSisSUyUuCWoS/H/7yFnpcymRe0/r/yZTXfEOP
	 yGXvd6+68IneUVp/Mw0n/dBElV7wYohcAOvBIAQ8pVAAqKf4h8n2kgGtfle77c2l2O/Ni
	 SmgNBDiniPegL3LEpbIV+tpxZOSgI0hDNxqkILIgzQvCmZfqiXhShYWddfuJD4rcv7R8A
	 rURvmQ0MBz5W/KC+KojgmBAdBNI4HyuepRm2asDsayijOOS5IGTDyc8DDE7Qop6FQHeOf
	 CAi6IUNcghw+NXRcfJ/XUjV//SYDu8wwuovX2DSW17rKAtHTxUL85B+ygWP2SDCuxDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351201;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=bA0Zl0KBaOZ1zXAjMbIMjecrVW4JAwqbgiCF+5XIGeA=;
	b=rryKz7Udzq/ZBD9sSQyzO7bGkpreCbnc241kW4BshPXf2wrQmrbLHCnjwFTYZ6tFeitE
	 a2xS549S/nR41bv8myRvHB42/nVkBxYSOukye/eJ/aGMow5pH0/5ef/XwAHfJ/hB9E8zG
	 JTpiIANsiHPQdq8r3gEK772NQD7YHHK5hADmQ6IoBbVH3gHyrdzc8auCA1CbXUYsxcLA2
	 ooZK6ky1YUopPRt77YLaNSOJUpxO3X5i0qD4wkK0tF93PwFKx+FuZjv1K9PWc7AsKZ8v5
	 H5XS8nQkjZKxNefwOjw7i3lIFAukGVH4421JoC+4xf0XU1PesP2wZkwzKinpb1H8I+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aUOV+ZkE;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0648E606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 02:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0648E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aUOV+ZkE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796351201;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=bA0Zl0KBaOZ1zXAjMbIMjecrVW4JAwqbgiCF+5XIGeA=;
	b=aUOV+ZkE5fPf4aIT/a1jGK3Vk9UGldm/iX4LzKgJDlovntb5K7b5w/mLllPiQ+0dxlT2ST
	udqxFe10o9t73IL2SJZO/+cXQY+0ry90cmdb3vINiqC27BatI5xOck+Ujgs1yp5B/o3R5X
	RyMuIiOsA1F730aF6fAUgTonY2cPzT0=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-604-UlZvSKHqNEK2tLCccL_Dqg-1; Fri,
 4 Dec 2026 02:26:38 +0000
X-MC-Unique: UlZvSKHqNEK2tLCccL_Dqg-1
X-Mimecast-MFC-AGG-ID: UlZvSKHqNEK2tLCccL_Dqg_1796351196
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2D1A5191BF1B;
	Fri,  4 Dec 2026 02:26:36 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 319D1180A1D9;
	Fri,  4 Dec 2026 02:26:34 +0000 (UTC)
From: Bruno Meneguele <bmeneg@redhat.com>
To: linux-crypto@vger.kernel.org,
	linux-tegra@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	herbert@gondor.apana.org.au,
	akhilrajeev@nvidia.com,
	thierry.reding@kernel.org,
	jonathanh@nvidia.com,
	thuth@redhat.com,
	Bruno Meneguele <bmeneg@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: tegra - Fix empty message check on cmac final()
Date: Thu,  3 Dec 2026 23:26:32 -0300
Message-ID: <20261204022632.462133-1-bmeneg@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

The fallback tfm is being called on tegra_cmac_do_final() with the assumption
that the message with nbytes == 0 is empty, however tegra_cmac_do_update()
always keeps the last block of the message, full or partial, in the residue
buffer for tegra_cmac_do_final(), while req->nbytes is always set to 0 by
crypto_ahash_final(), meaning we have a request with nbytes == 0 but
residue.size > 0.

Checked on a NVIDIA Orin IGX system during its self-test:

  alg: ahash: tegra-se-cmac test failed (wrong result) on test vector 1,
       cfg="init+update+final aligned buffer"
  alg: self-tests for cmac(aes) using tegra-se-cmac failed (rc=-22)

And no self-tests failures after the patch applied. From /proc/crypto:

  driver       : tegra-se-cmac
  module       : tegra_se
  ...
  selftest     : passed

This commit changes the check to use the residue size instead of req->nbytes and
also free the residue buffer on the fallback path, which was being skipped,
leaking it on every CMAC of an empty message.

Fixes: 0880bb3b00c8 ("crypto: tegra - Add Tegra Security Engine driver")
Cc: stable@vger.kernel.org
Suggested-by: Thomas Huth <thuth@redhat.com>
Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>
---
 drivers/crypto/tegra/tegra-se-aes.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/crypto/tegra/tegra-se-aes.c b/drivers/crypto/tegra/tegra-se-aes.c
index 0fd1d7035899..122c3345b7e7 100644
--- a/drivers/crypto/tegra/tegra-se-aes.c
+++ b/drivers/crypto/tegra/tegra-se-aes.c
@@ -1647,9 +1647,11 @@ static int tegra_cmac_do_final(struct ahash_request *req)
 	u32 *result = (u32 *)req->result;
 	int ret = 0, i, cmdlen;

-	if (!req->nbytes && !rctx->total_len && ctx->fallback_tfm) {
-		return crypto_shash_tfm_digest(ctx->fallback_tfm,
-					NULL, 0, req->result);
+	/* After update, leftover data is kept in the residue buffer. */
+	if (!rctx->residue.size && !rctx->total_len && ctx->fallback_tfm) {
+		ret = crypto_shash_tfm_digest(ctx->fallback_tfm, NULL, 0,
+					      req->result);
+		goto out_free;
 	}

 	if (rctx->residue.size) {
--
2.52.0

