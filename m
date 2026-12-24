Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798109531;
	b=gZRpXNNIYViXRpxNiKuly3ouyszm99Y+FswdLUdX6UDqPrdQK5/oKRXs5ilBTuGFNJXY
	 NpmQbiwuv1EexnDgmfRXE/Fx7clbNPJoPufqXOuZWpQ72P0ryr/Fuv8O5wZ+EWwyLKZWi
	 zZ2JYJ2LWiytOLGd76sqV5bK28ELcHUbaE7J16Aucr31Krccz+kUT0jHlt68zAgy9i+AA
	 E1e1vAHbEec9TSw59PYID1FDlmqx+SsPcjhTXbk35gkF/NrmIiV1y5FSJFni4usMSWFd4
	 yYtuaWPaAcKEqVpwTJHK+JIeDVKYjzGiF5mq/RTQAzyjOFcZSOO1Hsb8OLHNYzW65Vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109531;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tszfSbCI2vVukwVzBXNlo9ol9IImH6X2sgzle+ZYy58=;
	b=RmXEfs2WRxEf5nSibidqtpwW5r/AzJy8LYZ7sSujwtxGQN5f6m+k6Sh45P+rpl+DsWu4
	 yPf13V9sdb4j58EJw5msxjh3Q27roSPleOz05C8c+VZcG+JlI+KwrQSTOomVposNN8G1o
	 O5Afmei/tnWeZoDdqLfEpputfb+CAD17g2+2IGgvu3eqGi5ljQl1H0LwRodVa18e4rk+w
	 ihtdkNH/SjrEbgKhMIdERNyCF97WSIjnd2kj+IahF3lH5ZAY/XFjTBlmBsTmoI24tDdLz
	 TiTP7fYwEnc4LKlrSzLPWDauN0s4auF5tyAfXgiqFpc+QkE9AuPEkTv3XhDKBQfWkpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYkYgcp3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925E3606A337;
	Thu, 24 Dec 2026 10:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYkYgcp3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798109531;
	b=pwnejJ03x/GeYrHrmzb5LEXLGGoHZ2mrmgQuxnqt/7/WTz5Z7cAOICg+kX2Of4zSLZz4
	 50b1caDShbDojvAgfWHMXANM0DnL3q7f4mpPsk7ZwtqpcKk+6RwfZ/UwF0filF1CEFiXN
	 ieCu3xKtpVbe8rmAlzq+pZlubyQjP1/gzsO1+64N2gcGL6pKD0iXrePzHrBNr8k89ivXY
	 3mjpqJOUreSNFnkhKfBv1HCeXaUCu05q16sJyG0V3JXUJPrX2+WtBUHoVk4aPuSM7d5TF
	 AUBeGGhCmJVO5mTS7CqzCLs6Urx1TlhXo2ekY3az8UBwMD3U12f0o8MuLWdl3O8UqlA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109531;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tszfSbCI2vVukwVzBXNlo9ol9IImH6X2sgzle+ZYy58=;
	b=Y6B9eVOaTC5vwnbJy6vccX9GoguardTIPK8DBUUkv+81mohdZFOSG2I/eZkWICZDRXa7
	 4RnNm41FHA5SpQBZo2FjNd29zUyfovTwwsujy+0VaZvYZNF6CBpLJka44wBviUG4UYFNx
	 qG90Wmw0DzYTihWGA7sbOlBICis2KjiXf2FcDukEo081pCD3GJyc4DvVA6RCq+xNpZwoc
	 eJ7+DI7nggYCHCClahrVEu39ZF54zvv5hV9b+jKzdZzXfojhsfh9aahkaa5CaLfdUip7g
	 lQXyvNxOYC3LPcmtfL/1XlU6H2karJFcDI5+M37lwyT+ZEvnFeYZgyEa7YOvNStoMpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DBDAB1F000DE;
	Thu, 24 Dec 2026 10:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109531;
	bh=tszfSbCI2vVukwVzBXNlo9ol9IImH6X2sgzle+ZYy58=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mYkYgcp3DJWjWwbsLDAlbdZrgjVMA/bcpwu862PdaC2MZq3xQ7Xn4qzDsHEJ3s4vz
	 PachlA9ToWE7nKd7I9vfry+X3YXRLo1wS67/bSPhq1qcIcja1gNHjb+CFDL3VR2mO0
	 RJNCfWVQqZD7DDySBVi9jrXYFllOQbLFkJs2kSHY0LadmylliFbqlyGrPm4aPHlbXo
	 ljl5BdBw6WdCc0uZFYxrEMI7AUs6cj0YWlDsIEzgbMp+lIPPUtxqQlD22SkF8sxlLW
	 AJU0Ru5815uYtSWi+sd6UQ1G6mBfloljMOLmGWMDlQujnWuBgToJeJx8s7CZUyNp0n
	 mU1VGf71au1vA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67410574E5;
	Thu, 24 Dec 2026 10:52:10 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+alexandre.rapaille.org@kernel.org>
Date: Thu, 24 Dec 2026 11:52:13 +0100
Subject: [PATCH v2 4/4] media: iris: don't restart Gen1 decoding when the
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
Message-Id: <20261224-iris-gen1-seq-unchanged-v2-4-82cafe095ddd@rapaille.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109530; l=3549;
 i=alexandre@rapaille.org; s=20261217; h=from:subject:message-id;
 bh=9mKOAGsXTEOVgBOlZy7kStWi07aS7qyU1foM7ZtQxw0=;
 b=6sAzV764tat/WwSbDSIMmLenLnpI6FKHcuoNhWkRtB4W6k07S5B5QdjlITnboEnqS7UugrGn6
 IOSpFojvXfADcg8+Vgnp3KmWao10msJ1YQbfBbnFIkLkZxG+QvDGYA3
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

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Fixes: e53f8feb2e40 ("media: iris: implement support for the Agatti platform")
Cc: stable@vger.kernel.org # 7.4
Signed-off-by: Alexandre Rapaille <alexandre@rapaille.org>
---
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 49 ++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index b41f60dcc0b5..b4683c9609d6 100644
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


