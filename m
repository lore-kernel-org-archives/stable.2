Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788949;
	b=Hh/In7veFuYcRKRsnVG/wuhI1TPrSE5+CSmEZt3md8XtBGvCm+TaVouG+x3IgR0Egs8i
	 0pyEQvKg8RQrz7cU0NS9zVR91ljubmRlTvgiBXvFs9lA2xkio09D6cwVSZMAb4/UE7ul4
	 LpqItyjsRPmaBiZ5n4yFtUcd55OUE3bxlchtgA1Tm8M9RAhBgWIPS0s5cB4YfCLf7EP+P
	 uGsLxPA7ejUdGd4emU2AmBaeSPnqsf+iW2SnjwNdLljdX981IwQpx0lx5vTpF3dRgpKmF
	 eSrl1AJGiNxs/Xoi5zJj4peozUyEFmUCucuKYox0VTcxVFh5ZUEipIagYrdh6nfg3zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+IIdASkiAYdeOmzZ3CRk5+RioheqykDwbtsBg8fnJkk=;
	b=M3YJoxPF2krrp2bBC8AwTPYKzSzSvSe5ceKd811UMUZFpVdx5SctzCECnZa5ezpFSL3d
	 uuWrCGlJe6uNGmJyCA3Xwi+w0BhczGAcf1dnbKP08zYLWhGiPRyIGc9WiZdx8BZ9truma
	 6KvUF7BwHxdzxBlN3WXTXmumRpvH7mvfiWVz1fVEzY9uBVToAqFPOCUrPCaq7tkCtWq4o
	 yZDQNxEIq63NqcT6T2NQZiZG5YLTlJTDNjM2n/413VklLxbaK3qfpVjQ7VBhZBXk//Ep8
	 NoQYWIpXpPrkASdhxv0fP6DIAkxx8EZn3lOCMdUdpuyZYUVv3XpY8U692A2oVoim1TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u7014q3B;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590C1606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 04:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 590C1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u7014q3B
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so930919a91.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 20:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796788949; x=1797393749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+IIdASkiAYdeOmzZ3CRk5+RioheqykDwbtsBg8fnJkk=;
        b=u7014q3BocfaqsOag06lmDkcMTB61KkB1gPmqj6eD4W1o7Zt2wNUDF60GifdvCdoux
         HfWKd/XS6j5lLNIllK+EjaTXipSLMVCYN3B8fxoJEldiLDgYYd3N+xYh0rujau2oV0A+
         SJpyIgjpCJ1ksdSjcdcTKfFtoUqDCAoUhDk6wqZIDEP2gCr93++uaTTp3gy0jvX2/MxX
         j5iFrM2Bc8qAzbog10fnrkv4yPZV7abHPPh98ngfcQHm3okQBEH3Wo+pZd936fr4oxB1
         7e9coXw+XvfZv09kxORBpK5/pneJdFaRAKFw1hL0vlkJvaqhEj1nLv8shkBhF+hWqHgP
         xVlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788949; x=1797393749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+IIdASkiAYdeOmzZ3CRk5+RioheqykDwbtsBg8fnJkk=;
        b=vsHpYHFXyrYQQRmE2FXTuq4+mBnxEXl6L4pnvAiq9rChOyKrXEL7+HMMpSlGfy/fxs
         m4mh4EM1kpdaHItDCGCF72GeNsAvqu6FJNoJGkOyFrGFRpeK0XgLa9v74prcVG+DSwY5
         UDO4h88Wz3tcVph9c6hW+Topha4b2J4Qv1pGRBnTCpquWWktXiIgJYoXsxe3X+jH/2Er
         POPf9eWIcGYqjf+G9kKHdHfAu3zOHuLYcx5hgAE3JSKJnkh2jSDZfCsiPeGkw6qffMHb
         ZRQTfT2dBa++flGl86/gApfKkUImUzh+kCWS3dNXTSb14P3RhZhLxLaFYgGhm/jqxW4x
         e+qg==
X-Forwarded-Encrypted: i=1; AL+hErGPU09gsTZY2d2gd1qv90vMDKPmGmPOhUzf+QRGIzJ6N+V7Zvxqy+Bkvb69Ot4D/Fi26QjQj2s=@vger.kernel.org
X-Gm-Message-State: AB4q+uErWymqHyCWCyZmh3UwdH43J64lZAjTk1iU0t6zxDE6V46UNZrj
	P0km2E6NBlVVDa4FrszCyUvOTP26jImFjBt3/ka9YpE5K3NtqePo1enz
X-Gm-Gg: AZFdTZd31BpG/Jjk90HPrDUGkqu0ypCUkMDvI57pErbGhm0DIqNp9gMPn0BPjAVFc4c
	a+q63qqZhzraOFLFx7KuzXJnW+vEfjBushMJJwy6wyRSo2Lw8vfTzSb+UI44XnnQ8xOpxdI/ZGD
	Z3dKKzBcOZlU6bi3qhsoIORgtqeP+KQ33RbFYVK5isiTPu3kkUzH6VNXh/PJu1f6orEoylUkpKK
	6bR31LE9GreN3e75wGRTkg7/LHseUdSIc3QWOA7L8wOjTBkomm/EngAnbxvUVtMV7d9J0Y2R9+B
	cduZVFkHVB9c2+P23iCwuX7DjcoyVu7t+w1dc4tT9H9EZOHw4WCSAvs4RHJluUUssWg5aYqzzKj
	WIAjkoJXFNbyZGSgzC70Cf84/BrecXAru59qob9OE2O/+UharaeFO2QAdZMF8KdyNAR8yVi/X75
	AoonHPRaOamRZjP4rFUAsM5PxrrtKhT2H8y6k1EZpkg6WiAHlWMr409UxS8MmExKj4xmE0t/l8y
	78KeETi4EwQCXLvKI9WR13Br93Kxzm2BlSs7S1j7n/OTttbYPOp8Wh4NhX+KrLx5i7VpnH1xxD2
	t78ZHCji/xy1equL03I2ZlXzV9xzxmvstdvk7YBNxD+wyRlp6HoBh4UoMdeiz1mO1UHdkYiqdqw
	VaAsUThPlTybKqe2Ly0w+bLK+41GcWDBID8pdvT+weu6gNUo494yzEty0sdJueDivyzxpKYE9kc
	OrHQ==
X-Received: by 2002:a17:90b:5863:b0:3b1:bd6d:fcc2 with SMTP id 98e67ed59e1d1-3b86f3a7f0fmr1182013a91.40.1796788948623;
        Tue, 08 Dec 2026 20:02:28 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cd9fedsm78063a91.16.2026.12.08.20.02.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:02:28 -0800 (PST)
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
Subject: [PATCH 2/2] drm/amdgpu: restore the HD audio function after the S3 suspend abort reset
Date: Tue,  8 Dec 2026 20:01:58 -0800
Message-ID: <20261209040158.12894-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209040158.12894-1-rosenp@gmail.com>
References: <20261209040158.12894-1-rosenp@gmail.com>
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

The device link from the audio function to the GPU makes its driver
resume after ours, so restore its saved state after the reset.

Fixes: 38e8ca3e4b6d ("amdgpu/soc15: enable asic reset for dGPU in case of suspend abort")
Cc: stable@vger.kernel.org # 6.15+
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/soc15.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amdgpu/soc15.c
index 297cda6fc998..c64570a29b11 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc15.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
@@ -1313,6 +1313,25 @@ static int soc15_common_suspend(struct amdgpu_ip_block *ip_block)
 	return soc15_common_hw_fini(ip_block);
 }
 
+/*
+ * The ASIC reset also resets the HD audio function, after the PCI core
+ * restored its config space for this resume. Its driver resumes after
+ * ours because of the device link to the GPU, so put the state back
+ * before it does.
+ */
+static void soc15_restore_audio_state(struct amdgpu_device *adev)
+{
+	struct pci_dev *pdev = adev->pdev;
+	struct pci_dev *audio;
+
+	audio = pci_get_slot(pdev->bus, PCI_DEVFN(PCI_SLOT(pdev->devfn), 1));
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
@@ -1324,6 +1343,7 @@ static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
 		if (r) {
 			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);
 		} else {
+			soc15_restore_audio_state(adev);
 			/*
 			 * amdgpu_device_resume() decided whether to post the
 			 * card before this reset, and the card had kept power,
-- 
2.56.1

