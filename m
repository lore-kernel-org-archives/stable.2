Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024938;
	b=GVp9ZI738NKAOf5l1MOBTca9zmzjmk+2eZ2Y77uUiBh0q/LWoHyKUfxXbNFBZR+ovmfC
	 KfmWtgf1J3og/UtjrAb9a+P18GcWjGQ2VbhrXQiVVKjN1LnL1KR13eliv0ghYrZObWj+D
	 G8ghzaCzB/870EgC3iM+LmnjNEEL4vnxG5zwUfpYs3l7NBV88Yzkjrc6wultZHMYNC6jk
	 7fk7hde27WXmOWJXbnZ4emcU8RXWtDZwIaWWs/JLcVE5cm/H8kAZ5gMQt+pWRSY/PMxRO
	 AFVCCibvwL3vBUb1sIyAde8i8sIxZoY6KFc/OI2Fbtl+D4IJdlXCy/J+mff9svI/r3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8yZ4ntj8vk2A2+4Cq0DLR3o6Iii2hbwBb9mEv2eGlds=;
	b=Nve+Jp/NxIlUP8NVCBymrU0Ls6WmtQs+wR+EbCLq5dHAFKx2tVU0FoRQbYCzBJebAH6y
	 fNDakrzmXgBIBZ/EFKMNV0uDZbSVzf6GYJwafKxiLqX/e5N3gOck/jrcEnfx1CwrDL+Y/
	 d7tAtzDze7xgzlClHVtw18gMny+M06JhecgIGpoDhbg6/XgIrO5JlXFQOyajh7X9XRHMU
	 V0Q9cENtqMtO7gzdLrhwjIh8mEud2L96PjvyQbqxBDvOO2cy98KsYYpKGQ1EuskE2pUP6
	 KwZ8eMuRT/0JESNaPEdT4Ma7aDCWbSDZbqBMbGBVV7mNFx7tpopJtT+G4ThaL5MrG2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnetSaYO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6788606A681;
	Wed, 23 Dec 2026 11:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnetSaYO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3A3E1F000D9;
	Wed, 23 Dec 2026 11:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024938;
	bh=8yZ4ntj8vk2A2+4Cq0DLR3o6Iii2hbwBb9mEv2eGlds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nnetSaYO5KMCpOBQIVkoa5ppunk2meQ71hbON2YQG+awM78uNZEklbjU2ibvBUjce
	 F7aoS4S20UL8sjROPQvAIASGiZ3o4ZNq7+d4pLzHYv3fD84Q+fomCqCi+Mn/XxdKsK
	 lyGAWaPfMXEm3KSlz8aQn7MY3Y8XVxY1slai7B6buzX0Ut+wQ096l18/g1+vhlKSck
	 CZqCTr397O0yrIAVcL5DEy454CBhBdV/KCNt4LCP7ujlrUqQ/uNZxanEJH2A7GZ7Qx
	 W8k5Jf18wn4d/ePtSJhReK+5niARLerx0TX3g10kaJVKPf6XSnRBtunWOq7AsbbrS9
	 PYU4raViGbdMw==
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
Subject: [PATCH v2 01/10] tee: qcomtee: Validate all parameters for TEE_OBJREF_NULL credentials
Date: Wed, 23 Dec 2026 11:20:28 +0000
Message-ID: <20261223112206.439748-2-lee@kernel.org>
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

qcomtee_root_object_check() only rejects TEE_OBJREF_NULL on
QCOMTEE_ROOT_OP_REG_WITH_CREDENTIALS when num_params == 2 and the input
and output object references appear in params[0] and params[1]
respectively.  Because qcomtee_prepare_msg() groups parameters by type
regardless of slot order, user space can bypass the check by reordering
the parameters or appending an extra parameter and register as a
privileged QTEE client.

Scan all num_params entries and reject any input object reference with
id == TEE_OBJREF_NULL.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Closes: https://sashiko.dev/#/bug/linux-c6fcee36-b47f-4110-a829-00e9a88dbc17
Cc: stable@vger.kernel.org
Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Acked-by tag from Sumit Garg
 - Rebase onto latest linux-next

 drivers/tee/qcomtee/call.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/tee/qcomtee/call.c b/drivers/tee/qcomtee/call.c
index 4a597eeaf174..c891226fb626 100644
--- a/drivers/tee/qcomtee/call.c
+++ b/drivers/tee/qcomtee/call.c
@@ -372,10 +372,11 @@ static int qcomtee_root_object_check(u32 op, struct tee_param *params,
 	 * credential object represents a privileged client for QTEE and
 	 * is used by the kernel only.
 	 */
-	if (op == QCOMTEE_ROOT_OP_REG_WITH_CREDENTIALS && num_params == 2) {
-		if (params[0].attr == TEE_IOCTL_PARAM_ATTR_TYPE_OBJREF_INPUT &&
-		    params[1].attr == TEE_IOCTL_PARAM_ATTR_TYPE_OBJREF_OUTPUT) {
-			if (params[0].u.objref.id == TEE_OBJREF_NULL)
+	if (op == QCOMTEE_ROOT_OP_REG_WITH_CREDENTIALS) {
+		for (int i = 0; i < num_params; i++) {
+			if (params[i].attr ==
+			    TEE_IOCTL_PARAM_ATTR_TYPE_OBJREF_INPUT &&
+			    params[i].u.objref.id == TEE_OBJREF_NULL)
 				return -EINVAL;
 		}
 	}
-- 
2.98.0.rc2.307.g244b56dba8-goog

