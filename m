Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985824;
	b=2KvGpBgxuosgyjMLhsnWDOwDQOFM7FM4uYEcHJKzUglnPgkthGCERqH+f+w/zO1h7s9M
	 HfHEFkpGNKbqVRMjS1s/Khg/kraDYNi6Vh+Cw5/FyHNVm3zz/uY8NC07dGhVsoOh883VR
	 Juhc2dqPwsjgGpXBsXj+3PVTyqr1EEgT+GDchGYfbmDPUGchKLj/kQmpzC0ext8kutDzn
	 jMRiq3JXQl/6pcKj14iyXF2pyAuutNlJDTvWuXpSpUg+PWYKbswfYiSuKbhQvLLxh09H8
	 1scmbd3hdyaC1KTlG8tyz95EfXajbRkrTd8nqXiPz+qAT+ie1MvCSFAQe1Elml5QFJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985824;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ggRZklYVYJrwMRgHwezdYeNjOtXeXXm+cFD8auFqJRQ=;
	b=iALDlZ7srk8HjQvb1JcgKqNXev3BAAOVxjHNPOlwwzHwD34Jte6DFfCOnzQceYsFuOZT
	 XW8o0/e4xigyuAsm9vTCMcj9p5jrPT8FmEcf+lamOnq6P1uyM/Q+fpPrZpcLe5PMvYLfR
	 ewoBPOlqnhG1mdR3v6El2UowhK0a4ZMiujrpqbaw078xzod7muvZRuwGkFVsWd+Tg2RY8
	 AsXUsfX+HFvOsTE+llUuKN5d0lADrrulAlRHNEfo8pkQ2/WNx8yqDSIBYi4NQm5njWjOF
	 aXi2URMXOh1U6lJA2JmuQpMLDUh/w7WQMfJuJm3gS4PExJBnmHerCC7h7nphe2mBfGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UIh+lcCw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92322606A31A;
	Fri, 11 Dec 2026 10:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UIh+lcCw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 316731F00A04;
	Fri, 11 Dec 2026 10:43:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985824;
	bh=ggRZklYVYJrwMRgHwezdYeNjOtXeXXm+cFD8auFqJRQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UIh+lcCwx+gv/kIhQKqyiWQLs7QD5GP+tEfrlnX/pxkmXcjUn0JPMUEPi7IvNxpjq
	 q5fcoAXeC0vSCivfgi3O6jJVkG6mz6LZElm9BGDDxFLJfYgzHhefev9gGs4OUxvNTa
	 +9gDgRA6TfyUC1C8Vb6SejIwdeu8z9031oF2d+U1BRJxQrPDbYFJft2biQF3Q5xUJI
	 dk5f7Z5YzRNS6HZOTb30ZiiiFljTorshME/1dX61K696pp4GBT7jer51rIJk/nYgVw
	 OJqm/YvyBkmV0coheb5FbvU3otC6kxy0HMLaQCIsditcQ+5iibtl6mIUg+ssKhw7Ks
	 ezOZKPpCPb/9g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/10] tee: optee: Check tee_shm_get_va() errors in handle_rpc_func_rpmb_frames()
Date: Fri, 11 Dec 2026 10:40:39 +0000
Message-ID: <20261211104200.3403178-11-lee@kernel.org>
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

handle_rpc_func_rpmb_frames() passes the pointers returned by
tee_shm_get_va() directly to rpmb_route_frames() without checking
IS_ERR().  If an RPC parameter carries an invalid shared memory offset
or NULL shm, an error pointer is dereferenced.

Check IS_ERR(p0) and IS_ERR(p1) and return TEEC_ERROR_BAD_PARAMETERS,
matching handle_rpc_func_rpmb_probe_next().

Fixes: f0c8431568ee ("optee: probe RPMB device using RPMB subsystem")
Closes: https://sashiko.dev/#/bug/linux-29ab5659-1ca8-483f-b1fc-1515c3e50068
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/optee/rpc.c | 4 ++++
 drivers/tee/tee_shm.c   | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/tee/optee/rpc.c b/drivers/tee/optee/rpc.c
index b0ed4cb49452..4e06ac9250bf 100644
--- a/drivers/tee/optee/rpc.c
+++ b/drivers/tee/optee/rpc.c
@@ -393,6 +393,10 @@ static void handle_rpc_func_rpmb_frames(struct tee_context *ctx,
 			    params[0].u.memref.shm_offs);
 	p1 = tee_shm_get_va(params[1].u.memref.shm,
 			    params[1].u.memref.shm_offs);
+	if (IS_ERR(p0) || IS_ERR(p1)) {
+		arg->ret = TEEC_ERROR_BAD_PARAMETERS;
+		goto out;
+	}
 	if (rpmb_route_frames(rdev, p0, params[0].u.memref.size, p1,
 			      params[1].u.memref.size)) {
 		arg->ret = TEEC_ERROR_BAD_PARAMETERS;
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
2.56.1.987.g2ec0ab4260-goog

