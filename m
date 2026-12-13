Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142191;
	b=h4WDREoh4j4f/I29yKpMCBn1DuqD+aSAqCWSH6iqS8mbZUw7rolzgKcQRTmIFPGyuUYS
	 Qd7u5PlLyU247TVbdkCGkkBFlczVveKpJxcHs6iFt7SRQgbB7lrY+luyAk0VTvNJISx6z
	 gNZFt67rgQpmPfXsf9ZoKFpOc3Ul4SQR/hm/VdKZt9KlZS6ReExJtiApkumGfCTfzruRw
	 JJLJew9F2/lExM5kffvmE+xXNxvFxlyTFmU82t5cVvStYXAcxk42/zd7J03IWv7fqtIL3
	 XW9shTbtIJ9dnaiEHenoShLvWY6U9SEal0RkaZYp5ywPFJcGrgAxHs04RHRxH4p7Nmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X2K3iVacX9Iu3U/SHv3HcfGCxqZk3W2b/91gQgCNVtM=;
	b=yZYIUAY418A5worHd/1byORFyq4aAiuKcEB3JnDcXim7VYYKaizUA2+nRpdwSlZutY0O
	 Vo/bCJ/EtfdZbFUKkiZJwK99l4wkuiLJfkYGodD5Ez6+XD2vZW/Aq+1pA0PLwHpqDMvsI
	 YB3nvyGDmkSHPNamsbzGzOES22KeuFJyCosCL90Pj1pw1ktjhsYlijdBRSfK81RGljVXz
	 YF55ls4/gncEO0voe7QiNjgu7EMxp518XhAJH6Y/NjSuSksjGXbrrfN4UrmCSsGAapa2Y
	 7/vb2tpnkx1l9WKjZzx35yWkgcKlOzgnROY4AktAz6qYiNs4fs95BJ1D/+tSQvbUz2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9xDnfql;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E641606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 06:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E641606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9xDnfql
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38692f62b22so3603221eec.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 22:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142190; x=1797746990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X2K3iVacX9Iu3U/SHv3HcfGCxqZk3W2b/91gQgCNVtM=;
        b=s9xDnfqltYGzSgp0ZwJwDWkL0BIYMNSQyStcWVD4JYUJ+ggfS90fl55yd8nd+oedRl
         weNiPGdDJxvmot7mTcn0AuZWN+9T9w/3mHo7iYBQqE2hz/S4Z0zZdk2cfyM2v43ZsEq/
         LXv3rKrS8ZRaxrnaRCpzBZ6bmLWxTVxWDXYSqHkAz/6YC6ByrghY/p9RDbAOPGbtveQc
         dJRqRFUbPbhutChHMLkYeX6dZ72Y9T5rRLQTzjeEKbhfgob7An9PcRvdD32wFEYAOmHT
         /CNGEhLfJD/gBc6o7fab587FG+WpmfaQsjcj2eBtKzyDCLshs+4Ji3KPn9TquaPt+LBc
         Cgew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142190; x=1797746990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X2K3iVacX9Iu3U/SHv3HcfGCxqZk3W2b/91gQgCNVtM=;
        b=sv9rYaHE3fcU19z64grFzgDs83skFzfOUvrWIZ5Me0ZVPqWxyZIqarwvvYg4+VvjZu
         EzcEJgem4V9iVgsglIPVGwSjGVB1qfwQDaH/QbX92o8DXHnVF+HWvbASeE6Ip270v1JY
         zXtK+s+5Sfal7YeSW3qs9Q29J81Xfmi6raKq1pm309rAxwQLJFN8s7L1J4Da/CsSc2dt
         ULYWTizihDVhA0lfolIixy4B84v2cTMgS4cUi8eV2Xrd0NXn41s9Rk7oZYy33W/yEt2y
         bMWcCVFzpAz2lgA+odjm+5Exq5tjOawC/hx7ursYI2DDXpOOkksOSVvsFADHP9n5Uoun
         vc9g==
X-Forwarded-Encrypted: i=1; AL+hErEkmMtkJGXd3uJjcy7CDP+5QUkX/r8ykk3EE6ArGCbUsY5UbRyVDW4dyaldugWbET/1/uMt6VI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTqQs+uYHQseXqpp+8kbZOEyld8yI71lt8DehToU3rqJ91WIDG
	bRiQ9RHHozVnbGqvW5ThquIx92zfLw3+pB1ZoPTU0o2hwVAIsjCN6kQe
X-Gm-Gg: AZFdTZfU5vFbSiBGeBiCR1WCNjlJq87DJ7l6q81uakMUu4vwBVIJHVP486ywBGu5tIi
	KvrL0BX/aoAA6LeszLVZZFXfk+XN23BxLxBEwierATgXfNi/mrWoI6uzvtKDFmIwiPzNQdNxNiZ
	1MTv8g/UhYwCwnKVi8q5lPxTKKJKjbBYaglD3ZVkDwmywo8uBndGJXZijK6i5tqPm4xjSFgAjf2
	CRn+QByD03y8S2XgerYzUPONEEi2o2iNfybZRoaWgk5FEshQ3EcOqYBT1Ih3vFhOxgMgPkaA0mD
	SDxigGFv+m5wiYXBsXzmI45s979bvhxOHRhDOI4imlbV2RQyVJ8X4Kaj49XdrDF3nJnIfw0ua9F
	R8LJgBkd6IArkv46HjLC+tUhvAeF6OiyoDVl4eIWO7nat2XE3uszEjOrDZZ15p2NxxcZqohNxR2
	n3AUW1tw8HrnAxURi+AnOFILquT18c2odwOlg53k1DFty0ZEbnN0tYH/i+mOrGk3XLrfWjzJUx6
	8wAwBcUF6NbQKTTZD5vzxLloAqztuoZWShU3s+HmeqJoNKOXojkd2U0mLJ0Mv+zf3joz96gz64e
	hIHOg9KYEltvlawRd+5DlCA2nnIMwllPSyBsRqAQD/J8RT05Gk0uuswH7CsPNh1vfpVuBsyxuNt
	PpAnaCjtqT0KvWtLPvg7jL/0tNeAeiXlOeyTQoxLutYnbTcP6mLKB3JTPRwF7FWO14M777WxFbU
	VmoRVS8Prpp9hKTjmenHkUcfHee0xWWKiCIDjJFzwo6a2xamTCM6CVaO/DPw4=
X-Received: by 2002:a05:7300:6d08:b0:386:688:7f25 with SMTP id 5a478bee46e88-389f634421cmr4377784eec.18.1797142190409;
        Sat, 12 Dec 2026 22:09:50 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm17088374eec.7.2026.12.12.22.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:09:49 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Jiang Liu <gerry@linux.alibaba.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] drm/amdgpu: restore the HD audio function after the S3 suspend abort reset
Date: Sat, 12 Dec 2026 22:09:44 -0800
Message-ID: <20261213060944.3251741-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060944.3251741-1-rosenp@gmail.com>
References: <20261213060944.3251741-1-rosenp@gmail.com>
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

On an aborted S3 suspend, soc15_common_resume() resets the ASIC after
the PCI core has restored the config space of the GPU's HD audio
function. The reset clears it again: on a Radeon VII the function comes
back with its command register and BAR0 at zero, every register read
returns all ones and HDMI/DP audio stays dead until a reboot:

  snd_hda_intel 0000:0b:00.1: CORB reset timeout#2, CORBRP = 65535

Save the live config space of the audio function before a full reset
and restore it afterwards. The saved state of the PCI core cannot be
used: when the suspend is aborted before the noirq phase it was never
saved, and may still be the one from enumeration, before the driver
enabled the device. The device link from quirk_gpu_hda() makes the
audio driver resume after ours. Only touch function 1 when it is the
HD audio function of a display function 0.

A runtime-suspended audio function may skip its system resume
(direct-complete), and its runtime PM is enabled again while ours runs.
Keep runtime PM off it across the reset, so that it cannot be resumed
under the reset. If it was runtime suspended, the reset left it in D0
while the PCI core still records D3hot: save its state again after the
restore and request a runtime resume, as pci_pm_complete() does for a
suspended device that the firmware reset, so that its driver sets it
up again and it can suspend for real.

Fixes: 38e8ca3e4b6d ("amdgpu/soc15: enable asic reset for dGPU in case of suspend abort")
Cc: stable@vger.kernel.org # 6.15+
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/soc15.c | 63 ++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amdgpu/soc15.c
index ddd0e9b424f1..d5688121cdc0 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc15.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
@@ -24,6 +24,7 @@
 #include <linux/slab.h>
 #include <linux/module.h>
 #include <linux/pci.h>
+#include <linux/pm_runtime.h>
 
 #include <drm/amdgpu_drm.h>
 
@@ -1332,16 +1333,78 @@ static bool soc15_reset_needs_post(struct amdgpu_device *adev)
 	}
 }
 
+/*
+ * A full reset also resets the HD audio function of the GPU, after the PCI
+ * core restored its config space for this resume. Save the live state of
+ * the function before the reset, so that it can be put back afterwards.
+ * The device link from quirk_gpu_hda() makes its driver resume after ours,
+ * but a runtime-suspended function may skip its system resume and be
+ * runtime resumed at any time. Keep runtime PM off it across the reset. A
+ * pending resume request is dropped rather than run before the reset, and
+ * soc15_restore_audio_state() requests it again.
+ */
+static struct pci_dev *soc15_save_audio_state(struct amdgpu_device *adev,
+					      bool *suspended)
+{
+	struct pci_dev *pdev = adev->pdev;
+	struct pci_dev *audio;
+
+	if (PCI_FUNC(pdev->devfn) != 0 ||
+	    (pdev->class >> 16) != PCI_BASE_CLASS_DISPLAY)
+		return NULL;
+
+	audio = pci_get_slot(pdev->bus, PCI_DEVFN(PCI_SLOT(pdev->devfn), 1));
+	if (!audio)
+		return NULL;
+
+	if ((audio->class >> 8) != PCI_CLASS_MULTIMEDIA_HD_AUDIO) {
+		pci_dev_put(audio);
+		return NULL;
+	}
+
+	__pm_runtime_disable(&audio->dev, false);
+	*suspended = pm_runtime_status_suspended(&audio->dev);
+	pci_save_state(audio);
+	return audio;
+}
+
+static void soc15_restore_audio_state(struct pci_dev *audio, bool suspended)
+{
+	if (!audio)
+		return;
+
+	pci_restore_state(audio);
+	if (suspended) {
+		/*
+		 * The reset left the function in D0, while the PCI core still
+		 * has the power state it was runtime suspended in. Keep a
+		 * saved state for its runtime resume, and resume it so that
+		 * its driver sets it up again, as pci_pm_complete() does for
+		 * a suspended device that the firmware reset.
+		 */
+		pci_save_state(audio);
+	}
+	pm_runtime_enable(&audio->dev);
+	if (suspended)
+		pm_request_resume(&audio->dev);
+	pci_dev_put(audio);
+}
+
 static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
+	struct pci_dev *audio = NULL;
+	bool audio_suspended = false;
 	bool need_post;
 	int r;
 
 	if (soc15_need_reset_on_resume(adev)) {
 		dev_info(adev->dev, "S3 suspend abort case, let's reset ASIC.\n");
 		need_post = soc15_reset_needs_post(adev);
+		if (need_post)
+			audio = soc15_save_audio_state(adev, &audio_suspended);
 		r = soc15_asic_reset(adev);
+		soc15_restore_audio_state(audio, audio_suspended);
 		if (r) {
 			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);
 		} else if (need_post) {
-- 
2.56.1

