Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474302;
	b=AscaoGlWU+uaS/k2c8hoTjlWzZvLtYQAge2DwTRUDlFsB9vQZq4ifYaPT3JD6RovH/mM
	 DmLtasXxC1iZp+eJLHFjC4w3CF0fLBibq8GzFXlcCpSivqdcF59quhGNMVhBD3NsjSg4b
	 xbJqU+y3Z76KPiM0lZEjC1Qj32sKKiJCEGACFTFtdrTXRdw1nGTrRTfTiBKdDCHr5QcwM
	 GIUkaMcnaqIHdmMXI7iUvmq5xbq5Y8hLonVfjTiFXCHaYfUSZVkx85+dkgJO2NfmErCVS
	 Qz9wKEjykI+nu6Y5GJHGajWfly9qk7denRFAAkFrGxP4fUWqtXT1WmP5ITzJXOvKLLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474302;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=WivkF7f7n57K0pnGzrLOhbTSrN66ubzdud+Imtp/dMI=;
	b=GR5U5jl74p0vZ52ziamflBU9IeEshrwOilEyOUY61X8Eem72mLwCIvgTrc+pyTVjQNTD
	 y1wB5+hNqjrUpfhvLVwpfpu3rAFHl2SxAff6kSiZwF/Bm29rJgBGU+sUB0kx5QBt0NxB8
	 gXmk98Vkq4edQGzYXlr46l3x+EQuvhtcBeiB6HXM03zRRYL2wzbF0JRiR4S805L/KFsNM
	 lDIrfQl/ScSHoJQDXWqUFO2OCQrPrKU/Zd/+kwUZklyVcpefmRFhywquTna20R8s32peQ
	 MOTqdv5KpicM0fsy8xFXxcXUhh3S7kHxWDMlnzPEJsbfH1bpIJV8s6G0TNlTTcv1a7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Dx+FLPNy;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3189606A31F;
	Mon, 28 Dec 2026 16:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3189606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Dx+FLPNy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Wi
	vkF7f7n57K0pnGzrLOhbTSrN66ubzdud+Imtp/dMI=; b=Dx+FLPNym8d72PCZ9O
	Nul893+ygKC91tre+OvIt34ePRtfLJeLXd9/zMlqkktGYE61z4aVLBapR0LLYVvb
	oMshIoFTBi2RsYoG0e0TUOpMI6b/kAlcjBy18sNa1kAVDY0qk5M/wicVNWRV7UZp
	k47+0Y0S6i3Dg89uKHb2NR7ao=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wB3VSISijJrkyGYRw--.29518S2;
	Tue, 29 Dec 2026 00:11:00 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robin.clark@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] drm/msm/dpu: delete timeout timer when encoder is not busy
Date: Tue, 29 Dec 2026 00:10:57 +0800
Message-ID: <20261228161058.21425-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-01-drm-msm-cover-20261228@163.com>
References: <river-v2-01-drm-msm-cover-20261228@163.com>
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
X-CM-TRANSID:_____wB3VSISijJrkyGYRw--.29518S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF4xZr4xJw1xZw1rJw45Awb_yoW8Xr4xpr
	Wjg3ZxAr48XF1ay39FyF4kAa45Cws5JayxKrs29rs5ZwnxAw1Yvr9rJasxGFWUAFZrAw1a
	yFn7Aw15WF1vgrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jYrWrUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xQPE2syihQPJQAA3O

If the frame done IRQ arrives between dpu_encoder_kickoff() setting the
busy bits and dpu_crtc_commit_kickoff() arming the frame done timer, the
busy bits are already clear when the callback runs.  The timer is then
never cancelled and later logs a spurious enc35 timeout pending, with a
possible visual defect.  Cancel the pending timer in that path too.
Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 0a6be69a3..a5fa286f1 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -1571,6 +1571,18 @@ void dpu_encoder_frame_done_callback(
 			| DPU_ENCODER_FRAME_EVENT_PANEL_DEAD)) {
 
 		if (!dpu_enc->frame_busy_mask[0]) {
+			/*
+			 * dpu_crtc_commit_kickoff() marks the busy bits and
+			 * then arms the frame done timer.  If the frame done
+			 * IRQ arrives between those two steps, the busy bits
+			 * are already clear here and the timer is left running
+			 * until it fires a spurious timeout.  Cancel it now.
+			 */
+			if (atomic_read(&dpu_enc->frame_done_timeout_ms)) {
+				atomic_set(&dpu_enc->frame_done_timeout_ms, 0);
+				timer_delete(&dpu_enc->frame_done_timer);
+			}
+
 			/**
 			 * suppress frame_done without waiter,
 			 * likely autorefresh
-- 
2.43.0

