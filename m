Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797202768;
	b=mvQkyMoX2sQBPWnC5MGmNtSwmx4ZJR9LRKLYqZI38nARsY9f731bLDU8wiwQNFxHfnry
	 WH9Mf3aUD2jdIC/WmWqur5nkk+xAZqn2HXlCEwF8e7d+xExnF216WE7ekItvCK4+j37IZ
	 u1CAU6NlLfGf65pRNTzRMeJrZagTZ5RU5O+VW+EWtMP1iYk3TYky/PK0ij/6luf1Zpvuj
	 B9zhhkzbtljz3tbCGxNpLFzCYD3GPbFCcwI/9SYRrkRb82WBALduK8YHaJcAawAxjXga6
	 CEOSYwqSpsWSU+TfA5UvO3K7l99I8QQuV0ZXJ4/UYT8IelcfxO7gigdDevSp4rm6bXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202768;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=79HssK9n2Hu5TBBj6Zo8VH883HnAgpl+eq251HB2oRU=;
	b=ygRruueU0wjPPaBMTFxym6Vn717bjM9iFGZ+M0yMVAIT0YJ+ri9sdMgRfIttFi+TUHrn
	 znwxyRV7UyWVgAZ6uGKL+BcDPsutHiCES/n9BQXdKyITI/QPJ9ppqq841vbyl4s8PNbEc
	 2IN8ySmpGSkV8XHsnBreDygcO9kErLXLOs1AJV26V/AbzA6h/65suVGLaujPnTWj5W8NY
	 rlWwKOmSMmlsBlQO3ZgTUxtO9tiC1ALScs2aQDIULkabxptJD7Fjonlb8+U9xN5aAyoNO
	 pKWZOKaVlY/bLUt91PWYPpzJJzU9Sl8KaB9/I/TtWUOTj8hw7OZBr+B58GYbq40f+BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITPxsmSX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011F7606A684;
	Sun, 13 Dec 2026 22:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITPxsmSX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797202767;
	b=tqfh4As7tUA2d//ga4OPWxjdWcNZW2PBGrSoS7q3540kokLpPsOfNOpWoplmbLWm1HuN
	 vJDGmvaNNIwHliEyP8icpCIxBzshma9cMz8/gWGxIGzPvfDNu22vvn60k9EeLAOGd0PC+
	 UMnVtuOs1fs2djrpTFEi/POe3DlOYPDBjbGe6+TPxoPfyptD3XcoOjo+5KMdmwKFwkNrl
	 i2h1KGHT03xEsWD7GCOARhZdydFHrZWS2zeeeYWeJqQWlSl4f+0GTyj0vTBvhNXjNBn7+
	 YJxTR21KtDxIk1zH6/1UH6xoG5mwpV5PcjNvaiSusnoFD9PFXz1pdSx1IMYW1PqInsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797202767;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=79HssK9n2Hu5TBBj6Zo8VH883HnAgpl+eq251HB2oRU=;
	b=Lxwpj5FlVK4XMwgxyGIWtrWh1CALUvNbe+7eW/11QnAI1kAGbgYQg0tzzCf1OUpUlE/b
	 MvlVh8e0dN1jifaSba+XpDxNgMylVdS/sawVW1ujBFHP0XuP5y9Jmg7ASsUi7V5ZaIXwD
	 8VoT1G8ipVcdj1JIPEoQaOXjJ99trp9BplLdy647vPjbnmOyvfu3FcPJ3YRCrYSgH9phA
	 OCUDXjrs64XGXF7ygce5JgEmQnOGbU/1lZ1TrJfKllzkjHQm5Ng+GswNI2VhonA2MOYrC
	 vWI+6S3470J0uKZbnmaD0MCmW0spmF87JPAR3nUPYan9VCtEtZkEk0DLAXFnETGXAHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 347A41F01569;
	Sun, 13 Dec 2026 22:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202767;
	bh=79HssK9n2Hu5TBBj6Zo8VH883HnAgpl+eq251HB2oRU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ITPxsmSXb6SHoL2Q3uU93ifC4GhBSNahB0pSm/Y+/5eeMvk0OH4yILkHQpcuL5JAR
	 KOPgjs7YcWPPZQkXK1K2HtgLUf/YPCljW0iu6fzRGA6Bo3zzAw8TQn8/Dl7rBioyj+
	 td8nU9+hclIPKMl8ZOXREJcHFhMHhiieXOYQ8Dx2GzlzTgl5Lu11P7Aaue8bXYgu4l
	 QGqMryDkqwX9h5iTi9qidHZUTAhUowoUbLY9AnF+mfT1WipPgciypsKbuFLpIse6QM
	 CUm4UCJp9Kg54dNpQxYrBmRRcsuSlK0Binn8RZNPsYmQ4ZjvMJy65t8m7wILTKXk0/
	 Or7WUUWDRQoIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B52F053757;
	Sun, 13 Dec 2026 22:59:26 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 23:59:27 +0100
Subject: [PATCH 2/4] media: qcom: iris: Drop PD_FLAG_DEV_LINK_ON from OPP
 power domains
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
Message-Id: <20261213-iris-pm-irq-fixes-v1-2-f056af12509f@gmail.com>
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
In-Reply-To: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797202765; l=1608;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=5+dayiyYki+yszsoZ/k2vOAqoH3Yw9g7RXeRTdzbmSk=;
 b=9Ch2EB69PuwEWJOB0eySgNihYqsCYIIJR6j8d6EkKb2LFQnCzAgIqUGx/Nn3G9VI2JXP3Cu5x
 jD/k8pA4xBRDyOK5bFfBbrCeI7Qr14ML+9ZyBuWFhW64jsnEsmSQXc7
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

iris_init_power_domains() attaches the OPP power domains with
PD_FLAG_DEV_LINK_ON, which passes DL_FLAG_RPM_ACTIVE to device_link_add()
and immediately powers on the supplier domains (such as MMCX/MX) during
probe.

iris_probe() never accesses VPU hardware and enables runtime PM with the
device in RPM_SUSPENDED state. Because the device never transitions from
active to suspended until a video device is opened and later closed, the
OPP power domains remain active from boot and across s2idle.

Drop PD_FLAG_DEV_LINK_ON so the DL_FLAG_PM_RUNTIME device links keep the
OPP power domains suspended until runtime PM resumes the Iris device.

Fixes: 38506cb7e8d2 ("media: iris: add platform driver for iris video device")
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_probe.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 343e44c6b..ea8c08c5b 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -52,7 +52,7 @@ static int iris_init_power_domains(struct iris_core *core)
 	struct dev_pm_domain_attach_data iris_opp_pd_data = {
 		.pd_names = core->iris_platform_data->opp_pd_tbl,
 		.num_pd_names = core->iris_platform_data->opp_pd_tbl_size,
-		.pd_flags = PD_FLAG_DEV_LINK_ON | PD_FLAG_REQUIRED_OPP,
+		.pd_flags = PD_FLAG_REQUIRED_OPP,
 	};
 
 	struct dev_pm_opp_config iris_opp_clk_data = {

-- 
2.56.1


