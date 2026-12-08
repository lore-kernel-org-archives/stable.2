Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755408;
	b=Keisirk4+rCjaevzGiT8c2anZ0Z9Myq/tC+p1gswStoMMaz7vyE6gHIEvULKov43Vlfp
	 twvoUhU4rD5YmWkp0wdats+6Ic4v5PGN43k016fYLRuXgQ8uZ1tPWbe/xQxqBzoPXpMRy
	 CtPbdh5ERYCiWKzTxh4la25Cmp+HG8derBjHqnJmmJUSwJPtB2WDGdHjCIe5lm41jaMgi
	 wQXZ0L1S0YhX2piUmdjf9u5PIlhozaH1okTqC3lOLibvEOKYEJ/b+kVv9m/vNgcOJcpIN
	 F01yLxoPPuJ5cOO9GB+ewA8PbyaIqLwU542esbuAw+d7q8VycAHpPZHW5PGDyrcePnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pSo0c2qbG8JS7Yon53gmgfvmk7azsavSl672srHsIr0=;
	b=03w985y7e+Q8vnrf+HdNc81q6yGtDu/R51ncZJ3jgD0jSGaLZbBOBQTGQyr22j5aeMXE
	 1XBUpnDGsInN6lD9QBxuMUXN+prlc6w+CsRJXLLj8QJMQeCrBR64viKbWGoyagkx3Vr3B
	 MzXrSdR6n5yQaHZWZdhZK+5gSTb+E9zG987knwgAhoAd7QBPfZsRyxRmTTVjoKRvOL3gw
	 g2xgruLeTxa5X5Dgkb+cgz8MpkUVTEq8kOTQ40bDeBhAOjOo82ydNAcmNLD8qlCj94ZYD
	 QsidR89pKtHILn7N5I/jb95+ASzitU0i7vl/0ygDMGuPvOIePdPlypWGO5LAwPjPNTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVG+a8qb;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A193460A2624
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A193460A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVG+a8qb
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso435605e9.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 10:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755406; x=1797360206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSo0c2qbG8JS7Yon53gmgfvmk7azsavSl672srHsIr0=;
        b=SVG+a8qbaWXxQVGw0uHy8Uvud/6y3goKkarPFxWshIyHXONO3bNmjO+msnrlWNEPpf
         vxtQfczSYT6Pxv77cqWPF9C8s0JBEF0Kr2u2MUkhiI+mWXfD1LLtC1F9P1vQ7jUXu+wq
         d3ubGkCEOO1B5maAS+FHQtTTQW4WT+P60hKfKKdZoadgJiBb8RYGkRdGw22du3TA6Rrz
         D/gSDB/CmAJp0cTHluEHvWv6dYm/wi24MvVwhD41cy2jefN+jHtZfLxIX0DCEF7Pc4dz
         yc+m9u8x8JG7WjC383L8Y3eUX+Wkyvtqx1OyGNj9muSeqpzwXAPLdxqSpwrkjT9EbMM8
         PLZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755406; x=1797360206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pSo0c2qbG8JS7Yon53gmgfvmk7azsavSl672srHsIr0=;
        b=NQDXeTkwic/11ASMesjpxCym024KEVHctKPAr87KL9h278zMTyula/mkLIRHTpY+hb
         s/obLH7dM6bLCxl8vJaO49ZIudF1/3RfO3rVFjcDCFAZECEuM+7re1GcjXiHE4QkOkiV
         b+tZM8TtGdieBGKxxOlfddDHz1tOfH/WPYuq3GYKqBECmCPL8mXEkgLl0ef2b57+69t2
         FkIsvNi+cFOwGWZVLcJLCIas2BxruGp7BzA3tVrRfdAB9lE+xDevg6qqvk1IMlYyC3R5
         N1bw/Hl7xCOUK3ueMInfdzl4sB+1s3NJIOAgVnBVEQURSp9cJSkJ6N7sJYe10lzONlRT
         XtrQ==
X-Forwarded-Encrypted: i=1; AL+hErEl4qTGwArogypHArC2KuNJwIajdwzeFs1rkLGfJPG3e381BGyRRxDeC1aoCmTiod0DaciCTJc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jb78TQk0eIfn4Rv9UuXFYTCgvznoqN+yvOnTJ5hBJd/7TNwWM
	T916wBdVQbDdw9Pnf8dVg2j4NESpK75jdXSlH1ANsYTVgO3C3RVeSUuzB5Y64xyW
X-Gm-Gg: AZFdTZdufi5YTb0HufirKKkzrY2G1Z1+3J1BljXzwFuGWm0pTX0Kl5KuMNHBgPr8nMd
	hyGSe6uS+FVrcmCfsUP4OyEIn+oCxQW1npWaQvtfGvG3J/bL2FDGuXSLbkQ2vF0/nTr4vNtrU18
	G83i6wAlR0MCxtY03cos+d9QWL6Z1mrkvEVKd6dIEtFHG43AwW4ce9et11+gNwml1qHmF3dgycb
	dzANbF2lPJZshoh8k38ZVaw6voU8kqA36X3QiIbYp4xYODCLn9ws3V2Lqt1dcD7qsr7LHPZNjhV
	hrhbn9iMKoWtFvnXXsCW4UshmNZ4yiyanp1bTdH6lCm/65wqZYZgkVWjz7iafuIgoVMs+RV/JGv
	tqV+TdwgP/r0iVJgdsJPXbvouQh4+zwTZ7oS3DbXb8jlGBrRXiy/85p0268zOXd3FYllfV0DtPF
	XE2xtFWDHRCjHi9VhvCytLPbLnS3IgMHvmZFQ3uu04G54KYm6CAMtBSKXfRTjYaxDwzXxJk0Dnk
	8isnxyj66ZEqvfEJnyS5TnsUg+e1PuRW7+CJT1V4lOMpyZDcCZ274L3vbnXKqHziedzt6YXNz+w
	BmNpCNQ9OhkBFEPOaPaYmK/uTAHs0FymarTIQxBjXZ1iPW2O36Y+OcgE2ozPpWxocBkpOIGeTNe
	bwvSHA5Ahu0LKXRwt9c2avkkOM4DDWe7+BSH0nuc2r+0=
X-Received: by 2002:a05:600c:674d:b0:4bc:4a5:e2de with SMTP id 5b1f17b1804b1-4bc0ecc4345mr4945185e9.1.1796755406058;
        Tue, 08 Dec 2026 10:43:26 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:25 -0800 (PST)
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
Subject: [PATCH 7/7] media: iris: do not lose a CAPTURE buffer that carries a stale LAST flag
Date: Tue,  8 Dec 2026 18:42:53 +0000
Message-ID: <20261208184253.3579777-8-ramonjesusmiranda@gmail.com>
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

iris_hfi_gen2_handle_output_buffer() returns early when the firmware
marks a buffer with HFI_BUF_FW_FLAG_LAST or HFI_BUF_FW_FLAG_PSC_LAST and
the instance is not in the matching drain or source change state. That
happens when the sequence was aborted by restarting OUTPUT, or when a
second flag arrives. The buffer is then never marked as dequeued, and
userspace never gets it back.

Drop the flag that does not match the state and return the buffer
normally. A buffer left empty this way is flagged with
V4L2_BUF_FLAG_ERROR, like other empty buffers. Keep the flag when the
same LAST was already announced by a session info packet.

The session info packets HFI_INFO_HFI_FLAG_DRAIN_LAST and
HFI_INFO_HFI_FLAG_PSC_LAST have the same problem: a stale one makes
iris_hfi_gen2_handle_session_info() return -EINVAL, and the instance is
moved to IRIS_INST_ERROR. Log it and ignore it instead.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org # 6.17
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 .../qcom/iris/iris_hfi_gen2_response.c        | 39 ++++++++++++-------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 0c4ee6361e40..d37e942b5dcc 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -215,11 +215,15 @@ static int iris_hfi_gen2_handle_session_info(struct iris_inst *inst,
 		break;
 	case HFI_INFO_HFI_FLAG_DRAIN_LAST:
 		info = "drain last flag";
-		ret = iris_inst_sub_state_change_drain_last(inst);
+		/* stale after an aborted drain: not an error of the session */
+		if (iris_inst_sub_state_change_drain_last(inst))
+			info = "stale drain last flag (dropped)";
 		break;
 	case HFI_INFO_HFI_FLAG_PSC_LAST:
 		info = "drc last flag";
-		ret = iris_inst_sub_state_change_drc_last(inst);
+		/* stale after an aborted source change: not an error */
+		if (iris_inst_sub_state_change_drc_last(inst))
+			info = "stale drc last flag (dropped)";
 		break;
 	default:
 		info = "unknown";
@@ -350,20 +354,29 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 {
 	struct v4l2_m2m_ctx *m2m_ctx = inst->m2m_ctx;
 	struct v4l2_m2m_buffer *m2m_buffer, *n;
+	u32 hfi_flags = hfi_buffer->flags;
 	struct iris_buffer *buf;
 	bool found = false;
-	int ret;
 
-	if (hfi_buffer->flags & HFI_BUF_FW_FLAG_LAST) {
-		ret = iris_inst_sub_state_change_drain_last(inst);
-		if (ret)
-			return ret;
+	/*
+	 * A LAST flag that no longer matches the state (the drain or source
+	 * change was aborted by restarting OUTPUT) is dropped, but the buffer
+	 * is still returned: bailing out here would leave it queued forever.
+	 * A flag for a LAST already announced by a session info packet is
+	 * kept.
+	 */
+	if (hfi_flags & HFI_BUF_FW_FLAG_LAST &&
+	    !(inst->sub_state & IRIS_INST_SUB_DRAIN_LAST) &&
+	    iris_inst_sub_state_change_drain_last(inst)) {
+		dev_dbg(inst->core->dev, "stale drain last flag dropped\n");
+		hfi_flags &= ~HFI_BUF_FW_FLAG_LAST;
 	}
 
-	if (hfi_buffer->flags & HFI_BUF_FW_FLAG_PSC_LAST) {
-		ret = iris_inst_sub_state_change_drc_last(inst);
-		if (ret)
-			return ret;
+	if (hfi_flags & HFI_BUF_FW_FLAG_PSC_LAST &&
+	    !(inst->sub_state & IRIS_INST_SUB_DRC_LAST) &&
+	    iris_inst_sub_state_change_drc_last(inst)) {
+		dev_dbg(inst->core->dev, "stale drc last flag dropped\n");
+		hfi_flags &= ~HFI_BUF_FW_FLAG_PSC_LAST;
 	}
 
 	v4l2_m2m_for_each_dst_buf_safe(m2m_ctx, m2m_buffer, n) {
@@ -388,10 +401,10 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 	buf->attr &= ~BUF_ATTR_QUEUED;
 	buf->attr |= BUF_ATTR_DEQUEUED;
 
-	buf->flags = iris_hfi_gen2_get_driver_buffer_flags(inst, hfi_buffer->flags);
+	buf->flags = iris_hfi_gen2_get_driver_buffer_flags(inst, hfi_flags);
 
 	if (!buf->data_size && inst->state == IRIS_INST_STREAMING &&
-	    !(hfi_buffer->flags & HFI_BUF_FW_FLAG_LAST)) {
+	    !(hfi_flags & HFI_BUF_FW_FLAG_LAST)) {
 		buf->flags |= V4L2_BUF_FLAG_ERROR;
 	}
 
-- 
2.43.0

