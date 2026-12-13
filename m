Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797182060;
	b=EM7hs6xsFwcGVDIy9GHU0WcEI4dnmbKfY1hgGMti2QmhN01TIjog/zFnXXd079TszOTj
	 BumQ8nyt3Ksi7JDcbToA6pu0bOHW8S8aSdSHg73+PLKWZ9NGv7Fne2wX2B3WmAcFqB44g
	 hvTk7fmRcSxXG2S8ttnSJcPgFncgjmx5RRz9icQgfV0m4zCjJKgXYwvFE9Yg7jqX66kZT
	 FLCbg+SVQZmtatU4NMma+y2My5HzjpI+muOvP3TqlCdHFz/W7bsMt5W8iDwxksOQzuKFm
	 c4prF/HmL8oWFb5ygcLSOKwn3qnrlJIWXJPvCvbNvEyiOwGtAoaf++71KQ9wRmsbi2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182060;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=5alPicX6lUrNBn9ncEW3k8rsu6qH5lKBByArFqyc9nw=;
	b=2x8BSDsFZKWW53LgUITI2VmaqVe9EZMfxjyJkas54cI18LTqzzKnrCqBhCvencZOek/d
	 XGemYa1Omt6JTqWS+Y64I0MGg8PMb3FPub/NHuCTvDmysvECH9bIuxesvKsY8/nDYtD5V
	 1Vkep6Cav5nxr4AewIltUalTsggLmTEiYfdm3VExHjtDwqDCEe08WCMGHw5lcWrx5GwOz
	 i73L6z/kIs2CmeD7aEIFCrRIXv75/1se+9pblNEItopFzHMWIa/G1qGORK0g7OakRcQNh
	 ZjL/cL0RTX0u4KGcs9uSueJ/672VCY3CpnVGUyuy7108Ti7v87mrbyC8LccnD6CaGUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=fcmA0Ngk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A05606A31D;
	Sun, 13 Dec 2026 17:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=fcmA0Ngk
ARC-Seal: i=1; a=rsa-sha256; t=1797182015; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=DKXiesglfJMx+Jv2HkrTUyh7JhvSCc7Nx+Z1jPK7W4XvlnKUoaIkwcYGyo17D3OYNi2GGAGN0SocqoH9LN4lIA/kbR4I6edSDPMTMCXW427ZK24P33SOkuZkGZhcKu8TO/iGPGgJYsZGFDGwLEsSYmhL2YiCHm37lFo/P1lCE6A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797182015; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=5alPicX6lUrNBn9ncEW3k8rsu6qH5lKBByArFqyc9nw=; 
	b=e5eHY6+5ahotynPCCjuEhb8G09REFC2Yf2cejNqC4jvARMao/oJjRAIf2RJt1F8DiW0CmSnbijOTPaiO9qLeiKzqnF5RsyBUj4Mw1axutrtKEYsbqoZBBkHm6y+9AA865AQgrUaoXLpWygyGAYbyGiAnwvisPnovxrSm3bAEy+I=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=fcmA0Ngkyw0Zs8waDX/H+3BloVqfDzThM/6B4by0aFZ3p+cG8r5eh3s66+d8HK7KUZbFfCi5Sewm4dHpfjeKMONZzRbsdAi2WTTkflPZCT1LQ7gUsCUXZHQRDTNdMDCtBhk+pcIpTYA2+BcYFmlEnOeJJcVfDvJQRHTO/F4Mi1R6PG1raHK99amo9wstYaEwXb45EAojJ6f6br8VvfEb/la3zsMKFoY+QStS7DBkV1MR6afLjQWjxT5bgURi6uThPMLBsmQEL2lfueY8TlPEpRsFGWlFSxMlOGoEP0h5yEaTTGv4gXJpemdygFbGSuJuncvoPLMfh49HbYtuLlKB2Q==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=5alPicX6lUrNBn9ncEW3k8rsu6qH5lKBByArFqyc9nw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797182012868814.4103625783835;
	Sun, 13 Dec 2026 09:13:32 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Mon, 14 Dec 2026 01:12:51 +0800
Subject: [PATCH 1/6] platform/x86: lenovo-wmi-other: Don't hide zero-valued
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
Message-Id: <20261214-lwmi-fan-pwm-v1-1-b4d6d62811bd@rong.moe>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
In-Reply-To: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Gabriele <rocchiagabriele@proton.me>, 
 Rong Zhang <i@rong.moe>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>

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
Signed-off-by: Rong Zhang <i@rong.moe>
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
Changes in v1:
- Picked from https://msgid.link/20261212-fix-lenovo-wmi-other-zero-valued-attr-v2-1-ff2ea7bdb8ab@gmail.com

Changes in original v2:
- Drop internal ACPI object paths from the commit message (Rong Zhang)
- Trim redundant "current " from the inline comment (Rong Zhang)
- Join wrapped if-condition and dev_dbg() lines to use up to 100 columns (Rong Zhang)
- Pick up Reviewed-by from Rong Zhang
- Link to v1: https://patch.msgid.link/20261211141448.761440-1-karpenkovladyslav227@gmail.com
---
 drivers/platform/x86/lenovo/wmi-other.c | 50 +++++++++++++++++++++++++--------
 1 file changed, 39 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index 60c8a03f6ab2..78ac166456ab 100644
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

-- 
2.55.0

