Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121582;
	b=c9caI2N29HER09jtkBz/inWTFT01wgbeBrdesz8g+gpW8/UcJRtluWeCYQGk1Kj0hvtb
	 LF1usFfMAKZvriUmwPFUe5bH/+7sTbjCO3vZ0JH1Vy5c590Ya6NoX453Ad3xWzrjqSHjn
	 Ap8Qaz4q0cTdpXsQjSdRgQjUB9pYxnjif4+aIsfZ9T2NHaAZH7s4Lvbmz0YPUeQW8nr6Y
	 E5HNeINiWvCZmlQoO2W83Oyfix3JuCG2r/EU+zt3Au5YjhOQzzwOPKlgP3aijmUysONHA
	 0l3foyGCO7DNyC1fi7woKiDWS3RvhAGUJhobX6/nsU5rdEQC34xunrfqUccDkEVK5ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121582;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=olt7FR/IyIyGouaEacK72ermgyXlQyHfyJvOcbi7kvM=;
	b=2vdZwuPSBF3w/xxlQJNwEBf1Hb3z7WsKZuosNchgUlaYnAVljs0s0FRHGNXgplUPrbuJ
	 HwxE2CDFz7wJpIsUEIqmX9fGSZsI2P0BWIosZoC0LeXSJiM7DO+YEa8bRDAhOdOfbDsZA
	 goY3/1j1h/R+hzH5je+tuxezh2jmhFIWoU+UL9QAjqS7c7EicIqq1OFwV+aE8LFUDWSBj
	 r4ddUGXVcARJq0tZDv+HOUKHvVlVBSIaxDL9AFM1oBYXZuwWI7YeS3vRZBDncdpBLFfRF
	 uNK0HJKPNBjIGBaSVdKBgsry9tUJcAHlJKxiVvg08HMISELdejtLXFMYFhGz//0452Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=n8n8AaMB;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 713BD606A33D;
	Tue,  1 Dec 2026 10:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 713BD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=n8n8AaMB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=olt7FR/IyIyGouaEacK72ermgyXlQyHfyJ
	vOcbi7kvM=; b=n8n8AaMBC2b1fBnVxYcZhyi+weyMt5B+MIk+QeekQgnQ8il3Im
	HE0plgwjfjOVHFEqsYp2ijttvE+rDU12CdYw3rIfAueA+TGyY8+zsfMGNCERrQKU
	YYMFtkPwiNUfiAyPvYW1KmfOH7TTqrL3ZMpcL/p8Qn7ODNHyR8d+UibaU=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCXDjPTow5rscMWAQ--.1143S6;
	Tue, 01 Dec 2026 18:39:31 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 4/4] drm/panel: novatek-nt36536: reject enable when prepare failed
Date: Tue,  1 Dec 2026 18:39:15 +0800
Message-ID: <20261201103915.3503057-5-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201103915.3503057-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261201103915.3503057-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCXDjPTow5rscMWAQ--.1143S6
X-Coremail-Antispam: 1UD129KBjvJXoW7urWrJw1UCw4ktF45Ar4Utwb_yoW8CFyrpF
	W7JryakrWDJF1YyanrAaykXFy3Aan7tF4xKFWDCas8ZFn0yF4UAay8Jry2kFW5trWxA3W3
	tFnxtFykWay5ArDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmjb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI
	1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I
	8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2Kfnx
	nUUI43ZEXa7IU83UUUUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwAzss

drm_panel_prepare() cannot report a failure to its caller, so the enable
part of the bridge chain still runs with panel->prepared unset. Provide
an enable() callback that returns -EIO in that case, so the panel is not
marked as enabled and the backlight stays off.

Checking this in drm_panel_enable() instead was considered: the state
lives in the core, but drm_panel_enable() is void and there is no way to
tell "prepare was never called" from "prepare failed". Panels that never
implement prepare(), or whose bridge ops skip drm_panel_prepare(), would
then be skipped as well, so the guard stays local to the driver that can
actually fail.

Fixes: 75a5dbd1f4f7 ("drm/panel: Add Novatek NT36536 panel driver")
Cc: <stable@vger.kernel.org>
Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/gpu/drm/panel/panel-novatek-nt36536.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
index 88a003f5a9441..698e7b85a8a76 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
@@ -123,6 +123,12 @@ static int novatek_prepare(struct drm_panel *panel)
 	return ret;
 }
 
+static int novatek_enable(struct drm_panel *panel)
+{
+	/* The bridge enable chain can continue after a failed prepare callback. */
+	return panel->prepared ? 0 : -EIO;
+}
+
 static int novatek_off(struct mipi_dsi_multi_context *dsi_ctx)
 {
 	mipi_dsi_dcs_set_display_off_multi(dsi_ctx);
@@ -186,6 +192,7 @@ static int novatek_get_modes(struct drm_panel *panel,
 
 static const struct drm_panel_funcs novatek_panel_funcs = {
 	.prepare = novatek_prepare,
+	.enable = novatek_enable,
 	.unprepare = novatek_unprepare,
 	.get_modes = novatek_get_modes,
 };
-- 
2.53.0

