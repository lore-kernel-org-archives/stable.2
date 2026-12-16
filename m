Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433069;
	b=mA8o4l9fwJYciZfcmawOAcWOS0ZGZVkkC4biUWUWIuuvFgCCtJV4bpLm/B5beL39wr2Y
	 DaU0boveBUU8pE0zMZTgsAhzboqv+Et8fen2+ic/lkAfPJ9PshryZzSKB22Jal9/lMhVt
	 CqYHfMPWNuBmcYwhWeO2Z26OmBgP3FYzLxgw8AZi19tiCpwxIDsSJ+JWC6fRw9dIKSox8
	 uEItpmUVkQmg3+ipUsHDMch7DWt3uCLeH0fVDeWlSs+qmW2Ia/tm430Q3ACb4YSbw5TFM
	 /GkFpaULvIX5uIkwVoB255JmU/m4fUvnM7Zn/1iiE+d07eELUJNTS4trN7PkerysI6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433069;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D5SwHLiu70A/SHRwNaMoTcpQr2b5wYG3MJxggXa1ARo=;
	b=axYKXXqQoS02yr8hXi8n+VxKmvPWyYZyzZkl7LdWn4Moi6HXqHv1wjlnjko50ulpDIDH
	 stcNFlXH68Xo+rAUl6XPZn0NLbc6rSCSSag9WdXP+Toq+SaG1qajh/vzYf1WlhlqVz3Av
	 m73j5Y4XGyRL3P/cOuP4BPxIyZTGhtVHQ4LGkoWq35m0k7AwJ9sMpsH+RXd3Pl6o4haDN
	 rh/yHMe4FPkW8gkVdGv1TQOyOaU7GqdqIUU/cdN6ON24s7SvSRkTxqjj8bhzb/ViT1OTK
	 bQuDtKv8Qx7dhHqR+Hbd8+O9A7lcrCy//jBMJOOpYgpE2vV8XN1+YoB3b5UnzmMFmpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j451dW0Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9996606A31D;
	Wed, 16 Dec 2026 14:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j451dW0Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37E7C1F01562;
	Wed, 16 Dec 2026 14:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433069;
	bh=D5SwHLiu70A/SHRwNaMoTcpQr2b5wYG3MJxggXa1ARo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j451dW0ZVjmsuSebIhqO7Iwva5EDwcP0n7McKZ9buWBNQZaqFB5ckSVxfcNSd1Ohb
	 ZM+w4bitHZD6CtNXg+MZaQTgGNznQAeXfZ9sZw1DMI2l4kkXrsTUahQ9hndOYRl71o
	 U+0Q72n36JUs46oeUGCDNeQdgckFDxyU+PSq1cbVIIOjbsFmEIbr0gvWoHJFDPewtU
	 bQzLIlgNAmLf3rlZJTIJ22dCMn0f8MhmTUlzACeiYW46BAww8CRuSE0t0TdDdxwHF9
	 EU6gR9IsgVlpzUt62PCmmq2vR37Opoz77RQQ9jcpjwwcgSmHghl7uyrTfVFbgxJgmZ
	 wDv9JT4HBJo3g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jorge Lopez <jorge.lopez2@hp.com>,
	Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Rong Zhang <i@rong.moe>
Subject: [PATCH v3 05/10] platform/x86: hp-bioscfg: Store sysfs kobj only after sysfs_create_group()
Date: Wed, 16 Dec 2026 14:55:47 +0000
Message-ID: <20261216145656.2305738-6-lee@kernel.org>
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

hp_populate_secure_platform_data() and hp_populate_sure_start_data()
record attr_name_kobj before calling sysfs_create_group().  If
sysfs_create_group() fails, the caller frees attr_name_kobj while the
stored pointer remains dangling, causing use-after-free during cleanup.
Furthermore, hp_exit_sure_start_attributes() passes
bioscfg_drv.sure_start_attr_kobj unconditionally to sysfs_remove_group()
even when it is NULL.

Store the kobject pointers only after sysfs_create_group() succeeds and
guard sysfs_remove_group() in hp_exit_sure_start_attributes() with a
NULL check.

Fixes: b2715aa2e135 ("platform/x86: hp-bioscfg: spmobj-attributes")
Fixes: 63e8f906e94e ("platform/x86: hp-bioscfg: surestart-attributes")
Fixes: f40f939917b2 ("platform/x86: hp-bioscfg: Fix error handling in hp_add_other_attributes()")
Closes: https://sashiko.dev/#/bug/linux-ce3cd227-2289-4501-b9c7-f442c15c7a81
Cc: stable@vger.kernel.org
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Fold Reviewed-by tags from Mario Limonciello, Muhammad Bilal, and Rong Zhang
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 .../x86/hp/hp-bioscfg/spmobj-attributes.c         | 11 ++++++++---
 .../x86/hp/hp-bioscfg/surestart-attributes.c      | 15 ++++++++++++---
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
index 343b2356943e..721185714ecb 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
@@ -366,9 +366,9 @@ void hp_exit_secure_platform_attributes(void)
 
 int hp_populate_secure_platform_data(struct kobject *attr_name_kobj)
 {
+	int ret;
+
 	/* Populate data for Secure Platform Management */
-	bioscfg_drv.spm_data.attr_name_kobj = attr_name_kobj;
-
 	strscpy(bioscfg_drv.spm_data.attribute_name, SPM_STR);
 
 	bioscfg_drv.spm_data.is_enabled = 0;
@@ -380,5 +380,10 @@ int hp_populate_secure_platform_data(struct kobject *attr_name_kobj)
 	bioscfg_drv.spm_data.signing_key = NULL;
 	bioscfg_drv.spm_data.auth_token = NULL;
 
-	return sysfs_create_group(attr_name_kobj, &secure_platform_attr_group);
+	ret = sysfs_create_group(attr_name_kobj, &secure_platform_attr_group);
+	if (ret)
+		return ret;
+
+	bioscfg_drv.spm_data.attr_name_kobj = attr_name_kobj;
+	return 0;
 }
diff --git a/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c
index ad80d62ca9e3..8556dab4733f 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c
@@ -119,12 +119,21 @@ static const struct attribute_group sure_start_attr_group = {
 
 void hp_exit_sure_start_attributes(void)
 {
-	sysfs_remove_group(bioscfg_drv.sure_start_attr_kobj,
-			   &sure_start_attr_group);
+	if (bioscfg_drv.sure_start_attr_kobj) {
+		sysfs_remove_group(bioscfg_drv.sure_start_attr_kobj,
+				   &sure_start_attr_group);
+		bioscfg_drv.sure_start_attr_kobj = NULL;
+	}
 }
 
 int hp_populate_sure_start_data(struct kobject *attr_name_kobj)
 {
+	int ret;
+
+	ret = sysfs_create_group(attr_name_kobj, &sure_start_attr_group);
+	if (ret)
+		return ret;
+
 	bioscfg_drv.sure_start_attr_kobj = attr_name_kobj;
-	return sysfs_create_group(attr_name_kobj, &sure_start_attr_group);
+	return 0;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

