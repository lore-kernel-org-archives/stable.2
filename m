Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439421;
	b=RdK06Z2fWJjrMGqJ2AQ2WkKcVrEn2XSDYKNeRUT+q77l6qvJHJSBiJQMrQyu3VBRTx9b
	 nzzcTT+63KkvmUV3F2oOHvmx2kLKdk02RciQgn01rIuGA5qIVSTfhMkF0Iko2uaVl3ZGf
	 l7iRK4l9tTmQZ0X/qCI8YkiCnwjol9ofIpUG3DtmI1dB18ASfC9VrplMpHbmQm0kawvpp
	 O0fskBJ1AGQFDV8S/n2U16X8/gYOsXn6JjlSFU0ILuzCXojh0UYbjJuUO8ORrH3QadtyW
	 Hz2PLphDg+EOKivBI2xY7O8dbtRZ1OUCRkVptvSyVQoTPss1BDZO/GN7fohwIgCh8Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439421;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=XTVxd7HRK6A7Gc1oEfMBo7EhjOFzu0fdW8mTW3wXoBE=;
	b=J0oDo4V1IZr48iNpG3+plwfG7TKAsn1yVEQcFT2sSNRjXnvUUzwb3Ku19Y0JfMwYVFyY
	 TRQKVUjgnNH2US3RNn0qYloVxQRK1aMuoJNBroNnwMKxuFlZ3oUOirwhNdHaz634+0QAH
	 dtDGdfUx8CirB2a7YFZijVKNw3RL9cKsR2YgnpOEZw+2wtBIl/rA9wyJ4ptvsNuCaJyAa
	 g57N/+PCeKY7wxVOpWOKjGui7QlHJErOqyqy2JErXyMrQE/wwjx/5QBYhnUlv6af5983A
	 cd3JJ/3/O6h2tSMAgEfFm1ouVGIco1uvO6jL84jPNCQJWPgjOljQt8D3k41e7RtBGbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Tq3h+1E+;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3755260A261F;
	Mon, 28 Dec 2026 06:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3755260A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Tq3h+1E+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=XT
	Vxd7HRK6A7Gc1oEfMBo7EhjOFzu0fdW8mTW3wXoBE=; b=Tq3h+1E+SDdEugxceN
	t9pDkyzxltRp+DbcyFYcM446Q1lsV39Wnu9QJDIv1O8YHr0ey2y6BNKzoZ1Aqsso
	OOA94yj//KvNU71fW93+hfIwzvPfB2lXWULbG/950OWEjVUPf3AboyfPwlc66+O9
	6WnAcHUQwncWw2I7pUulLGRmA=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAniaCMATJrY0hnOQ--.52210S4;
	Mon, 28 Dec 2026 14:28:31 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robin.clark@oss.qualcomm.com,
	lumag@kernel.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	gregkh@linuxfoundation.org,
	sakari.ailus@linux.intel.com,
	j@metarealtyinc.ca,
	i@seaslug.moe,
	arpit.saini@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/13] drm/msm/dsi: do not gate the command DMA on a TE signal nobody provides
Date: Mon, 28 Dec 2026 14:28:14 +0800
Message-ID: <20261228062827.1604-2-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <01-drm-msm-cover-20261228@163.com>
References: <01-drm-msm-cover-20261228@163.com>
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
X-CM-TRANSID:QCgvCgAniaCMATJrY0hnOQ--.52210S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw4kCF4fJr43uF1DZryDAwb_yoW8ur17pF
	9FyryrArW0yFsrKr4UZ3W8Za48AasaqayxWFy3K3sxAw4UAFyUXryqk3s5Ka47JF1xCFWY
	9F97tr9xGF1kAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jdtxhUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6w-KzmsyAY-fwwAA3r

From: ShioUmiusi <i@seaslug.moe>

dsi_ctrl_enable() sets DSI_TRIG_CTRL_TE unconditionally and, on 6G v1.2+,
also DSI_TRIG_CTRL_BLOCK_DMA_WITHIN_FRAME. Nothing in the msm driver ever
requests the panel's TE GPIO, so the first bit gates on a signal that is not
connected, and the second makes the command DMA wait for a frame boundary.

While video mode is off there is no frame boundary to wait for, so every
command transfer times out with -110 and the panel never receives its init
sequence. Program the software DMA trigger alone.

Signed-off-by: ShioUmiusi <i@seaslug.moe>
---
 drivers/gpu/drm/msm/dsi/dsi_host.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi/dsi_host.c
index d92659d80..d21438a5b 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -880,14 +880,21 @@ static void dsi_ctrl_enable(struct msm_dsi_host *msm_host,
 			DSI_CMD_DMA_CTRL_LOW_POWER);
 
 	data = 0;
-	/* Always assume dedicated TE pin */
-	data |= DSI_TRIG_CTRL_TE;
+	/*
+	 * No dedicated TE pin.
+	 *
+	 * The TE bit is set unconditionally, but nothing in the msm driver ever
+	 * claims a panel TE GPIO, so that bit has no signal behind it. Combined
+	 * with DSI_TRIG_CTRL_BLOCK_DMA_WITHIN_FRAME the command DMA then waits
+	 * for a frame boundary that never arrives while video mode is off, and
+	 * the transfer times out with -110.
+	 *
+	 * Keep only the software DMA trigger, which is what the bootloader
+	 * leaves in this register.
+	 */
 	data |= DSI_TRIG_CTRL_MDP_TRIGGER(TRIGGER_NONE);
 	data |= DSI_TRIG_CTRL_DMA_TRIGGER(TRIGGER_SW);
 	data |= DSI_TRIG_CTRL_STREAM(msm_host->channel);
-	if ((cfg_hnd->major == MSM_DSI_VER_MAJOR_6G) &&
-		(cfg_hnd->minor >= MSM_DSI_6G_VER_MINOR_V1_2))
-		data |= DSI_TRIG_CTRL_BLOCK_DMA_WITHIN_FRAME;
 	dsi_write(msm_host, REG_DSI_TRIG_CTRL, data);
 
 	data = DSI_CLKOUT_TIMING_CTRL_T_CLK_POST(phy_shared_timings->clk_post) |
-- 
2.43.0

