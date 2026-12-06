Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796531304;
	b=xRB9lpO7/0ABRMI+lgFbUphnuknFLF/p1t9zvlyEnwedUHK5UW8EwJ5FyuR3aWgAA1fy
	 OeFw+Y/U4nidizLdtNM11dolr/RRUrJ9pQ/aWuEMM/4G7m9Va2bTdRQyK3JPhY4wr2L6F
	 Db9U7a+tx2c6+l9yoionjHWTfbMEhRhK9TbZ+9vuDiNjAHJO/cgHmJ+J26OuCa94Zy9e9
	 Nfb4Nt4ayYGDVMG2V05jpThb/jTicp3eN3T4YuGUSzjNyqHtr/YwJmy3ZOjEKPf++mqEl
	 WSp3am4iATogoLWb5Xnh+UkZ0s0ZeF6gTANezxPDtpDfbQX/EQLKe90E5GWE8y86cAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796531304;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GanxM+fvCOnw727NhFr41MxRTV+TghMMjd15D0+bQOw=;
	b=sD2CumTYaVYXLtXEmGgzsG/SS4yOtvrRbun4X4T3IIZNMvYxRXN56lwIL6Iqm4LqQmlt
	 ca+wOwDe9tP89Z6q2HEKYZmco5sHX7DEchChCg6+iLUBnJYN4Su7pP2LBwKofO5s2SLJk
	 TdDWhzN+UbrLY0BkOhV6dk7jOKyo1QACrYzhwvbyZXMFkRnpGExpuBlI5OeVQ3Hf5lVzu
	 WuJ0IoRh6J36UYFlIRmFuXXsHbhyvTYII6Wvwqc3/HemhGzj7QqIG+RzI0dlxG04oKHNH
	 ogQ7swLdNpKJl/Nzk53/CLidRXSwyBSAW3LwJoO5zIBzPOop9qBYtxnnySNlwAjlFCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TAuCEyOx;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F3D606A31F;
	Sun,  6 Dec 2026 04:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TAuCEyOx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ga
	nxM+fvCOnw727NhFr41MxRTV+TghMMjd15D0+bQOw=; b=TAuCEyOx4AEppNDvjn
	k/C1CjISQh7CdeaU1oNED34aUHrcG2/dZYBTtIJ6SN2YikGcbhg7FZxzrYs2pwzG
	btrIxSNZlWBd9SVvZ3zV8O1WN8HU4RjVgbUZDg7Ca890St5k4Ok8Eu3OK0Gxf+7x
	b54yMbW25MNIIALuePkk4XxDM=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3X+w_5BRrXY66Ng--.31974S2;
	Sun, 06 Dec 2026 12:27:44 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>,
	dri-devel@lists.freedesktop.org,
	linux-tegra@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/tegra: reject modes with zero vertical refresh rate
Date: Sun,  6 Dec 2026 12:27:42 +0800
Message-ID: <20261206042742.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wD3X+w_5BRrXY66Ng--.31974S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFyktr47tFWkuryfGFWrGrg_yoW8GF1fpr
	47GFyfCrs5JrySva1vyFyrur95C3W3tayxKa4qya13u3Z8JrW7J343JrZ8WFWUJrWDKw12
	qFn3uryavry0kaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zixsqtUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7gApZ2sU5EB68wAA3y

tegra_dsi_encoder_atomic_check() stores
state->vrefresh = drm_mode_vrefresh(&crtc_state->mode) and
tegra_dsi_set_timeout() later computes

	timeout = (bclk / vrefresh) / 512;

drm_mode_vrefresh() returns 0 when htotal or vtotal is 0 or when the
clock*num or htotal*vtotal*den product overflows, and
tegra_dsi_connector_mode_valid() returns MODE_OK unconditionally, so a
crafted mode supplied through DRM_IOCTL_MODE_ATOMIC/SETCRTC reaches the
division with vrefresh == 0 and raises a divide error.

Reject such modes in tegra_dsi_encoder_atomic_check().

Fixes: dec727399a4b ("drm/tegra: Add DSI support")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/tegra/dsi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
index b694c4a..4de0451 100644
--- a/drivers/gpu/drm/tegra/dsi.c
+++ b/drivers/gpu/drm/tegra/dsi.c
@@ -1000,6 +1000,10 @@ tegra_dsi_encoder_atomic_check(struct drm_encoder *encoder,
 		return err;
 
 	state->vrefresh = drm_mode_vrefresh(&crtc_state->mode);
+	if (!state->vrefresh) {
+		/* drm_mode_vrefresh() returns 0 on overflow or zero h/vtotal */
+		return -EINVAL;
+	}
 
 	/* compute byte clock */
 	state->bclk = (state->pclk * state->mul) / (state->div * state->lanes);
-- 
2.53.0

