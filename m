Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025010;
	b=Abd7VKonCKma5E42k6GWmnKoeo2+We3g7GQfdmR0af/IOWV9u/0niGHUqQiIONmQ3Rif
	 dJ4C7DV6FndocSnytm92IPWyf1kZFn0wUVyC0phfo7jxOtashdBevo/48xRPe4oi+z3Ra
	 RnQIvO4aMUHFJJ20EXUicBowaMteCU2xwG/QqoLsIuyDnT4ULedObpIfTxxJqWb+vUrbn
	 /g42qvTilinhkM+8rWYKZUy6H8DoQAxPKfkw8ZPMEPheF7lX5ZzzcrQ7RKMwMCdl0pAJt
	 RRx/3dAp8hPvzXBaYiXTn+7CfFNHCIH9T6j9xd/H9LeOU4s9Tj5pVmEiSTVcu4KzkyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025010;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WcDHffC44SRP6w8KxSbeCzaGKzbM7kaqdtE8jmNwf0s=;
	b=nZV6Rajx7EdVJ3O2O/kxLicl0eWRFqApmktISE00Qju2ykLZ/RMl3ku18isH2n/GbBf7
	 cw1Xc7q2Bko9dRd/wZuUkdmsRG+JVkrIbBHX3jO7BChRnHSQJyFdgcBBntzdWqCHOt+dD
	 E4B4YqyHNebQ3N0sPLFZjlHQO06C2wh7GXP85rcwafacQE3pJr79FeQdLZ+gMMzIz2KQJ
	 8elvRLxIRhPE8ycWAULINw//ZS3E5ULtkjilmXPLlsuX1OQljdcu+G+4RebSP1SYSwJGe
	 AJApP0BO7w2OX8i0Z2Vhso16Hx7uBxvKGbS1NgdIAfYItvtnn01ZNNnuoBkwOv6IWyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0gUxhpE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A14606A31A;
	Wed, 23 Dec 2026 11:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0gUxhpE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D52E71F000DB;
	Wed, 23 Dec 2026 11:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025010;
	bh=WcDHffC44SRP6w8KxSbeCzaGKzbM7kaqdtE8jmNwf0s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I0gUxhpEEsuseQ307kddY7f2+sqMBT+5WhZ/Z5CGlTnnGjsJZRFlcFMxliGK9HImy
	 P5w0aEs87AsfmsSr/Xq5qv8cprOXXtwqyF485JjA3Lexi9NM1d5fLhmtLgHgZRfPbP
	 I1BP+KtOtlXP/m52a/xNm/fNcA5vmwKvjjOleea94JGvbwEXCQTQOYQDxQaixoaxr6
	 2/qM+IVtSDSdZzyg+fiQTjdHleoniTdn6UeDn1eTwDQ2bFgOyXLkBQBFEh5Jr41rwR
	 ZIdfu/akJQ7kJvNx3Vy4Jp1N2GaanEKxuuy2dJHMDnmOJDgb1LAjvcXWemZ9sxKnCs
	 brfxI6gvtspog==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: [PATCH v2 07/10] tee: optee: Serialise dynamic protmem pool teardown with refcount_dec_and_mutex_lock()
Date: Wed, 23 Dec 2026 11:20:34 +0000
Message-ID: <20261223112206.439748-8-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223112206.439748-1-lee@kernel.org>
References: <20261223112206.439748-1-lee@kernel.org>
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

put_dyn_protmem() decrements rp->refcount to zero before acquiring
rp->mutex.  A concurrent get_dyn_protmem() can fail
refcount_inc_not_zero(), acquire rp->mutex first, observe a non-NULL
rp->gen_pool, and call refcount_inc() on a zero refcount while
put_dyn_protmem() subsequently destroys the pool.  Additionally,
init_dyn_protmem() publishes rp->refcount without release ordering
relative to rp->gen_pool initialisation for the lockless fast path.

Use refcount_dec_and_mutex_lock() in put_dyn_protmem() so the final
decrement to zero and pool release are atomic under rp->mutex, and
publish the initial refcount with release semantics in
init_dyn_protmem().

Fixes: 2b78d79cdf96 ("optee: FF-A: dynamic protected memory allocation")
Closes: https://sashiko.dev/#/bug/linux-b5f17a7f-0f8f-4f04-918e-6dac8233df29
Cc: stable@vger.kernel.org
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Sumit Garg
 - Rebase onto latest linux-next

 drivers/tee/optee/protmem.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
index bf2c678108df..cf9e693b0ebf 100644
--- a/drivers/tee/optee/protmem.c
+++ b/drivers/tee/optee/protmem.c
@@ -68,7 +68,7 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 	if (rc)
 		goto err_free_pool;
 
-	refcount_set(&rp->refcount, 1);
+	refcount_set_release(&rp->refcount, 1);
 	return 0;
 
 err_free_pool:
@@ -87,14 +87,13 @@ static int get_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 {
 	int rc = 0;
 
-	if (!refcount_inc_not_zero(&rp->refcount)) {
+	if (!refcount_inc_not_zero_acquire(&rp->refcount)) {
 		mutex_lock(&rp->mutex);
 		if (rp->gen_pool) {
 			/*
 			 * Another thread has already initialized the pool
-			 * before us, or the pool was just about to be torn
-			 * down. Either way we only need to increase the
-			 * refcount and we're done.
+			 * before us. We only need to increase the refcount
+			 * and we're done.
 			 */
 			refcount_inc(&rp->refcount);
 		} else {
@@ -121,8 +120,7 @@ static void release_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 
 static void put_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 {
-	if (refcount_dec_and_test(&rp->refcount)) {
-		mutex_lock(&rp->mutex);
+	if (refcount_dec_and_mutex_lock(&rp->refcount, &rp->mutex)) {
 		if (rp->gen_pool)
 			release_dyn_protmem(rp);
 		mutex_unlock(&rp->mutex);
-- 
2.98.0.rc2.307.g244b56dba8-goog

