Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561373;
	b=beOl/WBAGpRWkrM/EuXRWgL7gjqrlViU8hsqXqNLA6Ak/GnuTpX3+nA7QX9tsjEMAYfY
	 DUF328Ri60A9HMTB8w/cRO1jNKNw0zZIX9XUukHcGJcsSEApOWA6eoYm2FAk4o+pK3LQ2
	 Uqoy36IEaCcG0s8vFB7Ee5Cidrcs/2rqEM6cr/RMqiNeJxIl7TGdghvjCs1PdOJNy5FsL
	 a/u4Zm2L+uFuXLjM7ynHxoUtJ+x/gMcGT0Q1zw7vZ57XCKlbheTzHwauxtUtr37RhOMZv
	 1VW1Te2+q5B/8OmqX8pizJTHe5VxKMYua71pIffGsXxWE6bAFkrD+UPU94QD4e6BGuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561373;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Type:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=LLjN70tKVZhYMj04XLy+APLRcrXf9uxbng4nelIC6vs=;
	b=C6IwDtqkOSOpSpcPeGQR+HTfzPgF23oSrY4Bxm7SiMbC+def+Gao3lGMNo0QqE08BQyQ
	 Mt8ruYmf34CTDDHAtWd5RuEpSP/cS3wwKusKWJ0kCgtrA69OSenGTVOBOBcIxRu2/89zm
	 /Dyx32cJ0DF09y1Hte6FZZPmZ4YImCePnjaqiCejHxZuCYuqImcAzVo/O4RKKT7VjIB7h
	 6wtEKGHjEUdqX2aa0FAe10GfSdl5mkBh6y3yGaGkXUPxfpCxG6BbgJmq2DVH393b27VLv
	 R7jwqyDucCfzE/b2Pck4H0WDGNc61WztyAb/Uf79h5t28Y1ndFlJDV192Soz7bVeI9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeBIIBiQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F20606FC86;
	Tue, 29 Dec 2026 16:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeBIIBiQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561373;
	b=x3LrdHCLNLCKV1uYdDmQMIE/GWKOO4qxy74pULPOLDZszNvYvhQG5AuRYpT20/q//Euk
	 tGhl+iWbRWl7l+3DaBUsFavRdRAdq5zWhjzmyyi3Kvyjc8NlziHVHObmDqqzn6dC8+iLw
	 MDyxVxn1ZCGQLdVKE4xdz5LUVAH6L8+AjHVZ7QORkX2kuIbVrCWdG2NfkVm0QDXQwbCiQ
	 7OrF4XzzvWYVheBT/Cv0bMpGeYqrXgWZx98J3hseUhs4jJNEiELVtrN7wI5d+zntWNCf4
	 1MsVmrmx2RUZU40f+gafyRmUprQDs9qiWU3vRHV2j2gtdklcliwYv9uGoXc+ZkFuxFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561373;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 Content-Type:MIME-Version:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=LLjN70tKVZhYMj04XLy+APLRcrXf9uxbng4nelIC6vs=;
	b=dHwc3cXVXpUwaBKLmn9xmUAythJJgPJFLo/Es4pBABiZ7NYK2PEykpUJjcKez8D+HIs2
	 PR98Wlyp4H6M9VFXRkNU74JJubLudflYQPr6pX2EPTkYsRz7zkw8e3hYLjtpsDfLllNNb
	 TNPjzDVRBznuh27WLjr1QO08/27PW8s6SnU/Vgr11kVP6/9aHTDOiRiiy5xW1h7Vl+6g9
	 Q42eKb3KhPLP2UMbwKmLWfey5crw7mFP1SPOU3OEr07tWApneqEY/Dj08cijN+f1vE/0N
	 bVe1JkeaM3tVwlN8mxH3GD298S5FISVjmnFXaPrtWIKaI1vgNeDMSNQc6+QahWgYTxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D9DBE1F000D9;
	Tue, 29 Dec 2026 16:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561373;
	bh=LLjN70tKVZhYMj04XLy+APLRcrXf9uxbng4nelIC6vs=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=aeBIIBiQudSqIEGIZ8k2bXB2zT77h9OIdm+QqjaFEPE/w2COZj3PB6RJXsVQ0aZPK
	 wu2pbxXeu4+KTN4HGpv3+UN8mes9gfhgsaVA2cvmdebX7+5npMe22h44ObCzIFOSbX
	 NohxvnOZThrje4PP1mDjm50HFoEiv3WEsufIeNkRkk1nRUcZOqUvRvrtU/zOHBM2sF
	 a4oNQH8NbRKnmehPAH0HBB/wugmfMQ+J0tYD47VylKRjb28/ZmTl1rYVts1p35omYy
	 mlRz8cqRoU8mHMttQiJmS4yXayyJZ7Byy2G87eKKfaTA+lXYWI5WuFSyijc2lcjRPY
	 XvGKZNN5fKtSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 68F8458777;
	Tue, 29 Dec 2026 16:22:52 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Jialin Yang <zeshimengxin71453@gmail.com>, 
 stable@vger.kernel.org
Subject: [PATCH] media: i2c: dw9768: guard set_ctrl() with
 pm_runtime_get_if_in_use()
Date: Wed, 30 Dec 2026 00:22:51 +0800
Message-Id: <20261229-dw9768-pm-set-ctrl-v1-0-f53e7ef63983@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798561371; l=1511;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=m0yQjWL5vZUTzvcuFAOBddwjmfDk6xmIEPjUWluDc/w=;
 b=nlmcGeFklc0g0ZTuoQZBtPDgFSdew34SSD1TnwBV8mMsDr3dETUSCx9zA+BkECdfTfrWCfyeF
 SIZL9QGXD8RCYDxkWlefGvyONhjo+QS1nxzNNL8pI/G3WmUmTpT+X2B
X-Developer-Key: i=zeshimengxin71453@gmail.com; a=ed25519;
 pk=xGA/zC6CKBm/ULj4hGbl9eLGeKlmdx5kfHaEtEOCjVI=
X-Endpoint-Received: by B4 Relay for zeshimengxin71453@gmail.com/20261218
 with auth_id=1923
X-Original-From: Jialin Yang <zeshimengxin71453@gmail.com>
Reply-To: zeshimengxin71453@gmail.com
Content-Transfer-Encoding: 7bit

From: Jialin Yang <zeshimengxin71453@gmail.com>

dw9768_set_ctrl() writes the VCM DAC register unconditionally whenever
V4L2_CID_FOCUS_ABSOLUTE is updated. If userspace sets the control while
the subdev is runtime-suspended, the driver issues an I2C write to an
unpowered actuator, returning an error.

Guard dw9768_set_dac() with pm_runtime_get_if_in_use() and release the
reference with pm_runtime_put() afterwards, matching the standard V4L2
sensor/actuator runtime PM pattern. The cached control value is still
applied later by dw9768_init() on resume.

Fixes: 859891228e56 ("media: i2c: dw9768: Add DW9768 VCM driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
 drivers/media/i2c/dw9768.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/media/i2c/dw9768.c b/drivers/media/i2c/dw9768.c
--- a/drivers/media/i2c/dw9768.c
+++ b/drivers/media/i2c/dw9768.c
@@ -356,11 +356,19 @@
 {
 	struct dw9768 *dw9768 = container_of(ctrl->handler,
 					     struct dw9768, ctrls);
-
-	if (ctrl->id == V4L2_CID_FOCUS_ABSOLUTE)
-		return dw9768_set_dac(dw9768, ctrl->val);
-
-	return 0;
+	struct i2c_client *client = v4l2_get_subdevdata(&dw9768->sd);
+	int ret;
+
+	if (ctrl->id != V4L2_CID_FOCUS_ABSOLUTE)
+		return 0;
+
+	if (!pm_runtime_get_if_in_use(&client->dev))
+		return 0;
+
+	ret = dw9768_set_dac(dw9768, ctrl->val);
+	pm_runtime_put(&client->dev);
+
+	return ret;
 }
 
 static const struct v4l2_ctrl_ops dw9768_ctrl_ops = {


