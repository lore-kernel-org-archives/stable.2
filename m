Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474337;
	b=LV+gjPzuxlmxfwConJrjA6I1SyjIPKqWOUkWCUobWxMVcORbZa6IJmjdTtXEcMANxFTB
	 icgxWMKxZcyINg7mj3lpLHz8cI8j98wWR0cNaMjhr279a3PMQcEkSkZR9jkhN9y+T4Gx1
	 FUIPmEG/ED+O5n3iqj1iKSOX6+APJTqbaJen9nzewup0wW4biu3r4/yDSRBfMzd4zzkRU
	 tI+VPK1VUteEpvmledSioRrUJfhVjkAbTtECvLfOsuSbw/1jFI6Ym0Ue7Q5fYQFd/ufeK
	 aiCLZu8gGXqLeWcQQrG5OpK3TZkPfsk1deDufBkusfRlu/Jwu94od6x6hqx7QfuJ1TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474337;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=pidC9ElV9GZyAZZvdmhmFshpRe1/7jOeCqzuW5oQLz4=;
	b=L2rii6RUsNO/XWvc4HoBpRBYQ+tsCFd+vhA3NbJEFkRfNBb600DwVT+Nbn0TaQAPXxhS
	 GPBLae6Nwn7oPIhdfbAEZkhoi4poh/wwGpUrRgXiXKkvXN3wHvO0wMj54qAg/5YQl76qT
	 Bwvk5uqVbWA2eYGn93eWncGDoF6ANAM0Dx+JqSMHempSE83Lw9ug3fPyP2/LRwsBQ9gJF
	 MGcWFZjSb69W49yXvG3dYiQYeaPDHVG/Xp+KEzjDvjL8f3s62Pw1mKvBV4joqqfGMIsJO
	 acfGpThnqKHum/yy8bPul1PAnqsTrqULLd3s4WwBJ1oQBxWdIu2AgNd4aqsK0uXZOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LIIRRRRG;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42A0606A31F;
	Mon, 28 Dec 2026 16:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C42A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LIIRRRRG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=pi
	dC9ElV9GZyAZZvdmhmFshpRe1/7jOeCqzuW5oQLz4=; b=LIIRRRRGAx4Hmxrfh2
	oBPJCuG1w2dO+9UNqiRRXLbTcExRNIqTGrZyDZY3Nj45e/umI8+ukJ7JkxmyVMqP
	7Pn4l4hgT7bEri8ZVIQhpg3+hIkvN7bu935LQBAOEtFRqLH86tbtrPShqIMFa32m
	cyjmihEG1wTAh1hA90xLanZs4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3P6M1ijJr+MQMOg--.7661S2;
	Tue, 29 Dec 2026 00:11:34 +0800 (CST)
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
Subject: [PATCH v2 2/3] drm/msm/dpu: count the pending frame before kicking it off
Date: Tue, 29 Dec 2026 00:11:31 +0800
Message-ID: <20261228161131.24558-1-riverzhou2000@163.com>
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
X-CM-TRANSID:PygvCgD3P6M1ijJr+MQMOg--.7661S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF1DGw47ZFWkuF17tFW5KFg_yoW8CF4DpF
	W2qFn8JryUXr1SyasxJFn5AF15GwsYgFZrKrZ0k345Zas7Zw4jkrsIyF9xWryUZry7Aw43
	Wan7Crn09a40va7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j5WrXUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xYXG2syijYSxQAA3D

If the frame-done event is handled before frame_pending is incremented,
dpu_crtc_frame_event_work() sees frame_pending==0 and ignores it.  The
following increment is never matched, leaving frame_pending stuck at 1 and
dpu_crtc_disable() timing out after 60ms.  Increment before the kickoff
and undo it if the clone-mode kickoff fails.
Signed-off-by: River Zhou <riverzhou2000@163.com>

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

