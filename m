Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985761;
	b=ERiR643tWcpdVT8/DvAT+SOnvYHYmnr0sQPhP0D47OKsiQYBD2wfpwsIgLe0cYbFmV0j
	 gc2fBwsO32fHulEfE9mTByHZXQ4LyapH0j56zVTytJG9FULMhaCSiM3J5JfIF5ou/o0E7
	 yaAipwY/vvpFTySBMZmN4LvpQ0kKFDfSp7bLypwVxI6srODb0ksWEXh9xWnrHrDy1nbn/
	 1awnEF3uRweIqPqeD8ucIQfVKsJ5FRhyDS8GPzUcCIt5gN9ovvZfbE+3wZ1yvsnSDWLr1
	 AAGACKOYjVM7a0ZXFcXJ+2RVyh66c2yeKZSYcYr96241F5KiU6xD8R9y3Pbrec3bFRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985761;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AFup84CKXk2XSe18wEvu1Eo2Ca+rDFaya+DZUrLnlnw=;
	b=hQ98xSA3UBbGK9tQ+EFK6iacSIyGEB+KfueiuMoqUowyfYzVECsr4h5FjOCjziAPf9/s
	 gLGDlbm5cXjsYqGj1tjxowWsvWHyBYCHf2G2+tScGvdnR6EH6QNPnTAzmeob8rsfWB/k/
	 M2oiCpvjJcRkEPrurP1rMng4O/B06/S/Z+cXkpzvNywW5iIjN7F3JI6nLIAhv/CSXCQqj
	 i2foTtN6kIh886GJiHOG9GuerjUaqGJWOEDt+Qg5ZINPcXM675DoqIBbkECYxnDKVYumZ
	 ayP82lLwC+yU60EP2giyDwgHZ0c4i0aAcP9MfRThT5bdKh5TjG31OrLjHlM3Buv7Hig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQ6mZt4h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CED606A31D;
	Fri, 11 Dec 2026 10:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQ6mZt4h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439B01F00A04;
	Fri, 11 Dec 2026 10:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985761;
	bh=AFup84CKXk2XSe18wEvu1Eo2Ca+rDFaya+DZUrLnlnw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VQ6mZt4hjKmAeLW7GV5M0mAXGRc2FVR8bufyppz5OFiRzwSC/DwLd6M6D3Ij97tX5
	 meZgMuFpc4v8k9QFqAdxvZ/Z+JvTNRfSYRjOWnOOfoPAUsM/5yOG9mnZ6wSIWwWJAR
	 hnWeg6RY54H6wzjp06VGRD33h9UwMJUfZjsqPIddMVU/vLa5ix72tdbFENpbAioKlj
	 o6D+1E7SjGWgzyR3Y2jgm1k0xt0SKKk8Jxiylu9KHe2HQi16DVAfNqtw6nKRr4cxD2
	 A+gdVJZ9clTdq+0GfQUU9j969zeLakxYRMzVaKfTZj6IAcm/QhBkY/KalCiybEnPk8
	 MIit31CyAkKSA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/10] tee: qcomtee: Release callback input object references on early invoke validation errors
Date: Fri, 11 Dec 2026 10:40:34 +0000
Message-ID: <20261211104200.3403178-6-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/qcomtee/core.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/tee/qcomtee/core.c b/drivers/tee/qcomtee/core.c
index 8567d2954a31..373cb4a3ba32 100644
--- a/drivers/tee/qcomtee/core.c
+++ b/drivers/tee/qcomtee/core.c
@@ -891,19 +891,23 @@ int qcomtee_object_do_invoke(struct qcomtee_object_invoke_ctx *oic,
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
2.56.1.987.g2ec0ab4260-goog

