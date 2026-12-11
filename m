Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985792;
	b=zrZ1vBUXAkdgi27qNsebq9W+5t2iH1DXKYx1lvAc2+ETSPa83/hBgfd9uApiT+FCJIqW
	 ynrOlth1rqy3xN3EgGWMXJEfJVZuevr+hkxsH6mTTubHEJBHPhieHoxsh3jGrUh12Nsfi
	 OCSa8fTk1FLhRs93ykKOPdkTqlqPRxpHWV4FY8RiGuUGPGsGjhYFTYi2JY7ZPzOFdGG57
	 r120nkcTT1HmlGBdhrIhApmKU6Ycv0mUELCwIzVTz6mqCtRhNJwyJbUUDoToH10UGw+NB
	 6gyCsqk8Ue1rl0u/PrAd4PMOYFbvL5dwzJYb5wMNJVF+tICAwBm1tAeVI/AIVyENlyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985792;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lPSLnr011A7hyZQ4Oh7nRSGrPX7rA5KgWfVCtfDeses=;
	b=nrcpX99f3gd58X2RowEv8kMw4XSqX+p6eLEHnmmhRGb5mrrbpZkXufgc/DbY+ZFoUJa7
	 8d9MPxzjxILsAyVSV/HkFBUWNCw7HG1Ct/OfrCgfNv9n4+Rui79iVcr37nRCl34f/tMge
	 SdJMClIC3vRIfg5cgFMY6jpHN1njSw826ykJpPyR7CNOCPAY55XgY5Y28WNwlJ13Bm41l
	 Vi0cXIriR2Q5vDfx9Rc/ESCUsYa8PdGD5WHO3A2A+sitYDmEKQgZr8YYVX/oJ07Mnv1lh
	 n1gypCcy9yeeGNuDfL4Oc5j9tEAdopp/raK1p7nmyLLwCNp5iEm/x4AGoDUX942pUhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MuCHJoqc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7DF606A31A;
	Fri, 11 Dec 2026 10:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MuCHJoqc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B34E1F0093B;
	Fri, 11 Dec 2026 10:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985792;
	bh=lPSLnr011A7hyZQ4Oh7nRSGrPX7rA5KgWfVCtfDeses=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MuCHJoqcc0+4VgMnl0D9oSo8n1jBznnv+aPdzpNaljizuetgQWZiSE3NekpaSC3gP
	 HmJWipe+dGUenog599tYdtn4VkCftRk5kMgiGtt9QS/UX0GrroE8U8etKBaAVL2T5N
	 zEuxBrctTXdetbvU+g1T0cLwiVFooCnAJqT8MRAVHKaDfB/yrZWzbDYdZ+YU1lRdn6
	 34jCsf4HPM4EAwMuzCARCzOnGGXlINkIiMf1wJz+2qHxYMkexODyRfL2uF8V3EsLcw
	 eS2rM6MufRa+K9zJWLp4ZIehtOC8JMbNWjVEBaMHq/idopcM7hDogTNkf9IRDwypJM
	 Dnk9urUIXVZLQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/10] tee: optee: Serialise dynamic protmem pool teardown with refcount_dec_and_mutex_lock()
Date: Fri, 11 Dec 2026 10:40:36 +0000
Message-ID: <20261211104200.3403178-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211104200.3403178-1-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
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
2.56.1.987.g2ec0ab4260-goog

