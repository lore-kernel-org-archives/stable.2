Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798629865;
	b=BPJ+Ykw2DhmYuWdzFcNcF/cjnjVCeX2JexvSJxJpJjwaj37wLcCn/5+PfQTFM0rYXBK9
	 QKe0ghBeouaVVqMP/Dt6EnhiyGAmJepIjmjSLq6nLv9ZIMmNaLWm7U222KMqvBakh0S+W
	 KFSxdHdO1PFddm3k4t3etCMDKemXerT22lLCo0X/p8rOJ1YsH/PYoBc0qQyMUrW9ktD3q
	 G2K35drt+qpeyVAiiz7M2s7zZD6E+82e5W2TQPtKsRifvdaTCMC0Ij+JeWpvu1wzVCE/r
	 K2GuaTefdlov9sLkB2+cePDPHrTCEax5t8UdvcqrxCv3OnswTCz2ueDYEJoboVoZrrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629865;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rc1A8Bbo8ltil7RCb0GSVAiwICmp9GebwPzx+KevdwY=;
	b=awJ9s8dGJrr5u1xcgOqHudVNj2WDxc8rSr8oeqv4elmKtZXQYVNsMN0ZjlAgauqqbe77
	 V8HUB343bIarr5HfSniFh9N1A36lH98DrSqzrKqiVgSeKjtjMVKGV3cVXiSRP/MZHAenf
	 7lFNHkgqE6iSWd9bR/ecoVHuFDfl1zYdh8VHJJb4mOVCE8GZzzrtyFQ5U8/jlbAtdug78
	 C3shHQp035V5PSGc3PCS4GgWdrQPsML+tntYo56WneVj1PGQRN7E+QI2ayxB+y3jgI/LM
	 juSfP+xuLwsLKA5KJri7CROd2cT5ULgGbrwd/tDX1aO4DIaVJXspg0QkDvkSavHgGPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7fa594z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE04606A68A;
	Wed, 30 Dec 2026 11:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7fa594z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798629864;
	b=Xw76TP/nuSI4rIOAG/dGlx4KmZbKYPvb9+aDaPnlSHahkO/mCDgPQ3Rl+f2TRMZMv4Wn
	 4o1bvOxjMqMlJkRDuss0HdO5mJsp3FYEznqnhUhJ1eNkXB4tfsw7OyCL2AiFUVrG61dVO
	 GVfgft1/ycSu5P/WRqwnyjuGSFOqrM88KUR5N1r+am0KrYWbM+PjTfcssU4YMO+yGmXo8
	 CrnYHG4+GTPh+BylhlOaLJMyujg+8UFOVzCd5nFqF78e2ez8ejDv5wHLJ2ZJj1St341Z8
	 tK8JkdUfNrudhfuUNQZJFwtiPVhJY3WrBXzOcm4l0lDtP/25CNo0jRU3m1kEpR+HT4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798629864;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rc1A8Bbo8ltil7RCb0GSVAiwICmp9GebwPzx+KevdwY=;
	b=M4xXuFtZZHe+kMKbp3qioHij2cdm5/rk/uaFeQI5+8XUaRZfU+7MGRpzYENoYClsuKfJ
	 gxQqoRe4nZaKeCvIerkOxnGxLWt+2os6PyYeqUZ588K/AO144vrvI8kiF/Pnx4zK1h9Kh
	 hLKhigGJDEb5DHYws7kytg75FpKepUdJ4PtvodS/oj3kzawsTNN3LObKYiPOLBW5bKRbO
	 R4tWWmKFwTWPsW7400fZTwx/rPovGz41wqJYuKUdDil/kt0tMyeE7Kv1pI1m7qBuuQ4VN
	 2tBN13P0FXLGJYYBAvdJOKQkEmYvuCQkMmTunTJMTtLO+XUNHluUI1xCd/MWkJ6wMqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0EF1D1F000DB;
	Wed, 30 Dec 2026 11:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798629864;
	bh=Rc1A8Bbo8ltil7RCb0GSVAiwICmp9GebwPzx+KevdwY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C7fa594zbwYXQukAN/ZUhnb59C2sLuNiQYHzILkKcheRzSrr9AjPmFNESju8/gNF3
	 jVuyRNlbsXm4fWuRNj7EWL4MwboS8DJiA+7UZGpWK9/He3PI9Nr8g1Ywp9TpqNQ40B
	 N3m6E6LzzBB3zZKVYjmzS1fmTPpjTNYNRuQaj6VYpYJRqDytKUMMRjyCp6vPUUGwW+
	 zafdlNguZJjM/qqEkv9j/7g16Hakjuspafoq0GdQzZ7dXeBvMWfQ/igQ9Bmx9DNtFT
	 a99Wbw0MBs8hZ4d/kehAqoBDQ6mpJ6KJL7Qa2iRTi8hbm18WI35hQUYmTnLR1my6/N
	 OW1ApC3JdZqsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C91458ACB;
	Wed, 30 Dec 2026 11:24:23 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+alexandre.rapaille.org@kernel.org>
Date: Wed, 30 Dec 2026 12:24:23 +0100
Subject: [PATCH v3 2/5] media: iris: don't flush the Gen1 firmware after
 every drain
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
Message-Id: <20261230-iris-gen1-seq-unchanged-v3-2-789b0ff1effa@rapaille.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798629862; l=4497;
 i=alexandre@rapaille.org; s=20261217; h=from:subject:message-id;
 bh=APb2SSb5cIU+FdaZx82X0MouSXEQRXMXKOkJmEUEO1s=;
 b=dVIMkBMVi3FBQ66eXHZcetM7mPotpshbUpxBgrP3r8b7JgqZaIyr668bLOSltpd3NNVuXDCdb
 +roTqqMZ90VAxmXQ9z2YeoOXD2064VB/tpqAwuQUE1hWejbfS7hjzE8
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
with V4L2_DEC_CMD_START, nobody queues the DPBs again. The firmware has
nothing to decode into, and the client waits forever for the next frame.

The flush gave the client an empty buffer for the LAST flag. Since commit
8172f57746d6 ("media: iris: Fix missing LAST flag handling during drain")
the buffer that ends the drain carries the flag itself, so the flush is
only needed when the drain ends without a client buffer.

Agatti always ended a drain with a client buffer, except when the EOS
address was changed to 0. A similar case was reported on SM8250 [1]. Flush
only then, and don't treat such an end as an error. Match the client's
buffers by address too, as the tag of a missing buffer can be a valid one.
V4L2_DEC_CMD_START still doesn't work after such an end: the client got an
error before, now it waits.

This also avoids a firmware hang on Agatti, where HEVC stopped answering
the flush after a few hundred to a few thousand quick drains.

The encoder shares this code and marks its LAST buffer the same way. Its
clients just no longer get empty buffers back after a drain.

Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org # 6.18+
Link: https://lore.kernel.org/r/179861919574.6276.15289203165597266442@163.com # [1]
Signed-off-by: Alexandre Rapaille <alexandre@rapaille.org>
---
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 48 ++++++++++++++--------
 1 file changed, 31 insertions(+), 17 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ffa98139f0eb..ef753f9dbab1 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -405,6 +405,8 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 	u64 timestamp_us = 0;
 	bool found = false;
 	u32 flags = 0;
+	bool is_dpb;
+	int ret;
 
 	if (inst->domain == DECODER) {
 		timestamp_hi = uncom_pkt->time_stamp_hi;
@@ -424,21 +426,9 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 		offset = com_pkt->offset;
 	}
 
-	if ((hfi_flags & HFI_BUFFERFLAG_EOS) && !filled_len) {
-		reinit_completion(&inst->flush_completion);
-
-		flush_pkt.shdr.hdr.size = sizeof(struct hfi_session_flush_pkt);
-		flush_pkt.shdr.hdr.pkt_type = HFI_CMD_SESSION_FLUSH;
-		flush_pkt.shdr.session_id = inst->session_id;
-		flush_pkt.flush_type = HFI_FLUSH_OUTPUT;
-		if (!iris_hfi_queue_cmd_write(core, &flush_pkt, flush_pkt.shdr.hdr.size))
-			inst->flush_responses_pending++;
-
-		iris_inst_sub_state_change_drain_last(inst);
-	}
-
-	if (iris_split_mode_enabled(inst) && inst->domain == DECODER &&
-	    uncom_pkt->stream_id == 0) {
+	is_dpb = inst->domain == DECODER && iris_split_mode_enabled(inst) &&
+		 uncom_pkt->stream_id == 0;
+	if (is_dpb) {
 		buffers = &inst->buffers[BUF_DPB];
 		if (!buffers)
 			goto error;
@@ -463,14 +453,38 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 				continue;
 
 			found = (buf->index == output_tag &&
-				 buf->data_offset == offset);
+				 buf->data_offset == offset &&
+				 (inst->domain == ENCODER ||
+				  buf->device_addr == uncom_pkt->packet_buffer));
 
 			if (found)
 				break;
 		}
 	}
-	if (!found)
+
+	if ((hfi_flags & HFI_BUFFERFLAG_EOS) && !filled_len) {
+		ret = iris_inst_sub_state_change_drain_last(inst);
+
+		/* No client buffer to carry the LAST flag, flush to get one back */
+		if (!ret && (is_dpb || !found)) {
+			reinit_completion(&inst->flush_completion);
+
+			flush_pkt.shdr.hdr.size = sizeof(struct hfi_session_flush_pkt);
+			flush_pkt.shdr.hdr.pkt_type = HFI_CMD_SESSION_FLUSH;
+			flush_pkt.shdr.session_id = inst->session_id;
+			flush_pkt.flush_type = HFI_FLUSH_OUTPUT;
+			if (iris_hfi_queue_cmd_write(core, &flush_pkt, flush_pkt.shdr.hdr.size))
+				goto error;
+			inst->flush_responses_pending++;
+		}
+	}
+
+	if (!found) {
+		/* The end of a drain may come without a buffer, and more than once */
+		if (inst->domain == DECODER && !filled_len && iris_drain_pending(inst))
+			return;
 		goto error;
+	}
 
 	buf->data_offset = offset;
 	buf->data_size = filled_len;

-- 
2.43.0


