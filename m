Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090075;
	b=0KNWHVxzRcU7Z29BexW3sWjcu+n7P7XHbmrK4g47drlTgh65yXyy4mHo9Z4D6XYetZsa
	 tuwBO08UN2tGnA8vx6a/GknMAoi1DBgByD4yyMdg1rH92F+05MbwFj/JQxgqGyjbqU2Q1
	 mupvo4BvLeVVHwiHWXEIzGn7R56qnTl58Njcak3HuaKs3/MHdh4tOxgBjqdKjpCc1o8qH
	 Gza8uU5Mtmt0DZriCkqP4sRU+BFb+FVw2IBHye3xVmQL4y2TFSq+Txbt1aKjNAXbgGwed
	 FQzZ0BMgPpiw+qf+30LPzt7/anW5LEGKSVRxxnrJs2Ygg5HlTmy9Csqy0eT7a3YSd2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=yQZqeT32XiYIsT55jrBVxQn3HlpTirNOnUr+PawK5iw=;
	b=paxLvuszjWbT20QnjPMRR0VxsL51nl6dHP3SmEzNkjLozhhiYHoqzgtxqjmYX//tVcgH
	 +7AM4IHK70gvoGPKg2RLFU6BFL544Q7SLtRFmDy9D/d1xqFmOQLVwuT/iSwO+/8oiOAc7
	 JDqoG80sTKtKI2IQzYOEK6mNLYKEjuIZU8b331Qp1C8JwbfSKzq2TvEYrpHOGwh6EcsCf
	 zQmI7SWyOsp2N1hAt1uJ2p5R9JqK0e5A2RL17yhkDGzcHiKgaAYCilX2P0ovPmcRAzRdF
	 bkSAWxsVmzKbF/QYRagjnHYK4LhLZ83K39IsLT3xoCVyJaC/gm16kST1QfaOLJFDD8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6Y5nhd+;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461F2606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 15:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 461F2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6Y5nhd+
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc36c77d2cso1877905e9.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 07:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090073; x=1797694873; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yQZqeT32XiYIsT55jrBVxQn3HlpTirNOnUr+PawK5iw=;
        b=B6Y5nhd+kgZxMDqmsTJdnSovMyTMQDfQxBhHU8L5mRzrQT1fwK/MS6WyZDhvBV4Yze
         QmMODOc7w4Wfn7eGfewRSBx8qD7fKHpXipwge9kp+L4MoFe8Rz7jdlnc1WzPlwDcDVAM
         fFdZA68HJD5PAe8tjwibAolYtiHEV1/M87SyGHAVtQSfwQ8remn8YYcU8C4BNFetfCrf
         QYWgfUVNL4FLAqHgrVDaGeqSp8PB/0BBAEOG08QRVL6srz2Cxyi+nZghBnPw08c5CHvh
         x6ca5RHyaQ0J4pUi4XaAqGpTo1T1hhTKRWWdZBc8v/O9mI+TqY5z+KgIZ5CZ9bYZDMGm
         yM0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090073; x=1797694873;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yQZqeT32XiYIsT55jrBVxQn3HlpTirNOnUr+PawK5iw=;
        b=S4bbTVEeig1dsK76Qqr97RWMKdQNZGAdt/nQ1ohhYEDGkovfYsFIx6uv/SIbDiUOyI
         xwzmOnqQTiJms2L1o+WegPQV40nyPyYkliUrQBSckokTRdAuumUZS/pDqrdty9U4ZnzF
         m0f5RFKp9G5Lafjg0sJlTXlav0x/PhF8qSmn94B0dHdm2teg66vAZOBAZyFjoaIS/4Tp
         fslDmkdZ+M8RykJzKx0vDjaHmJOlZpCHQceNSeAj2iek4y+EC4nPbAzQWIXB//CfBXaM
         khw1pn0G5X1vwbzAN+LatmgD7/iGktWxZnkC6NTYPFvCunwmqJpxp657T0B3gjCwVPSO
         OUKw==
X-Forwarded-Encrypted: i=1; AL+hErHCuJobiofF6HPY9bLq13LmBEHegX1bEY+pxlWtN/yecJxM8e0a8fuzdV19A3je380qlp+nOks=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FY8VEt0k+QpKquh6DE0Q6atYMcsAR6dh77Dh5whcMXgk8x2rA
	5s0ADGNRSHXB7Nt8sVlOvZ15AF2YDYMntHax3Tzk+V0DTOvna1/5oC1H5tCxANZpM6U=
X-Gm-Gg: AZFdTZeVO283M4LUJ9QyWao9aO3nAMEtqBwosQVTE0TLlDl2/bi4x2iKuZWl6/y4aiv
	edxlTamnFgiqwv5cSS9lz5NAcJoGCwS1UfUMTZonmT+rYgSbQ3tI6k6dJrvZZ5wEA6wYd/vsrOy
	xN0HsuxuRzTRRMUUUrt+yJsatrVPGrfSRN/yeJ8xNOcduawNZYNnHq0uHphw8Qe7FbXOCG8BUx9
	S93kR6OVaIER1ymw3mgkHBk5aAMS14fj5XFtlRN8kMkxuj11MUsWpKQwCe89R5RnJEohP9T3LKw
	ZhhIJndjKy3IATVGqznHWZyj3SAdXGI7PR7EKA7dpA4kdP/2qvb9IjZb5juHxlzDMeq2vIbEERQ
	VmeHKKDNb1RKhdtSjV2v8C/hZdSNVFNJU7UAM+vR5Dkqh3kgg7nJYmK75xQ5+kPK9Syk1JRt/0p
	DhZ5wxDlh25Djl6TwWoyTn+KxV55gFs2jH6mk7b1scwllMJt8VU0jSsWeEesul+OqQnjW5AyweA
	v9RbdABp7wbo8q50wkASR6ynGkagaHbnImvTe5BeLxmwDpvcx3kJTnW54vFphFV4TU/lSuoSv4D
	3AeGxPLLrnc2TtfdTmWXR6UDY0oHK+0Murn+G/3W7dFu/DlKKroVfGMWITca4SznDpjT3+75/Jd
	TNuTV3yvY7MGDwJYYhMRUkUYkk0TFCBcMLuvW4BHTVA3nm22v4+8k/w==
X-Received: by 2002:a05:600c:310f:b0:4bb:d58e:eaa8 with SMTP id 5b1f17b1804b1-4bc34cb7b7cmr36232635e9.1.1797090073448;
        Sat, 12 Dec 2026 07:41:13 -0800 (PST)
Received: from [192.168.31.84] ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70df31sm178926425e9.2.2026.12.12.07.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:41:13 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Date: Sat, 12 Dec 2026 16:41:13 +0100
Subject: [PATCH v2] platform/x86: lenovo-wmi-other: Don't hide zero-valued
 attributes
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
Message-Id: <20261212-fix-lenovo-wmi-other-zero-valued-attr-v2-1-ff2ea7bdb8ab@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2O3Q6CIBiGb8Vx3OeAmbiOuo/mAcmXkigOkDLnv
 Ye2dfTu2d6/lXh0Gj25ZCtxGLXXdkzATxlpOjm2CFolJpzyknHG4KHfYHC00cJr0GBDhw4+6Cx
 EaWZUIENwcJYoqOKKikqR1DU5TMFj51b/2M/3JzZhL98dnfbBuuU4Etnu+2+yghVFlYsyCQUGv
 XQTjr2NRqrFGxk5F9d2kNrkjR1IvW3bFwaxLq7YAAAA
X-Change-ID: 20261211-fix-lenovo-wmi-other-zero-valued-attr-5ae70d2d078d
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Kurt Borja <kuurtb@gmail.com>, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797090072; l=6831;
 i=karpenkovladyslav227@gmail.com; h=from:subject:message-id;
 bh=FbEp+SJ8btycYpL8eONDXDUVZi6nxEHZJVbAAZD1Heg=;
 b=Q8nIhIif1wTY9VYVqBB275hgWRMGd5zSvem9Q+5AkWwAJIcTL/ihJOZxhtac7fNrMPHTIAGLt
 Y65FIacqGzYAbIQI29ZAttMEdUROcufkLyaOyAlU2XcMVYPbGaRT3J3
X-Developer-Key: i=karpenkovladyslav227@gmail.com; a=ed25519;
 pk=w7IGqmD9QlFJxWxRLOSj23do9QEIuVMCQHSHtzenNJI=

lwmi_attr_01_is_supported() probes LWMI_FEATURE_VALUE_GET for CUSTOM
(0xff) and NONE (0x00) modes and rejects any mode whose returned value
is 0. Because attribute visibility is determined once at probe from a
runtime value, valid attributes whose current value happens to be 0
during probe (depending on the active thermal profile or state) are
hidden for the lifetime of the binding.

On Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW), LENOVO_CAPABILITY_DATA_01
advertises gpu_nv_cpu_boost (0x020bff00) with supported = 0x0407
(VALID|GET|SET), default_value = 0 (20 in Quiet mode, 0 in other modes),
min_value = 0, and max_value = 20. At probe time GetFeatureValue()
returns 0 for both modes, so gpu_nv_cpu_boost is hidden. The same
happens to other zero-minimum attributes such as gpu_nv_ppab
(0x0201ff00, range 0..25) whenever they read 0 at probe.

Keep preferring a mode that returns a non-zero value, so attributes
visible today keep their visibility and cv_mode_id; only currently
hidden attributes can become visible. When no mode returns a non-zero
value, fall back to a 0-returning mode (preferring cd_mode_id) only if
capdata01 reports full VALID|GET|SET support and a valid zero-based
range (min_value == 0 && max_value > 0).

Across all eight capability tables (CD01-CD08) in the 82XW BIOS, only
CPU tau, GPU ppab, and GPU cpu_boost satisfy this predicate and all
three read real EC registers, while every stubbed GET has supported == 0
or no capdata01 entry. Legion 7 16IAX10 (83KY) [1] is likewise
unaffected: its zero-minimum capdata01 entries also have max_value == 0,
and its stubbed CPU FPPT attribute has no capdata01 entry. Requiring
max_value > 0 is a conservative restriction that also excludes entries
advertising support with an empty 0..0 range.

[1] https://lore.kernel.org/r/DG60P3SHXR8H.3NSEHMZ6J7XRC@gmail.com/

Fixes: 03bb5147da08 ("platform/x86: lenovo-wmi-other: Limit adding attributes to supported devices")
Cc: stable@vger.kernel.org
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
---
Based on pdx86/review-ilpo-next (f5982feac39a), on top of Rong Zhang's
lwmi-no-singleton v2 series (744ec3e964de). Backports to 7.1-7.4 require
adapting ctx->cv_mode_id back to tunable_attr->cv_mode_id; happy to send
a rebase onto pdx86/fixes or a stable backport if preferred.

Tested on Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW) with an equivalent
v7.3.6 backport (gpu_nv_cpu_boost exposed with cur=0/def=0/min=0/max=20;
write in Balanced returns -EBUSY) and compile-tested with W=1 on
review-ilpo-next.
---
Changes in v2:
- Drop internal ACPI object paths from the commit message (Rong Zhang)
- Trim redundant "current " from the inline comment (Rong Zhang)
- Join wrapped if-condition and dev_dbg() lines to use up to 100 columns (Rong Zhang)
- Pick up Reviewed-by from Rong Zhang
- Link to v1: https://patch.msgid.link/20261211141448.761440-1-karpenkovladyslav227@gmail.com
---
 drivers/platform/x86/lenovo/wmi-other.c | 50 +++++++++++++++++++++++++--------
 1 file changed, 39 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index 60c8a03f6..78ac16645 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -1327,9 +1327,11 @@ static ssize_t attr_current_value_show(struct kobject *kobj,
  *
  * If the attribute capdata shows it is supported, attempt to determine the mode
  * for the current value property get/set methods using a similar pattern to the
- * capdata table check. If the value returned by either mode is 0 or an error,
- * assume that mode is not supported. Otherwise, store the successful mode in the
- * cv_mode_id field of tunable_attr_01_ctx.
+ * capdata table check. Prefer a mode whose get method returns a non-zero value.
+ * If no mode returns a non-zero value, accept a mode returning 0 only when
+ * capdata indicates full VALID|GET|SET support and a valid zero-based range
+ * (min_value == 0 && max_value > 0), preferring cd_mode_id. Store the chosen
+ * mode in the cv_mode_id field of tunable_attr_01_ctx.
  *
  * If any of the above checks fail then the attribute is not fully supported.
  *
@@ -1341,10 +1343,13 @@ static bool lwmi_attr_01_is_supported(struct lwmi_om_priv *priv,
 	struct tunable_attr_01_ctx *ctx = tunable_to_ctx(priv, tunable_attr);
 	u8 modes[2] = { LWMI_GZ_THERMAL_MODE_CUSTOM, LWMI_GZ_THERMAL_MODE_NONE };
 	struct wmi_method_args_32 args = {};
+	bool zero_mode_found = false;
 	bool cd_mode_found = false;
 	bool cv_mode_found = false;
 	struct capdata01 capdata;
+	u8 zero_mode_id = 0;
 	int retval, ret, i;
+	bool zero_allowed;
 
 	if (ctx->initialized)
 		return true;
@@ -1367,26 +1372,49 @@ static bool lwmi_attr_01_is_supported(struct lwmi_om_priv *priv,
 
 	dev_dbg(&priv->wdev->dev, "cd_mode_id: %#010x\n", args.arg0);
 
-	/* Determine cv_mode_id, returns 1 if supported  */
+	zero_allowed = (capdata.supported & LWMI_SUPP_VALID) &&
+		       (capdata.supported & LWMI_SUPP_GET) &&
+		       (capdata.supported & LWMI_SUPP_SET) &&
+		       capdata.min_value == 0 && capdata.max_value > 0;
+
+	/* Determine cv_mode_id */
 	for (i = 0; i < ARRAY_SIZE(modes); i++) {
 		args.arg0 = tunable_attr_01_id(tunable_attr, modes[i]);
 
 		ret = lwmi_dev_evaluate_int(priv->wdev, 0x0, LWMI_FEATURE_VALUE_GET,
 					    (u8 *)&args, sizeof(args),
 					    &retval);
-		if (ret || !retval)
+		if (ret)
 			continue;
 
-		ctx->cv_mode_id = modes[i];
-		cv_mode_found = true;
-		break;
+		if (retval) {
+			ctx->cv_mode_id = modes[i];
+			cv_mode_found = true;
+			break;
+		}
+
+		/*
+		 * Some firmware returns 0 for unsupported modes/attributes,
+		 * while 0 is also a valid value when min_value == 0.
+		 * Keep checking remaining modes for a non-zero response first,
+		 * and only fall back to a 0-returning mode (preferring
+		 * cd_mode_id) if none return non-zero.
+		 */
+		if (zero_allowed && (!zero_mode_found || modes[i] == ctx->cd_mode_id)) {
+			zero_mode_id = modes[i];
+			zero_mode_found = true;
+		}
 	}
 
-	if (!cv_mode_found)
-		return cv_mode_found;
+	if (!cv_mode_found) {
+		if (!zero_mode_found)
+			return false;
+
+		ctx->cv_mode_id = zero_mode_id;
+	}
 
 	dev_dbg(&priv->wdev->dev, "cv_mode_id: %#010x, attribute support level: %#010x\n",
-		args.arg0, capdata.supported);
+		tunable_attr_01_id(tunable_attr, ctx->cv_mode_id), capdata.supported);
 
 	ctx->initialized = true;
 	return true;

---
base-commit: f5982feac39a9181dfacf83bd3ee93b6ec79c14c
change-id: 20261211-fix-lenovo-wmi-other-zero-valued-attr-5ae70d2d078d

Best regards,
--  
Vladyslav Karpenko <karpenkovladyslav227@gmail.com>

