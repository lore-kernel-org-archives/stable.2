Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798109531;
	b=j0QvzW5TV5tvkff9CzmI478ozWf928TSLjFEG7OzMkF+O7mBe3QGZvnUcyd85REtQzcW
	 LBNx3D7t52O0iBjlIZbZ23DsJ8YmRRmO9tlIBm8hnSNDPmemWT0tSow5QdoM0G1HAdDqb
	 MbFPt9id1uSuKnJfZGROmKazLtNkptO9jtCp3suABEHy76+jOFFBW9t0VkxsgBnmEd7aS
	 kMuc6AK8+eocD2oUOeLfAiZxgSHN1vKfxpUBO3lVVFEuoLLjn3q0rJcFVX1XGpE69SW5E
	 QWXSsmiUFLOq8ovFCtr7fy/Nh0dl4syx3X0S8z/IolKTPzIcSCW1MY0We1CLWc9r16g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109531;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z0l6QT0TNif9yGAFtCve1Qt5p5RZBENDOVNdviob7+I=;
	b=qyfE20VrbZA6UeCJyI79K6F0LxPun76sw8R7ZC2Jh+Zu7k4DH1QMtQOf4jeJEwhev6ZX
	 8Ql8dhPRraLcgYWhlJVge5rJYBqU1utMKUBcSsVAES50lcLEQmHLjxLVvI5OX/sDo/FXo
	 u4H5o6x+2QPJb99taJCqMPCfLbVF7TmDMTq4279NBX+pPYOZ5L1Hl3YBCeiwUwVC7Qtfs
	 AcfiBEF86hveYZ7uJsRzzQktHuxjJRZELkMoHMUhdoKqUDPnniP6yolot6XaROuf63fFi
	 Uulra9De3dlcFyyUQ31e3hW7kgJ+OGUDrHTuXbrJsoepbE8nBtv1zFjQYRVqgCgkT8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWOMTA2H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C67606A327;
	Thu, 24 Dec 2026 10:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWOMTA2H
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798109531;
	b=QHd2cp/Mh4JxWSUFJA1ZfO6Y/osRW3MBXAVwhNFWcHbp991M2dXERCAFEx5idEwATfAP
	 +cXweXaI7zSdG5pEg5EMs9jKCSRgnL5LVSfhAw/cnvMfHKeGpeYzfFchCpXXLlZye+mKH
	 kuWo7WWoI3y7zHIRQs+uZKJY0LwxQsY3Ut/Lt9LljXcv/QRBHRiEldWDkeE5x41s35PQb
	 66DsTvcDmFW74Xazmgr2kG88Hhhgb7pu0j/F0pbAUupXktbYmYoYy2P5zLt3hJKgSSt/t
	 A8r5tC2QgUmA4TEeEtRo/TfGLaGFgDPVe5bAxcLB8QAoX/rDZX9qpeFAUpTndsb0kIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109531;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z0l6QT0TNif9yGAFtCve1Qt5p5RZBENDOVNdviob7+I=;
	b=lcm9pF3K0+t96O8NZYNE93V9ncWYt9LL7Nc7Eb6oTSjjtbpIpessugJ6vEVn3XNDk5pQ
	 /be6n2VGS7e0hLFOz5gtGJ+KUNAFI3MSOBlgnrc86YPgxLIh0hQedQuq7apI7a7/9DFL+
	 qGO+umBbTUBuV1gpM7qsy040HpX8WxFyq7NI5sFdXYGJbK/ma0uOOSgm7bcuhVRrJT/yL
	 YZqDEzozRcBYenYrA2MgVNS4tLcWEHysHGzyYOR9sjDFqIQslnI8SjOEE6+TQ+lzZgD98
	 p4vP0dt2s6nqZZrYh39RGnGIgU3OfhFFEFYiffx3PkZELLf0edSAtU0m/GQruAEKChg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 54EBD1F000DC;
	Thu, 24 Dec 2026 10:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109531;
	bh=Z0l6QT0TNif9yGAFtCve1Qt5p5RZBENDOVNdviob7+I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iWOMTA2HY4zCCSJd7fjBg4v7lgDNZl5YN83+lUjsXLGPWFCjNgeGTHU92r0LDleaL
	 f0lkG9HV62q7B0+nTQj00M/jkbFxuCMzTdw/ClwMlH0To4VgGVb6QweRFkD5TDaBaw
	 UT7EqWcFWpUYussXpzETYOiGxxo65bBmVK5GCrkzWGoO1amla37cTHFFud3KoVZ0wj
	 KAQM/JKDO+q3QziMckrHP8plZlgQed3rjHuprf3Hdf0cw4B8Vs5hXMGNbhl/wSEVzC
	 7z3daE7uBbFjoksSq2gXlvUrHI6b/ndoPsgQj/Gxs3d95v1LnkOG5I8cZuhOpHzh8M
	 ScchBpV+9XlMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D2887574DD;
	Thu, 24 Dec 2026 10:52:09 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+alexandre.rapaille.org@kernel.org>
Date: Thu, 24 Dec 2026 11:52:11 +0100
Subject: [PATCH v2 2/4] media: iris: requeue the DPBs when
 V4L2_DEC_CMD_START ends a drain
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
Message-Id: <20261224-iris-gen1-seq-unchanged-v2-2-82cafe095ddd@rapaille.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109530; l=3697;
 i=alexandre@rapaille.org; s=20261217; h=from:subject:message-id;
 bh=lk6tPzuF+IXpMbEWBFz8CJppHOJ111l9qRIRScxW4+8=;
 b=q/466COUC1O9G8BPEoNaVHPmbcZDTGlZizHPhvSTqqo2lZVcfra89iLyz9NLJgbuShohXeMB5
 Fl6yxxkYGWtAYNxDaNaTQxbTVwW7rtTfoc1Rif5oWU5ZvmuW0s0OI1R
X-Developer-Key: i=alexandre@rapaille.org; a=ed25519;
 pk=SaLC/j5p+yNXMkrUy/JE8hQ/gRhbC7dbu+v3DWxafn8=
X-Endpoint-Received: by B4 Relay for alexandre@rapaille.org/20261217 with
 auth_id=1906
X-Original-From: Alexandre Rapaille <alexandre@rapaille.org>
Reply-To: alexandre@rapaille.org
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <alexandre@rapaille.org>

At the end of a drain the driver flushes the Gen1 firmware, which hands
back all its picture buffers, the DPBs included. When the client resumes
with V4L2_DEC_CMD_START, the capture buffers and the new input are queued
again, but the DPBs are not. The firmware has nothing to decode into, and
the client waits forever for the next frame.

Wait for the flush to finish, then queue the DPBs before resuming. Take
the queue lock as well: STREAMOFF waits for a flush too, and only one
waiter is woken up.

Don't record the frame size on a returned DPB: it would be sent back to
the firmware when the DPB is queued again.

Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Rapaille <alexandre@rapaille.org>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c |  5 +++++
 drivers/media/platform/qcom/iris/iris_vdec.c              | 13 +++++++++++++
 drivers/media/platform/qcom/iris/iris_vidc.c              |  3 +++
 3 files changed, 21 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ffa98139f0eb..b41f60dcc0b5 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -472,6 +472,11 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 	if (!found)
 		goto error;
 
+	if (buf->type == BUF_DPB) {
+		buf->attr &= ~BUF_ATTR_QUEUED;
+		return;
+	}
+
 	buf->data_offset = offset;
 	buf->data_size = filled_len;
 
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index cd8ed15dc3ca..ae7b32dbb3fa 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -483,6 +483,15 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 
 	dst_vq = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 
+	/* the DPBs come back with the flush at the end of a Gen1 drain */
+	if (iris_drain_pending(inst) && inst->flush_responses_pending) {
+		ret = iris_wait_for_session_response(inst, true);
+		if (ret)
+			return ret;
+		if (inst->state == IRIS_INST_ERROR)
+			return -EBUSY;
+	}
+
 	if (inst->sub_state & IRIS_INST_SUB_DRC &&
 	    inst->sub_state & IRIS_INST_SUB_DRC_LAST) {
 		vb2_clear_last_buffer_dequeued(dst_vq);
@@ -504,6 +513,10 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 		}
 	} else if (inst->sub_state & IRIS_INST_SUB_DRAIN &&
 		   inst->sub_state & IRIS_INST_SUB_DRAIN_LAST) {
+		ret = iris_queue_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		if (ret)
+			return ret;
+
 		vb2_clear_last_buffer_dequeued(dst_vq);
 		clear_sub_state = IRIS_INST_SUB_DRAIN | IRIS_INST_SUB_DRAIN_LAST;
 		if (inst->sub_state & IRIS_INST_SUB_INPUT_PAUSE) {
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 0101983c4505..6a3f53ef703a 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -591,6 +591,8 @@ static int iris_dec_cmd(struct file *filp, void *fh,
 	struct iris_inst *inst = iris_get_inst(filp);
 	int ret = 0;
 
+	/* serialise with STREAMOFF, both may wait for a flush */
+	mutex_lock(&inst->ctx_q_lock);
 	mutex_lock(&inst->lock);
 
 	if (dec->cmd != V4L2_DEC_CMD_STOP && dec->cmd != V4L2_DEC_CMD_START) {
@@ -615,6 +617,7 @@ static int iris_dec_cmd(struct file *filp, void *fh,
 
 unlock:
 	mutex_unlock(&inst->lock);
+	mutex_unlock(&inst->ctx_q_lock);
 
 	return ret;
 }

-- 
2.43.0


