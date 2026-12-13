Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797202767;
	b=Fw19ACyJgau8eMA0QV3n143BSW0Y3E5MGFJ7vkaDuuekzaBm1nWhV9prddXZAHRsrjo5
	 W4d1w94ecrHjCey7F2L5I32YijJN+OZaZM6Ub/QpYRq0IXvXZwJI7X9yGF+Y3++4JwWiO
	 b46wygIPx6dhwgbUDQ8WiN8yDA/UYxZ2ISz2GlX0l24I6AElQZF97bzz+HjHgXPvp74Sn
	 QS3f39ZQ6uPm2pwN7ztbd2MCN1XutlGkB2mzJW6FA6/KXJpcRK5HajDQRYAh/klYXVVAh
	 yFCz5TS+fWzS62QrXyDLRw0yu55ma19GM1OQGmgMRyCgcACW7TSkeazPzSdRnO/DnKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202767;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ku1aYUetroOrfsrXfC0wwu27MATUCTd81vT9qfDleCM=;
	b=H6jQQv7h2HALT7XORaM59OZ3L/EVUfsvA/trJ/hLsNy5NiJNz6DYbwBljYfONzOnKbeO
	 5Er2vz8SIrVwfe6n/g/kLJKEKE34JkjgRociTW+khOeMztgMyQOco0cdstiSdD7APeQfp
	 wnI+EU5ZC4KLBLYL5mkRmzmB7sUZodws/Xk/p6594IheB3d5+yOj2pH1N4o/YjXk3/ciM
	 iXuoQqDK0djXeGkxDJqraV8xWji8q2xpgClxPWflcv+TlfCYrz5XWadGs0dEuBTMRIetI
	 jiaerV2liTX9QIfOx/NUIch4uwR2DXeyp0PXv6mfWLP9LbzTM8JDoCFaASxZve3NA0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Blp8RQOh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4B0606A336;
	Sun, 13 Dec 2026 22:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Blp8RQOh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797202767;
	b=WRv7DYBWDbMMkTQw5Uo0qslxZLB/amsrK60Cx+smG0aeaX8E7gLKc+jQppiDpAkO3k3A
	 gI9UP9tAtkjNnA348yJxyr1ki8W6YTif25xgUIGaOU9nb6hTbN7ErGDyii5AcxX1GwAtL
	 y1KOX4D+KWtc074MlgxYAXCXKYhI+QQ1p07tuJ5IIPamlV/s/OW56vtKVZcaPhpZOxxKI
	 uadW+dW7P/TNuVY0rpe2mjdVugWClArHDTGC7WxVc8the72DTNbyo4qY4KkpX5WjdVKC9
	 Su2J3Gfb9bIEdYuxxvM0CTuWURS7LMuh1tWCJy65/MXB1Yl5tuDrOsPvpU7iFnIOgkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797202767;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ku1aYUetroOrfsrXfC0wwu27MATUCTd81vT9qfDleCM=;
	b=xDCwQatmTHbTD9zqOtzwj3pZ1FjHL2XYt1uENPeAhp8X3jZjwacqByqdB8ifXbKGZ6AF
	 uWJeW3qVT9U/If/1IyN3tik0VcRjmmRzTSI5JHYCZFUbkMdiqqM4ZnlZzPQOdejQJd9hm
	 Y/AqdLU6nAtqlSpBeuWwb7PImdXmvtdMm87/fmnlpBP8fDDhbAL+h52CKH68I+qfJ/p2s
	 bZLYo5xRXtpxfXmkTxEclez/PEILckoITRSXAlv98ZEZGXwhbFB4nhtbbHN0oPO5l7pJn
	 WfONO0PKLz9w3+50q8wDfXRPFdMT1ODzLTCzCXvzPvL3tBmQ47Rq7n71M5jO9FGPQRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 00F6A1F01568;
	Sun, 13 Dec 2026 22:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202767;
	bh=ku1aYUetroOrfsrXfC0wwu27MATUCTd81vT9qfDleCM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Blp8RQOhHLebJW1j6b8dK61pTAgz+NIJ/EwgbaL9d1Ml4y0WcOIXNBnlcuLJ9jEcS
	 ngE4/634ld0kZ4UMzN4rDash1YjD+UCRL+lE4gewr1Oq80g+Iu6/ZyzT4U0mgEnc7Z
	 JfixkyJIujXRheVlnNxcyDPW7pmPnCPcpV78DkHS4QXvwFGtoKt4/w3kv5oLL751P8
	 QIysp2/4btSZ0yBJPrUggQbv6wvJ5vg0ZY/ys+DFoRttHxMG83GycWH8wL0Fy0Imux
	 Yyixgqz3HT4j8ff3zkQc3JLwlLPAV3t/5RGb0cRXR/4Q8KQEyqjH+03Cp7jOkcbKiq
	 OIde86q8HT8tQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8427E53753;
	Sun, 13 Dec 2026 22:59:26 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 23:59:26 +0100
Subject: [PATCH 1/4] media: qcom: iris: Fix runtime PM refcount underflow
 on cmd write failure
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
Message-Id: <20261213-iris-pm-irq-fixes-v1-1-f056af12509f@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797202765; l=1121;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=rPpoS0MTF6y0vO4HLCTqPlr/yjSez2ZPcyhtjTro4j0=;
 b=edEiRkyr7nnKrS5gIkYwBNvdtYEpT30LnzUz+Vj7KA+09QTYLjxf1bWdbLTj2gycvkXXeyA9T
 lHw7Xt3Bm/dBp+z9n8sA/WNgZssqdHkxgMe0MJotLi/QusoMdjjHP+u
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

pm_runtime_resume_and_get() already drops its runtime PM reference on
error. Jumping to the exit label in iris_hfi_queue_cmd_write() calls
pm_runtime_put_sync() a second time and underflows the usage count.

Return the error directly when pm_runtime_resume_and_get() fails.

Fixes: bb8a95aa038e ("media: iris: implement power management")
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_queue.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_queue.c b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
index bf6db23b5..545bbe75e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_queue.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
@@ -132,7 +132,7 @@ int iris_hfi_queue_cmd_write(struct iris_core *core, void *pkt, u32 pkt_size)
 
 	ret = pm_runtime_resume_and_get(core->dev);
 	if (ret < 0)
-		goto exit;
+		return ret;
 
 	mutex_lock(&core->lock);
 	ret = iris_hfi_queue_cmd_write_locked(core, pkt, pkt_size);

-- 
2.56.1


