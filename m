Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755400;
	b=bC4ZDfo149WpGt5M0wXOrrQ0gwYJ9ULwi8jWco2l3O8qIh8Go04tSbqeMyUZBFS75NpQ
	 qSzSVb0psQoJ23cwbu2isSCcPRFvVGMsU3ymeNyQ1nrZ5DnkAxx1BsmYvWG8yKDEcZkbe
	 x3ED6a3UxFRbg2YRoAggBpYyFaN3SADoBCQkoVMYSQn3KvaEEzKxpLte4/gxEEh5WGT5q
	 33nnelEDfa6T17XxmBFrYN1gFX8SWKWAMxXgcnvz6e4zYcOIsqpdTSbWNA6Lb55NxAGNI
	 dlP8XbuSq51wyJSoFv3oejT+uuNWzaO5+BDWe5GOLPFPDDk4y8Wyw/35oHgNtSTlMRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xFivo8bV2xK5TT9fg/jKnjCiLFguzq0lminCG0Dbm9w=;
	b=BVwL8gqkjfoEbjNpfsq7HZTZkQjOvcxYMMycy48BCFPsu29QTCaXSGNbnKyEkJMs5hh1
	 PXxD7eYrtcCKRIAx8BbV74QacCtQp/T4xzSL0oPSB8irzl3O9pvKDOY2htQYxA6ut4pLc
	 5E83c/VJvMw2WLT5RVH7rfrbS6xhYPdNK6iNUGU7UAT0I/1pbLDBdfE/nS2V9wWjZjiKl
	 i4E6v2ByVEJ/JBlZodWqLG++jr+5VMN9aidxlhVQ5UqhYk+pKgO63vNHvE67yS1Gp4e+S
	 v685g++yyq5JcHEkwVCvBfdHk2Y6CV0ZZFWn8dz7mOpGsWmzpzX/pnnB6soJplIhHAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffn58TcM;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C62606A69E
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C62606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffn58TcM
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso326655e9.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 10:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755399; x=1797360199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xFivo8bV2xK5TT9fg/jKnjCiLFguzq0lminCG0Dbm9w=;
        b=ffn58TcMRMnsiYX4iLW1UV7vLxk5ekmI/KQ2gmg7q0+W9zI6+vVzPNx5GeXmbU4ZUV
         SxsMsvyqXui0Zwqim8LYT5o6lzfh3pf3fjg9JPTsCoi5OO5KQ+Ao/QgKWIr8ayXWCEdn
         PVNqnY/UkHiJGwYhMmVRWYVy4EDDsO4DOu4cUqbnNdNZI22MAbyrsrfS6CbZxT/FJh+h
         TB/YM/MfPnneC5jaIaIW65GkuCkGIJpG6llS7wqUhv7qCCRSVjQZnDNK3poUSsPcqG7V
         1BOMKIODobhau+pV9flSnkmB6szvhh/TMnVM5No4re4/FVAnj/RMLTApBz5i36jcdU6f
         sjQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755399; x=1797360199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xFivo8bV2xK5TT9fg/jKnjCiLFguzq0lminCG0Dbm9w=;
        b=GEkKFXWLsvYzUKMOXzLjhPt6tNjhAdrMDMYWD4PWKFQLuLtyGLWKwDbG92Q/k+lTVc
         uC8XVaghQA/Akdzh00pqiHImk7rwV3ZwLQaBp0E88xQwxzaLHabC3hylPCYKm7e0w0Ru
         pENdBx9FIIIwAiWiUpu7mcaEg+kt7Qh3WzzCYvz25//LDGYIOngJXrvgSX3mnZSl0XAc
         PFDiXfgB/Hs/YK0jHTEWzHDWXHc36c5S1+ZW9suFFbS2Pq76FBtJaZCn1QUdzjP8YtZy
         TDXXVn/dNX/zPcnp8W1K/CUc/eaBcO12KJf/7+/xR2z9pCjBVJzTM3L3VGLVLd2ZxJfk
         Zi8w==
X-Forwarded-Encrypted: i=1; AL+hErGtI9F2dqe5LvaA3ZrzIkk1idmKbp6lk/rhNn2hXr712kKzxP0Yau2R9QdUgWr3ZWiEkNkdJrM=@vger.kernel.org
X-Gm-Message-State: APuU4Z86C489Z7ckNbwCnySjFwlUV1y1uKp1TGSVZjZ7I/dMO5Mobrq+
	UWXt0s2T0QL8VS5eiB5fEqgv89YsaDhmacsX5ahi46/+BBoRW9WkqtdH
X-Gm-Gg: AZFdTZeDvvDVGhqMqk60XpI2UGHIudwHdnUI14XHp69QxTgYTwSKYq+EKBmakSGXv9l
	MFSB9v8qXmae/YjtHiZXwNx1rKVO3BvNOir36Sm4Kq1Ovf2zxnTWiW6IeXnWVeOsu/AU+vZJLlk
	7IQIqLSkD5zxRc8RWdP9XerfSUuT0yXc0uP/5ZQHftI+YY7EJtQUzSUnwnY3ErCKoZgPUq+XAHq
	BfFo0hsoNuRnMIGKBI8RA/EiKcFMUP7Yip/RWq+OQ8jf0ttHfFR4rYXOV4TlhJ6/fnAbE9/OVlh
	VbGZYm0CrTtvwd99FaXIteP3LqMBeWYtr8LFhABJjP1PsiikS6YxzMi7u/eRBLm+a66GKw6BAg7
	SmcbtZlZ7PAw9enc0p5D0lxtfX63TRDLFZpPcPvuUBu5VPd7Wd5Qf+Xjfdy9mU6b/9ObnnY2g98
	vJMOtldyNAVkOXGpY13rHP8KromsNm1Fj1Yt8fodXKC40DCL/cVZvZffngjJqmGzoPa/YOp5mf1
	lwdM+1i9U+uNlxQaMfvQx0LtGw10o0iDBQ18LPHyiJJs2I27s38W7Fja45qRrmGSdIcDR8OD7D5
	XMRPraANlqA9nz/RM8H/P3I/3V2oKAmU03TBtUHcW5cKDxB+DxXYd2jRKlTGP9Mbu/+PEebOrHK
	eh72q1wS2hE3AaYirThS0GSRvm3aiPxocvryyqTYdZb0=
X-Received: by 2002:a05:600c:4fd4:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bc0ed3a664mr5054235e9.11.1796755398740;
        Tue, 08 Dec 2026 10:43:18 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:18 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 5/7] media: iris: complete a source change when CAPTURE is restarted without LAST
Date: Tue,  8 Dec 2026 18:42:51 +0000
Message-ID: <20261208184253.3579777-6-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

The decoder interface allows the client to resume after a source change
either with V4L2_DEC_CMD_START or with VIDIOC_STREAMOFF/VIDIOC_STREAMON on
the CAPTURE queue. iris_process_streamon_output() only completes the
sequence when the firmware has already sent PSC_LAST (DRC and DRC_LAST
both set). If CAPTURE is restarted before that, DRC is left set, the
input port is not resumed, and iris_inst_sub_state_change_drc() rejects
the next source change with -EINVAL, so its event is never queued.

This is not only a race: on X1E80100 (Surface Pro 11) the firmware does
not send PSC_LAST at all for the source change that follows a seek in
VP9 or AV1 streams (traced with kprobes on
iris_hfi_gen2_handle_output_buffer: H.264 returns an empty CAPTURE buffer
with HFI_BUF_FW_FLAG_PSC_LAST right after the source change, VP9 returns
nothing while 16-19 CAPTURE buffers are queued to the firmware), so a
client can only resume by restarting CAPTURE.

Treat a pending source change as active on STREAMON(CAPTURE) whether or
not the LAST flag arrived.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: c1f8b2cc72ec ("media: iris: handle streamoff/on from client in dynamic resolution change")
Cc: stable@vger.kernel.org # 6.18
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_common.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_common.c b/drivers/media/platform/qcom/iris/iris_common.c
index 2ff15edeac28..62842c3ac220 100644
--- a/drivers/media/platform/qcom/iris/iris_common.c
+++ b/drivers/media/platform/qcom/iris/iris_common.c
@@ -102,8 +102,18 @@ int iris_process_streamon_output(struct iris_inst *inst)
 	drain_active = inst->sub_state & IRIS_INST_SUB_DRAIN &&
 		inst->sub_state & IRIS_INST_SUB_DRAIN_LAST;
 
+	/*
+	 * A source change may also be completed by restarting the CAPTURE
+	 * queue without waiting for the buffer marked LAST (dev-decoder.rst,
+	 * Dynamic Resolution Change). The firmware does not always send
+	 * PSC_LAST (VP9 and AV1 after a seek do not), so do not require
+	 * DRC_LAST while OUTPUT is streaming: otherwise DRC stays set and the
+	 * next source change event is dropped. With OUTPUT stopped, the
+	 * sequence is aborted when OUTPUT is restarted.
+	 */
 	drc_active = inst->sub_state & IRIS_INST_SUB_DRC &&
-		inst->sub_state & IRIS_INST_SUB_DRC_LAST;
+		(inst->sub_state & IRIS_INST_SUB_DRC_LAST ||
+		 inst->state == IRIS_INST_INPUT_STREAMING);
 
 	if (drc_active)
 		clear_sub_state = IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRC_LAST;
-- 
2.43.0

