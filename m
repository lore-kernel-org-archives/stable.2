Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876838;
	b=bLy1y5y+3Vh5+hevCM93Co3oRYg2Qh3deLIWeMsLTPhvwxWeeSuGuME1KrXDOMa3xvvc
	 7hdtHB16qYVX6+jUh4A61AouwBRJ6pnw1ilpOgFljcL7OhW9hOwCBbljA9+9M3vLDavQ1
	 xSaZhSqVisuXQT0CgLqSVYJJR+Rq6PI2YaVtDFJ3d7JrMqOsU3HVSovRy5x+pNFdOpTsg
	 63AosuLJNh+9VPvbpZ2KgkO2V0s0aAH9WXqKSRsujJ8pFpfyyCEFZkBYgFw/toggkohqK
	 iPpK6gClUQiY52wAJRcwZzmPd3oh3Ls4WtlbNjY9kyqnIF5FnjRIgApIjnuteszk0eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CAcUzYvOuqkQC1cyrvVP43pW7hxIzAqK4ZHceutO8fM=;
	b=MkckslFfeznhIBKuz5hz/VPpngD0LjPAOF3ziBPJRRt1K8TIpDY6I3lV1qITUui5I48C
	 yrj/e2mN8Zwvo9UPhQ3A9U3xhuHfiSP6Ynrfpdlql99MxITltVoUSAY86cKkAWtFWeSrq
	 UcBlZwGNvx2XfF+Ru/nuFddijjldao6N6Ts5RAAaUuvWoDyJ1NatXLtY7G96xj8wVeURG
	 ymC+NtJIfuPSc6lLAIEzM1hAGhbFpPGU3IEhjR9hB1PErB7PgUcBOySbHW4fb7CJ567YX
	 jhZigDdgtRziNU567s5nwZujgau6mUG5gpvOF76CyGy44GPpn8ImUgcJtiKBcxQJeSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLEfpnHS;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4982D606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4982D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLEfpnHS
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3282db206d3so547143eec.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 20:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796876837; x=1797481637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CAcUzYvOuqkQC1cyrvVP43pW7hxIzAqK4ZHceutO8fM=;
        b=gLEfpnHSIJYpHjQ1+vQaZhRVKOi/w08bEJuJWwtc7rD6PmSfFVVJNJwG3FGTO1/EyJ
         Dnt4vJxqfTjzm+IPuIGB48BkrY9VDKIKbFraGlMk38uK0hkVHtv67xlsmHOy1rB7WTSE
         M65oe84ETaRQhCQ3losfapLq6LFBS8pZcWutwtwmUZV4oBJ0lcKokFWP/Rmr4b6AeV40
         X3ST1u2+i1PmW5HmRysjIqqAX6dSeJ+n2BerNUGKPEuvNd9XHJPAOyxLqCaX3hJq57PY
         xOtD5jxwQPk0+HP/1nZmxLr6EDJumsL7IwoiEKBqO1dwu9RNOuv49qN90msqeZnRc2bD
         7ldA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876837; x=1797481637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CAcUzYvOuqkQC1cyrvVP43pW7hxIzAqK4ZHceutO8fM=;
        b=ltdYp6yfikz7+R8N7RKXC9IpLm9oIBX3lLtGfe40crHijhTPR/HMR4jllC4GXe7LbP
         4GnNCWxHAU6UyExW3W6S9n71gLKATQ8WGA9ihF//AeuqZr4qTAb7R5ULm7XZ8KqRe+Zq
         BgpAYqbEpoQTG5nXjDHGLRRQzWWCJS59U+45682eXt94Q6sezrY2Nr59DEvtF09GXh7m
         12Dddo7b/0Wd/UXMvu6rosS2rTJUPIgEN9P+HN0wVPfOSKIFsLMXU1pgAK7xJmJ0ZZ4r
         ZpSEKzo8dMHqEmNQOqi1fr8XtiayzclxDP4vc9yO6PXouoRcgMaP5kRTHPUN8lCawnU+
         b9UA==
X-Forwarded-Encrypted: i=1; AL+hErEmF+laKMQtyTvh0LqmLGA43c6hTfhG25NQL65uXgEEI0vMQ5/b4md+aS6/eVcg+vpUOiLm06Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9AyZaofH6x2FVZMgXuVnB2OCNe/aKieQ+vAK8hMXlqm1lp1/Z
	vFCYdRwCnU0c+TnPkuvG9gyhK9xwVpV+8PuXmP1qLnj06Yb5Fns/QkQ4
X-Gm-Gg: AZFdTZdiW5kb9CQQRVr5cYfBBV/cFxca9Lpbqfy3nZFxChssGZW8GqdZBphQwKnpYLO
	V+c+PmYVTY/0qwu4ngs+tJPwL2EO9davPRhNrHaDGMULyRNyehuP+23wCOycvU7E5x+Lucrc5XO
	47B036A2VzqP3q2ldXSbSS0KG+c/SaxMEHkh5EFG0v5I+BNlt/ju2XwEgxYf3N8JRs1KBH5khYG
	42H8JApKKBJSqT/qTm7LVmHn10obI+6SwnH0D+rMghtML6pGMIdKnwbc4tKliNyfVGU76bzc8ZG
	CAgOrwjxBXl0gXQcBK0eDU/q9oTT9n5h/vkSPFoXvD12T5H8Hulm/D2KKfmXtLod7OPw1js3XOF
	3dqGCKts10JVyiOb9uxEjdVDDF566yDxtnEymBmWtAkqZUrzPSg1qDDefdFLEPsS7PCRjM1RhQk
	4HSRKQFW++YBiZUe5jQKj5wkME7ZAWkap35/CQtxvpB3iI9JoIPUiIK0fMVRlS2885xU5v5lnMQ
	nBIWmOGUZMNmXgq8ctyo1WroyfrvUqQnBUFV7r5bzGOFDu+Gmk69zPwkuiBYCDinrAEqM5M/fEa
	2B5OUFfsOS37vNb7tmCJVedD09RPzmX8QW+5q/HcwJKDzxIjwsC6KmT66/uwICXvNLf5cEPJN5a
	2+BIMONZt/t/IqHnnTx4z/mijQq4q4OFugIWLzUY63qHYBBG4aej/SMKO2deQ5pUZuGY6bH1ozO
	TrrtU=
X-Received: by 2002:a05:693c:415a:20b0:386:a0cc:b97d with SMTP id 5a478bee46e88-389bc2085famr5009049eec.4.1796876837207;
        Wed, 09 Dec 2026 20:27:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm13015162eec.0.2026.12.09.20.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:27:16 -0800 (PST)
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
Subject: [PATCH v2 2/2] drm/amdgpu: restore the HD audio function after the S3 suspend abort reset
Date: Wed,  9 Dec 2026 20:27:09 -0800
Message-ID: <20261210042709.270006-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210042709.270006-1-rosenp@gmail.com>
References: <20261210042709.270006-1-rosenp@gmail.com>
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
HD audio function of a display function 0, and leave it alone when it
is runtime suspended: then it may skip its system resume, and its
runtime resume restores its own state.

Fixes: 38e8ca3e4b6d ("amdgpu/soc15: enable asic reset for dGPU in case of suspend abort")
Cc: stable@vger.kernel.org # 6.15+
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/soc15.c | 46 ++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amdgpu/soc15.c
index f1916a15a3c9..0cdfa1846e6f 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc15.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
@@ -24,6 +24,7 @@
 #include <linux/slab.h>
 #include <linux/module.h>
 #include <linux/pci.h>
+#include <linux/pm_runtime.h>
 
 #include <drm/amdgpu_drm.h>
 
@@ -1332,16 +1333,61 @@ static bool soc15_reset_needs_post(struct amdgpu_device *adev)
 	}
 }
 
+/*
+ * A full reset also resets the HD audio function of the GPU, after the PCI
+ * core restored its config space for this resume. Save the live state of
+ * the function before the reset, so that it can be put back afterwards.
+ * The device link from quirk_gpu_hda() makes its driver resume after ours.
+ * A runtime-suspended function is left alone: it may skip its system
+ * resume, and its runtime resume restores the state saved when it
+ * suspended.
+ */
+static struct pci_dev *soc15_save_audio_state(struct amdgpu_device *adev)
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
+	if ((audio->class >> 8) != PCI_CLASS_MULTIMEDIA_HD_AUDIO ||
+	    pm_runtime_status_suspended(&audio->dev)) {
+		pci_dev_put(audio);
+		return NULL;
+	}
+
+	pci_save_state(audio);
+	return audio;
+}
+
+static void soc15_restore_audio_state(struct pci_dev *audio)
+{
+	if (!audio)
+		return;
+
+	pci_restore_state(audio);
+	pci_dev_put(audio);
+}
+
 static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
+	struct pci_dev *audio = NULL;
 	bool need_post;
 	int r;
 
 	if (soc15_need_reset_on_resume(adev)) {
 		dev_info(adev->dev, "S3 suspend abort case, let's reset ASIC.\n");
 		need_post = soc15_reset_needs_post(adev);
+		if (need_post)
+			audio = soc15_save_audio_state(adev);
 		r = soc15_asic_reset(adev);
+		soc15_restore_audio_state(audio);
 		if (r) {
 			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);
 		} else if (need_post) {
-- 
2.56.1

