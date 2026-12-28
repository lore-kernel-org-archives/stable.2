Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439435;
	b=wmM1hyPEy0Ja+LR9Q5qVf3d7/zmT+ZIgk06pvlKXzDg7BZZ1AEQejbwyLUD+2Wy6eOhB
	 zrWq3dejeiGO+vl4NOg1bdPBaATQEvJ28EPvDswYS4ZZP9R/OJJVAK1UVoP/aiZX7qhH+
	 hAJERCPX660cWR7ObuExNFbnf0zwsuspa2g9byXEdn8N2HGhqE3WPMES0nYLtm3d535N/
	 M8p0S1Cza/EKDQr+1ZO4U4YVT2fr2GpWM5EYDFKabZR+5HhqMmn4SExEE89j89Rf/WipK
	 FZf0QI5joTBXv+VS/966307OwJtvY8VCsEe0V3+xNxAM+0mBtdLb4p0C3dAOXHzXanw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439435;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=FqYXcbiEPLPdjk4DAch0TvTbsW35aOf1nthVSQm40C0=;
	b=4DXmAHlcuSxRabQbfwgrE27weGmVymGoO3oJUjMT490eDU5ljkIVTBWYImGvyJAnRvK0
	 hwVNB1E0EIVCi2mIX0qkWAykrPTUWcEDT6bl4DD1S0cD1lQt/9v4LIVEErBwaSYal4dA0
	 ii8rsRiWxUcLMghKPWz7vuttBYCIp7j5oFEcO49wYTR7GLy3BEtzALf8ovRxWAnbyZztw
	 oQRGLfLFi329j7Tb2QvgQRqqxBogSFjDv3jtLC4gc05mlUS53CD9WuNi9bad35Z6Xy/Rb
	 BgyYd/PbjQWJpwywxTlcLoF6Pkt64zBx7O7LneGV3v2Q0B1lXbprxTHPutfrQfyEU7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GRndQyRl;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0D8606A6A2;
	Mon, 28 Dec 2026 06:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0D8606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GRndQyRl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Fq
	YXcbiEPLPdjk4DAch0TvTbsW35aOf1nthVSQm40C0=; b=GRndQyRlyzYY9/qAQT
	vf+G/Aw1nS22NVwVNjKG5NLiQZfgF9cihDQZbaVF4o8cVRbmTF9mzdLGyo5xr+Nl
	TG8j2/juluO6VjQKTaFRuRCP6/fRij5CkKQWD60QNMii+wZWvQc17u7M6snBt6xQ
	Yaun7mwx0YstyS4bLzZJebQW8=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAniaCMATJrY0hnOQ--.52210S10;
	Mon, 28 Dec 2026 14:28:38 +0800 (CST)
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
Subject: [PATCH 8/13] drm/msm/dsi: configure C-PHY mode before enabling DSI controller
Date: Mon, 28 Dec 2026 14:28:20 +0800
Message-ID: <20261228062827.1604-8-riverzhou2000@163.com>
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
X-CM-TRANSID:QCgvCgAniaCMATJrY0hnOQ--.52210S10
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur4UAF1DKF1DCF1ftrWfAFb_yoW8GrWkpF
	WYkr1qy390yF9ayanrG3W5C348A3ZIq3yxW34qgwnrZ3WYyw1UXFWj9as3KF98Ja97Gr4Y
	k3Z2ya45Xa48A3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jctxDUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BbM0GsyAZYV3gAA3j

From: Jiekai He <i@seaslug.moe>

In dsi_ctrl_enable(), REG_DSI_CPHY_MODE_CTRL is currently written after
REG_DSI_CTRL with DSI_CTRL_ENABLE already asserted, briefly enabling the
DSI controller in default D-PHY mode before switching to C-PHY.

Write REG_DSI_CPHY_MODE_CTRL before enabling REG_DSI_CTRL so the
controller comes up directly in C-PHY mode, matching the hardware
programming sequence.

Fixes: 5ac178381d26 ("drm/msm/dsi: support CPHY mode for 7nm pll/phy")
Signed-off-by: Jiekai He <i@seaslug.moe>
---
 drivers/gpu/drm/msm/dsi/dsi_host.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi/dsi_host.c
index 20b1295f1..aff0171b8 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -937,12 +937,12 @@ static void dsi_ctrl_enable(struct msm_dsi_host *msm_host,
 			lane_ctrl | DSI_LANE_CTRL_CLKLN_HS_FORCE_REQUEST);
 	}
 
+	if (msm_host->cphy_mode)
+		dsi_write(msm_host, REG_DSI_CPHY_MODE_CTRL, BIT(0));
+
 	data |= DSI_CTRL_ENABLE;
 
 	dsi_write(msm_host, REG_DSI_CTRL, data);
-
-	if (msm_host->cphy_mode)
-		dsi_write(msm_host, REG_DSI_CPHY_MODE_CTRL, BIT(0));
 }
 
 static void dsi_update_dsc_timing(struct msm_dsi_host *msm_host, bool is_cmd_mode)
-- 
2.43.0

