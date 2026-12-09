Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842840;
	b=V+/8o4AO7fOp4aoOML4XVksCMn9gS6F7XyL3bi7cq3/qwDsAU4sNzZk8weNf2QvwgtMm
	 c5Y4SNLGhP+NSKHjGdkqIb/tek8ck5FkV6Ui+BAgIAbostkmk/qAurzoxF4GqLIgd37Hv
	 7QzOvhyC17qC/ky/5byuAwE5WPywuhtn0J8PviBiTqFPPwCgoK6PkzdFlrriqXBsnanql
	 hJhWQ//HEkMnRhlExv8hC/kyC0tXz2Ep7xGsY44LPi6FxHv0g55uK4VcGdQYBzVAxOfWC
	 lqTYgFrgX0g5VGYJql/lT2IpPLEO+c3FZ65x80jQ9gb1TwuI6QPuT28J6RMtQUuEpeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842840;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GdM9fyrd1+nA35ouwM2Ani4vXY7hPKillZsvwZfNuZI=;
	b=A5XFH/q0NEv8FgT22/EhM5VkwKkUL6heTztUFdZdoHaCGKWI5usMUHFDaIquXGg5t5cx
	 qeGUc/uHhQEvIKBOqGapVRKMUrB2X3MyrfR2INa51+Pv0p3pzw6TLj3EXfxy3/UzhG1Ea
	 Dsr4yBbKA4wSyhXtFRrHnydAJNN5Jd788y+Pb6oeSpv2Rur2lfNjZLpqUisCW/EAOd6CA
	 YdmfRVBQrDlQxLLgIDvr3Wl+mQWCHpB13NRyaCU93+cxaFpB6Q+JPN3xCe0MApjLAN4pS
	 hqcxosEHX8OxdOqJ8aGiEqq8D49ssTLc5z2RLKwEiNwcCFREC9OOjgtE3f1i9wBECIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRXqomHy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD803606A323;
	Wed,  9 Dec 2026 19:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRXqomHy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796842840;
	b=h7nMW1jPFimBkilnNlPh7ftRZX9YCHDf7l51YSLgIjOhRV9QiBpN1xA/NCKN0CD79H3l
	 T4Jm41nzsiWysgythhtqZ+FQiRZGBJLHqaevo545A8GbeQf/vjjZl4BA5zJ/rHrnkavG7
	 6XEx/WsSFmTqTLhpnXxNYTUjy/M+KqSzaplX6yG6/s299IhhwhPUzS1QiT2lLl0is0b4e
	 7q6frS3T+JSd9ZMSAB1d2cHASPjXHSzCgkTvbo9kSsmHqkYAaUtkHMZQ2AKb6hJQqmA5V
	 CNppp3SmxQP+1J7of4McsWKw1rqLWtNTCKKIskhFdUYv/rvzOQ3Srlq4+joAXL0UDgA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842840;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GdM9fyrd1+nA35ouwM2Ani4vXY7hPKillZsvwZfNuZI=;
	b=CsNusIIK9TduskmGBnSeXiD8GV0Zj+sr8nAGFARPo9WMjBdu027Joa6hslOTx4+KjTHg
	 y2sX0eMkG0YZlIY5tfpWrHK3+sPbLYzdASkeGQOwQmNo6WHwm/cNbPHKy6iBEbzGRt17K
	 B/rB0GWxLmz1tTwBiMOPXLN7IxEk48McZFGfS4wPge7jRq/gDB7wZ6F1VCWvCbrOwIKvc
	 lSmbsx16Je85kdC4hWEfbG50mqC9Lm/Hlw3zs4YmlGose0/nerpiEasUsAjS6F4VJFfSK
	 3H7ADum66kfOBXktndyc8i+jPiQr4a8XLEJE3CVdj1pMFe1VcEZdZ/nvkxzf0EpRrHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 38B0F1F00A12;
	Wed,  9 Dec 2026 19:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842840;
	bh=GdM9fyrd1+nA35ouwM2Ani4vXY7hPKillZsvwZfNuZI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CRXqomHyzhymRoqUpKoxU2kvXYpryfG1OKJYzXTeNyD3TGeFaOfRETyZh+VzgTObz
	 lVYO3tk1F7TckrvYl5x87NSqL/X+7RmCM98Hn8QICf/GbgwVfCUYw/p7fSl3WLKg2a
	 AiSUpygc/NqC+GOqv7RjE3lhcmyO6oAHuVzNvDCNbv+0uq1Ag99B+H1etnHCZ5ygR+
	 yhP2dWA77uWlaf3S7t4seyUaKYqiWOtXeh1HZ/qWREoOFRReVlVp+q1StVATd6lDBF
	 LTgHyHLQCPTAj6CQYMwdj0CoaHGYR52xGWz8qagqmwEqlImOZMMyS1dKlVb/1MHzoo
	 IQ8gFX3xYtZwA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8CFC451B0E;
	Wed,  9 Dec 2026 19:00:34 +0000 (UTC)
From: Ken Tobias via B4 Relay <devnull+l1a-kernel.proton.me@kernel.org>
Date: Wed, 09 Dec 2026 11:00:31 -0800
Subject: [PATCH] ASoC: tas2783-sdw: restore speaker volume and amp gain on
 resume
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-fix-tas2783-restore-volume-on-resume-v1-1-b9d51918e50d@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NwQqDMAyA4VcJORuw3VxnX0V2qC5qYGtH4kQQ3
 3242893+Xc0VmHDCDsqr2JSMkZwFeAwpzwxyRMjoK/9zfm6pVE2WpL5cL+Qsi1Fmdby+r6ZSj7
 lrGvoUzO41IemxQrwozzK9t90j+P4ATsCSbl2AAAA
X-Change-ID: 20261209-fix-tas2783-restore-volume-on-resume-47ba5c1ab759
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Andrey Golovko <andrey.golovko@gmail.com>
Cc: linux-sound@vger.kernel.org, Lee Mann <leepaulmann@gmail.com>, 
 stable@vger.kernel.org, Ken Tobias <l1a-kernel@proton.me>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796842834; l=9412;
 i=l1a-kernel@proton.me; s=20261209; h=from:subject:message-id;
 bh=JoJdFS16dAQKthoRwVcCsEmXDsfFbdtobQY8CMACTZk=;
 b=WTnb0rKYd7dQy9hRcSuhiOX6fG2VKTy7vTOz+Wtq07c3O9YKbLtpHtjKQe+FuD4WxNyUpPa/8
 xGH0Da5xHeqCVVNdxEgOkvOhjs2qBnLijUnbccVEdj94sM300fvFJlK
X-Developer-Key: i=l1a-kernel@proton.me; a=ed25519;
 pk=uxn6RP09DIvpQtCeQpNZXGrr34vZnNregMDQ7MZiHMI=
X-Endpoint-Received: by B4 Relay for l1a-kernel@proton.me/20261209 with
 auth_id=1813
X-Original-From: Ken Tobias <l1a-kernel@proton.me>
Reply-To: l1a-kernel@proton.me
Content-Transfer-Encoding: 7bit

From: Ken Tobias <l1a-kernel@proton.me>

When the TAS2783 loses power during s2idle, tas_update_status() drops the
stale regcache via regcache_drop_region(0, UINT_MAX) and tas_io_init()
issues TAS2783_SW_RESET (followed by firmware load and init writes). That
resets Speaker Volume (TAS2783_DVC_LVL) to 0x00 (0 dB) and Amp Volume
(TAS2783_AMP_LEVEL) to 0x28 (+21 dB), while userspace / PipeWire still
retains its lower pre-suspend mixer setting. Playback on wake therefore
starts at full gain until the next volume change.

Replaying the entire regcache via regcache_sync() after reset is not
suitable here because tas_update_status() and tas2783_fw_ready()
intentionally drop the cache across TAS2783_SW_RESET and firmware/init
writes. Instead, mirror the pattern already needed for cluster state:

- Compute the raw register value directly from validated ucontrol inputs
  in tas2783_digital_putvol() and tas2783_amp_putvol(), serialize the
  ALSA put and tas2783_restore_user_state() under user_state_lock, and
  record the shadow value only when snd_soc_put_volsw() returns >= 0.
  (regmap-sdw-mbq uses sdw_{read,write}_no_pm() only, so holding
  user_state_lock across those writes cannot deadlock with PM.)
- Re-apply TAS2783_DVC_LVL via regmap_write() and TAS2783_AMP_LEVEL via
  regmap_write_bits(..., TAS2783_AMP_LEVEL_MASK, ...) after
  tas_io_init(), preserving non-gain bits in register 0x03 while still
  forcing a bus write.
- Split a tas2783_sdca_dev_system_resume() wrapper for SYSTEM_SLEEP_PM_OPS
  that restores shadow state when hw_init is already true, covering cases
  where power loss occurred without passing through UNATTACHED re-init
  while avoiding redundant SoundWire writes on runtime PM wakes.

Testing and tool disclosure
(per Documentation/process/generated-content.rst):
- Compile-tested this patch with W=1 on broonie/sound for-linus under
  both PM_SLEEP=y and PM_SLEEP=n, and verified clean application onto
  for-next.
- Booted and live-tested this rebased tree (7.4.0-rc6 without DKMS) on
  an ASUS ProArt PX13 HN7306EAC running Fedora 45 x86_64 across a
  2-minute s2idle cycle, confirming stereo playback and preserved low
  speaker volume on wake with no SoundWire/tas2783 kernel errors, in
  addition to multi-cycle s2idle testing of the equivalent DKMS
  backport on Fedora kernels 7.3.7 and 7.3.8.
- Gemini 4 Neon assisted with code hardening (ucontrol bounds
  conversion, mutex serialization, masked AMP_LEVEL write,
  SYSTEM_SLEEP_PM_OPS split), build verification, and drafting this
  changelog; the human author reviewed the patch and performed the
  hardware suspend/resume tests.

Fixes: b627da430357 ("ASoC: tas2783-sdw: drop stale regcache on uninitialized re-attach")
Link: https://github.com/ftoleedo/px13-audio-fix/pull/7
Cc: stable@vger.kernel.org
Signed-off-by: Ken Tobias <l1a-kernel@proton.me>
---
 sound/soc/codecs/tas2783-sdw.c | 128 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 123 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/tas2783-sdw.c b/sound/soc/codecs/tas2783-sdw.c
index 0dcc0e64b963..a76ec5f78c3f 100644
--- a/sound/soc/codecs/tas2783-sdw.c
+++ b/sound/soc/codecs/tas2783-sdw.c
@@ -20,6 +20,7 @@
 #include <linux/firmware.h>
 #include <linux/init.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <sound/pcm_params.h>
 #include <linux/pm.h>
 #include <linux/pm_runtime.h>
@@ -84,6 +85,18 @@ struct tas2783_prv {
 	struct calibration_data cali_data;
 	struct sdw_slave *sdw_peripheral;
 	struct sdca_function_data *sa_func_data;
+	/*
+	 * Last userspace mixer values written to the codec, re-applied after
+	 * every (re-)initialisation or system resume: uninitialized re-attach
+	 * drops the regcache and replays TAS2783_SW_RESET, which leaves DVC
+	 * and amp gain at hardware defaults (0 dB / +21 dB) while userspace
+	 * still expects its pre-suspend volume.
+	 */
+	struct mutex user_state_lock;
+	unsigned int user_dvc;
+	bool user_dvc_set;
+	unsigned int user_amp;
+	bool user_amp_set;
 	enum sdw_slave_status status;
 	/* calibration */
 	struct mutex calib_lock;
@@ -536,10 +549,48 @@ static s32 tas2783_digital_getvol(struct snd_kcontrol *kcontrol,
 	return snd_soc_get_volsw(kcontrol, ucontrol);
 }
 
+static int tas2783_volsw_to_raw(const struct soc_mixer_control *mc,
+				long uval, unsigned int *raw)
+{
+	unsigned int val;
+
+	if (uval < 0 || uval > mc->max - mc->min)
+		return -EINVAL;
+
+	val = mc->invert ? (unsigned int)(mc->max - uval) :
+			   (unsigned int)(uval + mc->min);
+	*raw = val << mc->shift;
+	return 0;
+}
+
 static s32 tas2783_digital_putvol(struct snd_kcontrol *kcontrol,
 				  struct snd_ctl_elem_value *ucontrol)
 {
-	return snd_soc_put_volsw(kcontrol, ucontrol);
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct tas2783_prv *tas_dev = snd_soc_component_get_drvdata(component);
+	struct soc_mixer_control *mc =
+		(struct soc_mixer_control *)kcontrol->private_value;
+	unsigned int raw;
+	s32 ret;
+
+	ret = tas2783_volsw_to_raw(mc, ucontrol->value.integer.value[0], &raw);
+	if (ret)
+		return ret;
+
+	/*
+	 * Serialize the codec write + shadow update against
+	 * tas2783_restore_user_state() and only cache values accepted by ALSA.
+	 * regmap-sdw-mbq uses sdw_{read,write}_no_pm() only, so holding
+	 * user_state_lock here cannot deadlock with runtime/system PM.
+	 */
+	guard(mutex)(&tas_dev->user_state_lock);
+	ret = snd_soc_put_volsw(kcontrol, ucontrol);
+	if (ret >= 0) {
+		tas_dev->user_dvc = raw;
+		tas_dev->user_dvc_set = true;
+	}
+
+	return ret;
 }
 
 static s32 tas2783_amp_getvol(struct snd_kcontrol *kcontrol,
@@ -551,7 +602,49 @@ static s32 tas2783_amp_getvol(struct snd_kcontrol *kcontrol,
 static s32 tas2783_amp_putvol(struct snd_kcontrol *kcontrol,
 			      struct snd_ctl_elem_value *ucontrol)
 {
-	return snd_soc_put_volsw(kcontrol, ucontrol);
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct tas2783_prv *tas_dev = snd_soc_component_get_drvdata(component);
+	struct soc_mixer_control *mc =
+		(struct soc_mixer_control *)kcontrol->private_value;
+	unsigned int raw;
+	s32 ret;
+
+	ret = tas2783_volsw_to_raw(mc, ucontrol->value.integer.value[0], &raw);
+	if (ret)
+		return ret;
+
+	guard(mutex)(&tas_dev->user_state_lock);
+	ret = snd_soc_put_volsw(kcontrol, ucontrol);
+	if (ret >= 0) {
+		tas_dev->user_amp = raw & TAS2783_AMP_LEVEL_MASK;
+		tas_dev->user_amp_set = true;
+	}
+
+	return ret;
+}
+
+/* Re-apply what userspace asked for, after init or system resume reset it. */
+static void tas2783_restore_user_state(struct tas2783_prv *tas_dev)
+{
+	int ret;
+
+	guard(mutex)(&tas_dev->user_state_lock);
+
+	if (tas_dev->user_dvc_set) {
+		ret = regmap_write(tas_dev->regmap, TAS2783_DVC_LVL,
+				   tas_dev->user_dvc);
+		if (ret)
+			dev_warn(tas_dev->dev, "dvc restore failed: %d\n", ret);
+	}
+
+	if (tas_dev->user_amp_set) {
+		ret = regmap_write_bits(tas_dev->regmap, TAS2783_AMP_LEVEL,
+					TAS2783_AMP_LEVEL_MASK,
+					tas_dev->user_amp);
+		if (ret)
+			dev_warn(tas_dev->dev, "amp level restore failed: %d\n",
+				 ret);
+	}
 }
 
 static const struct snd_kcontrol_new tas2783_snd_controls[] = {
@@ -1178,8 +1271,29 @@ static s32 tas2783_sdca_dev_resume(struct device *dev)
 	return 0;
 }
 
+static s32 tas2783_sdca_dev_system_resume(struct device *dev)
+{
+	struct tas2783_prv *tas_dev = dev_get_drvdata(dev);
+	s32 ret;
+
+	ret = tas2783_sdca_dev_resume(dev);
+	if (ret)
+		return ret;
+
+	/*
+	 * Belt-and-suspenders: if the amp lost power during s2idle without
+	 * going through UNATTACHED -> tas_io_init(), the clean regcache would
+	 * skip DVC_LVL/AMP_LEVEL and leave full gain in hardware.
+	 */
+	if (tas_dev->hw_init)
+		tas2783_restore_user_state(tas_dev);
+
+	return 0;
+}
+
 static const struct dev_pm_ops tas2783_sdca_pm = {
-	SYSTEM_SLEEP_PM_OPS(tas2783_sdca_dev_system_suspend, tas2783_sdca_dev_resume)
+	SYSTEM_SLEEP_PM_OPS(tas2783_sdca_dev_system_suspend,
+			    tas2783_sdca_dev_system_resume)
 	RUNTIME_PM_OPS(tas2783_sdca_dev_suspend, tas2783_sdca_dev_resume, NULL)
 };
 
@@ -1272,11 +1386,13 @@ static s32 tas_io_init(struct device *dev, struct sdw_slave *slave)
 
 		/* Re-active AMP after resume. */
 		regmap_write(tas_dev->regmap, TASDEV_REG_SDW(0, 0, 2), 0);
-		if (ret)
+		if (ret) {
 			dev_err(tas_dev->dev,
 				"init writes failed, err=%d", ret);
-		else
+		} else {
 			tas_dev->hw_init = true;
+			tas2783_restore_user_state(tas_dev);
+		}
 	}
 
 	return ret;
@@ -1451,6 +1567,7 @@ static s32 tas_sdw_probe(struct sdw_slave *peripheral,
 	tas_dev->sdw_peripheral = peripheral;
 	tas_dev->hw_init = false;
 	tas_dev->fw_version = 0;
+	mutex_init(&tas_dev->user_state_lock);
 	mutex_init(&tas_dev->calib_lock);
 	mutex_init(&tas_dev->pde_lock);
 
@@ -1478,6 +1595,7 @@ static void tas_sdw_remove(struct sdw_slave *peripheral)
 	tas_remove(tas_dev);
 	mutex_destroy(&tas_dev->calib_lock);
 	mutex_destroy(&tas_dev->pde_lock);
+	mutex_destroy(&tas_dev->user_state_lock);
 	dev_set_drvdata(&peripheral->dev, NULL);
 }
 

---
base-commit: 29993a4d8c8d0338246ffd01e99e40221fa64d9e
change-id: 20261209-fix-tas2783-restore-volume-on-resume-47ba5c1ab759

Best regards,
-- 
Ken Tobias <l1a-kernel@proton.me>


