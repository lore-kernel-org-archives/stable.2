Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462118;
	b=liDjEQ+QBaGX82jTPpTmkyIGtL68F18DlwoZbalPFwVwELRmtYxwxiE+6wonIP2KvsIm
	 bPq7pSmTGmriM0L5j16AKyPyL//lrEFtPrzXoANdqp9Y9dYcXi8pjBP4x/vy87rcUnkcL
	 3hk6hfBwLHM7JQXZ3z3vkVyKOeNQOt/meVhQYQqHpsN9iT5eTPictKIMXLLgjiCadA4iD
	 Yvq1aFCsd61dOBVwOglJ496Gc6tvn6yeA1KY6aHuFfQfPX2EizEUU6S9wqn7FNHLrTvHQ
	 QvS+U4LF1DJCuYLqjWSeRy2SniPESs4kxYkbXQjxAt/L25T1hgaX15lc7pC9r11LlMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462118;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=sKBjMGCN81eI6meDikNp7TgttoHPZH0qoAC/UAzsHvc=;
	b=P0gUfvbKXgZwHQj7GjbXyuesJSJTRFa/QfNjCB8pUzjDV9V7FR3vwN92pjQD1g4V08LY
	 Rwbvjbv02d0CWcVneofd2q7WqCyfp3tF9mB6QsPnIt83yv9btA2uUs9wp48MY0cFdTtsh
	 DuvanRxE+bxhedIirOqr/MiHlXEd+8fkdpFS4eik0FPUdxSplndgM1zUFHI2euc392hvW
	 xOdf6vasDdAgbdkmK5heldarF18B/EXS6iA/3JcyjgL2XhYPZNdeTiKQXqs5IcE2D0mCs
	 qJJDxcE+C/nmEZ5vHT1cYK/Ft8OcI+G0xTsh1CSq3gdgAroqCSwa0Zqg+AlZ1m0mivg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="XdihpUh/";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E112A606A6B6;
	Mon, 28 Dec 2026 12:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E112A606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XdihpUh/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=sK
	BjMGCN81eI6meDikNp7TgttoHPZH0qoAC/UAzsHvc=; b=XdihpUh/dJgqjb9zD2
	pI6CR5WUC7G+cOD7j1qWP+CxtkjICeOoCoCcBhso+gHaoPWfwHBvqnPA4FHFWiPN
	HkR4VDlbd4jCHVZaFs5b5agkvbsfAWSa1v56Vn4fZbG27xvPaNONS/86jt9u3Hem
	3XB//0wWXAGGsGhAZKReTDCOU=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBHrHhNWjJrpyTDMw--.17486S2;
	Mon, 28 Dec 2026 20:47:10 +0800 (CST)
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
Subject: [PATCH 2/3] drm/msm/dpu: count the pending frame before kicking it off
Date: Mon, 28 Dec 2026 20:47:05 +0800
Message-ID: <20261228124705.3861-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-01-drm-msm-cover-20261228@163.com>
References: <river-01-drm-msm-cover-20261228@163.com>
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
X-CM-TRANSID:PCgvCgBHrHhNWjJrpyTDMw--.17486S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF1DGw47ZFWkZw1UGr17KFg_yoW8Cr45pF
	W2qFn8JryUXr1SyasxJFn5AF45GwsYgFZrKrZ0k345Za4xZw4jkrsayF9xWryUZry7Aw43
	Wan7Crn09Fy0va7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jy0PhUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7A4RFWsyWk7LuwAA3b

If the frame-done event is handled before frame_pending is incremented,
dpu_crtc_frame_event_work() sees frame_pending==0 and ignores it.  The
following increment is never matched, leaving frame_pending stuck at 1 and
dpu_crtc_disable() timing out after 60ms.  Increment before the kickoff
and undo it if the clone-mode kickoff fails.
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 42d0a529b..8bf11fb09 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1105,9 +1105,19 @@ void dpu_crtc_commit_kickoff(struct drm_crtc *crtc)
 		}
 	}
 
+	/* The frame-done event may be handled before the kickoff below returns. */
+	if (atomic_inc_return(&dpu_crtc->frame_pending) == 1) {
+		/* acquire bandwidth and other resources */
+		DRM_DEBUG_ATOMIC("crtc%d first commit", crtc->base.id);
+	} else {
+		DRM_DEBUG_ATOMIC("crtc%d commit", crtc->base.id);
+	}
+
 	if (drm_crtc_in_clone_mode(crtc->state)) {
-		if (dpu_crtc_kickoff_clone_mode(crtc))
+		if (dpu_crtc_kickoff_clone_mode(crtc)) {
+			atomic_dec(&dpu_crtc->frame_pending);
 			goto end;
+		}
 	} else {
 		/*
 		 * Encoder will flush/start now, unless it has a tx pending.
@@ -1126,12 +1136,6 @@ void dpu_crtc_commit_kickoff(struct drm_crtc *crtc)
 		}
 	}
 
-	if (atomic_inc_return(&dpu_crtc->frame_pending) == 1) {
-		/* acquire bandwidth and other resources */
-		DRM_DEBUG_ATOMIC("crtc%d first commit\n", crtc->base.id);
-	} else
-		DRM_DEBUG_ATOMIC("crtc%d commit\n", crtc->base.id);
-
 	dpu_crtc->play_count++;
 
 	reinit_completion(&dpu_crtc->frame_done_comp);
-- 
2.43.0

