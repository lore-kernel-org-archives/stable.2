Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024979;
	b=GZRPCUfMx0Wnp/5ilHVtyre3A+jjITgzFYZ710FcFfgMd/BwKhcJ7D4libLndO+ViHyN
	 L8EEiDlcFsgt/M6SFj7/kMKnMS2LFXPqqLa4WNuIj6ns1qbU7eSxY6UQt7PZWg9TbXWDS
	 nfyuhleGivgDv2H0+/oPP4PePRFcRlwOOqYfYxG1u3dwEZHv4wNGYA+/t4ccIHZQTsVgw
	 vvMHoNm3SMT+TJ4eNzKwaEfj7iR2fn04AynSHiKwmXMDlZPPHSNTPRFIo97MDeO5pE3/E
	 CRXiMT/FUD7O3BvmeTRT3ntPjYbGO27MzDus5lRSZlS9EzUO9VmiNyBRUyOhG6qqi/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024979;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7Vl2SeyDFrwOjQvC6ESdvd3AdUlcfvo3BOmpbTOu6ek=;
	b=mCiM5RDK3C7aqJqpF4zWv1lu5qjfogGR6vdxzdSsJFaCbOI3LRA7nJfSObPOX4cCjlN7
	 tNdueZNB1tTXtz8xyAJEy+uHC9y77P8rBmKF06IJqK8y2gQsiCHu7DmLM2VCgF+zh4gZP
	 eMOJM8B5hlVzMAkxEPaOe29wcw2cyiTvQsBWa2qohEOWL3XBT2GFAE7c5yBiqeddEq3ro
	 4cWT1IRa+7oBNcZReZdZR/R8zS1edzBc0PVzmvzTAW5jGY8AT3z+EP7wU/DkWH5PWsqyy
	 aMqIMqADBKH6VV3qt3fmZHheN8vNh82XmQSPX/TedogB5lcrZnjwPIMwso5H12OSNUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lM7v5jSH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994A3606A333;
	Wed, 23 Dec 2026 11:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lM7v5jSH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2AAE1F000D9;
	Wed, 23 Dec 2026 11:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024979;
	bh=7Vl2SeyDFrwOjQvC6ESdvd3AdUlcfvo3BOmpbTOu6ek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lM7v5jSHZs3SiEscABfgGXkDmBPjmhcTmvWczGi3axjBqZ1qcT4lq14FSxgjM7B5W
	 2xJskvBoSc5JWk7CbTGO78/P1I4gEWhbG3g76YBk6T4ddhkKU6wiWbA9cbpItFpt84
	 vzh2++9ZG77ibgDPS0H38BKpyJqlpFC7PKJ2cv+6VGrhpW6uM7ktkPD597Z1BcfUmQ
	 4mEvu4QWLyVlAEbZtzk5DhoF64BOCCxVJxKfTc5sjoKKmtv529egkJKd9ubBJoF8Sq
	 bZqaTB2NH/zr/UV+JwFynp5b6uEmw9DImCR3vGz8164h05DZJ/l9y5iefZ+xZ7nOUE
	 rNxbXi6vyv8QA==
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
Subject: [PATCH v2 05/10] tee: qcomtee: Release callback input object references on early invoke validation errors
Date: Wed, 23 Dec 2026 11:20:32 +0000
Message-ID: <20261223112206.439748-6-lee@kernel.org>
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

Callers such as qcomtee_object_invoke() transfer ownership of QTEE
input object references in u to qcomtee_object_do_invoke(), relying on
it to release them via qcomtee_qtee_objects_put().  The three early
-EINVAL checks in qcomtee_object_do_invoke() return without calling
qcomtee_qtee_objects_put(u), leaking those references.

Call qcomtee_qtee_objects_put(u) on the early validation error paths
before returning -EINVAL.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Closes: https://sashiko.dev/#/bug/linux-37b1a606-d2f0-411f-bc35-04267b8f4624
Cc: stable@vger.kernel.org
Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Acked-by tag from Sumit Garg
 - Rebase onto latest linux-next

 drivers/tee/qcomtee/core.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/tee/qcomtee/core.c b/drivers/tee/qcomtee/core.c
index 2d9bc70bd8db..37fc381a2f7a 100644
--- a/drivers/tee/qcomtee/core.c
+++ b/drivers/tee/qcomtee/core.c
@@ -904,19 +904,23 @@ int qcomtee_object_do_invoke(struct qcomtee_object_invoke_ctx *oic,
 {
 	/* User can not set bits used by transport. */
 	if (op & ~QCOMTEE_MSG_OBJECT_OP_MASK)
-		return -EINVAL;
+		goto err_put;
 
 	/* User can only invoke QTEE hosted objects. */
 	if (typeof_qcomtee_object(object) != QCOMTEE_OBJECT_TYPE_TEE &&
 	    typeof_qcomtee_object(object) != QCOMTEE_OBJECT_TYPE_ROOT)
-		return -EINVAL;
+		goto err_put;
 
 	/* User cannot directly issue these operations to QTEE. */
 	if (op == QCOMTEE_MSG_OBJECT_OP_RELEASE ||
 	    op == QCOMTEE_MSG_OBJECT_OP_RETAIN)
-		return -EINVAL;
+		goto err_put;
 
 	return qcomtee_object_do_invoke_internal(oic, object, op, u, result);
+
+err_put:
+	qcomtee_qtee_objects_put(u);
+	return -EINVAL;
 }
 
 /**
-- 
2.98.0.rc2.307.g244b56dba8-goog

