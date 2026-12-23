Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024946;
	b=3bMqVp0hZaCJoZV2yXkQ/zr6DhCDEfA/z6bKFXMJFM6wKZQ9nwvbxb2F25M1PGbJg5I4
	 WGz1M9WnVGztSh6lJp/l6s5QhIuv+c6+8uX8ErE7OUBsAKppMWcIB0Yrbdv9jeG0l4TYf
	 kn+FX6O6oZmc4f+LSz1j3ux7okJPxTw3NUzuTAuVcGIXaH2OiIrzmVzd+TQ80vvEhMm6k
	 b0fuk90uxE4ZhqzCMUfRnZ6eTP9QpFWmB5Z4W7HWUJP6zHa5qL2Pb8BAvAwEe9DpidpsS
	 YFOYuxEpoJILXaVM2w7JC9IM9SZPsxkLgQxAHviVDpPEFbrfQIZC4Ra65V6rJPppXpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kVNTyxgpv7qZ68Loiy6f+oLCifJsj52YPMUDnFod53U=;
	b=xikZ2umT4RoZ9BRvZWJVrMy2UIL1/QlLC2sq8ZikYJdcNDUmMOno7CkSxolLbrInJutE
	 6TgWtePq2z+C+918aXq5oKMBcsNI5daVs9y+4SOjYk7Cuign1eguov4Kw0r0VA1uldbW3
	 3CYZof9F2LZmwKtYwVF+zxiWHi9D9bnj9SE5wtWtrcQM/sU9DsbJK7a7RTQEs20mog1Ft
	 LIKrNVmLZhRCIGoP4LzvymUJ5JO6F7SXiNXoQfaeeZez2iekedt3X7YSSleuBMzLITKf4
	 cvc1GhicrPNmFgb3KcKYUFht5x/yrOHunQ6YfRSpZY1aOXxgzzza72kvYbu9OWj0B2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrIz7TKs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257AD606A31A;
	Wed, 23 Dec 2026 11:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrIz7TKs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 563D81F000DE;
	Wed, 23 Dec 2026 11:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024945;
	bh=kVNTyxgpv7qZ68Loiy6f+oLCifJsj52YPMUDnFod53U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GrIz7TKs7nm6jVzyQwlZlmEQaYVMx4/T01HxXiWahWB6XgRPK90Tu2yRcDFz8Lja+
	 GiHg3dKrU77lNHjYX8GXadx2oIPTzV/BmItwlX0DhBAWkw59AuDIqP++0I+ipeuPZr
	 cit1Q6jrf5ZK8YPvr6UTzcXjV85pLQOzRouFFD4VHhvk0RPDQR1Ugla2nSqyb4YS+A
	 FAg8EMiwHXECXjBOsQnhBCJMNa+PDb9yRGgwkifNQwRB+FaCdSKI73m5CSkOUovIyy
	 24sEbEHHhAEtHk+KWkFl3A4Phk9+cleH/YEUdGNNs0/DLvE8wI8AwjMFCFfCIPPJbn
	 eFCSVIvmKzEWw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: [PATCH v2 02/10] tee: qcomtee: Release input objects rather than input buffers on error
Date: Wed, 23 Dec 2026 11:20:29 +0000
Message-ID: <20261223112206.439748-3-lee@kernel.org>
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

When qcomtee_prepare_args() fails inside qcomtee_cb_object_invoke(),
the error path intends to drop references on input objects but uses
qcomtee_arg_for_each_input_buffer() instead of
qcomtee_arg_for_each_input_object().  Because struct qcomtee_arg stores
buffers and objects in a union, this passes buffer pointers to
qcomtee_object_put() and leaks any input objects.

Use qcomtee_arg_for_each_input_object() instead.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Closes: https://sashiko.dev/#/bug/linux-72f448a2-7ab4-432a-94c1-5a2820c737f5
Cc: stable@vger.kernel.org
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Sumit Garg
 - Rebase onto latest linux-next

 drivers/tee/qcomtee/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tee/qcomtee/core.c b/drivers/tee/qcomtee/core.c
index 60fe3b5776e3..2f85fbaad4f6 100644
--- a/drivers/tee/qcomtee/core.c
+++ b/drivers/tee/qcomtee/core.c
@@ -661,7 +661,7 @@ static void qcomtee_cb_object_invoke(struct qcomtee_object_invoke_ctx *oic,
 		errno = qcomtee_prepare_args(oic);
 		if (errno) {
 			/* Release any object that arrived as input. */
-			qcomtee_arg_for_each_input_buffer(i, oic->u)
+			qcomtee_arg_for_each_input_object(i, oic->u)
 				qcomtee_object_put(oic->u[i].o);
 
 			break;
-- 
2.98.0.rc2.307.g244b56dba8-goog

