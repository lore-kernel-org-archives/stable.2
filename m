Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755405;
	b=cw3RCItFAIiZZucWTqgYzTS6k/lpvlH20RwxddmHrG0VKmjKy3VZcK2gR8GIzZtN4Giw
	 HkNQCZEGJQvcqDv0IErBff4oND6ZSqGrcyZGigv1YI/3QWlxHpko355csZ02R8UMA7HJp
	 nc7CHr0XhWprsu3Q58finxmfPDIB7/pHPqY/CyzJ7M1dA/3QvjEXlGhjDZ7MNUW8t6nza
	 BjrOUnriN3RfUCtYBG2ZSGvOFfWXwpHHrpjvHSKyQB+rxBIjCt2njxaMko9E0HqRM9wak
	 H4z0bAsXcWkFvQ7UaqPT0Z79WR2WPbCy9YCNM3zZBoPv5h/6G/OqritodxZZ6kbEXfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t3jMDma6HE70rL7TZtH00Ye09uJ/VnyljwpebKI3Dv0=;
	b=E/sKpZV/pRrAtysWMCb3V6gBqHhpzD5mW0sel31yQWCIQ6sm78wuYo5ok5nYx5mb9B7E
	 +f5yqrGLHfIpBSnoqfzfCmkGiUuvMNOCAR3IqDcaFHKjILUIW2sc5o9cOsXKVl5e/Dx+S
	 ioB1Yy+YCYH6Rgd7MmxDpnbowOX+63k0+aawlyXQ9ogyga8Ra+eDS+6rmHqyyn6X1foGg
	 u+g+RzBVXoewgWHNeYFM/0bsFW4uhH+egSwoVrIBrsXKY6y3kA0rMzKuo/3OZzKavKv+P
	 ubo/tt88QN2vTw1Thzy7IDJh3ixHvltO2WOr17cIuFmOGjlD1XyxiyBhRMfgKwrBuYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfUo7VTS;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC02606A6AD
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EC02606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfUo7VTS
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso121149f8f.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 10:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755403; x=1797360203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t3jMDma6HE70rL7TZtH00Ye09uJ/VnyljwpebKI3Dv0=;
        b=vfUo7VTSeWLihGC2aKZCC0mbUUnyVU9ucn9cqXdYaexldiVFh4Mugzx8scs6oHz2bW
         lpBvukQINBE5T02n7pr4WZmxE1sUCC3csxRwIZe61k84OQSWWznMo8ati8PFPSB3Fp/q
         0SHWdr95oteUORoLzorameYZ2DgJPm1nngBwRJhbTV4Nsu3ZyCvZEZDMZduY6MDv3hMf
         zY9PnoJ39TJ424nWc+DlV8orR1J6UJ3hZy6okahKm+IMK5jKBCFc/8OmV0mKIYe3dKRZ
         qClzgg7Eey/Neh/yQCoch5AL9DcU+z4sLUhwPhA2W795O4qeF4F/Hi7hT6bkKCR1rE7U
         BOjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755403; x=1797360203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t3jMDma6HE70rL7TZtH00Ye09uJ/VnyljwpebKI3Dv0=;
        b=f18CeqeU7iRU4Ys/pucX9pXR5DAG9OGP4qz4SViuU1HaRjl/r0JSIHOsdGfZfLexnp
         a0idxHIVHwSWJgVvvLjcovw9LTEWc93G72iJgUUcHNgYiAxLvRH5KBQXmVMd1ufahwbX
         sXriZM9rSpk1T2NnLmXUlmlYMTN0jsdlli+ub2d1P94F4gxCqCnl9gE07fw61Lw3nbtv
         5kV+2H6SVOrO9yvud+kam4BaDsHn/Jd7H+H9VzLT6Me7MoHWd/tgkf6ApbYRM64oBdAS
         k9v+PpqgkyyFYdSVwFT7vPzbUGyPc18iY08wg0StZdV8nxztK7Smv+IgU4WrNYfe4PjX
         U5Tg==
X-Forwarded-Encrypted: i=1; AL+hErFKqhDaGDf4EKSQXQDciUQ0KujtA4JgxXFtclGmbsntsshBdhrhvbYKa997EcjwdkRSkqzDCAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwqTrcDvRcej0IjOx5sFLY1eJsnJ1WdkwyncsSFvFSG75tmPiy
	hVkPQJ61DXU3Ex6AhabU6+FXkE06V0RWux47h9mnH6rjTbCJri0FEDxQ
X-Gm-Gg: AZFdTZdfRHHd/WAXPmlgfTD3Ar05mvyql+hcfM4vMg9Sw48w7xkKF+d//8pKrbxLC4x
	gO7A0oQfdZ+/csSXuDkKaSi/fJwDj8HekdLQXpD6t1Jim1rsjXBmsQheyU+xNtR7IbNdqckd7qy
	Y1wOo+EWd3DNya9xk2bPqLixQiIfDsuxaWx9zOk+afEaVuRDKHsU1Gr52CoyrgBHz3DHuifs6tk
	QqQpeyQSgx5ChG/GU8rs6mZ4u5HcNMkzT2OhjPl3ZMgZT2CmyGTivrGv71tPDifnjMYLPaBx96G
	EYhcWdTANxb/5KK9WXfITgN3i7RYvTC9N2kQAZuGyqNJZWP1OWnIMCLuR6gVJ6J9z4VcLNDMmzi
	VTSvjxrBsuJacFNKAGVlLg1HrbF+RZeSWeaGK6BCW+/L5gv3CL1ulwWEluRcFraaz84guLBxDNn
	F0Ou3yd/k4dp+18w1qEv6Ox7gXUjrnq+vMHoAu4TvvgZ7m/l/8g9rVVXA9k6BpXgU6g/A1L/Uig
	6H9JBccOG7KfGCLc6LkjhWcs6FiHJffJde7cYOUD8gugTndsWJeTOWL+ZOvKdPHVg4CsI6YXw4X
	TVObPHHFmhF8emvwQCc5g3Pp6n1QWz6lKnRgjBkuclGgUUADZvgp/Yrh5FgTQwVyPbVkuqgspiG
	1Kg4duhP386ZhTwdNEG2lJteLcuRKK0wMKb7L0cBhZpo=
X-Received: by 2002:a05:6000:29c8:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4e03fc98d29mr473129f8f.6.1796755403539;
        Tue, 08 Dec 2026 10:43:23 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:23 -0800 (PST)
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
Subject: [PATCH 6/7] media: iris: abort a pending source change or drain when OUTPUT is restarted
Date: Tue,  8 Dec 2026 18:42:52 +0000
Message-ID: <20261208184253.3579777-7-ramonjesusmiranda@gmail.com>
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

Restarting the OUTPUT queue starts a seek. The decoder interface says it
aborts a source change sequence and finishes or aborts a drain, and that
decoding then resumes without V4L2_DEC_CMD_START.

iris keeps DRC/DRC_LAST or DRAIN/DRAIN_LAST across STREAMOFF/STREAMON of
OUTPUT, and iris_process_streamon_input() pauses the input port again
because of them. The CAPTURE queue also keeps last_buffer_dequeued, so
VIDIOC_DQBUF keeps returning -EPIPE. A client that follows the
specification waits forever. With DRC still set, the source change that
the firmware reports for the new position is rejected by
iris_inst_sub_state_change_drc() and no event is queued for it. Seen
with FFmpeg's v4l2m2m decoder in mpv and Firefox: H.264 stopped after a
few consecutive seeks (9 of 40), HEVC as well.

On STREAMON(OUTPUT), clear a pending DRC or DRAIN sequence. If the
firmware paused the CAPTURE port at the LAST buffer, resume it the same
way V4L2_DEC_CMD_START does. Clear last_buffer_dequeued on the CAPTURE
queue and the mem2mem stopped state; without the latter, a later drain
never queues V4L2_EVENT_EOS again, because iris only queues it when
v4l2_m2m_has_stopped() is false and nothing clears it.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: c1f8b2cc72ec ("media: iris: handle streamoff/on from client in dynamic resolution change")
Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org # 6.18
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 .../media/platform/qcom/iris/iris_common.c    | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_common.c b/drivers/media/platform/qcom/iris/iris_common.c
index 62842c3ac220..c6b6aa20a3e4 100644
--- a/drivers/media/platform/qcom/iris/iris_common.c
+++ b/drivers/media/platform/qcom/iris/iris_common.c
@@ -46,6 +46,53 @@ void iris_set_ts_metadata(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 	inst->tss[inst->metadata_idx].ts_ns = vb->timestamp;
 }
 
+/*
+ * Restarting the OUTPUT queue starts a seek: it aborts a source change or a
+ * drain sequence that is still pending, and decoding resumes without
+ * V4L2_DEC_CMD_START (dev-decoder.rst, Drain and Dynamic Resolution Change).
+ * Resume the CAPTURE port if the firmware paused it at the LAST buffer, and
+ * let the CAPTURE queue be dequeued again.
+ */
+static int iris_abort_drc_and_drain(struct iris_inst *inst)
+{
+	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
+	struct vb2_queue *dst_vq = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
+	enum iris_inst_sub_state clear_sub_state = 0;
+	int ret = 0;
+
+	if (inst->sub_state & IRIS_INST_SUB_DRC)
+		clear_sub_state |= IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRC_LAST;
+	if (inst->sub_state & IRIS_INST_SUB_DRAIN)
+		clear_sub_state |= IRIS_INST_SUB_DRAIN | IRIS_INST_SUB_DRAIN_LAST;
+
+	if (!clear_sub_state)
+		return 0;
+
+	/*
+	 * The firmware pauses the CAPTURE port at the LAST buffer of the
+	 * sequence. Resume it only in that case and only while CAPTURE is
+	 * streaming: a stopped CAPTURE port is restarted by STREAMON(CAPTURE).
+	 */
+	if (inst->sub_state & IRIS_INST_SUB_OUTPUT_PAUSE &&
+	    inst->sub_state & (IRIS_INST_SUB_DRC_LAST | IRIS_INST_SUB_DRAIN_LAST) &&
+	    vb2_is_streaming(dst_vq)) {
+		if (inst->sub_state & IRIS_INST_SUB_DRC_LAST)
+			ret = hfi_ops->session_resume_drc(inst,
+							  V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		else if (hfi_ops->session_resume_drain)
+			ret = hfi_ops->session_resume_drain(inst,
+							    V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		if (ret)
+			return ret;
+		clear_sub_state |= IRIS_INST_SUB_OUTPUT_PAUSE;
+	}
+
+	vb2_clear_last_buffer_dequeued(dst_vq);
+	v4l2_m2m_clear_state(inst->m2m_ctx);
+
+	return iris_inst_change_sub_state(inst, clear_sub_state, 0);
+}
+
 int iris_process_streamon_input(struct iris_inst *inst)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
@@ -64,6 +111,12 @@ int iris_process_streamon_input(struct iris_inst *inst)
 			return ret;
 	}
 
+	if (inst->domain == DECODER) {
+		ret = iris_abort_drc_and_drain(inst);
+		if (ret)
+			return ret;
+	}
+
 	if (inst->domain == DECODER &&
 	    (inst->sub_state & IRIS_INST_SUB_DRC ||
 	     inst->sub_state & IRIS_INST_SUB_DRAIN ||
-- 
2.43.0

