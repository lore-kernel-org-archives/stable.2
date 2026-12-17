Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529004;
	b=uTzgtPAoJhkOBdP2WGeNyy5sEvuN2/qvA0RbBPffbDBs7JaF81A3FwNC0ALXiREiZ5f0
	 YUrJfFXU03H+wckTG4WgH+0BrPuQs2A63Rsu3a/KiS4wonS2bCt75/7DDrIWXez18n3Ln
	 4NnY9Nh/En66wFmeGRIXR5ZD9kxXQeL25eByo9eMeK+uGJY08Kx8XunouHYD3P5gUI7vx
	 hiquARvij1nroSqOczj19JVbjGu4+4FtcSWliv+JMnNsY++X8gF/sjguq1YdVKOKdJ7+S
	 c5Em4kwbrsH/XhtUieMfKbn8nIVAw18k49OqBJs5qVI6xTdumLKtwe3711ISBp/d7sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529004;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=+enmU4hiPc/7paRyD1LtyrXGVH5KaK6+x0z+XoJGl1A=;
	b=1odDKUa1mPaI1Ox07rDZikagkBXJW1+D2btcTRTfN4HzgM2DDyWRfp/Qe84aXWhl1yfR
	 pef0g6JhMJetvIEFd82XTANZ720gGvLvaM0IfUzn1qIdKqsDEYzIXD7gJpudiiS/Bvdep
	 Tu45zcp7jL6rKWp9YW1VqP4vyV5W4lYpSGFctmsYjnuyF7qvQjW7Ezy4SXup3CQNmGGmn
	 yCtOhZsn2n57jxNVbAu0PdGB5EISJIvn2g3L5P0ZKp6UZl2mi249YVr5Kz5qAAZigbe4C
	 z1tzMdaC4nOpMl9rAP2PNgvypu84Kmlpx4h7yOR4B5Mc52ormzQ6gkPflMxjkeqn+IA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Ifm5Cv4J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F63606A337;
	Thu, 17 Dec 2026 17:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F63606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Ifm5Cv4J
ARC-Seal: i=1; a=rsa-sha256; t=1797528985; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=OqXY/mn9r9X8rLm5Snygl7mcgi1M26ktHbWIIFgseOFvSGMUkgW7I2x19Dm6UY1VS/plTTpuZJUC7HYKASXTpl5D9M7KeQP3So/fHRR7IX7RIMq+fbfp8If54w4E0NYrwA7S526uffqPo4fveYbkIiNY1jWB5zA0W78H3oBkjK4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797528985; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=+enmU4hiPc/7paRyD1LtyrXGVH5KaK6+x0z+XoJGl1A=; 
	b=HvAhJr83MN4cXmmpyF75ESM4UStG0wPblnPWhe1B0pjt7Pl1W1qpMYJyhQvmhio9Yrvn3Khx5XsX7sdQ1jv9foAgZsPmJnsAQDVi2hEnm2Jtikrhzt/zIZBGvgbC1ODMjlZP94aKdf/I3oFThQuqqjEm6sed7Y6N1vZeO0I58k4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=Ifm5Cv4JWwaGr8nwWx4FFxnLodbl3i8xjy3rMmQnoYMKCK17V8kZQl4JdQ3UTIj34SfgO/3YjAOhOmC3wuLTNjuxL4EhVoDlF5iEUqsVRnJiSC1acP7CGIZujWVPgC/eea6i14yQaDxe3w/QDiFrsFsjGfJRCVQUaqkoJIwSlCU7/dzk3jSqE5ioZyC1m4v2mAuQVsZ39KsJ0l37BSbzAeKAa98aH4GzCzxGuGADzmUWisFhfI0jG4sKIEXO0dnAsnHeUxBQRSjZxCXl3ARdz+LZxzMmE5QLpFwaAzD5wtMGD0ndejVTH/GO2jGtRUgOOHBnwpDjGVfTXMdcGoQPTA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=+enmU4hiPc/7paRyD1LtyrXGVH5KaK6+x0z+XoJGl1A=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797528984556902.8561826400414;
	Thu, 17 Dec 2026 09:36:24 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 18 Dec 2026 01:35:33 +0800
Subject: [PATCH v3 1/6] platform/x86: ideapad-laptop: Register battery hook
 after checking features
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
Message-Id: <20261218-ideapad-battery-temp-v3-1-b6f5feef30da@rong.moe>
References: <20261218-ideapad-battery-temp-v3-0-b6f5feef30da@rong.moe>
In-Reply-To: <20261218-ideapad-battery-temp-v3-0-b6f5feef30da@rong.moe>
To: Ike Panhc <ikepanhc@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Sourajyoti Basak <wiz28@protonmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

ideapad_check_features() registers the battery hook in the middle of
feature probing. Once the hook is published, battery hotplug or sysfs
access can invoke the extension callbacks while later probes, such as
HALS, are still writing other bits in the shared priv->features
bitfield. This may trigger a KCSAN data race.

Move the hook registration to the end of ideapad_check_features() so
that all features are initialized before any battery callback can run.

Fixes: 90430ea98f55 ("platform/x86: ideapad-laptop: Add charge_types:Fast (Rapid Charge)")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261213-ideapad-battery-temp-v1-0-af629d1e50ba%40protonmail.com
Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v2:
- New patch.
---
 drivers/platform/x86/lenovo/ideapad-laptop.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index a28e7f8dfb90..a01241e6c23b 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -2675,15 +2675,6 @@ static int ideapad_check_features(struct ideapad_private *priv)
 			priv->battery_ext = priv->features.rapid_charge
 					    ? &ideapad_battery_ext_v2
 					    : &ideapad_battery_ext_v1;
-
-			priv->battery_hook.add_battery = ideapad_battery_add;
-			priv->battery_hook.remove_battery = ideapad_battery_remove;
-			priv->battery_hook.name = "Ideapad Battery Extension";
-
-			err = devm_battery_hook_register(&priv->platform_device->dev,
-							 &priv->battery_hook);
-			if (err)
-				return err;
 		}
 	}
 
@@ -2728,6 +2719,16 @@ static int ideapad_check_features(struct ideapad_private *priv)
 		}
 	}
 
+	if (priv->features.conservation_mode) {
+		priv->battery_hook.add_battery = ideapad_battery_add;
+		priv->battery_hook.remove_battery = ideapad_battery_remove;
+		priv->battery_hook.name = "Ideapad Battery Extension";
+
+		err = devm_battery_hook_register(&priv->platform_device->dev, &priv->battery_hook);
+		if (err)
+			return err;
+	}
+
 	return 0;
 }
 

-- 
2.55.0

