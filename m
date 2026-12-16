Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797443675;
	b=Ax2Cu6F4FIiNmMFHJ+o35IIiz72hmTKVKXzC28lpedAp93XT0vMy+I0Vxr+fd5Dgtyat
	 Q7+wW85chyl9cX2X6xLaIuC/5cCXsCW/nKG/bbiwaC/CZYw76iirrh/N+qQsU82Yp24IF
	 a8TZmI9TRea2klK4o18kvgajD+HYgVTCPguPT0dTVpZGILO2mZyL/McetvxEvYd1bVjGM
	 YhRMnPWHmXQwIKdTzDKIoq2QCRaRyqsp23EL5StsJgzMtJ2K3cq8cazcVRhfiBYnIOB1g
	 W+fPdHm/qqfX225JaRM53KL6St/O/s3O3I9uoLN4S9J+hdCck2daftd8096H5g4s9XQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443675;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=+enmU4hiPc/7paRyD1LtyrXGVH5KaK6+x0z+XoJGl1A=;
	b=x/ijNhoBKk/maW6ntaU8vqFqKPVrVDfGfl/8QVRNqqUhrPe3GsupdliRG4kjr62RcF5J
	 0H2cUFZptoNDCGiMelG0LrTKGCEb1CWfzJt2cvFKNC0P0nshZLCxRroAqqdIgm+F1R6lf
	 yeJNzRd5Q14JcTwx/Zzo6gPW+nxCZ/1x745IgBohk+5IQ3MSvdWx+ul1qN21dGTuWdjWR
	 ohx3BJnGs3N5YXJ9t6lL7+lZsiAhVUx5F+8JyMWOLUemMZxicuH5+D8sTSrViCvtGStNV
	 oD0X0Pj664sIzOs0+4IETp982PS6iUueAVg8rIsqENS41ezQs4Mx1KKS1YHcNKNNNZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Tvoi42Kj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BEA606A324;
	Wed, 16 Dec 2026 17:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1BEA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Tvoi42Kj
ARC-Seal: i=1; a=rsa-sha256; t=1797443656; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=GQdgJlM3fYxRdVhwiItWqkbV6ESDS3nHJu1BqDZAI0jX9aaBsIVXKarcQDXIIqEiAeOihsTLiZImaotpZSHOSe06/F92HvB9bb+KtKGcR7yOaLz1ICHsZ45CN20rCtF1kZm8MOluhF67S9f4V6l1fDCmcJLJsbciuaNLGFYHIbs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797443656; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=+enmU4hiPc/7paRyD1LtyrXGVH5KaK6+x0z+XoJGl1A=; 
	b=lE4BukemYHeO36lWQGI5bNIzBAAzOMffvjgROmfRisFSbxLfv1cMx64I31ImU8cIG7KzJLj6kdyUwWt+vKUtDtd2/bo0PjxJ9DS605frGTzp3DJ6E1GyfAkxWHeifNBHsvINXc7e6PtA8RPaYf90W4gfm5shhgIssRV8cWt6Wok=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=Tvoi42KjeEZ9j91j0mMQrd8/DplyJyh5fXvahf8pJZnplCeaRYl5QwxkEWy2ccX5ATb8pvli+zBsuTBB9ryVXbqd00ghkwkjPkyzb5PlN6oLOPsm7/nA/IhMzyMOpKXEZ8JIT++oPqkuYKqBEAvp2lpqf3oCBx6NXosgWcfGhLdGgz1JN+cywckoE648zCpwPYDqaup1zYadoy5DQqKQ5CdTlox0vTfymOo2VO8jvdniWfwpbktf8abGoTGe4r287E71E1C5WJmqWhVqEm93sMws+cQFu0jPn5ZVmNJlIOodRojw8naSLp98QOr8FaSFv7QEFop29Y9Dsjcv3YscgQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=+enmU4hiPc/7paRyD1LtyrXGVH5KaK6+x0z+XoJGl1A=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797443655127217.7941084339634;
	Wed, 16 Dec 2026 09:54:15 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Thu, 17 Dec 2026 01:53:41 +0800
Subject: [PATCH v2 1/6] platform/x86: ideapad-laptop: Register battery hook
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
Message-Id: <20261217-ideapad-battery-temp-v2-1-c7378a8f3574@rong.moe>
References: <20261217-ideapad-battery-temp-v2-0-c7378a8f3574@rong.moe>
In-Reply-To: <20261217-ideapad-battery-temp-v2-0-c7378a8f3574@rong.moe>
To: Ike Panhc <ikepanhc@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Sourajyoti Basak <wiz28@protonmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-a1972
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

