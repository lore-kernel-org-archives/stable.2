Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433106;
	b=mrqKFWNi/fXFfYt5Rq3Ghox83kL+rI4cQrAG9POHOaLrSiEtJ81vKaBQC9w3RBevkZ7U
	 T49nxv3g/6xXynBCHTR81bWvIvYXmE/HKWrOy0/JvDecRaFMKYiBYpmKLOVt+WP/Cwj05
	 1j4yOcvGTFyq3tZnICnWz59beayeE3HIPnpMlPPXF5B55G+V6r4wmdwYzTXUbIqbl+Dsp
	 oCF8/VxkdI9adLe21KrtzIU44FV343CCZyCT1BRp7xiUPWMmoamnTBDYTlUEZgaEVd52w
	 rYoKmFxAYRjrvnEQdMMAa9CGdpBZrqgLFRwsiWbun60aRQobRzGkBqwP8vELAaKOBLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433106;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZCKT01sQTWZu0fKcV96QEX/wAJUy19tgZu2w2CSgt+A=;
	b=iPwxDF0fWI/I+bbioAOu/QpRPOWjw3BIRtYV3/7KKccOkI47+nkge/smGxcj7Hh0ViHs
	 Zh10q6P9/bndCfUqzDilMq4+2slPuxB+3eygsB8REqOR1PkvBYtUstp9TLJPeaFyzMk3L
	 wZjj7Vc+CD1fusAPObLRBXPzfnY987O8Z2Tg9JaRcyCUtFkewDK2iyNrVwNzEF3jRJYnP
	 RDkV3LHm2B1rfgtX8BM84G1cRN9rYERNPwMZxgpgC3ibQaUlJN9n8HQStRuqzuzDmrfPU
	 Ww3HnSrY0aQCfqkflUScl3+RQWh3EACrnREpBYGZXlojvZKfx19zpUeR2fjVvmkuGBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zeuhhyph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C092C606A31D;
	Wed, 16 Dec 2026 14:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zeuhhyph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3E91F0156C;
	Wed, 16 Dec 2026 14:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433106;
	bh=ZCKT01sQTWZu0fKcV96QEX/wAJUy19tgZu2w2CSgt+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZeuhhyphmIOhHkfGEksEsumpkCQIheSCzZTHiymPn/0bI/tlfibDo9y5sG+IQOtnY
	 BBXl+plN867ZOJMOB189zkAE70JfIq+8dB5eAnqvwMKXr+upI53SJz/5/OildmgaaV
	 IhRgtp7PMtzzF8TJ/64kYmQum/sCWI/sv69n52tvWDTBhQgp3ZGUZy3ijKVAxnk4gj
	 wMB6A7NqIDBKIraqicTvi3iW6EV017gpOsOWwUlNQnlK93cD0nRXzkGgOsaKjJJsvG
	 mk1Re0u2hhb7t5Z3gsNw6aATGTpb2AxlCewL4KDo37gU/M8cys89ClbaUehBK9k7nM
	 fXFRyi+hgojUw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Muhammad Bilal <meatuni001@gmail.com>,
	Rong Zhang <i@rong.moe>
Subject: [PATCH v3 10/10] platform/x86: x86-android-tablets: Put local pinctrl on error in Lenovo codec init
Date: Wed, 16 Dec 2026 14:55:52 +0000
Message-ID: <20261216145656.2305738-11-lee@kernel.org>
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

In lenovo_yoga_tab2_830_1050_init_codec(), if
device_add_software_node() fails, the error path calls
pinctrl_put(lenovo_yoga_tab2_830_1050_codec_pinctrl).  Because the
global pointer has not been assigned yet, pinctrl_put() receives NULL
and crashes while the local pinctrl handle is leaked.

Pass the local pinctrl variable to pinctrl_put() in the error path.

Fixes: 0536b0372927 ("platform/x86: x86-android-tablets: convert wm1502 devices to GPIO references")
Closes: https://sashiko.dev/#/bug/linux-f105b17a-3002-408b-a74e-e61ff2e3e8a0
Cc: stable@vger.kernel.org
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Fold Reviewed-by tags from Hans de Goede, Mario Limonciello, Muhammad Bilal, and Rong Zhang
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/platform/x86/x86-android-tablets/lenovo.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index 52d96ae89078..e45188094f03 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -540,7 +540,7 @@ static int __init lenovo_yoga_tab2_830_1050_init_codec(void)
 	return 0;
 
 err_put_pinctrl:
-	pinctrl_put(lenovo_yoga_tab2_830_1050_codec_pinctrl);
+	pinctrl_put(pinctrl);
 err_unregister_mappings:
 	pinctrl_unregister_mappings(&lenovo_yoga_tab2_830_1050_codec_pinctrl_map);
 err_put_device:
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

