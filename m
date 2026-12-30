Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798629865;
	b=k+UoViiS0lZTFbp/yCL+4FOqfJisz3ERPWLjEDy74KdxLb87KnGgVk/SUay4fhXYnmrv
	 7U2Ue3Pm0qgSW9o2D1XfbWVTgJ9TFvqRHOL3RQPsxIYn6pfj7qgojsZ5O6UMFK/zOOzDr
	 jlMJAez62fwHCeWoDpEQxMaYwIE8LsPnKLI36tu0q14SExDGVab81FBUKZC8ARepWiPlP
	 TptjoWX4oU2vCEoII7BWHcV99m3b/56vMmqIG3TIYYu8MlrswHNkZpLDsyiWo9qpRVnl+
	 UUmY/bqL2q4LKHJ0zvEDsPdc9chla4LNccgH5IB+e1nNXd1VeEd4xd0eZ7cxRaHYNxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629865;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8dVCrLTQjFHgtZMxKhyJGlZoU2eipccluQxepV113jo=;
	b=Mylr+xslDrsWrwnhH1ibThshxJxnfQ7hxqOqrPMVw6mLQYF4v40CHhGV5lHObMuVBZvr
	 E6yAm7cRT/+HKDYF/VsFxNCU7BIY5CrDXjpZA62EAZDC4OcF/v1wZEFGBQAhGjGY2P4JP
	 hjkvZcqe5KfVWVHJ6zT9orJ5irArSpgsr0SMMTAG4Y5fasKPtON2FgvJDLngZkmPzvxKz
	 8bq7iZrrW8XGs34tcFJX01IxEEp6/ykHbPJnAV+IhDFj7/RDYUqrGE5NbfmEsPzt8WqNL
	 dRbyQig85Mzxy2H1vgrwohHW1u2sZd6MGdpMJYNb2DuXbWufwOKDF/VTbXe96HnXjkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9lGqo3o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD573606A6A5;
	Wed, 30 Dec 2026 11:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9lGqo3o
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798629865;
	b=BZM2Ii1XEStxYxy9fVRc87sZt364UDSsGu4AHyWl8jI/FcvBzUewnadeBGDAfhYEtPWA
	 jvkMKVit9c0WYy9BFa3A1oFsyOKyo3QlSjVnhDk4bkyVk37puj4P155x1pXPm5bw+ioZ6
	 CDyvngMJ+T+ENotqRZs9T9o8d3+H5ihe0KQK5Fuf9QmVtdQQFG5yt9r4+SQ3/okR9dmtJ
	 1APNKf+rfDdf1vx1fmwl1wiayypOaNcom5AhPdL7zwQOivVmVDDxieVmykotIwnu0zvcj
	 4LQVXT3VVv9FnCW2ks1xfOggdkLysFGPtKiQbotL1R0RTQG4rM1wg7ZKvb/kAL0jlQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798629865;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8dVCrLTQjFHgtZMxKhyJGlZoU2eipccluQxepV113jo=;
	b=PkL9iH4443wLY2p9MbUxJttf/9c6fYsDZLtI2PjbvpXDRFo1/atE4cHIM59Rt+HLARpJ
	 iWEFCB9kVp/YP6UuEHYhBvv+aRMElgjf0AJ3ptpzQLAMJ2LeX/vS+qODOyCSNzGFZ5wX7
	 VvbkasCYWlc039vKBRJGVzHw5eLU0quMDWi0Q5qXj9tWL7di7qGUg4rNTUZ/sDVeipH4P
	 2NniSUgBiokaOGsF7VMcsUQE2It2fTaWiyE6lAOtt07uFPIPy9OU8HARbKP2PToGv4TmE
	 Fj3UPLLwWdUFbcMwDnSoLfWv6QkDNc3Sm1wV9iWfsANJEpI3S7U1dpiuZqPZ/CKJq6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E993A1F00936;
	Wed, 30 Dec 2026 11:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798629865;
	bh=8dVCrLTQjFHgtZMxKhyJGlZoU2eipccluQxepV113jo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f9lGqo3oeX1JLRwWRkGgHbpD8ThBx0n53E7tjmvnWv0cAkBZhhYxpmVAZF52gFQfK
	 5i7NXwmVL56kVwrU+a1Tmt9ezsmE8mon7DA7VUDAAJQoXo+fQ4A59a0ucNVXRAhNgo
	 R3W221gjt75HbWzWvNMgT+5IZ7ZRPeSv51xid1UfxSnzN+YHy35YRZ67MooeAsuLTW
	 ZKVkhEdbDQ3tUj1hZnuHkDVc5Ah1yi31ttR4VOH8pzqq5doJ/FnJBVuN1BXRw7cEGZ
	 WJz/AWWCet/Kv4GxG5IvL35WU8GGLrTFyC05CCcMDvxImlw1omUPNI+V2+zwFbU8La
	 yoKKy9B3f7Rtw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 735B758AD7;
	Wed, 30 Dec 2026 11:24:24 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+alexandre.rapaille.org@kernel.org>
Date: Wed, 30 Dec 2026 12:24:26 +0100
Subject: [PATCH v3 5/5] media: iris: don't restart Gen1 decoding when the
 sequence is unchanged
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
Message-Id: <20261230-iris-gen1-seq-unchanged-v3-5-789b0ff1effa@rapaille.org>
References: <20261230-iris-gen1-seq-unchanged-v3-0-789b0ff1effa@rapaille.org>
In-Reply-To: <20261230-iris-gen1-seq-unchanged-v3-0-789b0ff1effa@rapaille.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798629862; l=3661;
 i=alexandre@rapaille.org; s=20261217; h=from:subject:message-id;
 bh=MLFYb5HidwQvexBhz4mxX8ZPTXKkrJU2W72vbtHHyXs=;
 b=Rk7WeV8TyAxz2uvUG9EisnSZLFBfQ2RFwSxSHzkihYAAxj+K19FpOfjb/4gGS/gWVFYSKh5pA
 kPAGsqGcLdcBQBMXt+pFoWdaE1VXl3oi5HXmO/JeB1vG/gMstwRRt3b
X-Developer-Key: i=alexandre@rapaille.org; a=ed25519;
 pk=SaLC/j5p+yNXMkrUy/JE8hQ/gRhbC7dbu+v3DWxafn8=
X-Endpoint-Received: by B4 Relay for alexandre@rapaille.org/20261217 with
 auth_id=1906
X-Original-From: Alexandre Rapaille <alexandre@rapaille.org>
Reply-To: alexandre@rapaille.org
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <alexandre@rapaille.org>

When the firmware reports a new sequence while decoding, the driver
flushes and makes the client restart capture, even when nothing has
changed. On Agatti with Gen1 firmware, for VP9 at some sizes, restarting
capture makes the firmware report a new sequence again on the next
frame. A 1280x720 video decodes 3 frames, then the firmware crashes.

Compare the new size, crop, colors and buffer count with the current
setup. If nothing really changed and the buffers are sufficient, just
send CONTINUE without a flush, similar to Qualcomm's downstream driver.

The restart is as old as the driver, but the crash was only seen on
Agatti, so this fixes the commit that added Agatti. The change applies to
all Gen1 platforms, but was only tested on Agatti.

Fixes: e53f8feb2e40 ("media: iris: implement support for the Agatti platform")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Rapaille <alexandre@rapaille.org>
---
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 49 ++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ef753f9dbab1..1eddc62332d1 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -172,9 +172,46 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	}
 }
 
+static bool iris_hfi_gen1_seq_unchanged(struct iris_inst *inst,
+					const struct v4l2_pix_format_mplane *old_ip,
+					const struct v4l2_pix_format_mplane *old_op,
+					const struct iris_hfi_rect_desc *old_crop,
+					u32 old_fw_min_count)
+{
+	if (memcmp(&inst->fmt_src->fmt.pix_mp, old_ip, sizeof(*old_ip)))
+		return false;
+
+	if (memcmp(&inst->fmt_dst->fmt.pix_mp, old_op, sizeof(*old_op)))
+		return false;
+
+	if (memcmp(&inst->crop, old_crop, sizeof(*old_crop)))
+		return false;
+
+	return inst->fw_min_count == old_fw_min_count;
+}
+
+static void iris_hfi_gen1_skip_drc(struct iris_inst *inst)
+{
+	int ret;
+
+	ret = inst->hfi_session_ops->session_resume_drc(inst, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE);
+	if (ret) {
+		iris_vb2_queue_error(inst);
+		iris_inst_change_state(inst, IRIS_INST_ERROR);
+		return;
+	}
+
+	/* undo iris_inst_sub_state_change_drc() */
+	iris_inst_change_sub_state(inst, IRIS_INST_SUB_DRC | IRIS_INST_SUB_INPUT_PAUSE, 0);
+}
+
 static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 					    struct hfi_msg_event_notify_pkt *pkt)
 {
+	struct v4l2_pix_format_mplane old_ip = inst->fmt_src->fmt.pix_mp;
+	struct v4l2_pix_format_mplane old_op = inst->fmt_dst->fmt.pix_mp;
+	struct iris_hfi_rect_desc old_crop = inst->crop;
+	u32 old_fw_min_count = inst->fw_min_count;
 	struct hfi_session_flush_pkt flush_pkt;
 	u32 num_properties_changed;
 	int ret;
@@ -200,6 +237,18 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 
 	iris_hfi_gen1_read_changed_params(inst, pkt);
 
+	/*
+	 * Nothing changed, just continue. On Agatti, a capture restart makes the
+	 * firmware send this event again for VP9 at some sizes.
+	 */
+	if (pkt->event_data1 == HFI_EVENT_DATA_SEQUENCE_CHANGED_SUFFICIENT_BUF_RESOURCES &&
+	    inst->state == IRIS_INST_STREAMING &&
+	    iris_hfi_gen1_seq_unchanged(inst, &old_ip, &old_op, &old_crop,
+					old_fw_min_count)) {
+		iris_hfi_gen1_skip_drc(inst);
+		return;
+	}
+
 	if (inst->state != IRIS_INST_ERROR && !(inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)) {
 
 		flush_pkt.shdr.hdr.size = sizeof(struct hfi_session_flush_pkt);

-- 
2.43.0


