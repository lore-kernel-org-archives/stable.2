Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619868;
	b=p8aqcx65F+FQlbWs6WqPK5HlmW7LPK+fmIUiIllHfPIVykTM+BzyjgxamseG+9vnH9je
	 OjkdXQ+PKlXpE37Ry8pJLRuzzgk0SORJ9+7l4M+88soBouDHc6tiYsX2xRdSXY4yh8eXw
	 L3lHR6b63rphLQ4XiyOcpOI8dpmMYRc12nRICdC6iGWwAXaEO0jefVK+ZDGcO7O/GzDVs
	 ux2Bg+4nh7ADSu0I9nBhmlD3KIHynJzVKhIr44lRDjVLRq/x+VJvOpug5L0hjE+CauGu6
	 XhVDvgfB5GRvUtDNDSl+sIr0MH8RdW2pe7y+5neaa19oWRQg2JLa5YnhPJsdcBcGH8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619868;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=b+CakpJZvxrT5wpqtRol4JxBxfpIl83u13tYj31Eg2E=;
	b=SahXTkDmgsa0Fyat/ZoWfbGY97hJMKgGUbmwCLE8jgBoIUfceHfZN80Zv5HT2K++bQrg
	 xHYqcYHwZkOtcofdEi6lMH4hpuvLjR0udTyrabg0uBVCYyp4PQ5fkkm0hIxh/MoqkgBCP
	 k1/lQu9yGawDupN2ebAaRK0zq0JHQ1zicKEGWuFE3pCyTw2bQM2npRl8mjRq9DvdX3EQA
	 fmSB2qGTIlMjNawoV/XjjM/xQNfRWiT3CYbZLGpJ+L6q+vXETkpsuJHg+UlmcTL1/S7a2
	 IDu/AQFCnOyWyI89OgRbMOIEmxLI96+op4yWIPLygn2j/mg3mCGdrWGUId1t4skrG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FdtIB6wi;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F895606A31F;
	Wed, 30 Dec 2026 08:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F895606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FdtIB6wi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=b+CakpJZvxrT5wpqtRol4JxBxfpIl83u13tYj31Eg2E=;
	b=FdtIB6wird2PGIZhHWj/qDUDEgLvR5zkrXjb6zNQ8APFP68KK6NWIBEiK3eucy
	U8t5BRqo6GiXB3T5X74ezG8KiYiRphpG/E3M5TA6Q0kvDFJbrXWOOx/m1jecf8+k
	Jkg5OKVbQ13FTc4TAa8EefYCV4r1ACA0NZY+xJx6WR4uw=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCHdTdYwjRrStl+Sg--.5551S3;
	Wed, 30 Dec 2026 16:35:39 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, arpith99@gmail.com, hverkuil+cisco@kernel.org,
 gregkh@linuxfoundation.org, sakari.ailus@linux.intel.com, j@metarealtyinc.ca,
 i@seaslug.moe, arpit.saini@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject:
 [PATCH v3 1/2] drm/msm/dpu: delete timeout timer when encoder is not busy
Date: Wed, 30 Dec 2026 16:35:38 +0800
Message-ID: <179861973820.18696.1014062924003890661@163.com>
In-Reply-To: <179861973715.18696.8491065538009957949@163.com>
References: <179861973715.18696.8491065538009957949@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wCHdTdYwjRrStl+Sg--.5551S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF4xZr4xJw1xZw1rJw45Awb_yoW8Xr4xpr
	Wjg3ZxAr48XF1ay39FyF4kAa45Cws5JayxKrs29rs5ZwnxAw1Yvr9rJasxGFWUAFZrAw1a
	yFn7Aw15WF1vgrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jPTmhUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Buusms0wlvjkwAA3d

If the frame done IRQ arrives between dpu_encoder_kickoff() setting the
busy bits and dpu_crtc_commit_kickoff() arming the frame done timer, the
busy bits are already clear when the callback runs.  The timer is then
never cancelled and later logs a spurious enc35 timeout pending, with a
possible visual defect.  Cancel the pending timer in that path too.
Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/ms=
m/disp/dpu1/dpu_encoder.c
index 0a6be69a3..a5fa286f1 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -1571,6 +1571,18 @@ void dpu_encoder_frame_done_callback(
 			| DPU_ENCODER_FRAME_EVENT_PANEL_DEAD)) {
=20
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
--=20
2.43.0

