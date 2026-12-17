Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534798;
	b=SE/+50b2/NlZDkKnBscLApnv/mlKwchZHKwPNi7HRmRtfbEXewoncPEbEorFZNIHB6ZW
	 UcfmzRO6E6Y+NBCu25hVvcjzfW6zTnR42hKjPBpzrPpTkVrv4NJL98Ea5sOV3OLTeAENK
	 xFtlqecr1Ym5paz3rRWbeE+9qgqoccIihmjtNBhXuymo47SWec0SreVN305PcYQvzVzp5
	 4QHlInIwy2NEFLEojW0tSiB5Oi89fd0z0OIFCaFZyfvzDvGqEGdnh23/9fv4f98TKB0zD
	 5ZhKlywyMxn3uYIkvb022Uc5Hc07jtx8mucz64RWZiw0MDFcECK30uz1dM3eBkIYl5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534798;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=Nvpc5LjHfG/TeXnN7rypX+zWTGo/MPPQ9bdNBpAcY8g=;
	b=HcA9xD2sMwShSnKmQoNyXItmj0MvJoA2G4A/KvzBakNRpXVTIcT+MxBke9dJcFDutZ/Q
	 HjD2xEeP6X4ambgihKz7/3FeDuwJXVq4MuDVaKreI8qPdrav5wCAmKlVaMwqwsNVgFRjt
	 jjeoZ0r3cMuO8sDOwA8fupl8WZQKoMCdqfeFZ9EqPf3NZSQP7hKY0JpPtobr8sWcYuMEU
	 1jVieVJnSwR09xb8zrZ7w2VWLRTLBm7KhfNmsrLQhf+LDpXXmI4A5TdUea0BENBDLGJHC
	 wuRt77NAoIjI8HjjCupulgCRYKGk8b/NXPRKK7Lg0zNEqLgEPATMQ2VOAKH+f0rr+3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=DxsPFEqg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFB3606A33F;
	Thu, 17 Dec 2026 19:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CFB3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=DxsPFEqg
ARC-Seal: i=1; a=rsa-sha256; t=1797534730; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=a1Sv79QgihHlozbZAX4J+TbpUTUR6A9PnqrFmUJa7ONMyGORFRpW7Hnz5JEMgYgWlCY8qBuwcARWa2XKZBkhIWcUBKpIKHaEBt60QtiiwjNY1nk4NDKAfcGi7GTA7LzB77i8YVId+553VJVB4qEGlpKKqnoaG0hgeCn3cuaPOM0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797534730; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Nvpc5LjHfG/TeXnN7rypX+zWTGo/MPPQ9bdNBpAcY8g=; 
	b=V6PrB+GEEINCcr8sVpSnrMIC+AEtB109ZnxNuJhDEWrElWKLlK0zqKW9Ss0JnjIuhtH2ntB89hNJRmGsm2eVxnNhyZ8WO4A77urXweKb5O7Zt8NBp57CZz3jNuZru+eZMDcKf0nPGC6s8bnIPAzHuSQtODOo2F2QwPeb/hlrjes=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=DxsPFEqgoucYQadcgKa7TYr3SUK2c3awFCE6YCC8h8ObIud8Fjmyrs9s86S2qZoHb/zHzJwd/JL+9lqz7W93dJ+4NsxxKUbQ7nXlImt+jfaHSzOQhO15kHVCM2nmpls7uCQ2W9d26AiIW/NlIH5lhakwNL8ZUG21HDt4mxIvonoWiPF+/tGOGX4Ejgs/T6vtcKaQe7Lk7dlv3Z5cQSgGjkMagQlm+8ip7RM+2Fby/PraK9tTtYeLe1+lYeMVGrp1AE8E6+xqPRmhSpFhELgKH52Y9DtyN5NxQWOugoogxY15zFHCuwkfL9DH//pyRIn9T5uZ6j1Ppe2PntZpGcQheg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=Nvpc5LjHfG/TeXnN7rypX+zWTGo/MPPQ9bdNBpAcY8g=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797534728366672.3155165717485;
	Thu, 17 Dec 2026 11:12:08 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 18 Dec 2026 03:11:22 +0800
Subject: [PATCH v2 2/6] platform/x86: lenovo-wmi-other: Reject bogus RPM
 constraint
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-lwmi-fan-pwm-v2-2-f2546bdfa010@rong.moe>
References: <20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe>
In-Reply-To: <20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, 
 Punnay Sharma <punnaysharma805@gmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Gabriele <rocchiagabriele@proton.me>, 
 Rong Zhang <i@rong.moe>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

The Fan Test Data can contain any u32 values, but not necessarily
meaningful. Moreover, the maximum RPM from bogus RPM constraint can be
larger than the maximum RPM used in relaxed mode, causing confusing
behavior.

Thus, enforce sanity checks for RPM constraint:

- Round up minimum and round down maximum to multiples of LWMI_FAN_DIV
  - In this manner, ranges like [1000, 1050] are considered bogus and
    hide the bogus fan by default
  - Skipped in relaxed mode as no round down will be performed when
    setting target RPM
- Maximum > minimum
- Maximum <= LWMI_FAN_RPM_MAX
  - LWMI_FAN_RPM_MAX is chosen to be (U8_MAX * LWMI_FAN_DIV) because
    most EC firmware uses 1-byte fields to represent (RPM /
    LWMI_FAN_DIV), i.e., any larger value is technically impossible.
    Cooling fans are very unlikely to spin at a higher RPM anyway, so
    this cap should be enough even for high-end devices in the future

The round down in lwmi_om_hwmon_write() now uses the rounddown() macro
to align with what lwmi_om_fan_info_collect_cd_fan() does.

This also changes default-mode behavior for sub-divisor fanY_target
writes when Fan Test Data reports min_rpm == 0:
lwmi_om_fan_get_constraint() clamps the non-auto minimum to 1, and
lwmi_om_hwmon_write() skips rounddown() for values below LWMI_FAN_DIV.
Writes of 1..99 are now passed unrounded to the EC and recorded in
last_target, which stops the fan instead of rounding down to 0 (auto).

The code path to determine fan RPM constraint for tuning is factored out
into a helper function. In relaxed mode, the maximum RPM is narrowed
down to LWMI_FAN_RPM_MAX.

Also add a macro LWMI_FAN_RPM_AUTO to document that 0 means auto.

Fixes: 51ed34282f63 ("platform/x86: lenovo-wmi-other: Add HWMON for fan reporting/tuning")
Cc: stable@vger.kernel.org
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v2:
- Update documentaion and commit message (thanks Sashiko)
---
 Documentation/wmi/devices/lenovo-wmi-other.rst |  6 ++
 drivers/platform/x86/lenovo/wmi-other.c        | 90 ++++++++++++++++++++------
 2 files changed, 77 insertions(+), 19 deletions(-)

diff --git a/Documentation/wmi/devices/lenovo-wmi-other.rst b/Documentation/wmi/devices/lenovo-wmi-other.rst
index 011054d64eac..a7791da3cf2b 100644
--- a/Documentation/wmi/devices/lenovo-wmi-other.rst
+++ b/Documentation/wmi/devices/lenovo-wmi-other.rst
@@ -48,6 +48,9 @@ The following HWMON attributes are implemented:
 
 Due to the internal RPM divisor, the current/target RPMs are rounded down to
 its nearest multiple. The divisor itself is not necessary to be a power of two.
+When fanX_min is 0 and the target value is below fanX_div, the target value is
+written without rounding. In this case, writing a non-auto slow RPM stops the
+fan. Setting relax_fan_constraint bypasses the rounding completely.
 
 LENOVO_CAPABILITY_DATA_01
 -------------------------
@@ -103,6 +106,9 @@ The following HWMON attributes are implemented:
  - fanX_max: maximum RPM
  - fanX_min: minimum RPM
 
+When relax_fan_constraint is not set, the firmware-reported maximum is rounded
+down to fanX_div, and minimum is rounded up.
+
 WMI interface description
 =========================
 
diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index 78ac166456ab..87f314bf42f3 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -40,6 +40,8 @@
 #include <linux/kdev_t.h>
 #include <linux/kobject.h>
 #include <linux/limits.h>
+#include <linux/math.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/platform_profile.h>
 #include <linux/power_supply.h>
@@ -96,6 +98,8 @@ enum lwmi_feature_id_psu {
 #define LWMI_FAN_ID(x) ((x) + LWMI_FAN_ID_BASE)
 
 #define LWMI_FAN_DIV 100
+#define LWMI_FAN_RPM_MAX (U8_MAX * LWMI_FAN_DIV) /* 25500 */
+#define LWMI_FAN_RPM_AUTO 0
 
 #define LWMI_CHARGE_BEHAVIOR_DISCHARGE	0x00
 #define LWMI_CHARGE_BEHAVIOR_AUTO	0x01
@@ -346,6 +350,29 @@ static umode_t lwmi_om_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_t
 	return visible ? 0444 : 0;
 }
 
+/**
+ * lwmi_om_fan_get_constraint() - Get fan RPM constraint for tuning
+ * @priv: Driver private data structure
+ * @channel: Fan channel index (0-based)
+ * @min_rpm: Pointer to store minimum RPM
+ * @max_rpm: Pointer to store maximum RPM
+ */
+static inline void lwmi_om_fan_get_constraint(struct lwmi_om_priv *priv, int channel,
+					      u32 *min_rpm, u32 *max_rpm)
+{
+	if (relax_fan_constraint) {
+		*min_rpm = LWMI_FAN_RPM_AUTO + 1;
+		*max_rpm = LWMI_FAN_RPM_MAX;
+	} else {
+		/*
+		 * If Fan Test Data permits stopping the fan, writing any RPM
+		 * value that is too slow does the job.
+		 */
+		*min_rpm = max(priv->fan_info[channel].min_rpm, LWMI_FAN_RPM_AUTO + 1);
+		*max_rpm = priv->fan_info[channel].max_rpm;
+	}
+}
+
 /**
  * lwmi_om_hwmon_read() - Read HWMON sensor data
  * @dev: Device pointer
@@ -420,19 +447,12 @@ static int lwmi_om_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
 	u32 raw, min_rpm, max_rpm;
 	int err;
 
+	lwmi_om_fan_get_constraint(priv, channel, &min_rpm, &max_rpm);
+
 	if (type == hwmon_fan) {
 		switch (attr) {
 		case hwmon_fan_target:
-			if (relax_fan_constraint) {
-				min_rpm = 1;
-				max_rpm = U16_MAX;
-			} else {
-				min_rpm = priv->fan_info[channel].min_rpm;
-				max_rpm = priv->fan_info[channel].max_rpm;
-			}
-
-			/* 0 means "auto". */
-			if (val != 0 && (val < min_rpm || val > max_rpm))
+			if (val != LWMI_FAN_RPM_AUTO && (val < min_rpm || val > max_rpm))
 				return -EINVAL;
 
 			/*
@@ -442,14 +462,14 @@ static int lwmi_om_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
 			 * Round down the written value to the nearest multiple of fanY_div
 			 * to prevent mismatch between the effective value and last_target.
 			 *
-			 * For relax_fan_constraint, skip this conversion as setting a
-			 * sub-fanY_div value is necessary to completely stop the fan on
-			 * some devices.
+			 * Skip the conversion for relax_fan_constraint and for values below
+			 * fanY_div: 0 means "auto", so rounding a too-slow value down to 0
+			 * would switch the fan to automatic control instead of stopping it.
 			 */
-			if (!relax_fan_constraint)
-				raw = val / LWMI_FAN_DIV * LWMI_FAN_DIV;
-			else
+			if (relax_fan_constraint || val == LWMI_FAN_RPM_AUTO || val < LWMI_FAN_DIV)
 				raw = val;
+			else
+				raw = rounddown(val, LWMI_FAN_DIV);
 
 			err = lwmi_om_fan_get_set(priv, channel, &raw, true);
 			if (err)
@@ -584,7 +604,7 @@ static void lwmi_om_fan_info_init(struct lwmi_om_priv *priv)
 			 * suspend/resume callbacks. This behavior has not been tested on S3-
 			 * capable devices, but I doubt if such devices even have this interface.
 			 */
-			.last_target = 0,
+			.last_target = LWMI_FAN_RPM_AUTO,
 			.min_rpm = -ENODATA,
 			.max_rpm = -ENODATA,
 		};
@@ -623,6 +643,7 @@ static void lwmi_om_fan_info_collect_cd_fan(struct device *dev, struct cd_list *
 {
 	struct lwmi_om_priv *priv = dev_get_drvdata(dev);
 	struct capdata_fan capdata_fan;
+	u32 min_rpm, max_rpm;
 	int i, err;
 
 	dev_dbg(dev, "Collecting fan info from capdata_fan\n");
@@ -635,8 +656,39 @@ static void lwmi_om_fan_info_collect_cd_fan(struct device *dev, struct cd_list *
 		if (err)
 			continue;
 
-		priv->fan_info[i].min_rpm = capdata_fan.min_rpm;
-		priv->fan_info[i].max_rpm = capdata_fan.max_rpm;
+		/*
+		 * While we want to prevent bogus constraint from being reported
+		 * to userspace even in relaxed mode, we can provide the raw
+		 * constraint values as no rounding will be performed when
+		 * setting target RPM.
+		 */
+		if (relax_fan_constraint) {
+			min_rpm = capdata_fan.min_rpm;
+			max_rpm = capdata_fan.max_rpm;
+		} else {
+			min_rpm = roundup(capdata_fan.min_rpm, LWMI_FAN_DIV);
+			max_rpm = rounddown(capdata_fan.max_rpm, LWMI_FAN_DIV);
+		}
+
+		/* roundup() may wrap, so check the raw constraint first. */
+		if (capdata_fan.max_rpm > LWMI_FAN_RPM_MAX ||
+		    capdata_fan.min_rpm >= capdata_fan.max_rpm || min_rpm >= max_rpm) {
+			dev_warn(dev,
+				 "Ignoring bogus RPM constraint for fan%d: [%u, %u] => [%u, %u]\n",
+				 LWMI_FAN_ID(i), capdata_fan.min_rpm, capdata_fan.max_rpm,
+				 min_rpm, max_rpm);
+			continue;
+		}
+
+		if (min_rpm != capdata_fan.min_rpm || max_rpm != capdata_fan.max_rpm) {
+			dev_info(dev,
+				 "Fixing up RPM constraint for fan%d: [%u, %u] => [%u, %u]\n",
+				 LWMI_FAN_ID(i), capdata_fan.min_rpm, capdata_fan.max_rpm,
+				 min_rpm, max_rpm);
+		}
+
+		priv->fan_info[i].min_rpm = min_rpm;
+		priv->fan_info[i].max_rpm = max_rpm;
 	}
 
 out:

-- 
2.55.0

