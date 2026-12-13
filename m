Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178525;
	b=iul/c/74TeZf+/rarGy35UhloSq5KQnIAm6dBzGrn513zfm75fashHItFkC9qWWPR25a
	 WCrA4HI6ZqEbKoItnEPGdibfi86fbpzxuBqEgrSRp29B1pJxCo6V8LRaj41dAfWOsdlUm
	 D+jLDH7n9ZeInfPto8Z73fmDCPIcuD4sM4N1ZSXgEQA3NpoZ4IcgdZycIeOr+vMHLQFpy
	 4t/N+vAX66qPltna9e0CygzeQAhLj+rZba0QIg3+9l4YjK5GQoUHbvV2YsBTdjKksJgXK
	 uDPNWgpzSSxck79crbSceEAVqmILH1cTUt/fE1yGOpkYyWrnUcJ4BJRUmvJZq5n5bLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178525;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dZjIe5BKP6eMJDG/N+Geg3BgPwU3Y3S67LLn5kGpvQ0=;
	b=P7/4NhoNbIz1d9U+MVF2Mr2jdfJaN+9gY/Vy1qJrIyrQ8BuPl4RImdd6YcaQwgco/Zs9
	 p6H7V0KotmKKeBxB1I5D/FOxQ/ADJYliJc4PdPM8Vxc2Pjk5YUNXBmPu6PWBX2Csn4sG0
	 wXbE+u+FjT1VJSt9ih5DQpSXdZzEY+M2+0PkBHG2R3kMYTchIgybweMbO24P0nA+R8MHb
	 6ZdpCMRA3bc1TqqEKV9SEe9GO+F22IGU5v1l9i7G6caygQxnrJf0Ug8AeEx3SS7dfcYSX
	 73kYgsJyB7wxKLmJE0XhOe5RTWUCW3rf77PXUKBd/tQhb4YiOKNV2C5XrtCSYSLDLyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHOAhAmR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F2860A261E;
	Sun, 13 Dec 2026 16:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHOAhAmR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B1CE1F01570;
	Sun, 13 Dec 2026 16:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178525;
	bh=dZjIe5BKP6eMJDG/N+Geg3BgPwU3Y3S67LLn5kGpvQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CHOAhAmR9ZDlM7HI3rxsTehKJVFpOF1pppDsCm2NkWMzceEHMVs5vCO87geR1x0X6
	 1xV79qdGBz8lOc+NaGORGlx1VAnYW0/6xTxV+VdDijTWu4pvnr455/1L1kW8r4AEgw
	 3voLWWYLFaspC5I6GSjuV99Jb2FRGEs06ye2tsZLPLCJnUOqgwXI5IyIp4Rn2RQkjN
	 75Z6RIJFRjaQz0L4hXZ9C1coP2GroBKbpyPoB3pB/Kqdv5vAF9bpXvBKAWawGxc/jX
	 nfNdUbSaoMvfvJ7VHDV2NJbIU5iPF1uHY8/7JUQwXU52/vKSsBJoBnA6wyIQUAk6jq
	 not4eqeW6bt1w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jorge Lopez <jorge.lopez2@hp.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Muhammad Bilal <meatuni001@gmail.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 03/10] platform/x86: hp-bioscfg: Propagate negative instance ID on attribute store
Date: Sun, 13 Dec 2026 16:13:21 +0000
Message-ID: <20261213161447.3225155-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213161447.3225155-1-lee@kernel.org>
References: <20261213161447.3225155-1-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---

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
2.56.1.987.g2ec0ab4260-goog

