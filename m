Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798109531;
	b=lCJV55U8p1ISzdxS4J4xU5qsU+jmo5PKRxsNXktHaMgr94tlydY7MFs7s2itnymi5d/l
	 fLzkrAZ4ZUF+GB2J2WdsAbWKPZm4ncLaLECzdg/VmF5Gwfv7Gmfx8vxPnzhrydSRfe5we
	 UvtxDKb8mbR1UxycM7usis/+tq0T57wGl2fSQ+l9zlkWGxmciDsxes0Hcu8u7XYbdUoQK
	 /DK3xQN2W1xMoEgzpbyVwSpeJAhyitW4dB7SXYx498ECj/G3bG1rxUFNLSwWIJHjE2pth
	 Zb5LZ2Y2zj/fWbyrJyB3AXE0PymuIyhLE1GROkGSF2h+4S172NL2fyT6FUS8isza+dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109531;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BAbpE9Dt8GybZ9KVtf3qVhEEaGLI7XCcHT5DHWVZ1as=;
	b=bAKnzrGcymu9QJj2DM0uOWKDZay2rfjpZ8P95tSQQmgP8+VL85EK97RoxN+nW67onKfb
	 7onHVI9dgaMN1oABO1AeAsWVuLx5KghGXfWiuel8gq/g9BNaL5bH/5ClApxvL7x/f3q9n
	 YDLFqoeFA4XFwI9W0Kd/bxZ52YJtItNkb1LkJCDjXY8CcEKgZiOsY5+6CWj3A1o2FyIvN
	 4mFOz7EVgTyBk1xkYUfVOe5zdqZIG8+nvoyXdzbFPGzSGvj1GOVeAHYvd8Tm8PuIZP5s7
	 w/pzrNO7b4aGu3Y1NpMg7kp7Niw3LjfcQ1OsXI6t2BEcoqZ76gWdkjzdClovaO+LPdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6AwJa1V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8089C606A32A;
	Thu, 24 Dec 2026 10:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6AwJa1V
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798109531;
	b=Szfem7q3beSu2WdLAfYzQEaE/3hu7agW/KrQDJOtjyPlSdVR2bio23G3LV6tlT6iF3fw
	 +32NpLeqRkcBHkapkhuDG3EShXo1oVHzWyV9EpZOTOmSz9NC7Ssos5foK7WPNaF92kIMz
	 47oscax8WY9UbQUEFOSUvlbmo5vRM3YlezGvzdPQ1yhNZ9PdTvKnSJjxbPsRQohKte1HX
	 Wvb82U+7S6sdgQEq1TBsulxwHNdOXr6N6UBMMB2dl8ElGX7M8IhfUCHBCZw2EB7wqFvJQ
	 EBA7BbrWgOwGga8/PTnvqWWxaJpfr7Qzw67gXrFtCCzI8h2uZDYvPIfjLXec9Y9Fuyw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109531;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BAbpE9Dt8GybZ9KVtf3qVhEEaGLI7XCcHT5DHWVZ1as=;
	b=dyM5u8b2b+cDK8/BfyYFvuqtgc5SRPa/kuM0WoFKi6doveNFF0Gktac2HlnMrxYEi7gO
	 7ycy/CO4vqJEocYh3BMpsTZV1RiynsM9uiQLVpyQdxWmiAR9JJR2FQAsa9bEfEFTbGKpw
	 PryQUiBcACrkC3XlzPJVje6H+cHssj1PFOWDANX0kiWKChsA+Iqbti3vTz8HGz8gfpLpa
	 yBFd568BxEMyFGDmILIqNXgEsPJZA1xUU+m6Tzorz9jK0epw707ZR+ErA84hmqMP/khSR
	 1+Fk16orWI+qmHIKjKF96H7mePC7y4cAs6jAXgeDiZsdJ9fH7RlhlvQOeS0MN/+gaAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 990FF1F000DB;
	Thu, 24 Dec 2026 10:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109531;
	bh=BAbpE9Dt8GybZ9KVtf3qVhEEaGLI7XCcHT5DHWVZ1as=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O6AwJa1Vlja6nRGGE/+Vo5K2zXBZN0BRmCr2F5HMc+iQ+8VwQTCVbnJyZNjJ3IW8K
	 0RmL8D8sJ0yrXukxJ8cfvFdu3ItHah4uTpEA9i/WJoVw7askFTb44ReuuOQxDJLykt
	 VmrvVVRNVNOeetKvzIUytk6aSgPBqkQVMCCUf1a/Mbq7EDnF6AmPTcSOYj7/qxkTJq
	 EvQy4xYfVNBjYPrjEk7OE7zPkKrCZO6H0mPB/BTkDWnsQQGzvtO/MpAHujMdxSiRA1
	 tw1O7ZOx/QTSuUbCS9UoSPYJgd7YatuRizbpzBgNVVBzARSK0xgluMWZS3q6AujHFB
	 Crt3b4JFnNwpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22A92574E1;
	Thu, 24 Dec 2026 10:52:10 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+alexandre.rapaille.org@kernel.org>
Date: Thu, 24 Dec 2026 11:52:12 +0100
Subject: [PATCH v2 3/4] media: iris: hold back input queued during a Gen1
 decoder drain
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
Message-Id: <20261224-iris-gen1-seq-unchanged-v2-3-82cafe095ddd@rapaille.org>
References: <20261224-iris-gen1-seq-unchanged-v2-0-82cafe095ddd@rapaille.org>
In-Reply-To: <20261224-iris-gen1-seq-unchanged-v2-0-82cafe095ddd@rapaille.org>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Stefan Schmidt <stefan.schmidt@linaro.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Alexandre Rapaille <alexandre@rapaille.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109530; l=5460;
 i=alexandre@rapaille.org; s=20261217; h=from:subject:message-id;
 bh=M1OsuXXd8fqZkh/EbzItDN1LxMQDI34B+D+8a2xy23U=;
 b=JbLIR2SSYbDSjo6oVZEdPyrTLhYPpe1ej88/jwuj1gupLCm/LkKfKA8AiiNCWgx3FqHfnEw8q
 p7oJctM0D7KC+vKF5w/zBIod9st54vliUTi3lcQ4JOWY9HGCykRQoJn
X-Developer-Key: i=alexandre@rapaille.org; a=ed25519;
 pk=SaLC/j5p+yNXMkrUy/JE8hQ/gRhbC7dbu+v3DWxafn8=
X-Endpoint-Received: by B4 Relay for alexandre@rapaille.org/20261217 with
 auth_id=1906
X-Original-From: Alexandre Rapaille <alexandre@rapaille.org>
Reply-To: alexandre@rapaille.org
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <alexandre@rapaille.org>

A client playing streams back to back may queue the next one after
V4L2_DEC_CMD_STOP, before V4L2_DEC_CMD_START. The decoder has to accept
it, but must not process it yet. The driver passes it on at once, and the
Gen1 firmware starts decoding it while the driver flushes the end of the
previous stream. Frames get lost, the decoder stalls, and sometimes the
flush never completes.

Hold the new input in the driver until the client resumes after the LAST
buffer, with V4L2_DEC_CMD_START or by restarting the capture queue. Let
the flush finish first, then queue it.

Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Rapaille <alexandre@rapaille.org>
---
 drivers/media/platform/qcom/iris/iris_instance.h |  2 ++
 drivers/media/platform/qcom/iris/iris_vb2.c      |  5 +++++
 drivers/media/platform/qcom/iris/iris_vdec.c     | 22 ++++++++++++++++++++--
 drivers/media/platform/qcom/iris/iris_vdec.h     |  1 +
 4 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index 771269e705d9..dca4f06b1c1e 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -56,6 +56,7 @@ struct iris_hfi_session_ops;
  * @metadata_idx: index for metadata buffer
  * @codec: codec type
  * @last_buffer_dequeued: a flag to indicate that last buffer is sent by driver
+ * @hold_input: hold back new input after a Gen1 drain, until resume or OUTPUT streamoff
  * @last_buf_ns: start time of received input buffer for current one second FPS window
  * @frame_counter: input buffer counter for current one second FPS window
  * @frame_rate: frame rate of current instance
@@ -104,6 +105,7 @@ struct iris_inst {
 	u32				metadata_idx;
 	u32				codec;
 	bool				last_buffer_dequeued;
+	bool				hold_input;
 	u64				last_buf_ns;
 	u32				frame_counter;
 	u32				frame_rate;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8faf709c26c1..17203717fdc6 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -204,6 +204,8 @@ int iris_vb2_start_streaming(struct vb2_queue *q, unsigned int count)
 			ret = iris_queue_internal_deferred_buffers(inst, BUF_DPB);
 			if (!ret)
 				ret = iris_queue_deferred_buffers(inst, BUF_OUTPUT);
+			if (!ret)
+				ret = iris_vdec_release_input(inst);
 		}
 	} else {
 		if (inst->state == IRIS_INST_STREAMING) {
@@ -244,6 +246,9 @@ void iris_vb2_stop_streaming(struct vb2_queue *q)
 	    !V4L2_TYPE_IS_CAPTURE(q->type))
 		goto exit;
 
+	if (V4L2_TYPE_IS_OUTPUT(q->type))
+		inst->hold_input = false;
+
 	ret = iris_session_streamoff(inst, q->type);
 	if (ret)
 		goto exit;
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index ae7b32dbb3fa..37248e7932c4 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -448,7 +448,7 @@ int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 		iris_set_ts_metadata(inst, vbuf);
 
 	q = v4l2_m2m_get_vq(inst->m2m_ctx, vb2->type);
-	if (!vb2_is_streaming(q)) {
+	if (!vb2_is_streaming(q) || (buf->type == BUF_INPUT && inst->hold_input)) {
 		buf->attr |= BUF_ATTR_DEFERRED;
 		return 0;
 	}
@@ -474,6 +474,17 @@ int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 	return iris_queue_buffer(inst, buf);
 }
 
+/* queue the input held back since V4L2_DEC_CMD_STOP, once the drain is over */
+int iris_vdec_release_input(struct iris_inst *inst)
+{
+	if (!inst->hold_input || inst->sub_state & IRIS_INST_SUB_DRAIN)
+		return 0;
+
+	inst->hold_input = false;
+
+	return iris_queue_deferred_buffers(inst, BUF_INPUT);
+}
+
 int iris_vdec_start_cmd(struct iris_inst *inst)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
@@ -549,7 +560,11 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 
 	inst->last_buffer_dequeued = false;
 
-	return iris_inst_change_sub_state(inst, clear_sub_state, 0);
+	ret = iris_inst_change_sub_state(inst, clear_sub_state, 0);
+	if (ret)
+		return ret;
+
+	return iris_vdec_release_input(inst);
 }
 
 int iris_vdec_stop_cmd(struct iris_inst *inst)
@@ -561,5 +576,8 @@ int iris_vdec_stop_cmd(struct iris_inst *inst)
 	if (ret)
 		return ret;
 
+	/* Gen1 firmware doesn't pause after a drain, it would decode new input right away */
+	inst->hold_input = !hfi_ops->session_resume_drain;
+
 	return iris_inst_change_sub_state(inst, 0, IRIS_INST_SUB_DRAIN);
 }
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.h b/drivers/media/platform/qcom/iris/iris_vdec.h
index 5123d2a340e1..8451911b3b7e 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.h
+++ b/drivers/media/platform/qcom/iris/iris_vdec.h
@@ -18,6 +18,7 @@ void iris_vdec_src_change(struct iris_inst *inst);
 int iris_vdec_streamon_input(struct iris_inst *inst);
 int iris_vdec_streamon_output(struct iris_inst *inst);
 int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf);
+int iris_vdec_release_input(struct iris_inst *inst);
 int iris_vdec_start_cmd(struct iris_inst *inst);
 int iris_vdec_stop_cmd(struct iris_inst *inst);
 

-- 
2.43.0


