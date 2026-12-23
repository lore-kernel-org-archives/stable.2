Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025037;
	b=h/kaphKs5jRW8u331RD9TVjEE2ltKjp6Dua9qWUnJLXzHuHIPXWcC1K9CnP6p72GfjF8
	 ahyfoQjkUUXAKuQHs6VCZnmUqtyQ1rwDw+NV3dHcysPSrOc0AX2+Wbo5rFqVwg+VAqWwT
	 TnvQ90mXAmxPUf09O+TiBRm8AXhDqG+KBMi89lnsmiRk6EMnmsGaZLmLa2Rl0ksNBQ/Y7
	 iNaWHwnyFbmg2zV74vdEDaqb/2o+zGMwp23I29aDIb6CZ3/69t3+3X1+YyAGJ94t6eusT
	 rhNkP8Suhfte3DN0r++UzBdBUwCyjgNMpMc7/wofBk6nQZCZQ0T4YlISIhqM9hXHNBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6q7MplAf7ZD03vP3tKHXZCWITbifZBXKiHQSzne8Cd4=;
	b=TeYM1dvoZKyt1mtDeX2B1UhosMfQOVZjt6KEohYU2sUNVUS5AuyjKaELivg8ScaZ3dVn
	 ISxHISrg5GFe7m7eNpKAEOe3Mf3lU+ObeH3ftb0HZ6ZA0xrltW1glVgyUPuS0UD3wxN1x
	 NKZF1H86BtYkQlDtah4D6oCtdD0GNb6+rZdgE+8R5AEJmypZkeWG5BiwPwnu3Ww1PNqJY
	 mAGw/XmB7krHhad4PkZHSbKxK9Z7+LNEXebdA2ttYILnTM/SNPHETr4WQueRaONnhD8tW
	 yFZWK+fZfDRH26l703GxiBMer1mWMqnSmkjLcDP7dn9OLzSxDKL7DElm6J91gUDDEJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHulufjv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7494D606A333;
	Wed, 23 Dec 2026 11:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHulufjv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D640D1F000DA;
	Wed, 23 Dec 2026 11:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025037;
	bh=6q7MplAf7ZD03vP3tKHXZCWITbifZBXKiHQSzne8Cd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MHulufjvJ7Mco8q/XEV5SO9O5OTC8KYZLVqdJeopp3KiM7uO3nv5u5MEdnIXdNqLu
	 /4yIzvWsO/c1dlgw9/ahQRL+9I8FG97bzVCC21bR8VinKagywzF1yrxeX7Ww03UMny
	 1NCBzrxxPA1s+MWhUwPhXm8RHLRA59uuc7cWQlPBPTUgB1U0zHzZmN3ZbbFeaqf6qn
	 J1M2+SxagHkv0qB8s0DAI6hHfz2rbzWj11APHcBxOA5ZsA2Hu8oEIqmGIbbeJA8z//
	 ZY2Pv2atQee8UJaXw5NdlBMYS9HYZNSBOCq4ppDCnIglyaP622BlstuB5LJEsLleUT
	 lZlg5UwQ0lbVA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 10/10] tee: optee: Check tee_shm_get_va() errors in handle_rpc_func_rpmb_frames()
Date: Wed, 23 Dec 2026 11:20:37 +0000
Message-ID: <20261223112206.439748-11-lee@kernel.org>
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

v1 => v2:
 - Split the tee_shm_get_va() NULL check into patch 9, leaving this
   patch focused on checking tee_shm_get_va() errors in
   handle_rpc_func_rpmb_frames()
 - Rebase onto latest linux-next

 drivers/tee/optee/rpc.c | 4 ++++
 1 file changed, 4 insertions(+)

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
-- 
2.98.0.rc2.307.g244b56dba8-goog

