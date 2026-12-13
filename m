Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797168131;
	b=JppRdAUFaPuDm2cv1PbCSjFdameS5zD9d2zHWjnxIAp+I+21xKFOedB6tq8zdwPMFnG9
	 0/xIzW1O9dJ9CgqRPo/Ri6M0YNeM7cy81U8IwrKucoFXzQI1A4SyaqdU4cbYW7yXelJEx
	 CRYp3kxAUjfZASHo+cNSmh/AkbWv7SWSMHSEZt0fQ5G1dDUHEKY6lIHAG2QAcSeZQ5S8Y
	 6fqbFaJ40hfMN9/XYmzQAROgy7qY/Rk59+tvcN6vKCXy2+H+cLIZUVEH8Y8H3Ns7mHQAW
	 yloamqd3IQVOeUx27GOYgFSNkaaTafZHNXT3Yv4vFhPhho2QHpfR5yonixOaEz+M+kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168131;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=keraoevPhbh246MYI715lVyJMCp/aqXs708yrC/EuFs=;
	b=TaloG2EZcLXUC3YmRxp/XfqodD555ncrBN8BUKL8zwn0kA7rm9mhfX7bjyQzhDecg6Bu
	 JQ80UWFWxRkB924b52ApR3BUKROxT6MCjjZhEUUlAjD+MqhiMEk3EVSwITuDQZ2C+IAGw
	 AO1zhhOxfqujUFw9gCn1gtBtySTFC/dW5zkxDqU8g4du6K0tlCPSDUS4cupYhi6VqypaX
	 mB+NdWWNFmWTTUa2RrhiWbX7qRHEm68BNyDZPz6/d/JspTk7R5fGI6GdESOUnAwTPPTAp
	 agvv6s5jTgMjStA8+GQRKuvLTHhg4hGlSWOtahwJEVRONRcZjUd94rHesm0ni8zBOnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHlSMRKv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 980E7606A33A;
	Sun, 13 Dec 2026 13:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHlSMRKv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797168131;
	b=rMoVzUj2uaEeZcFejaTmLPI1p7Q4tPm5EOVnN1cmAh4whggcFGbKVUgVxLNr+A7+A1Uf
	 1FuVJtJ0+SumzKbAB9b8Wny3Y3DTpmrG9dm2nSM1gz9cuVZ/AcWLTfYj4F6i6XeIk6SRa
	 aMbVYzrJwvpRRzc0ozwA4OfEKoptq3rCDJkGZNiYzszlNot+61NJb4nG4rs+Dpsn0uc6F
	 fcKoNCn8cTe7TScbYhieC065iIrDw8iV2nHC+52KZERq4b82dcLZ7yp7Yw7oPS+UlYq9h
	 TeE428NbO//hybye1arZpJPchn6tySurYzzxuhP4Z1Np/C3bmSiY0/A60W0rJkFRICg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797168131;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=keraoevPhbh246MYI715lVyJMCp/aqXs708yrC/EuFs=;
	b=xpBPVDw0bjbzLifs8zHUIZGSTC1Es3h0SemOd8oAkPD9VcpPqsE7gtxl2dXODB/305Mf
	 YWylkRt38TQe95f1vvC3i8Tf7KmKmpOPh3FI5s0bm4cj8Ad99tDupdHxJ4YD2zPhLBy7C
	 kuEC8Yz2X+YB8jVHWmi064utYnkZxtdr6IZD4kkquSQ3/iSvV2en6PXHZanaKbP7rMuT+
	 MKHZRn5LhPndszkIt7FV4f8iZOjMbKQKQ7mdlIRtHAdIGIVEVQIgpfuYwpZCXPdRS1BkA
	 QIeB6X67j2Z1DbP2C3BKuUPMSkAhILjdqcE2+ocnXuPb5Yi1OYD6qcsd0phQPlL2Bgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C57A61F01569;
	Sun, 13 Dec 2026 13:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168131;
	bh=keraoevPhbh246MYI715lVyJMCp/aqXs708yrC/EuFs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LHlSMRKv7Youozond9BqNdOK4/Kz41adzz/OYRulB8e/XKiPsCE/0MVieSMp9sDML
	 2LC7bnrF2TlsPCkRmMTISsjGL9vRslF5EfEWtBKBQg/S+pdSBISVnQoP3M26MpViQg
	 nWLSdn+krmNDrf+ZCfj+Xqulz9b24oN7mENkcvdeeb7OYfxwbvMT1NvFpqbgaSMM/X
	 1JBodxA8nUG3fZpbxLuokhZwoxz9LkmyJ+Dk+1aVOiOu2To57GyNi4N7ZnYa3wFH/t
	 IfzuIfcpitHUErHNJ5/v6kMSaM9G3wFirrQx9o7UY3+oRjuoT92GP0+ZnjapgRIGGY
	 pV6S8BKdPfoyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E3B0534BE;
	Sun, 13 Dec 2026 13:22:10 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 14:22:10 +0100
Subject: [PATCH 2/2] soc: qcom: apr: Flush RX workqueue on device removal
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-apr-gpr-callback-races-v1-2-64cd546c3a65@gmail.com>
References: <20261213-apr-gpr-callback-races-v1-0-64cd546c3a65@gmail.com>
In-Reply-To: <20261213-apr-gpr-callback-races-v1-0-64cd546c3a65@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Mohit Sharma <mohit.sharma@oss.qualcomm.com>, 
 Shawn Guo <shengchao.guo@oss.qualcomm.com>, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797168129; l=1888;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=Lxefn6Q3ZAlmnQesLN3Djl9gw/GBJxluQIXGAvHIylg=;
 b=fd8Q+r2/0eoJvcBbqThCMobvSLokIs+Qo9gf/MIrzIcQjvniNhJdt2SQY6N7bNi1Yk8BP5xq7
 PZXWlvat3zIBafKaOaOIvBzQdYro9Dv9q2qQWBne3qO5bAt1KaqsZ/r
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

apr_do_rx_callback() and gpr_do_rx_callback() execute on apr->rxwq, look
up the service in apr->svcs_idr under apr->svcs_lock, and drop the lock
before invoking the service callback on adev.

apr_device_remove() removes the service from apr->svcs_idr and returns
without waiting for apr->rxwq to drain. Driver core then releases devres
allocations and device_unregister() frees adev via apr_dev_release(),
allowing an in-flight RX callback to dereference freed memory:

  CPU0 (RX worker)                  CPU1 (removal)
  ----------------                  --------------
  apr/gpr_do_rx_callback()
    lock(svcs_lock)
    svc = idr_find()
    unlock(svcs_lock)
                                    apr_device_remove()
                                      adrv->remove(adev)
                                      idr_remove(&svcs_idr, svc.id)
                                    devres_release_all(&adev->dev)
                                    apr_dev_release() -> kfree(adev)
    callback(..., adev)             <- use-after-free

Call flush_workqueue(apr->rxwq) after removing the service from
apr->svcs_idr, matching gpr_free_port() and the apr_add_device() error
path.

Fixes: 6adba21eb434 ("soc: qcom: Add APR bus driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/soc/qcom/apr.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
index bf3181f4d..207ea8acc 100644
--- a/drivers/soc/qcom/apr.c
+++ b/drivers/soc/qcom/apr.c
@@ -385,6 +385,7 @@ static void apr_device_remove(struct device *dev)
 	spin_lock(&apr->svcs_lock);
 	idr_remove(&apr->svcs_idr, adev->svc.id);
 	spin_unlock(&apr->svcs_lock);
+	flush_workqueue(apr->rxwq);
 }
 
 static int apr_uevent(const struct device *dev, struct kobj_uevent_env *env)

-- 
2.56.1


