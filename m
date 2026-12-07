Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666241;
	b=N1d8ypcGZ+m5nbq8ERuExYUB/NzGl3utg/oCArT+nGSBIw8J6/NZSMaS0EvAtDGlIQer
	 OJlMR1obg7ELvxwIam6eG7qabMGfpFGW0lUZSit1uwKy4GRFpT12WOYusLkEl759R75Sa
	 pLyCNKiNDITtC11UuDC8H9oTqbjq7AxUC7I+Mn3dr2g90rSRh9ONK3FM6QQz38OSdWCX/
	 XRcMXvBBVq7B+zJmYW4AWPgaVN8Fs1y2GT9hP6ZwKhzIFL9jjkT4tLYYJyrBwLjvw/twt
	 M4PzoJRvSYQWIBBhVRLM2e6lDrKtTpbIwQcO0BRUtp7wSdOqh4rTQDYc6rTf6yWsEaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666241;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HABoaWUTz6T5kqEIUa4dDnCUHmkPmhFmf5JkfXanA5Y=;
	b=WZf0DRHhvcvvPdiGK2NZJYycF1W3D36cMA8hL6QwS36pviPorHg+Fer7ixcIi+bS/4EN
	 dxKJxeEPfo+igULEwtN5iDc5soxt3ILBVh+GPrD+9uGkobWrUPq2sGw3kVJr+NAyQbOn8
	 J04jpL1KR1tZxjKzo/2ZXkRRenjyP87d3YHQK3gTf69NQCYmLf01GRhCHzSz9dnTA2Ou6
	 J4IYxGcN5dXtBxiYH8JTzg1+gSxsmXZ+1fWigHNq4Y53YwE91OSXl1NcaY1EBkqkCVfkR
	 n3/qjC1fkzsELSHLCB+vcvjjXEaeCJGjb7SxL3W2DPhLVVeR4MRG9dsBB9vIb4zykVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqfTmR8l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB67606A31D;
	Mon,  7 Dec 2026 17:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqfTmR8l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36DCE1F00A06;
	Mon,  7 Dec 2026 17:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666240;
	bh=HABoaWUTz6T5kqEIUa4dDnCUHmkPmhFmf5JkfXanA5Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DqfTmR8lZrilV1OIC02d54CVcxPmyyWGO19cjPPqPVs6zqyjzlDVnbQtB87R+W/FE
	 HcSf5AGgf7PDaFgUAMIJ27oE2GXsLfgefcKtNktSdyAi7xjEqfTXdgqPwGwo2B2o0r
	 P59S1+ikrRd83Eq4pxJ1od/FnM6zJVHGMDNduY/rycJuz0rF5tsp5LofAzkJOSB8+F
	 Sir7gTbgmX5UbeernYQhV0rWG9Uw/ttn0N12AtsMprLwnIEetdlfTLRYSU/jY1s/5z
	 RhDDq58+ykZwr2Vs/omtPYI9DEeDOkdhp2/i9r9bfPi0LUNcy6eXa6zFjFKsA5rymc
	 5IEaHrr5PVREQ==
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
Subject: [PATCH 03/10] platform/x86: hp-bioscfg: Propagate negative instance ID on attribute store
Date: Mon,  7 Dec 2026 17:42:50 +0000
Message-ID: <20261207175250.1097664-4-lee@kernel.org>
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

Both ATTRIBUTE_PROPERTY_STORE() and store_password_instance()
call get_*_instance_id(kobj) and skip validation when the returned index
is negative while leaving ret == 0.  Subsequent code then indexes
bioscfg_drv.<type>_data[i] or bioscfg_drv.password_data[id] with a
negative error code, causing an out-of-bounds memory access.

Propagate the negative instance ID into ret so the error path is taken.

Fixes: 5f94f181ca25 ("platform/x86: hp-bioscfg: bioscfg-h")
Fixes: 8646a3b5ee3a ("platform/x86: hp-bioscfg: passwdobj-attributes")
Closes: https://sashiko.dev/#/bug/linux-a0630072-c3ab-4ff3-990c-00e48d8d73e2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h              | 2 ++
 drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
index 94619c034187..1aec8a356e35 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
@@ -335,6 +335,8 @@ enum hp_wmi_data_elements {
 			i = get_##type##_instance_id(kobj);		\
 			if (i >= 0)					\
 				ret = validate_##type##_input(i, attr_value); \
+			else						\
+				ret = i;				\
 		}							\
 		if (!ret)						\
 			ret = hp_set_attribute(kobj->name, attr_value);	\
diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
index e7921d9295e0..e58b1a457347 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -103,6 +103,8 @@ static int store_password_instance(struct kobject *kobj, const char *buf,
 
 		if (id >= 0)
 			ret = validate_password_input(id, buf_cp, is_current);
+		else
+			ret = id;
 	}
 
 	if (!ret) {
-- 
2.56.1.915.g69d5ec7298-goog

