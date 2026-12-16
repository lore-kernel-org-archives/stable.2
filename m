Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433049;
	b=C6YaeYp42C25rar8yNlKrc0cloXa51IgOqxmJNwPaV1QHI5TRO3mFRSpBMXRdye1HFMU
	 pE9eOJDhSfcxw95x2OcIkYld6IuV+PhF0rNCW+BkouvM5WfbPLl0QoU5mjUP1OZzF8d2J
	 8A30/l0+v/h+8AgXwlvqkRtrNx+o5YFohhSxV860C2NcrIHS6Gu0q9GMgY5bR4ploJlbq
	 UGkd50sr4o2Hmp0Eh1sTvsgwgSEx6o2p7JkAcRVJoMnfGBjThNh2A9aEqSaBKAk3zCKB4
	 Nt60cp3TBpZEqCCI7TZ5XkWOQZoQyRvZtgT6AZeJSKylaBBG/XJOsZy6IV/Z8s8j1GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EWjG5jCXsfVWXtbCJlhoMCnIRWp9W5tHbNAW6lM/K5o=;
	b=Ww00dMon5MlVN416tQhlotl7OPVK37IwWsEnDuJ9Kn0TwEX993EDcasrKuAVme+SG8kb
	 0Pfx3phE0qw1N938gCToGyhSFzfSOKRschTQ9/s3JgCUUwz9QKD8Kr7obU2Q5KkhBtD7m
	 bunXCR4rlilFKirXYtgeOAev7bZraD3XzqkZPGqiHC+ThW+rvaXQbVMsilpISmDG74LeK
	 GzOnwiUgy5BpAAIM3k843sblMS8VpXJVA5Xc/SSAuhFb1lJzIlgi7l9l8x1X8VmeSGzlE
	 Y9Lve9KxO5taixMrrp25OJG7b40H7n+f+ETK6PhAxSroilw9fV9W76GAAUxlhoJWSLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C89Jy3Af;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA37606A32D;
	Wed, 16 Dec 2026 14:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C89Jy3Af
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FD0B1F01562;
	Wed, 16 Dec 2026 14:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433049;
	bh=EWjG5jCXsfVWXtbCJlhoMCnIRWp9W5tHbNAW6lM/K5o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C89Jy3Af/AYI08c5TgZLDcDuTXruDT/tk+xx0aXOCUgnQHap7/eSspPjaLAdtmT4L
	 teQRHXw36v1ngpSE/auHSA3dhEmnwvVlfK1SZ2rdRl51eo2XTAOj5blvq7SK7f3ws9
	 XQhytgzsvN3SuUF5RMlMY1mR9hRgn0cy2rl6Cv+BYIbSyIgmP73b7yEIjjONVkKaup
	 ePsaQT83AI2J1FHFaq0YMEDPHkhG5yuW4Nn9ezlPnAJYh8xJRx7N0CxKFVR2QlNAa5
	 VSWw93c18cmFPh5oNZvGMEO8Qg6kgd/IUgofwGWpGrd22AgqMCpt9lavLdtL/u7pg9
	 7NkKGiQqEb0/w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jorge Lopez <jorge.lopez2@hp.com>,
	Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Rong Zhang <i@rong.moe>
Subject: [PATCH v3 03/10] platform/x86: hp-bioscfg: Propagate negative instance ID on attribute store
Date: Wed, 16 Dec 2026 14:55:45 +0000
Message-ID: <20261216145656.2305738-4-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216145656.2305738-1-lee@kernel.org>
References: <20261216145656.2305738-1-lee@kernel.org>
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

Both ATTRIBUTE_PROPERTY_STORE() and store_password_instance() call
get_*_instance_id(kobj) and skip validation when the returned index is
negative while leaving ret == 0.  Subsequent code then indexes
bioscfg_drv.<type>_data[i] or bioscfg_drv.password_data[id] with a
negative error code, causing an out-of-bounds memory access.

Refactor both helpers to use __free(kfree) and explicit error-path
exits so negative instance IDs are propagated immediately instead of
falling through with ret == 0 (preserving hp_clear_all_credentials()
on all post-allocation exits in ATTRIBUTE_PROPERTY_STORE()).

Fixes: 5f94f181ca25 ("platform/x86: hp-bioscfg: bioscfg-h")
Fixes: 8646a3b5ee3a ("platform/x86: hp-bioscfg: passwdobj-attributes")
Closes: https://sashiko.dev/#/bug/linux-a0630072-c3ab-4ff3-990c-00e48d8d73e2
Cc: stable@vger.kernel.org
Reviewed-by: Rong Zhang <i@rong.moe>
Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Fold Reviewed-by tags from Rong Zhang and Muhammad Bilal (reaffirmed/given on v2)
 - Keep Mario Limonciello's v1 Reviewed-by dropped following the v2 rework
 - Rebase onto latest linux-next

v1 => v2:
 - Refactor both ATTRIBUTE_PROPERTY_STORE() and store_password_instance()
   to use __free(kfree) and explicit error exits, as suggested by Ilpo
   Jarvinen

 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  | 41 +++++++++++--------
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  | 32 +++++++--------
 2 files changed, 40 insertions(+), 33 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
index 94619c034187..8a3e21c7d483 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
@@ -8,6 +8,7 @@
 #ifndef _HP_BIOSCFG_H_
 #define _HP_BIOSCFG_H_
 
+#include <linux/cleanup.h>
 #include <linux/wmi.h>
 #include <linux/types.h>
 #include <linux/string.h>
@@ -322,30 +323,36 @@ enum hp_wmi_data_elements {
 					struct kobj_attribute *attr,	\
 					const char *buf, size_t count)	\
 	{								\
-		char *attr_value = NULL;				\
-		int i;							\
-		int ret = -EIO;						\
+		char *attr_value __free(kfree) = kstrdup(buf, GFP_KERNEL); \
+		int i, ret;						\
 									\
-		attr_value = kstrdup(buf, GFP_KERNEL);			\
 		if (!attr_value)					\
 			return -ENOMEM;					\
 									\
 		ret = hp_enforce_single_line_input(attr_value, count);	\
-		if (!ret) {						\
-			i = get_##type##_instance_id(kobj);		\
-			if (i >= 0)					\
-				ret = validate_##type##_input(i, attr_value); \
-		}							\
-		if (!ret)						\
-			ret = hp_set_attribute(kobj->name, attr_value);	\
-		if (!ret) {						\
-			update_##type##_value(i, attr_value);		\
-			if (bioscfg_drv.type##_data[i].common.requires_physical_presence)	\
-				hp_set_reboot_and_signal_event();	\
+		if (ret)						\
+			goto out_clear;					\
+									\
+		i = get_##type##_instance_id(kobj);			\
+		if (i < 0) {						\
+			ret = i;					\
+			goto out_clear;					\
 		}							\
+									\
+		ret = validate_##type##_input(i, attr_value);		\
+		if (ret)						\
+			goto out_clear;					\
+									\
+		ret = hp_set_attribute(kobj->name, attr_value);		\
+		if (ret)						\
+			goto out_clear;					\
+									\
+		update_##type##_value(i, attr_value);			\
+		if (bioscfg_drv.type##_data[i].common.requires_physical_presence) \
+			hp_set_reboot_and_signal_event();		\
+									\
+out_clear:								\
 		hp_clear_all_credentials();				\
-		kfree(attr_value);					\
-									\
 		return ret ? ret : count;				\
 	}
 
diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
index e7921d9295e0..42fc1a8246cd 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -90,30 +90,30 @@ static struct kobj_attribute password_is_password_set = __ATTR_RO(is_enabled);
 static int store_password_instance(struct kobject *kobj, const char *buf,
 				   size_t count, bool is_current)
 {
-	char *buf_cp;
-	int id, ret = 0;
+	char *buf_cp __free(kfree) = kstrdup(buf, GFP_KERNEL);
+	int id, ret;
 
-	buf_cp = kstrdup(buf, GFP_KERNEL);
 	if (!buf_cp)
 		return -ENOMEM;
 
 	ret = hp_enforce_single_line_input(buf_cp, count);
-	if (!ret) {
-		id = get_password_instance_id(kobj);
+	if (ret)
+		return ret;
 
-		if (id >= 0)
-			ret = validate_password_input(id, buf_cp, is_current);
-	}
+	id = get_password_instance_id(kobj);
+	if (id < 0)
+		return id;
 
-	if (!ret) {
-		if (is_current)
-			strscpy(bioscfg_drv.password_data[id].current_password, buf_cp);
-		else
-			strscpy(bioscfg_drv.password_data[id].new_password, buf_cp);
-	}
+	ret = validate_password_input(id, buf_cp, is_current);
+	if (ret)
+		return ret;
 
-	kfree(buf_cp);
-	return ret < 0 ? ret : count;
+	if (is_current)
+		strscpy(bioscfg_drv.password_data[id].current_password, buf_cp);
+	else
+		strscpy(bioscfg_drv.password_data[id].new_password, buf_cp);
+
+	return count;
 }
 
 static ssize_t current_password_store(struct kobject *kobj,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

