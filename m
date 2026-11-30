Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066725;
	b=fROT0lRRqJbuq60Fkd4ZZ+Dq6absuC+NPWoVxd7dbPgvX0uxIEF50xyJo8ofruE64ahT
	 SA1eUomaBvjgfcI+AcLXQDxAtmsX0RQTt8bmWax+35fJ+V8x9Soz0MUC6xmG7ywpff4fJ
	 kV3FdfadKWP2cBdldPCL6vOAtluN58Q1/34+f4P9hP/IGfP6iGfyYDQvH+gIYG6wY9WCz
	 BcSspsKGw79AzPdoH7RXVMevPrLMElCzuT8FTWAnZidW+ROGIRtuxNK1gYsS4plTIGuSS
	 nhM0A2vdRWZ8jqk7q4aDBhBLVakC1O48WIuzl7up1inphvEWxhWkcStus+BTd24D67A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066725;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:X-Change-ID:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id;
	bh=bSx/8nlbf6lfyOXaEPC61hG3LAn9yKEbHGuVGU82i2I=;
	b=zXFfpSSvAwNTTpEIXyZI0UbgI+g0GeRV9ZQ89uoA7TEDKG5oMrxyPE9rlJcImPXm9ETJ
	 VJtEn3CuWRgtITMama7Oq2SsZQP5982wxUOWtLni5uArDrQ2GVCwVCHPj+PYqib1Nr7UT
	 GBbww+xPzp7JiCY5tJT+SRStyRDry8DrfU6h4i9RZXmhprZULFG0R5McHxCWX95ZfXuxn
	 EzjPojpcFwh78an7MGXtf57sJVrtuBaXp+ePnRLetRmXzJxnKVABlK31VuZdspR2UmXki
	 pQB9DJ9pq6Npo4UlEV9nEi7OaHEvE7n1rMvrxz4XMUCmTBi/e8Qi6eGMPkYEG5NWtjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=EN9QrxRt;
	arc=none smtp.remote-ip=91.218.175.191
Received: from mta0.migadu.com (out-191.mta0.migadu.com [91.218.175.191])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A795F606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 19:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A795F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=EN9QrxRt
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TG4ZKn6/uOu0XlxMM9PhS9IuRfAj2MIj/m3FMv4RUek=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796066722; v=1; x=1796671522;
 b=EN9QrxRtDs4uqYV03uyXRxwKbh4BcYYTNcs9TLoz6sqHQ9kH8CeLMFLhbIdOw7Rq5CJqRySt
 NxCm9knqmrlpRnfItmiZq17dVVit/JdrSlYpPLN7LzjDkrTej94pNz/lsvRxYFP2q3MrOTzxCTt
 0nCJuvCptsifWBHg5PiaagMw7mUAIBwVpUxeIPgOrELsQaD6ve6Rk+5aj0n72JBQhbx2wflYoLs
 oNwPdkvU+0LeHfo7fnz4fwQAhFWVdzfHroBEq6S9Sw8tO2V2Nn5MIR4mGPHBQIrIAvcZApHy5gk
 D9DMQ/4gf396qdIgsxp/wVVnQPOiMfckqBwzgx+pGLZHQ==
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 92e8945128196b7a;
	Mon, 30 Nov 2026 19:25:21 +0000
X-Mizu-Trace-ID: 92e8945128196b7a
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH] dm-crypt: check the tcw key size before setting the key
X-Change-ID: 20261112-dm-crypt-tcw-check-40c734a01331
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>, Milan Broz <gmazyland@gmail.com>, 
 Vashek Matyas <matyas@fi.muni.cz>, Ondrej Mosnacek <omosnacek@gmail.com>
Cc: Mike Snitzer <snitzer@redhat.com>, dm-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Date: Mon, 30 Nov 2026 11:25:04 -0800
Message-Id: <20261130-dm-crypt-tcw-check-v1-1-8224a4d22d2b@cressey.dev>

Loading a table that pairs an authenc() cipher with the tcw IV mode and
a short key causes an oops. The tcw mode reserves key_extra_size bytes
of the key, and crypt_subkey_size subtracts them from key_size. For a
key shorter than key_extra_size, the unsigned subtraction wraps, and
crypt_copy_authenckey tries to copy about 4 GiB into authenc_key.
Triggering this requires CAP_SYS_ADMIN.

The key size check in crypt_iv_tcw_ctr comes too late, because it runs
after crypt_set_key. Move the check into crypt_ctr_ivmode, which runs
before crypt_set_key.

Found by LLM-assisted review.

Fixes: ef43aa38063a ("dm crypt: add cryptographic data integrity protection (authenticated encryption)")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
The patch applies to 6.18.y and 7.3.y. 6.12.y needs a context fix in
crypt_iv_tcw_ctr, and older trees were not checked.

Moving the check has a side effect. A key that the check refuses no
longer reaches crypt_set_key, so its hex string in the ioctl buffer is
wiped only if the caller sets DM_SECURE_DATA_FLAG. Other errors before
crypt_set_key, such as an invalid IV mode, behave the same way.

Tested under QEMU TCG on x86_64 with KASAN. A table with an authenc()
cipher and a short tcw key is now refused with "Wrong key size for TCW".
Tables with a valid tcw key size, with or without an AEAD cipher, still
load and pass I/O. For arm64, dm-crypt.o was built but not run.

Code and text developed with LLM assistance.
---
 drivers/md/dm-crypt.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/md/dm-crypt.c b/drivers/md/dm-crypt.c
index a7655bba7ce3..da0f90bb906f 100644
--- a/drivers/md/dm-crypt.c
+++ b/drivers/md/dm-crypt.c
@@ -616,11 +616,6 @@ static int crypt_iv_tcw_ctr(struct crypt_config *cc, struct dm_target *ti,
 		return -EINVAL;
 	}
 
-	if (cc->key_size <= (cc->iv_size + TCW_WHITENING_SIZE)) {
-		ti->error = "Wrong key size for TCW";
-		return -EINVAL;
-	}
-
 	tcw->iv_seed = kzalloc(cc->iv_size, GFP_KERNEL);
 	tcw->whitening = kzalloc(TCW_WHITENING_SIZE, GFP_KERNEL);
 	if (!tcw->iv_seed || !tcw->whitening) {
@@ -2825,6 +2820,10 @@ static int crypt_ctr_ivmode(struct dm_target *ti, const char *ivmode)
 		cc->iv_gen_ops = &crypt_iv_tcw_ops;
 		cc->key_parts += 2; /* IV + whitening */
 		cc->key_extra_size = cc->iv_size + TCW_WHITENING_SIZE;
+		if (cc->key_size <= cc->key_extra_size) {
+			ti->error = "Wrong key size for TCW";
+			return -EINVAL;
+		}
 	} else if (strcmp(ivmode, "random") == 0) {
 		cc->iv_gen_ops = &crypt_iv_random_ops;
 		/* Need storage space in integrity fields. */

---
base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
change-id: 20261112-dm-crypt-tcw-check-40c734a01331

