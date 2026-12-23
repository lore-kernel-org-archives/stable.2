Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025030;
	b=2QC0qz79S62lBDq0+La7UbAsK9ctFADIblAu22Ve9wUvB8optepwUJHy8mP+6/fqh4Ui
	 fWfnn/3O38OT5sEPe7mQmNnhHpcWWvAMLUeNvf4DIN2bslkx21dTTxLckOwuhOsBTdao6
	 IKmQkkN/fnNHCqucOUySRB+eYx2jcYk6bnvWooPSrnx3c7q0d3AK0XWucZSbDFMWLCGPf
	 jv70vC7++zkOyNfW+duYpz7PzDRuuR+BzHMCNE199Bd2b3IVRyGK2AzwtvQHdOCjwuSnZ
	 JaLEojMF0lbJ3kZe0yADtMQ9eAeeqqmsXj1qym18ZjVCuRUdtYWwdxUT0h9kqpdIBqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025030;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vs7g1FQ2YyiesCmJiEjoQYrvkvVmUarVMtG9pH5CjIY=;
	b=PsGmtyl/Vr4VPmNjYyldgnNKIh8Y6GNaRdr4uE0K/ITbzgXZdFZU3F/9ziz+SWAsCruU
	 Kh4ltMrd10Dybrk0Ztw9lzVEq4aHkviE8kRIoGz11tdq1Ex+QcGUvkzVkKo0jKdn1LwSf
	 G7FhtUjmbv33+7EGtZAKwIRBN0Qhle8wGLhCS/eyygg7pEIOGmJVfeJTUFOyOYPubM8Xu
	 eIaVUkvCMEbsmClXgs97R8RfSsg/Mb3j8iosYPqraekrLAcCa/xnZJoainxU6Du89tyeP
	 gOvx4gjry/oJmxVJpWSsvxGBx+1qErip24DiF+Tj0aQt8c7Oy1x1YzQ182ICW/q/syQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leIj3lK3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2401F606A333;
	Wed, 23 Dec 2026 11:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leIj3lK3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8FAF1F000D9;
	Wed, 23 Dec 2026 11:23:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025030;
	bh=vs7g1FQ2YyiesCmJiEjoQYrvkvVmUarVMtG9pH5CjIY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=leIj3lK3gZOhVXXgCG9dmyX+8ChCOqsQZW65SqxFeTbsTBgN92UBkLUFNh15TX2EB
	 CD/TF1xTkoYvhFLWWvNOj9nIHCAmvd2b0F6jwGYyN36HLoM1TzXZ9H1xMoV5WZNNHZ
	 +x63vgdriAW6qifnw/RVY9VwE4Y2qwhrBa6oynLMPgCj/HYJyDl0DLm106Nals4Yq1
	 UntfZov80PdvoC9OnI8sMd2Y0YevmYw2scJXZ2HhL5gx0LBdsrWryjTFF59bu6Dty6
	 LwK5w/OodKlm+0IezDBX+W06qKkYrHBWRN4+LHj0mrDtNjh8v/fTG+cFQDH7PNfoQk
	 xkqS64lnv2pCw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Andreas Dannenberg <dannenberg@ti.com>,
	=?UTF-8?q?Javier=20Gonz=C3=A1lez?= <javier@javigon.com>,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 09/10] tee: Guard against NULL shm in tee_shm_get_va()
Date: Wed, 23 Dec 2026 11:20:36 +0000
Message-ID: <20261223112206.439748-10-lee@kernel.org>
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

tee_shm_get_va() dereferences shm->kaddr without checking whether shm
is NULL.  Callers such as handle_rpc_func_rpmb_probe_next() and
handle_rpc_func_rpmb_frames() can pass a NULL shared memory pointer
when an RPC parameter carries no valid shm, resulting in a NULL pointer
dereference.

Return ERR_PTR(-EINVAL) when shm is NULL.

Fixes: 967c9cca2cc5 ("tee: generic TEE subsystem")
Closes: https://sashiko.dev/#/bug/linux-29ab5659-1ca8-483f-b1fc-1515c3e50068
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Split out from v1 patch 10 as a standalone TEE core fix with its own
   Fixes tag

 drivers/tee/tee_shm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tee/tee_shm.c b/drivers/tee/tee_shm.c
index 4bc1dc0ebf65..1960b8e6269f 100644
--- a/drivers/tee/tee_shm.c
+++ b/drivers/tee/tee_shm.c
@@ -639,7 +639,7 @@ EXPORT_SYMBOL_GPL(tee_shm_free);
  */
 void *tee_shm_get_va(struct tee_shm *shm, size_t offs)
 {
-	if (!shm->kaddr)
+	if (!shm || !shm->kaddr)
 		return ERR_PTR(-EINVAL);
 	if (offs >= shm->size)
 		return ERR_PTR(-EINVAL);
-- 
2.98.0.rc2.307.g244b56dba8-goog

