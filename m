Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796872660;
	b=PuGhjJOSnZ31XVcJbr+10EiPlUX6+6tMPwuE8tKXbRBEY9ZpxiyLaY4WKD8BBT1uWw+I
	 0H0hOrCYRiHy2Xn9HdNCJ39FN1b/o2choUw4qg0JGcmNbE0Jc5GS7PxsXE9gnPiA0G6ps
	 jAQzwrVHz4VrfhCUQSxqdFDJN6hW5faL7Pc0hYOVn7m/9nc5FU5LlGV+Y7vkR/N9X4upF
	 M4lNIEE+/SabjP7zaXTtqB3Uqs+6eyyWmcn66ZdnkbhprXWHSOe5OMzGwCElY6Od6awlw
	 dKO1dNIWGHjunfACdSWXDrFqe8KFlbGc0Ab+tagPDbEHMOFRAw6P2GFwQRbPh4eDUIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872660;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AILrcuSsDaQa/I0acR+7TSdfm/ERCyMNzfcKL09UIP4=;
	b=F0/FOuRnCgWQmwu51oLmVpUFiMLUnSFvrTkfC+86f/r5GLfxOZrKYKy5a/B62BSK0Kgm
	 n6k2bhS7DKbjS+vvHV6r5wejscDTTP0pEN4ltoSW/Lm22x6iqcQ3W2IMfyyr1wrD7O/Z5
	 SK8GGdwDV/gVCSz/KaY/q2Bs6WGMIyBluIAcayXzGE+S1PninQ28eIXNfWtaR+uvx5WQm
	 7lwScd+4H2rOlAFLXU2UFmZCtgd+5vmraUnu7IbhF190fRrSWp/F0btdU7vh0KUdQ9uQX
	 hdsGNl2TZlATvs/C60s+beHPWRFQCwtt3XhyEnqUUQ9M+AM4AhVf8qKbj2ItOOxiX9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9A7Eb0K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAEA606A323;
	Thu, 10 Dec 2026 03:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9A7Eb0K
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796872660;
	b=OCVqKLDnxnrzsFJ4I2mkf+K2bTqLSmHzZTvKWbrAlsLLm2xkXldhgAWvQdi6ba4k5drw
	 SQjHPvIL7dKemp3IiuAUXu6BWpiQfTEV0Kj5ZHlCT0WjoC1TnjEC0Yvf3C87Who720tTq
	 yHlo2t5OpLOPOeTq96uVF8N8PwuyyLHFV21FxrV+0Mu4DZLmq9/Z7+qY2lgAaSqdqEQJk
	 1UNyOFpuXWa8j9/w00Jd68dBK/2qj03yXZbuuKFHvqwFTYmxGMh7Fb07HEsvPW/lkgrY/
	 pxQ2n1Vt85ViTj1Uj91HNH5yi0t84K5x6oUNNP8HnBflmtv+gpsaIl8yHs8Nf2MhSnA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796872660;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AILrcuSsDaQa/I0acR+7TSdfm/ERCyMNzfcKL09UIP4=;
	b=zR0KrCdVOKVjCOoGNC1QFu+aqrbJ7JLhjRr3lqsj7RIrBQgkqPOCcmIM0hiSWKFiVHFJ
	 raFknOS5lI2wvmNI2Ia5A2pr63h67taKmjiZ8Ok177xudL0zGlEssUCSBXm19/eFYor53
	 6LKYFtsexXJ9vojq1pJ2mpMA2O9e5LeVtQpKjdnQx2JMohojLUDaHd3J6MAxrsLgBdHZi
	 hTFCwvSfN/hI+5/7j/DP6Jeut7YiNCyh31k6MF4yhiqlGQYJ7m6Th/ztKWp2dSc1AaBto
	 704f4cD67EVXiUEa1K9Uhy64KdRJAiK6uK0nFw8MgDIL0MnoFvaspRrRBHqvq2FUXdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6AEE91F00936;
	Thu, 10 Dec 2026 03:17:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872660;
	bh=AILrcuSsDaQa/I0acR+7TSdfm/ERCyMNzfcKL09UIP4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=X9A7Eb0K9jLbZ5kcQ9ct07BIGA0kAQssSP34G3uQ6ENIyZKY+g0zk7EDjlLulE0Iz
	 zcQIw6/Tchxyj93wVP2uTd6ahdx3YZBTpMqf007P9hAaMXX9hVIPJNyhoEjP1Es1j1
	 11jG8e658I4vU6SV4BRP73TVtpqgBC76rXyJLuf3uqQNjhWnz1xZSKkt6gsaxu2y5u
	 ohQ3+hg81wD9c2RNI9RJeZcAazDmdsllpM4TQ7CGS8ZyZ1wwzODLiv8FDI6A5B8Q9z
	 xLh1jqsNyjrn185b+jZiNgWZgkE2LoxkF5N6rG3kL9BY5hZTdqYy/TkRcmrQC7KZSX
	 tiaPfBTPnEi8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C146E51D5F;
	Thu, 10 Dec 2026 03:17:38 +0000 (UTC)
From: Ken Tobias via B4 Relay <devnull+l1a-kernel.proton.me@kernel.org>
Date: Wed, 09 Dec 2026 19:17:36 -0800
Subject: [PATCH v2] ASoC: tas2783-sdw: restore speaker volume and amp gain
 on resume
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
Message-Id: <20261209-fix-tas2783-restore-volume-on-resume-v2-1-ea24eb3c55eb@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/5XNQQqDMBCF4auEWTvFSZtqXPUexUXUsQZqIokNF
 vHuJd6gu8cPj2+HyMFyhEbsEDjZaL2DRshCQD8Z92K0AzQCZCnvJEuNo91wNVFW9RUDx9UHxuT
 fn5nRu1zyulWdUT2ZrlIaCgFL4NFuJ/NsCwGTzcfvqSbK9U8gERJ2elCkqWZVDo8l+NW7y8zQH
 sfxA3Hv+VDYAAAA
X-Change-ID: 20261209-fix-tas2783-restore-volume-on-resume-47ba5c1ab759
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Andrey Golovko <andrey.golovko@gmail.com>
Cc: linux-sound@vger.kernel.org, Lee Mann <leepaulmann@gmail.com>, 
 stable@vger.kernel.org, Ken Tobias <l1a-kernel@proton.me>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796872658; l=9923;
 i=l1a-kernel@proton.me; s=20261209; h=from:subject:message-id;
 bh=t8HJ+8GGZ04wciL+H3V3atzGegdPYQWIfr61XFCzyLE=;
 b=4E9d6gSYJdmRY+4/AeaKUpZ5/6gFZKp07PXjANGZG/t9v2epIlv3m6hu9fk7ohWDefMEW0wpF
 FlAQ5hilIrRDN+GlCBkZpCXm8OuaqpUiZ5Ii2aYUY8EZhuRG6KbPiA3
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
- Guard tas_io_init() with pm_runtime_get_noresume() /
  pm_runtime_put_autosuspend() and re-apply TAS2783_DVC_LVL via
  regmap_write() and TAS2783_AMP_LEVEL via regmap_write_bits(...,
  TAS2783_AMP_LEVEL_MASK, ...) before setting hw_init = true, preserving
  non-gain bits in register 0x03 while preventing a suspend cache_only
  race.
- Drop the failed register from regcache via regcache_drop_region() if a
  restore write fails, keeping the maple cache aligned with hardware.

Testing and tool disclosure
(per Documentation/process/generated-content.rst):
- Compile-tested this patch with W=1 on broonie/sound for-linus under
  both PM_SLEEP=y and PM_SLEEP=n, and checked application onto for-next.
- Booted and live-tested this v2 patch on broonie/sound for-linus
  (7.4.0-rc6 without DKMS) on an ASUS ProArt PX13 HN7306EAC running
  Fedora 45 x86_64 across a 3.5-minute s2idle cycle, confirming stereo
  playback, preserved low speaker volume on wake, clean runtime
  autosuspend, and no SoundWire/tas2783 kernel errors, in addition to
  multi-cycle s2idle testing of the equivalent DKMS backport on Fedora
  kernels 7.3.7 and 7.3.8.
- Gemini 4 Neon assisted with code hardening (ucontrol bounds
  conversion, mutex serialization, masked AMP_LEVEL write, runtime PM
  guarding, regcache drop on error), build verification, and drafting
  this changelog; the human author reviewed the patch and performed the
  hardware suspend/resume tests.

Fixes: b627da430357 ("ASoC: tas2783-sdw: drop stale regcache on uninitialized re-attach")
Link: https://github.com/ftoleedo/px13-audio-fix/pull/7
Cc: stable@vger.kernel.org
Signed-off-by: Ken Tobias <l1a-kernel@proton.me>
---
Changes in v2:
- Drop tas2783_sdca_dev_system_resume() and leave tas2783_sdca_pm
  untouched; power loss re-enumerates through tas_update_status() ->
  tas_io_init(), avoiding unclocked no-PM writes on runtime-PM-only
  controllers and unlocked hw_init races with sdw_handle_slave_status().
- Guard tas_io_init() with pm_runtime_get_noresume() /
  pm_runtime_put_autosuspend() and call tas2783_restore_user_state()
  before setting hw_init = true to close the suspend cache_only race.
- Drop the failed register from regcache via regcache_drop_region() on
  restore write failure so the maple cache stays aligned with hardware.
- Link to v1: https://lore.kernel.org/r/20261209-fix-tas2783-restore-volume-on-resume-v1-1-b9d51918e50d@proton.me
---
 sound/soc/codecs/tas2783-sdw.c | 118 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 113 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/tas2783-sdw.c b/sound/soc/codecs/tas2783-sdw.c
index 0dcc0e64b963..15f400d99e74 100644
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
+	 * every (re-)initialisation: uninitialized re-attach drops the
+	 * regcache and replays TAS2783_SW_RESET, which leaves DVC and amp
+	 * gain at hardware defaults (0 dB / +21 dB) while userspace still
+	 * expects its pre-suspend volume.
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
@@ -551,7 +602,55 @@ static s32 tas2783_amp_getvol(struct snd_kcontrol *kcontrol,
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
+/* Re-apply what userspace asked for, after init reset it. */
+static void tas2783_restore_user_state(struct tas2783_prv *tas_dev)
+{
+	int ret;
+
+	guard(mutex)(&tas_dev->user_state_lock);
+
+	if (tas_dev->user_dvc_set) {
+		ret = regmap_write(tas_dev->regmap, TAS2783_DVC_LVL,
+				   tas_dev->user_dvc);
+		if (ret) {
+			dev_warn(tas_dev->dev, "dvc restore failed: %d\n", ret);
+			regcache_drop_region(tas_dev->regmap, TAS2783_DVC_LVL,
+					     TAS2783_DVC_LVL);
+		}
+	}
+
+	if (tas_dev->user_amp_set) {
+		ret = regmap_write_bits(tas_dev->regmap, TAS2783_AMP_LEVEL,
+					TAS2783_AMP_LEVEL_MASK,
+					tas_dev->user_amp);
+		if (ret) {
+			dev_warn(tas_dev->dev, "amp level restore failed: %d\n",
+				 ret);
+			regcache_drop_region(tas_dev->regmap, TAS2783_AMP_LEVEL,
+					     TAS2783_AMP_LEVEL);
+		}
+	}
 }
 
 static const struct snd_kcontrol_new tas2783_snd_controls[] = {
@@ -1248,12 +1347,13 @@ static s32 tas_io_init(struct device *dev, struct sdw_slave *slave)
 	if (tas_dev->hw_init)
 		return 0;
 
+	pm_runtime_get_noresume(dev);
 	tas_dev->fw_dl_success = false;
 
 	ret = regmap_write(tas_dev->regmap, TAS2783_SW_RESET, 0x1);
 	if (ret) {
 		dev_err(dev, "sw reset failed, err=%d", ret);
-		return ret;
+		goto out;
 	}
 	usleep_range(2000, 2200);
 
@@ -1272,13 +1372,19 @@ static s32 tas_io_init(struct device *dev, struct sdw_slave *slave)
 
 		/* Re-active AMP after resume. */
 		regmap_write(tas_dev->regmap, TASDEV_REG_SDW(0, 0, 2), 0);
-		if (ret)
+		if (ret) {
 			dev_err(tas_dev->dev,
 				"init writes failed, err=%d", ret);
-		else
+		} else {
+			tas2783_restore_user_state(tas_dev);
 			tas_dev->hw_init = true;
+		}
 	}
 
+out:
+	pm_runtime_mark_last_busy(dev);
+	pm_runtime_put_autosuspend(dev);
+
 	return ret;
 }
 
@@ -1451,6 +1557,7 @@ static s32 tas_sdw_probe(struct sdw_slave *peripheral,
 	tas_dev->sdw_peripheral = peripheral;
 	tas_dev->hw_init = false;
 	tas_dev->fw_version = 0;
+	mutex_init(&tas_dev->user_state_lock);
 	mutex_init(&tas_dev->calib_lock);
 	mutex_init(&tas_dev->pde_lock);
 
@@ -1478,6 +1585,7 @@ static void tas_sdw_remove(struct sdw_slave *peripheral)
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


