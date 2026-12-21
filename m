Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840563;
	b=ZvOhAsHdCKKBctY+BYcs2ee0DNOxE7PlqgFE4cmJBDHjFBi9bW+F2dME7TDD1SqBwdcE
	 5GCdu/wohSPuUkF+D58f7+xQKVqGMYCJcmbD/o10IRd8taxbX+sjdASuoAxU+E+YLhf1p
	 ebT9pLkk+srvy+cRfcX5DhHVLRtJsbIP90O9vVHWnv2Q8zYDcugcw0NoG+dZh1io4MMnA
	 B8cD1o41A30axS9o8KfIcpxFbUrHc+FQA4NOHntwSGJ7xBY2+N1hCb8wgqxOu+JoPUYt3
	 1YbaoC8L4GpIW9ttdULKdRdP16eYfcq3eApN5JIGH/ygYHKjWpjY/Gb8qHonNuXhn3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T2Y4lB7ZMtp/zZwC76QpjGl35VsDppwMZRbl0ocnjVA=;
	b=JqzLSjKXiul7gAma9TZCmk4+tYv57vUXxX4pzaomyy7vbKHEqr87II8htFbjEpggwhtT
	 jK/a8XnfYdvSOHgOJJmydA49KT7VBfzGue0kC8cfbOq0QP8PrvdIE5jqKkqgW1Tu7bBpX
	 yZfILvToPTKk73LBPe/Q1walefN4XOO/jQ11h4KboFthdY/VX8cE/yerSCTQNpLU37shy
	 xCU5w+w1DY2zR+tpok8FpjfTeBGMgV2+sdhWvH4N0BoqT9aGlaZmpQFY8ajob5tje+Zc+
	 BMuseY4bwQGifBeTcTeD7zp2KmsUffl6SDtU4tdqf0VNpfKPXCWF3DCr9PA2Cd4WJcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYKXGEtX;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A892606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A892606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYKXGEtX
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so39941295e9.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 00:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797840562; x=1798445362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T2Y4lB7ZMtp/zZwC76QpjGl35VsDppwMZRbl0ocnjVA=;
        b=DYKXGEtXQrmuiu83o9gmspvvS40VPLL9yuvbwUDqSNyfzx+ttGfci93Hu5Jfz0Sg2x
         qVdoNYKb0nyi2wnTAg+esrO6f2FM66FZ/HH0kejNW625LTNpZq4BAQ8p0M9RFv7fbkuO
         j8tLsjLjJ3nCLdKidLAVLUBvtrr/TdYCEoLVPGaAyszhyUP0oQWBCP573rlkg/gLj9dQ
         LLhrCRmXPJJicgr26Fs8enBkrxIVruISnEmIpAO0o+yBC2JYuK5uidHjTQyF98Dh8IWI
         O7j7wnjr2ErySF6q9JP3KFQESsxQtjR9VHbi8z4S0k+4Fb2suBm3pLPEWIiybKLgBVLX
         59Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840562; x=1798445362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T2Y4lB7ZMtp/zZwC76QpjGl35VsDppwMZRbl0ocnjVA=;
        b=1aU7lot6hzZWpxgT9d86HslG0yH6qZxJb5WTI8OPiOMEc9EDmc+8XGHdhr7g4fPZi3
         r1iw+wPIu+1KXuPEs5h+9Qxx+BMdI9afOCTHuld8U/PBCFa/nYDoHVQTzNK/mr6InVAJ
         eq2frGGWkghrQIdKGFNrcMO3T3haWdv6eVzbMVa/etjwey/sra+0KvRtW1nDfkkUUfo3
         WOGYe5PNhIT7jOEfevk0NooQh/toes64j5USbbjc28pwo9jqVOyzCZfOpz4vN7Sf7P5Q
         VzsRdBX6HgAlGD5RdpRIoeJKx+ZUDZ8Ee17j/LAVwe/EcvgDxbtmLjRUjl7GMUPuPslh
         +BuQ==
X-Forwarded-Encrypted: i=1; AL+hErEo3eclwnTi3uSAf/O4IoSJ1DDcTOM0rCCv+HRoXnsCleANhIZFYAaFjOj711w+C06TYlaWXVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4tR2AGDP+gScicaAjQ3AxyOZ8kIvUPznWAClCc1pwB+SgQYmP
	ahKs8YgYNpwi2jBcTv6u5M3NnL6QpQNHTImi1Ot4xdKr0+jX230zgZy9
X-Gm-Gg: AZFdTZcdQQUhR258VEwnUpSv9W/JWUpMSfkvJ4J7mNr6Mz9Y93eQk263FzXTraZk3o+
	0dRQ5jgNI9OCYHRDpsmEsKE2+9qypMeOXZzNEokmZQF7mosG3sttgQ0p2TxA7PNPD1iBpYaYnhg
	9IlKHnnKwfVH+2WAyHcMVCv43YixcdMIyDygEgiFWbrhm2h2WCCNMpkDpm+4JgIKtxCfxSO2fbD
	R0TPl9SvxGfH6WroPzuCg6o5DeQilRNbUl7AdQ0OTsUkXWob8S0/zldVD3a5uq7ZPQBaXqNgBP1
	+FJEx+rOQCtnWQvDwTaXBKiovZEZYBoN1pXkPbgcyB/0NPRgk36x2P7+cJ4HNHuhXLRRooL/3c5
	NidwaqtkSQKRZm2SP+0/o1Ff1VsOgR6Xfo2bBIhjIGDfSyh9vWTmEH26HQdK/1MONdk5ioeakxb
	u4BJ0HKSl8wfTDuLgqTi/gnhoYL4CwCd1v8QpCmKa+OBQZDgwCNKp5urNbVXRIUOyXvV9NPtgZV
	i0DEw/fXPo3ucVzllLCiNtqkNyKU3/m/pCZVhJnipyceDPGOKgFmthv8GcgP4rZRbO/OX5GfnHX
	d6K9RzwxoIAw3NNDwKBEyl2TDsL54lPrxgRLN5SKfCpc8CpFZCqgabRZmgQHqE2Xt5DfAReq
X-Received: by 2002:a05:600c:4e54:b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdb28a93dfmr96703795e9.7.1797840561666;
        Mon, 21 Dec 2026 00:09:21 -0800 (PST)
Received: from zzz-VirtualBox.. ([94.243.13.32])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm169693285e9.3.2026.12.21.00.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:09:21 -0800 (PST)
From: zzz4android@gmail.com
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Sean Paul <sean@poorly.run>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Maxime Ripard <mripard@kernel.org>,
	Joonhoe Kim <26rote@gmail.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Teguh Sobirin <teguh@sobir.in>,
	Abhinav Kumar <quic_abhinavk@quicinc.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	=?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
	Rajesh Yadav <ryadav@codeaurora.org>,
	Sean Paul <seanpaul@chromium.org>,
	Jeykumar Sankaran <jsanka@codeaurora.org>,
	Chandan Uddaraju <chandanu@codeaurora.org>,
	Sravanthi Kollukuduru <skolluku@codeaurora.org>,
	Jordan Crouse <jordan@cosmicpenguin.net>,
	Archit Taneja <architt@codeaurora.org>,
	Jani Nikula <jani.nikula@intel.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	Peter Zmanovsky <zzz4android@gmail.com>,
	stable@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: [PATCH 1/2] drm/msm/dpu: avoid division by zero for a zero-vrefresh mode
Date: Mon, 21 Dec 2026 13:09:13 +0500
Message-ID: <20261221080914.4731-2-zzz4android@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221080914.4731-1-zzz4android@gmail.com>
References: <20261221080914.4731-1-zzz4android@gmail.com>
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

From: Peter Zmanovsky <zzz4android@gmail.com>

dpu_encoder_start_frame_done_timer() derives the frame-done timeout from
drm_mode_vrefresh(). That function returns 0 not only for a mode with a
zero htotal or vtotal, but also when the calculation overflows and when
the result rounds down to zero, i.e. when the pixel clock is too low for
the given totals.

The frame-done timer is only a watchdog, so fall back to 60 Hz instead of
dividing by zero.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 6117f8620272 ("drm/msm: Use drm_mode_vrefresh instead of mode->vrefresh")
Signed-off-by: Peter Zmanovsky <zzz4android@gmail.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 0a6be69a3e83..49850f8d1bb9 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -2133,10 +2133,24 @@ void dpu_encoder_start_frame_done_timer(struct drm_encoder *drm_enc)
 {
 	struct dpu_encoder_virt *dpu_enc;
 	unsigned long timeout_ms;
+	unsigned int vrefresh;
 
 	dpu_enc = to_dpu_encoder_virt(drm_enc);
-	timeout_ms = DPU_ENCODER_FRAME_DONE_TIMEOUT_FRAMES * 1000 /
-			drm_mode_vrefresh(&drm_enc->crtc->state->adjusted_mode);
+	/*
+	 * The mode is not required to be one of the modes advertised by the
+	 * connector, and drm_mode_vrefresh() returns 0 for a degenerate mode
+	 * (e.g. a clock too low for the given totals). The timeout is only a
+	 * watchdog, so fall back to a sane value instead of dividing by zero.
+	 */
+	vrefresh = drm_mode_vrefresh(&drm_enc->crtc->state->adjusted_mode);
+	if (!vrefresh) {
+		DPU_ERROR("enc%d invalid vrefresh for mode %s\n",
+			  drm_enc->base.id,
+			  drm_enc->crtc->state->adjusted_mode.name);
+		vrefresh = 60;
+	}
+
+	timeout_ms = DPU_ENCODER_FRAME_DONE_TIMEOUT_FRAMES * 1000 / vrefresh;
 
 	atomic_set(&dpu_enc->frame_done_timeout_ms, timeout_ms);
 	mod_timer(&dpu_enc->frame_done_timer,
-- 
2.43.0

