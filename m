Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439427;
	b=IPmN/BwCoIio4GHMP06zhROJ/uXm+Fq6yCF7ZOvnPpfmddakYiIcf7Ke4rb1H9jl2Jbk
	 +BB0UujYZAZROd77YpSRGhUbsMb/YW8SLX2Qp0Gz+71pSZqELUD1xBLBMt8HmXF7xWX6S
	 Pgy6gDUnNlUOCyFwcx0k2aTU0gUuvE9/mvmAzg+I4ueJVQ0QdphS8MhT8D3ss+tSfOMbr
	 yszmxBMojd4uFNPSCVXShyegYvQfxY/LK31x9QwQSZt9YJo9Atg3Ybk93n0EuQD60Gva2
	 9bLkItqpg6m9E0O+I9vtoMPxE7emVX/EWxYQMDvp3eYigsO6k2kMkOJAQ29PaFljY/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439427;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KUftWlV79dMBqXnAob2g/ziC4WjxscRz3+ny3+Q2TOw=;
	b=QOhcNWB2Oe/kSj7hUbaKQGp/pTob2vgeag2NvwVdeJnOU94pZ4D8eWZ+uu+/eVJleYeG
	 kbmqr18QoM2oD0EiHIfyZcbsTUEbo31o462zTa2F+IRv3YfPZGPlmYVu6sEx3HKFCormZ
	 a4othtmiCvQ7fwpUEG7XJZEyRt/gpMxlPJ1RuuUEZqjGnmoAVuZ7K51O2a2kQ+iHpw7Uv
	 OOjeyYxOdJdOWn4TC2YauVZEi98C813dFI/VepI4X1Q75sHGYBDCr5IaLnxZLldJAd1Wg
	 4PI1s163V8zYVI1oS18ypcTyMPaFMaz7JVGLwcgkxbCsT71+/qV67nE9fLHWD/VhbOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bZGpJn1+;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B933A60A2619;
	Mon, 28 Dec 2026 06:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B933A60A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bZGpJn1+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=KU
	ftWlV79dMBqXnAob2g/ziC4WjxscRz3+ny3+Q2TOw=; b=bZGpJn1+xr91cBlNPo
	byLwY9ZGv/sFIT29xv85J/u8DIoMhXTIs5vXdbGQmFRvetHbvT46nz92u0SJFIP4
	S7cH4pQQXVNmGEFQGzIO2KP4mW2UL4O/HInQqhIUBjOkcEiVbquDr7s4/mN2KsbT
	aHOyrANPrVQH4v8ArLadln8ls=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAniaCMATJrY0hnOQ--.52210S6;
	Mon, 28 Dec 2026 14:28:33 +0800 (CST)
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
Subject: [PATCH 4/13] drm/msm/dsi: start video mode after the panel has been initialised
Date: Mon, 28 Dec 2026 14:28:16 +0800
Message-ID: <20261228062827.1604-4-riverzhou2000@163.com>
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
X-CM-TRANSID:QCgvCgAniaCMATJrY0hnOQ--.52210S6
X-Coremail-Antispam: 1Uf129KBjvJXoWxWF4fuF17ZF1rJr4xWF47twb_yoW5tFWxpr
	WYg34YyrWkZFy2va9rAa1UAr15AFZagayrG3ykKw1fZw12va4UWrn7uFy3Kr90yFy8JF1Y
	qan2yF1UurW8AFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jv5l8UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xLLz2syAZLgIgAA31

From: ShioUmiusi <i@seaslug.moe>

The DSI bridge starts video mode in atomic_pre_enable(), which runs before
drm_panel_prepare(). Panels that ask for qcom,mdss-dsi-lp11-init - and the
Novatek NT36523 in the Lenovo Y700 does - need the data lanes to stay in
LP-11 while they are reset and while their init sequence is clocked out in
LP mode. Starting the video stream first puts the lanes in high speed before
the panel is ready, and the panel never answers.

Move the host enable into atomic_enable(), which runs after the panel's
prepare(). pre_enable keeps doing the power-on and PHY setup only.

Signed-off-by: ShioUmiusi <i@seaslug.moe>
---
 drivers/gpu/drm/msm/dsi/dsi_manager.c | 47 +++++++++++++++++++--------
 1 file changed, 34 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi_manager.c b/drivers/gpu/drm/msm/dsi/dsi_manager.c
index 199cbfb67..1e59c6b32 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_manager.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_manager.c
@@ -280,8 +280,6 @@ static void dsi_mgr_bridge_pre_enable(struct drm_bridge *bridge,
 {
 	int id = dsi_mgr_bridge_get_id(bridge);
 	struct msm_dsi *msm_dsi = dsi_mgr_get_dsi(id);
-	struct msm_dsi *msm_dsi1 = dsi_mgr_get_dsi(DSI_1);
-	struct mipi_dsi_host *host = msm_dsi->host;
 	bool is_bonded_dsi = IS_BONDED_DSI();
 	int ret;
 
@@ -297,26 +295,48 @@ static void dsi_mgr_bridge_pre_enable(struct drm_bridge *bridge,
 		return;
 	}
 
+	/*
+	 * Video mode is deliberately not started here.
+	 *
+	 * pre_enable runs before drm_panel_prepare(), which is where the panel
+	 * is reset and where its init sequence is sent. The vendor DT declares
+	 * qcom,mdss-dsi-lp11-init and
+	 * qcom,mdss-dsi-on-command-state = "dsi_lp_mode": the data lanes have
+	 * to stay idle in LP-11 while that happens.
+	 *
+	 * There is no per-phase LP-11 hold in this driver, and the only way to
+	 * keep the lanes out of high speed is to leave DSI_CTRL_VID_MODE_EN
+	 * clear. Video mode is therefore started in atomic_enable(), after the
+	 * panel is ready.
+	 */
+}
+
+static void dsi_mgr_bridge_enable(struct drm_bridge *bridge,
+				  struct drm_atomic_commit *commit)
+{
+	int id = dsi_mgr_bridge_get_id(bridge);
+	struct msm_dsi *msm_dsi = dsi_mgr_get_dsi(id);
+	struct msm_dsi *msm_dsi1 = dsi_mgr_get_dsi(DSI_1);
+	struct mipi_dsi_host *host = msm_dsi->host;
+	bool is_bonded_dsi = IS_BONDED_DSI();
+	int ret;
+
+	DBG("id=%d", id);
+
+	if (is_bonded_dsi && !IS_MASTER_DSI_LINK(id))
+		return;
+
 	ret = msm_dsi_host_enable(host);
 	if (ret) {
 		pr_err("%s: enable host %d failed, %d\n", __func__, id, ret);
-		goto host_en_fail;
+		return;
 	}
 
 	if (is_bonded_dsi && msm_dsi1) {
 		ret = msm_dsi_host_enable(msm_dsi1->host);
-		if (ret) {
+		if (ret)
 			pr_err("%s: enable host1 failed, %d\n", __func__, ret);
-			goto host1_en_fail;
-		}
 	}
-
-	return;
-
-host1_en_fail:
-	msm_dsi_host_disable(host);
-host_en_fail:
-	dsi_mgr_bridge_power_off(bridge);
 }
 
 void msm_dsi_manager_tpg_enable(void)
@@ -452,6 +472,7 @@ static const struct drm_bridge_funcs dsi_mgr_bridge_funcs = {
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.attach = dsi_mgr_bridge_attach,
 	.atomic_pre_enable = dsi_mgr_bridge_pre_enable,
+	.atomic_enable = dsi_mgr_bridge_enable,
 	.atomic_post_disable = dsi_mgr_bridge_post_disable,
 	.mode_set = dsi_mgr_bridge_mode_set,
 	.mode_valid = dsi_mgr_bridge_mode_valid,
-- 
2.43.0

