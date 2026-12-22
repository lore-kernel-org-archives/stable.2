Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945402;
	b=f4JpXhdWcWJyQxtjl12NrOZsO3vLCvMa5k7KOnIY1ygXoRpIGF+iExbg150jkmSuzy/4
	 3YSXFnAaSkh6ZWmLtWtgNEAxJ6d8Ov19YiH3vhSofSrILzo+HKEYcD7KhGtxJQL9YPkBb
	 kCJpD5xLOYO/OYOSAB5u4TLRb0zRdetHBQF6v/zYwoUxFgF22C+HJK6jVTlG1nzYcpq0B
	 cq+Fgmy/aVbbepu9qKlARQdyVkAWBypy4S4rU+8YZNYtBwL3RiWhnNIdFla5/12hvp/sT
	 x6yfQmnRxrkCidzzneh1XKdvRYcGLPyQ0t4nKEPRnq7FkqU8o5FJJh661tELXhlVJsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/lWOnFg0Ifou0k3tQsjxJSqGZ47svGwjRN36pqLM89A=;
	b=5TbumZosdTVxf4+H0z4R5YeJzZByd9DjRky1ZFq8YwsboqJrii7uKH6PwOMTH3vuVmWh
	 RUCQeJIK9H9/3ZdWOf2g2IgDawb4QU6LR5u45aOnh+CEPZNdlhFgvHo2JBnJXkyVyG3oF
	 qqKHmZjLyMVW/0HZRiWacM/XJ5hfauSO+JCTVAmVy0WRz9nrj1Djj3zbV60/+qvs9YG2M
	 B3bKdfmNa+Z9vAqDOTV0TVxHBPWNI/4HkaPTbxUTdBTSEFFRPvAk04FkrKk9iTy6NpDHh
	 41Q1Ss+FCMj9t3p0+KXUv/E1xPROSooo1ftHw/CCyUzERpCEaR8ccYE8cXclThLo5wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6eNLo1o;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4DC606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA4DC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6eNLo1o
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f71330bc20so7400235ad.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 05:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945401; x=1798550201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/lWOnFg0Ifou0k3tQsjxJSqGZ47svGwjRN36pqLM89A=;
        b=h6eNLo1o1hSYzPYHDlAlavfT1ue/tGgz47RJCBn1wBCsrhwJQGjtq86nfnyypMd93L
         TGotMPmwKtcq4aFrJRmVqzk+DbxzFSXilq8ihb1uWM+xfNKyhdZhP1SpBvnF+aLeD/1b
         eIkkQwqm3E6iYOPGtshwturL+1jHKZWo8kIpSgL2mJ0H2ngH3A2nN35Io4/Xmg4mNF0w
         SNOE8+8cJN9G812wWwJBWTVTxSFXfVYY9pqNJPB5SYLMBTJecdJ/11dWvF1Bi5jwv+Q3
         1CE+Cjb5R9PBHA6+Nhz5KMtJwPGLZq0HjAkwFHDjK77H2k22CnU7hhmPJl3yF6Kr1ob3
         NyAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945401; x=1798550201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/lWOnFg0Ifou0k3tQsjxJSqGZ47svGwjRN36pqLM89A=;
        b=InTqfVeX7bfqdJeBiHkmURECATpOEskadvisB8Y8gynguBxCGl4LtoT37yZONQ1xBQ
         J7E2ozyuzu7bL/GFk/GgYraJio2opMquQm7cqVqE7SzMy/6Q6xNdUmujclr0aV3YtW7/
         5l1xHNU64k8GQnUZjr2n7g3wLFDPmzODqnzoVS8iuz9ag3eZuzGfMqGa9amJkOXah5Nv
         vlwkDbu0HnoQkhNB0E2W4aIiFo2TcCuN5Ww+HTxS0nplO8IIGWQ0kDj/W0vUePKBLw3L
         cV3Mqftbg6ZVHldloS0OyOgpVQqDszvQpFHbIulJiz27HJymMLQ6PO92V6aJ0WtktuNg
         hz4Q==
X-Forwarded-Encrypted: i=1; AL+hErGW5R/BeBYjGGcg77dh0EhhChu4Wlcj+3Evt5kAxKVs/XMXdJ3ErjaKI6K42ugucbHKpD8331c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUVKQa5XMSJQo89rQFb2iyPG3g/EIEHDDmHBv4d/qQNRlUnBAC
	gjvknKjS3FL19DhEeCOr3wmqtq5BGjYV6q5TJDJQN2ER/YqNf1B1MNQ=
X-Gm-Gg: AZFdTZcPRlSCo+bVKhrqA1v5BoKEw2M5osM97fVZtW27eJZaKTAiOm3I2hsUuWkw97g
	s29ItWOoDineEEU9GHcwydwyysrc+TID8uFqkjqzEa3dcjrRfoQF7t7+XW+Cb9Kt/8+UiAbmMIe
	wslssIJE8G+w1Bb1rXvad2Y92NtiIds1CrBBFAhzsx3jOeXytAFND9r//cz2b97/wuMcaOg6UM1
	qN43i8iYXLdzOXgm+DbuBq4TorsV0sSOrZPHo1uSp2HhvIjVxG3s9ImicfrAzwmQGJiCH2cr51q
	/k4yTqBSjDXocHRrrJJlQCVPewyzc3pjFgVMft+mmnnqrTG84TdFDbbFZlonkX6r7x9pA0l6izy
	AcuF3yEgU73f6k47/PzMmNPTdhI/CEY4y84AobUNo7yMkD/QMMyjws+Dl5qVq1m1Z2VCvEATih6
	a801shifJw7a5XAuOIShvnc8VCXQ5YLKDjEl65nfbJFLwu21km1wVXSwTbuc5oqddKy8YEUyqNN
	go1J1TNzC+Dm5X/S4u9f+vgXhOJGpYvpQPuDKaqdtrwVD+meChxDNzzrhPvIbg0wQtNgzD0BVQ6
	TveDydr0TFhfCBFkb613HqgYA/Xs3OTLTCAaLdPsQI7jHVEv5ifHXpRwUyLGbuF2f3kjTwNWxIX
	nQRKLxdkz68py0Q==
X-Received: by 2002:a17:902:cf42:b0:2f7:2723:667d with SMTP id d9443c01a7336-2f77237525cmr17093515ad.38.1797945400913;
        Tue, 22 Dec 2026 05:16:40 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51a6e5sm70197225ad.55.2026.12.22.05.16.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:16:40 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	sound-open-firmware@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: SOF: Intel: hda: Remove devices on SoundWire startup failure
Date: Tue, 22 Dec 2026 21:16:33 +0800
Message-ID: <rc-300c-20261202-vc-329-30c4eb035f82@gmail.com>
X-Mailer: git-send-email 2.50.1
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

On ACE2+ platforms, hda_dsp_probe() calls hda_sdw_startup() after
hda_init_caps() has created the SoundWire link devices, registered the
HDA codec devices and allocated the multi-link list. When
hda_sdw_startup() fails, for instance because the BIOS reports more
SoundWire masters than the hardware has, the error path removes none
of them, and the SOF core does not call snd_sof_remove() after a failed
snd_sof_probe(). The devices and the list are leaked, and
snd_hdac_bus_exit() and snd_hdac_ext_bus_exit() warn about the
leftover codecs and multi-link entries. The codec devices also keep
pointing into the bus that is freed when the PCI device is unbound, so
if root then unbinds a codec, hda_codec_driver_remove() reads freed
memory.

Remove the codec and SoundWire devices before the rest of the unwind,
in the same order as hda_dsp_remove(), and free the multi-link list
after the IRQ has been released, as hda_dsp_remove() does.
hda_bus_ml_free() does nothing when the list is empty; it now also
frees the list when hda_init_caps() fails.

Fixes: 67bde2e8c0e4 ("ASoC: SOF: Intel: start SoundWire links earlier for LNL+ devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_SND_SOC_SOF_LUNARLAKE=m, CONFIG_SND_SOC_SOF_HDA_LINK=y, CONFIG_SND_SOC_SOF_HDA_AUDIO_CODEC=y, CONFIG_SND_SOC_SOF_INTEL_SOUNDWIRE=m (object only, no new warnings).
Not runtime-tested.
Trigger: an ACE2+ (Lunar Lake or later) BIOS whose DSDT reports more SoundWire masters than the hardware has, with only links that exist in hardware enabled (if an extra link is enabled, probe already fails in hda_init_caps() and only the multi-link list leaks); the BIOS controls this, and only root can then unbind the PCI device and a codec to reach the freed bus.
Found by our LLM-integrated static analysis tool under development.

 sound/soc/sof/intel/hda.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/sound/soc/sof/intel/hda.c b/sound/soc/sof/intel/hda.c
index 9fc95806697e..8f00bd0fce43 100644
--- a/sound/soc/sof/intel/hda.c
+++ b/sound/soc/sof/intel/hda.c
@@ -923,7 +923,7 @@ int hda_dsp_probe(struct snd_sof_dev *sdev)
 		ret = hda_sdw_startup(sdev);
 		if (ret < 0) {
 			dev_err(sdev->dev, "could not startup SoundWire links\n");
-			goto disable_pp_cap;
+			goto remove_devices;
 		}
 	}
 
@@ -933,7 +933,9 @@ int hda_dsp_probe(struct snd_sof_dev *sdev)
 
 	return 0;
 
-disable_pp_cap:
+remove_devices:
+	hda_codec_device_remove(sdev);
+	hda_sdw_exit(sdev);
 	if (!sdev->dspless_mode_selected) {
 		hda_dsp_ctrl_ppcap_int_enable(sdev, false);
 		hda_dsp_ctrl_ppcap_enable(sdev, false);
@@ -946,6 +948,7 @@ int hda_dsp_probe(struct snd_sof_dev *sdev)
 		pci_free_irq_vectors(pci);
 free_streams:
 	hda_dsp_stream_free(sdev);
+	hda_bus_ml_free(sof_to_bus(sdev));
 /* dsp_unmap: not currently used */
 	if (!sdev->dspless_mode_selected)
 		iounmap(sdev->bar[HDA_DSP_BAR]);

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
