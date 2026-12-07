Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666438;
	b=lwdomAQS6V9U72MLzPsqjH6AkdC8oQkn16tmQ/5WCNk/nr0P43GV0TGrhMqnUz2xI7tu
	 7kdJzYW8X9uoujVJkYsgrTayM4OrMZFtJWcStsuPatki9KHIO5n+yMSDHQxULUUAtMm/V
	 msW61eb2bBYVJdvCFi/274I1KTuHIdXV7JfpYUJQJeoc3+WCIou7gt4ZPqykE+iZ3WKCX
	 uiuQ00/OdyKKXedBdaPtakG/tSiNLgxEX1MqfvUM7w4hmIqG7dbTMJk+NPY5vfoKLYJrw
	 OGRts6SySxBPzgu85csUaB+f+FMsQE2J6OSakx2IdiB2EIok+cWSU1fk2USgSOiBpcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z0KtRHUHbjB+RX61qr3zOfmQGuSXNdx+HUBUatHYMQI=;
	b=lLSY6Hu6DlCZvVG0Ees4HopP/6c6+o41g7jNyK3moHICUoMkO0OEz1sJljGqbxW/8eX5
	 py0g8/FqfWyzTOavfsfREp7QmYZ3mxsTxNwCW0Bx9mXUYvOUG50vKt7VS/dm1gHyeaqnJ
	 S5/NydEncYUUKno4Y5Ga+3thWo8XgGyYcDQvw5MO3AY3YTw2WYHhk940UMS1il74TZ0R9
	 RNAdwBjv47i+3xwgFVPeQjZKxGnoyrimXByC6lQpF5SNxyxEeZFQYyaUSLhfKIL8QR54F
	 dKz3y+V11OAarq3NX34JyMTrxRKd3pL2u0HaL94/3B+nUhyfSlsZwDpQAkoQC17hY5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZwCP/ZPi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30835606A32F;
	Mon,  7 Dec 2026 18:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwCP/ZPi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1600F1F00936;
	Mon,  7 Dec 2026 18:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666437;
	bh=Z0KtRHUHbjB+RX61qr3zOfmQGuSXNdx+HUBUatHYMQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZwCP/ZPixIqQ+DaNm+9soAIDioqJVyTbVRWU+SAtqYAoQ26oDX81juHjnkMuRssUN
	 cxDgvCgcbx/y9jJa4ZeCl/Ra1h9Uze56bsa6CTXuTzwNCDSJGOuhES/0/Xfd22M1IJ
	 zvOaIAJMTBmXb9Dx+XVt/f9hWns9dpgh+S7LjxjGESZAgIcq8ciWXk+rUQkzWbr4zn
	 KOhHYPCFu6oXrZ3ipKbQUnt08JZ6iDJJzbQi9Fj6HBR/PcHiTT8Y3k9qpAlZjiFHFN
	 +JSOiRwPgulyEFcxDrX7Zi/TF6/v5WSABLzxRXYxzphRSs0J3y2la5CB3FEhU0QTRY
	 EWbYueI7uw6fQ==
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
Subject: [PATCH 05/10] platform/x86: hp-bioscfg: Store sysfs kobj only after sysfs_create_group()
Date: Mon,  7 Dec 2026 17:42:52 +0000
Message-ID: <20261207175250.1097664-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207175250.1097664-1-lee@kernel.org>
References: <20261207175250.1097664-1-lee@kernel.org>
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
2.56.1.915.g69d5ec7298-goog

