Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798017476;
	b=Kk6RP9vSnKqS7Yia1wMaJwT4wLwpWb326BMt3A1TzTF8yzemhzUid846DlEOyfTLE7JF
	 0wSxy/NKDF3SvmJBJd8YSMmP0Qmx2eC2V8l9iAxjkOGQGfOeYMnAlxlEeYucjz47CWJsZ
	 esLJeLleqfi1HoQONcOT3pnEqbsa+wK0jywnDW4/70O3QuqxF2QSLr5oy7YdwSI69XCTL
	 O+03jCaZMwtiBgI2Q0fdV2IWWggZtQ3HTVBp7rIrLMophXB1rs5DgFVrxGlCU3BVYIZyj
	 m4d2xvbF9V/hDKR+EGD/3gCCOBTiBWh6JAvlqRbG8oF/FzXkFe9CGXrfn6izd6Gr4+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017476;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kC4JC6P5J07l88p9z1i7hF1nRbJz5AQVOwd/BwU5u/4=;
	b=NU2S4qSS+2jy5DxYRTBB3WQJFdWbttFk6cWVuMgbU5GNHVkkq/CEJOG94XTz2aimmyab
	 yH8RYBGL/16x43cwHrlmazF1CUEV64It6F2JlNL9gN5NjfunoCNOM/VwBIk/A8k9IcHxS
	 VKg5Ihju4oE1zUIe26ICzY6/sfodX22+3OPqqQ5Pjk1xy1BL3goNyZixRmqrn2DKe45JC
	 RYMozifMvCgn1EmHBJGwfswAQ9O8UCiFmPIDIQwfwluwefVfchKWKBT4j8IDpCl7yMP0T
	 MdqfcG9xvWBZOc3o+abbBw1t9WF7LAITg9O1FRmgzWCtecFDB3mOcaRFrwn9jujAHew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UEsM1/a8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8452606A31A;
	Wed, 23 Dec 2026 09:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEsM1/a8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798017476;
	b=XwL9w1obCTubEaLfxKGGZyK6+PZtntVLDR+oJlaKPatRBjO9NiszSWKG9jw92XLVYikT
	 KScjFTkmXKJ7PD6vm/HiV7aSv8qOdXXsAEL1F/QDVo7qm2XoQyfBx0jRuNkm0jWgZoVfv
	 R9Lql86flDKm+dPIDGwTVmrVne00+8qubKTaJZwLyBKtwzpj9vVzZ37SSIpZZQtWdQRjO
	 9qO2s/gqLKAWJ0Zt2+fpFhrJhdiYOuCj4Zk1zdeouBEW22vfKVr5JdvNalNseSWRxyh/g
	 KranKWjosD8A303uIP/bB4D1sY9TFSJ38++irRAj2pp6PIrfNHsjaQP1HMBAe+oiA2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798017476;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kC4JC6P5J07l88p9z1i7hF1nRbJz5AQVOwd/BwU5u/4=;
	b=xG2HawtsK6NC1F6tY9xvem6Zv1xaC5MVAIRTWugXnFQTxnwtkP+SIDMgb12AFA5uBPxw
	 QJ8deF3v/zQvoUrpX57oz+u/tJI3CjPLuNYFxR0wBJ+A+zY/LOIey+UINpg1OEawFD7Hl
	 r2EMHFfBzJ4umlrA6xRiv+hgHvarN7a7eMylviKAu3YVsbp8444AUe5PHATp9+PL6vl3f
	 XHPFG3DFlhmot1oAQSW8fuM41w4KGryMNoJ5DV511iY1OBCKDzbULt0DHYCV7Hi44iiFW
	 XpklZoPWbw9Y1RgnGaH9G6qkXB+xJPFadbGhZqo47mvLk0FEPHmBbrfZNsEgQ/I+iWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F3B211F000D9;
	Wed, 23 Dec 2026 09:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017476;
	bh=kC4JC6P5J07l88p9z1i7hF1nRbJz5AQVOwd/BwU5u/4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UEsM1/a809InAWp7zyIEhAE9sJxmzfK5uwO1qEg3txWYeRn897LLMmGsyIuqtlsEg
	 0vOfUZ1j/deJzMwXovSzqXv/7seNTDUzrGdcjkkwkKiB+hjEO2EobyhNbC2Ld9Emfh
	 gj2WTadt+bU21fb42gvQUn2+61XQ7+s5IMQLfiiy912ZavksDWf1rWYOEEP4eSGmyH
	 F6gheUXFWTeTHr5Mb8xPRc2+jfvrxiQu9DiYaIICwTFzf6D3z5S4FftmP0v7yHbIl8
	 ++wJLf29cnAuF+cGcCPNVrBrLFfzH3xgHfmyt5B1SweCWHlUugRVyPKytlf70V4X61
	 0U6u++YfVxK9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8376F56EEA;
	Wed, 23 Dec 2026 09:17:55 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+alexandre.rapaille.org@kernel.org>
Date: Wed, 23 Dec 2026 10:17:56 +0100
Subject: [PATCH] media: iris: don't restart Gen1 decoding when the sequence
 is unchanged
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
Message-Id: <20261223-iris-gen1-seq-unchanged-v1-1-3daa31ff751e@rapaille.org>
X-B4-Tracking: v=1; b=H4sIAMORK2sC/yWNwQ6CMBBEf4Xs2U3sIpj4K8ZDW1ZcD4t0qTEh/
 LstHN9k5s0KxknY4NaskPgrJpMWcKcG4svryChDYaAz9Y6oRUliOLI6NJ4x69Ea0HO8dhQvXds
 TlPUn8VN+u/n+ONhyeHNcqq42gjfGkHxR1CjrNOOelR8H2/YH2KFg6ZwAAAA=
X-Change-ID: 20261223-iris-gen1-seq-unchanged-aec752c45362
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Stefan Schmidt <stefan.schmidt@linaro.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org, 
 Alexandre Rapaille <alexandre@rapaille.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798017476; l=4754;
 i=alexandre@rapaille.org; s=20261217; h=from:subject:message-id;
 bh=VwfSXW8xqB6j3VZnRYq36EjK/MCr2tjh6An/72oFZOM=;
 b=sG0ofT1plm9/ty5kbtaqgo8C28YrKCHVlJmxNePahzs725pypuXulvGMwmD3kVdSgs5GXHVki
 YuAlB0zYY/lB0ZNy0djD5OeuyfKQWMXW0EzqeKlcZoXhJWqsHSLrVme
X-Developer-Key: i=alexandre@rapaille.org; a=ed25519;
 pk=SaLC/j5p+yNXMkrUy/JE8hQ/gRhbC7dbu+v3DWxafn8=
X-Endpoint-Received: by B4 Relay for alexandre@rapaille.org/20261217 with
 auth_id=1906
X-Original-From: Alexandre Rapaille <alexandre@rapaille.org>
Reply-To: alexandre@rapaille.org
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <alexandre@rapaille.org>

When the firmware reports a new sequence, the driver always restarts
capture, even when nothing has changed. On Agatti with Gen1 firmware,
for VP9 at some sizes, this makes the firmware report it again on the
next frame. A 1280x720 video decodes 3 frames, then the firmware
crashes.

Compare the new size, colors, etc. with the current setup. If nothing
changed and the buffers are sufficient, just tell the firmware to
continue, as Qualcomm's downstream driver does.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Fixes: e53f8feb2e40 ("media: iris: implement support for the Agatti platform")
Cc: stable@vger.kernel.org # 7.4
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Alexandre Rapaille <alexandre@rapaille.org>
---
Tested on the Arduino UNO Q with VP9, H.264 and HEVC, comparing every
frame with a software decode. I have no other Gen1 platform to test on.

Based on next-20261221. Also tested on top of Dmitry's decoder fixes v2,
which needs a small context fixup. That series stops the crash, but
1280x720 VP9 still restarts on every frame without this patch:
https://lore.kernel.org/r/20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com

Neil's patch does something similar for Gen2, after a seek only:
https://lore.kernel.org/r/20261125-topic-iris-decoder-drc-fixes-v1-9-58b9f6b3fe86@linaro.org
---
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ffa98139f0eb..91c676df01ce 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -172,9 +172,38 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	}
 }
 
+static bool iris_hfi_gen1_seq_unchanged(struct iris_inst *inst,
+					const struct v4l2_pix_format_mplane *old_ip,
+					const struct v4l2_pix_format_mplane *old_op,
+					const struct iris_hfi_rect_desc *old_crop,
+					u32 old_fw_min_count)
+{
+	const struct v4l2_pix_format_mplane *ip = &inst->fmt_src->fmt.pix_mp;
+	const struct v4l2_pix_format_mplane *op = &inst->fmt_dst->fmt.pix_mp;
+	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
+
+	return ip->width == old_ip->width && ip->height == old_ip->height &&
+		op->width == old_op->width && op->height == old_op->height &&
+		op->plane_fmt[0].bytesperline == old_op->plane_fmt[0].bytesperline &&
+		op->plane_fmt[0].sizeimage == old_op->plane_fmt[0].sizeimage &&
+		op->colorspace == old_op->colorspace &&
+		op->xfer_func == old_op->xfer_func &&
+		op->ycbcr_enc == old_op->ycbcr_enc &&
+		op->quantization == old_op->quantization &&
+		inst->crop.left == old_crop->left && inst->crop.top == old_crop->top &&
+		inst->crop.width == old_crop->width && inst->crop.height == old_crop->height &&
+		inst->fw_min_count == old_fw_min_count &&
+		vb2_get_num_buffers(dst_q) >= inst->buffers[BUF_OUTPUT].min_count;
+}
+
 static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 					    struct hfi_msg_event_notify_pkt *pkt)
 {
+	struct v4l2_pix_format_mplane old_ip = inst->fmt_src->fmt.pix_mp;
+	struct v4l2_pix_format_mplane old_op = inst->fmt_dst->fmt.pix_mp;
+	struct iris_hfi_rect_desc old_crop = inst->crop;
+	u32 old_fw_min_count = inst->fw_min_count;
+	enum iris_inst_sub_state old_sub_state = inst->sub_state;
 	struct hfi_session_flush_pkt flush_pkt;
 	u32 num_properties_changed;
 	int ret;
@@ -200,6 +229,22 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 
 	iris_hfi_gen1_read_changed_params(inst, pkt);
 
+	/* On Agatti, restarting capture here makes the next VP9 frame raise this event again */
+	if (pkt->event_data1 == HFI_EVENT_DATA_SEQUENCE_CHANGED_SUFFICIENT_BUF_RESOURCES &&
+	    inst->state == IRIS_INST_STREAMING &&
+	    iris_hfi_gen1_seq_unchanged(inst, &old_ip, &old_op, &old_crop,
+					old_fw_min_count)) {
+		ret = inst->hfi_session_ops->session_resume_drc(inst,
+								V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE);
+		if (ret) {
+			iris_vb2_queue_error(inst);
+			iris_inst_change_state(inst, IRIS_INST_ERROR);
+			return;
+		}
+		iris_inst_change_sub_state(inst, inst->sub_state & ~old_sub_state, 0);
+		return;
+	}
+
 	if (inst->state != IRIS_INST_ERROR && !(inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)) {
 
 		flush_pkt.shdr.hdr.size = sizeof(struct hfi_session_flush_pkt);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-iris-gen1-seq-unchanged-aec752c45362

Best regards,
--  
Alexandre Rapaille <alexandre@rapaille.org>


