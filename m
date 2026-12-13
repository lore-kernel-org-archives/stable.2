Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797202768;
	b=BnoS8TlB2D4ygsv7Cj2UekLfb7fi3O2LdFJJE5EvXHYbrItMgSTYPT+K5har8oCMcusu
	 nbz0MBwW9vxSQBqr71eOn1eKhBHLcCXMtqtysT3H7N6SYDGRCVzuSU+5CH4p7oqYtWOl7
	 gMXdx/+TxDGbD8k5eHg7gD9XY+xDTdXNmTg4P9gC8WygnmllleTLWMOr8kUjWB8FndSSp
	 dU6KZpEwG6PJaiqGup4X3KF5BitLpx/xFrTw6dWOW3/Yd4T3T+RdA8wLn9h38AdIqiZuv
	 s98VZ0ax430fAmdV7v/CR4r0t2YxzSwUJ/HqGmlfSKhzkc5eImKtqM3XJzoPm1a0V8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202768;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5QDrUDt46ZyrNqi22T8sJnWnFPFgVmxdat56rjVYna0=;
	b=4Nb1K/wysZBKnp8Mb2c7+CsLPeKXxv32fwShar4PmD2QY3TWJ/y44VDtZK30EibN69QD
	 Q9AOxMpUUVdVrJCkbiVtVHb+mBDj4uNSTHvcxeh8rfjlPJ3QSOmab1wZ3XZoQzfpfVMKK
	 y/eBc9ht6vx/eudt5UletTxqVXYWN+AGumjrxvcW8IkqZ11JIYTi0xIpnVbi0mhuLTwbe
	 DmCoXFLAheoGVnhfnwEyFCet9vU/uZWlfILWdj6/AfZ9DDnOWa6suo+Xpp1lQXsUx6GNV
	 l3537fTYV6Nz33fAL+wnTsATNlhYmS8Y2QPb9QIq0WWflW3VZKf9wLA598nUprwgN9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ENp/a4CN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C400606A698;
	Sun, 13 Dec 2026 22:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENp/a4CN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797202768;
	b=CQezJm3BftlfJkQUWrIN5LBK/ivG/yQVMbT8Mkv0N0WDkeWv8fi8zss4g73H2eqd94xS
	 A9vKy4AeFj/5hrCza37XsMyx0Ftr8oXyvnf63Z9L4jqrXaARMRg3SlmndnjVjObxldjsg
	 YUyOMFWkmoNh2k82+5ZY3uzeC/wYdqVjSQY0ON/x9TDOoqvQe/FBIzS8u6Ak/cpXmX9oN
	 au/sgdpm6t5+FTS8ye46ZnRmoEMUi8sH+zGQ+Kx7vdmlUEfJpDJIriTfFrTNTjHVcIQuV
	 9livKuFQOOCG7GR6B905eZOW7fhnFyWgfnIq0uCc2GoQWwCprAsMov4I4L0i8BMz20A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797202768;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5QDrUDt46ZyrNqi22T8sJnWnFPFgVmxdat56rjVYna0=;
	b=oZjgEJKbw8qJjSAAONc5E/JGTJy4O/Jm1aIa4eSLXovdPIFKLx1r3YeOC43rxVPpEghJ
	 KTw+ZC7GiowY2uwU/d62kOO0e7xKS1S18WBZ8Pen4whVTBTOzdkm6A/N88JGLev6AgoJn
	 +RZr5hm5rMyQ8Vhfo9sFvfKLqqc0mNgCCwwn1yv75CqD0uP+LO1TAbSZXGbf6uqauDmTQ
	 H+hatIV/g6IyN8UvEhkX2JBFzpp5lEG9bJz9cZAEHXRofphQ0umrcbx2QlZgAvq2kswbn
	 81v9DEgU9GjDqmme0ftPD2jwP3Gwee+ZELSVe45sGH+PXNaaVEjsz7vAyGnDdAhat+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A5FA21F01572;
	Sun, 13 Dec 2026 22:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202768;
	bh=5QDrUDt46ZyrNqi22T8sJnWnFPFgVmxdat56rjVYna0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ENp/a4CNjSSWJE1aFW5KX/onD2M/WQiCZOT5U9+zXt4E4i0TdC7Z8E+iaIzJ7KmgC
	 kNDVnYXy37eSRKQIKA5k9/VFXdzA/FuaJk/k8q8jXvrTtauYSpaMB48UfmMjkQfooz
	 H8mObQqdUoYyv4DZuYKr0xhAadSLAaBLZ4QXOf1gx6TI3gJ7RnF4oWKL01weuLcbWK
	 VVg2HHBMwHitntdff1jg7Uz3Qno14ICnt1Z1y2WzZMj24hntOv0w4DafdWCg+yZeF5
	 ngPMQu0uWy7wv5hwrNyvyP2VqDZ7ggv4CE/jN+unjf0IB/awsBmgBcdK9yFrmK+r33
	 sJZqZfDNPZXmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 353465375F;
	Sun, 13 Dec 2026 22:59:27 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 23:59:29 +0100
Subject: [PATCH 4/4] media: qcom: iris: Fix DCI-P3 color primaries mapping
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
Message-Id: <20261213-iris-pm-irq-fixes-v1-4-f056af12509f@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797202765; l=1251;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=wIFVn1jJaUBcCoynLaLBJdRKxnwQu6/bKd9HgzprTrM=;
 b=oKQp4j+d0jt27i4m6/jHbeDh+JY14ZFu7jM7ewB6SZlMJn2Spwq7/JRiTCrUv8n9tJlg9zK9i
 nCtlJR/Q5AxAT35RWPH8bClg15+lWXJrvp/M5ukTYJDxQ4UKXg+smTh
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

iris_hfi_get_v4l2_color_primaries() maps HFI primary values to V4L2
colorspace constants, but the DCI-P3 branch swapped the case and return
values, matching V4L2_COLORSPACE_DCI_P3 and returning
HFI_PRIMARIES_SMPTE_RP431_2.

Match HFI_PRIMARIES_SMPTE_RP431_2 and return V4L2_COLORSPACE_DCI_P3.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_common.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index 8c8f5c34a..36a66335c 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -27,8 +27,8 @@ u32 iris_hfi_get_v4l2_color_primaries(u32 hfi_primaries)
 		return V4L2_COLORSPACE_SMPTE240M;
 	case HFI_PRIMARIES_BT2020:
 		return V4L2_COLORSPACE_BT2020;
-	case V4L2_COLORSPACE_DCI_P3:
-		return HFI_PRIMARIES_SMPTE_RP431_2;
+	case HFI_PRIMARIES_SMPTE_RP431_2:
+		return V4L2_COLORSPACE_DCI_P3;
 	default:
 		return V4L2_COLORSPACE_DEFAULT;
 	}

-- 
2.56.1


