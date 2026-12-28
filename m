Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439418;
	b=162iBU8Wkh0Jz75yH2/6apuN0sBGHK2k3qLxnPDNZlzbKIOPZa3pey9S/P5EYGEiusXj
	 bbQxjO/s2PRvJnmNtTU7L2Z4fRZYALgCtBLL4O+8EJ1ylpJTwvYF0kUqH1aUADDrWzbmd
	 XRLjZP/oFtlNTul6WzZVG1YZh9607QrZPPzYj3lNXSkEB/+xYxZrOTHr/acfkPT6G4O+h
	 MBp48Bi3lUvOtAnqAi2dUS8m6MkP3Auq3AObKi6knuUohJUYFz00OZzSjZJZFN/z99Xfa
	 LphJkVd/xWSaMeZnwcpCTp+mDvlTzeYtcmHQ2f55OtVcCR8dUHv5ZjVeAn7Y5p1xa8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439418;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=t5z1T6A/2FkxtlXf0JYXKbe+rH1DR9uIDf/vLEBwauo=;
	b=NnB5YmCp/yb8J0koiGMiO5ECDtnbUmD5mBXDVpRX/jeS1P2fJWw3y3NIEJ5C9hCJhasB
	 7nhNBVnkhEdjyyRkBWik6OglObX1KTEVc7+yb8dZXdPBq/abioVbvICwwqndmJQUYF+31
	 I3qVlC2Dd2KW1bjae2oG9lLsMgKR/zCET9uDFnn4kg2AjgKHXskollfrFCjUlPL5BJV8H
	 HrXgdodswS05nKioWNASYJ8bD4jipogtB9yFbTuvX10vYKWZnpH5eu/hPLuasxKISpdUL
	 Kg+rgqhs+yTeEPvOZ1HhEj8pv/jGvZRABETVFJxcyK+DxTNNrXxx3dZrqMl2uTSFWQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="XykK8gd/";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44EF606A695;
	Mon, 28 Dec 2026 06:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C44EF606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XykK8gd/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=t5
	z1T6A/2FkxtlXf0JYXKbe+rH1DR9uIDf/vLEBwauo=; b=XykK8gd/F1cjtsr/Ys
	K52MRoC0BFk7gnWqJQUCb8YUISEwt9ctXPbkpUpRmHAw7i48RY5FKqvkawUCJW1o
	3raFjxQ9UQXTgTLmDfzSGQ6z6sulO4XElZWKBQbq7oOZSMm9EcS1cALhkrwxKDX2
	gTUQ/qMfsa23WHtYJ15pf/3Mo=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAniaCMATJrY0hnOQ--.52210S7;
	Mon, 28 Dec 2026 14:28:35 +0800 (CST)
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
Subject: [PATCH 5/13] drm/msm/dsi: keep the video engine down across a controller reset
Date: Mon, 28 Dec 2026 14:28:17 +0800
Message-ID: <20261228062827.1604-5-riverzhou2000@163.com>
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
X-CM-TRANSID:QCgvCgAniaCMATJrY0hnOQ--.52210S7
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrW7JFy5KFW7uFWfAFy7Wrg_yoW5ur1xpF
	WaqryDtr4kAF1akwsxZF1UAw1Fk3Zaqayxt34DGw1xXa45X34UXrnFkFyjgFy7ta4xW3ya
	kFsFka45WF92gFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jkR6wUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BPLz2syAZMVWgAA3-

From: ShioUmiusi <i@seaslug.moe>

dsi_sw_reset() reads DSI_CTRL, toggles the reset, then writes the value it
read straight back. When Linux takes over a display the bootloader already
started, that value has VID_MODE_EN set, so the write immediately restarts
the video stream the reset was meant to stop, and the command engine stays
blocked behind it.

Re-enable the controller with VID_MODE_EN cleared, but only for the callers
that are about to reconfigure the pipe (msm_dsi_host_power_on() and
msm_dsi_host_disable()). The error recovery path (dsi_err_worker() on a FIFO
underflow) must restore the engine it found: clearing VID_MODE_EN there
would leave the panel showing its last frame permanently, because nothing
re-enables the video path until the next mode set.

Signed-off-by: ShioUmiusi <i@seaslug.moe>
---
 drivers/gpu/drm/msm/dsi/dsi_host.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi/dsi_host.c
index 0245843c2..20b1295f1 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -1135,7 +1135,13 @@ static void dsi_timing_setup(struct msm_dsi_host *msm_host, bool is_bonded_dsi)
 	}
 }
 
-static void dsi_sw_reset(struct msm_dsi_host *msm_host)
+/*
+ * stop_video: leave the video engine off after the reset. Set it when the
+ * caller is about to reconfigure the pipe (power on, or disabling the host);
+ * the error recovery path must restore the engine it found, or a FIFO
+ * underflow would leave the panel showing its last frame for good.
+ */
+static void dsi_sw_reset(struct msm_dsi_host *msm_host, bool stop_video)
 {
 	u32 ctrl;
 
@@ -1160,6 +1166,15 @@ static void dsi_sw_reset(struct msm_dsi_host *msm_host)
 	wmb(); /* controller out of reset */
 
 	if (ctrl & DSI_CTRL_ENABLE) {
+		/*
+		 * The value read above can come from the bootloader, which
+		 * leaves ENABLE|VID_MODE_EN|CMD_MODE_EN|LANE0/1/2 set; writing
+		 * it back restarts the video stream the reset was supposed to
+		 * stop, and the command engine stays blocked. The video path is
+		 * started later by dsi_op_mode_config().
+		 */
+		if (stop_video)
+			ctrl &= ~DSI_CTRL_VID_MODE_EN;
 		dsi_write(msm_host, REG_DSI_CTRL, ctrl);
 		wmb();	/* make sure dsi controller enabled again */
 	}
@@ -1584,7 +1599,7 @@ static void dsi_err_worker(struct work_struct *work)
 
 	pr_err_ratelimited("%s: status=%x\n", __func__, status);
 	if (status & DSI_ERR_STATE_MDP_FIFO_UNDERFLOW)
-		dsi_sw_reset(msm_host);
+		dsi_sw_reset(msm_host, false);
 
 	/* It is safe to clear here because error irq is disabled. */
 	msm_host->err_work_state = 0;
@@ -2476,7 +2491,7 @@ int msm_dsi_host_disable(struct mipi_dsi_host *host)
 	 * the cmd engine will be blocked.
 	 * Reset to disable video engine so that we can send off cmd.
 	 */
-	dsi_sw_reset(msm_host);
+	dsi_sw_reset(msm_host, true);
 
 	return 0;
 }
@@ -2539,7 +2554,7 @@ int msm_dsi_host_power_on(struct mipi_dsi_host *host,
 	}
 
 	dsi_timing_setup(msm_host, is_bonded_dsi);
-	dsi_sw_reset(msm_host);
+	dsi_sw_reset(msm_host, true);
 	dsi_ctrl_enable(msm_host, phy_shared_timings, phy);
 
 	msm_host->power_on = true;
-- 
2.43.0

