Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178549;
	b=TxemZv2z5Gn6qWyrA4zrMo2Qo05TxMWWxGL+JOsGOpuq7Mq7TB7Wk9IrX3PCa3YjW01T
	 QhxSHmqiYlAcRhqL5NT1ypuqjM8gn8yvTh4dfz3xqljbaYrMJmNE3cr12lvd3O1nCUd52
	 fHX+RNRF2NitFh81Y8p089kdqhlbxv/86rvqRZeL3NJiltpbpEcP1xzm48T+YQqQT5bVE
	 4o3ScGJkZf0zB6g/jv/zeRqHdh4gibLF2+KdaQBUcyQt6oAClsE7mxldzvas90KJgYvlP
	 XDY81Wr4vpAcOvbrEnr/xC0GmMfZcLegz8CGFkqF11qrcdgjjjsCudoI/o0rjJ/spbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178549;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5R/zrZkxOrLaC7htXX8qlsF/04+XOHD6HY/raEx+Hjk=;
	b=2s3ShGzQBcUx8GcAYsIOy11de2I7MpgxhL8pi3+7RlNeUy65Ci9dNnyj/1t+DzDgZ3fz
	 Vj4x+UZKz3Xo4tqnXYgYsurF8rdJ0EPEkH1pN/MWXOShPGqPw3Rgwv3M1iIGSIfsPUeft
	 /5IzrYPH3YSPlCnHfe4CmeNWELHsXZpPXOV/Zm/NJT3av9cUufpLr+Cd5HZ2O0TmAmjuD
	 W8Yvhaikr5//TPv2WU36htCjMGEOpBmNW23r7tdL7CZDMDcqYYcCkF99vs2WWgKxOqw71
	 QfKU1/j7rM1pu6/LlPAie9fLTMrcxp+HOM2WIjAQNA/HkeZv/A5h43JSneg3PxT2Pyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G27JsI4h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7028B606A329;
	Sun, 13 Dec 2026 16:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G27JsI4h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46C5C1F00936;
	Sun, 13 Dec 2026 16:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178548;
	bh=5R/zrZkxOrLaC7htXX8qlsF/04+XOHD6HY/raEx+Hjk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G27JsI4hd5qUoP+LxpiCVDBSG3V5xwNC+Q/1/kxABhBpnAp/uIwvl8UVWxwag6m8K
	 fH6g4dgmjniIpQFcP8/De9XQKyr4e6758lhCEvoQWL1XE2LLXfbOSjw/95ypZfFVyY
	 YHgwTDK0+C335urk9fPQnchmgJfEVeiv0664LguxLktb4wqvagPpD7M8YfFsb3SNr+
	 +7DULxv+MWx7/xrSBa2Nvy8zmCP/zT2Mh2lHQbdWO/6ehyGNuWD9xrqBp0YKG27uXL
	 9+1CmIO1t145U53+kUhlT/lrpwi0wNmdxDhgw8xo52Zcw5Q9eF5OvgCPjR0W0jqoqc
	 wf2agfnBSAA2Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jorge Lopez <jorge.lopez2@hp.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Muhammad Bilal <meatuni001@gmail.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 05/10] platform/x86: hp-bioscfg: Store sysfs kobj only after sysfs_create_group()
Date: Sun, 13 Dec 2026 16:13:23 +0000
Message-ID: <20261213161447.3225155-6-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---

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
index 856e836897f2..6464008253c7 100644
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
2.56.1.987.g2ec0ab4260-goog

