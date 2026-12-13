Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178582;
	b=2aiJ6SFh924b4louDzZpGeG9N+cLuxvcHuRPInmwATIt9hfezxH7j+lQMnkFxDWc04Cg
	 ztgjFpnF3l2XmwwKsqb4mJW83ovKBbcUX/9nvHvEN95Wt88gsGsq5OJbJfNivcWDZH8yz
	 nlJzopUN1bSacmFOGuQX6sBwp71FJ8H3RFytC9tiyb3Budvhf4nVcurYXLeYFbOzJ7n/6
	 QuPf2+OkGqszP11s8tJCrzJC+GPz7i7bbAk5iVMicZv8/hpKMqpcAlwXtQ0dQHA7aKOB6
	 BvvOwru5aTti487nEfLOafuGq8reNpMYBQNt3lAQDLtt7jhmiAqW7rkNOne00AIcobA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178582;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tbqnzBli/+0g0V/obm7dLoVWhK4xMpX9f9nDWApHopo=;
	b=gdHH5hgSovGNvHgbdPXKH3AFVpVfr7I1xORMXAvd/JBvr0vGOc4ZAtF8CqIU9QpkjlEJ
	 13AeE1MV7+1GRF9EnaHJs1bD89n3WHMIs5VOlI5NVuCfaQeMdlJUd+pHkp20iotWoiPOo
	 JP9iCQjj3dUQPZEOTIu7PWKb0Lopj9n0MRreM6+9O4Ovk+r0+EoYMLIvGTeW2fL1850XQ
	 wR911nm0WXB8o0RWg0oTRyv+Rnh+rZY9wTGB6QSSmFFh8t+v8nX0XlQUcrdwAcOpklKbV
	 To/DSYSUP60ZxbnsWCmnv9GHrbNf5Tg9D24Bf3EiwfBGH+NsnlfJIX8bQDHw2CmcHPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0NnylTR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67ED606A32E;
	Sun, 13 Dec 2026 16:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0NnylTR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69D811F01569;
	Sun, 13 Dec 2026 16:16:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178582;
	bh=tbqnzBli/+0g0V/obm7dLoVWhK4xMpX9f9nDWApHopo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l0NnylTR475HPtJhRC8WsQNT6PfF5BWI2MTRzfUhasSQSg9NgLmy7+dx5XMKTuEnn
	 MljP2G4Yv09ndvSURqafrZKkR2gQPsrDnj3CcDPzFsniSZ7boKcmx6Q3SgI39Lcmhk
	 A9MyJkqCrsRrOrxyIgMwByg4ME2IMjFi6IBbjgPsjczTHozoXRzPsElbkU+9ZdyjL6
	 iZAmZB7Jgbzm/QmInGpYOriI8u90D6e4rpUs+Qlqd+9789/Drgg3diPeRNpuMpR8fe
	 fDXz/8ggOm+ElbqGblK2YBiMIElNXrR3IokYi/NsEMWjTR+QegDKUGBEuDOsEiEKXt
	 S0URk4EsyOZww==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 09/10] platform/x86: x86-android-tablets: Avoid use-after-free of adap->dev on error
Date: Sun, 13 Dec 2026 16:13:27 +0000
Message-ID: <20261213161447.3225155-10-lee@kernel.org>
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

x86_instantiate_i2c_client() calls put_device(&adap->dev) before
passing &adap->dev to dev_err_probe() when i2c_new_client_device()
fails.  Dropping the reference first allows the adapter device to be
freed before dev_err_probe() dereferences it.

Release the reference on &adap->dev only after dev_err_probe() returns.

Fixes: 55fa3c9665bf ("platform/x86: x86-android-tablets: New driver for x86 Android tablets")
Closes: https://sashiko.dev/#/bug/linux-8607e323-594a-4510-b7a4-286d861948ea
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/platform/x86/x86-android-tablets/core.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
index 9b9acb9c6356..f25ed4d25122 100644
--- a/drivers/platform/x86/x86-android-tablets/core.c
+++ b/drivers/platform/x86/x86-android-tablets/core.c
@@ -224,11 +224,15 @@ static __init int x86_instantiate_i2c_client(const struct x86_dev_info *dev_info
 	}
 
 	i2c_clients[idx] = i2c_new_client_device(adap, &board_info);
+	if (IS_ERR(i2c_clients[idx])) {
+		int ret = dev_err_probe(&adap->dev, PTR_ERR(i2c_clients[idx]),
+					"creating I2C-client %d\n", idx);
+
+		put_device(&adap->dev);
+		return ret;
+	}
+
 	put_device(&adap->dev);
-	if (IS_ERR(i2c_clients[idx]))
-		return dev_err_probe(&adap->dev, PTR_ERR(i2c_clients[idx]),
-				      "creating I2C-client %d\n", idx);
-
 	return 0;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

