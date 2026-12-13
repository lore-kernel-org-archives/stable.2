Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180176;
	b=PL4Wdy5rQcDbQrXyDSM0fOPwAQXd9sjjooaajWIuKvLIonh7+GD0rhCfizkdp5rsIC2k
	 RQS9iWF/4vi4USfoGEUBypeKZ7MiR9HdWJ++PBTCmJo7k38e2KRnjk3OB3Vfdeds1SKXm
	 pWwUJeVjMFLsQkbq4NwKiJLM9xiCH4jfVP/wVUI5f1jqgDGXLSz3GYTawv3PiwYWMTfwi
	 vTLJ92XRfjypG8/HFk3m4cyvJXUP/L2oE1sy2PbxiiTo8k3/q/ITSv/1p+AEX7u7QubeO
	 4EoCe7LQJhD+C22rClO3KooIS5mc1kDKVFhAZv8oEEyHU0m9GZljFHC0mWvF3Vbo/AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180176;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oF5NVpOSSEYY1PM8CZIeudDR/cdGYg9QVbgGVGnhEcc=;
	b=CaimFXeIjJdUxbRopwFfpaeJaxdPkvLkaWA+/egKpgMklwEGJTPRwHlfmnnEmgt68Bmm
	 GJ/grtIbuaNXrK/Q84Sce31gGu3pBBPcUjZj0MEUiMujN4k5U2GE05CBjtQLmDJ/fVEAA
	 PaUdmChrLADzP2Jkns7QwELpsaSiPlXrfoYDWUgMTU8sFv2VoZ1z4WFHITlhtgFAbmCPt
	 Mc92baKhG727ym1g/PridlufaGJT1PyNVTvd95/1FSdumWYCJEsR6MfKKmfkOvLRSGI+i
	 N5/NQAkRtgv9w/g+Imx18Obe9oTmfnSKQoOOp9HGZWycANsFOZ6hAWnEyZgMzgT5Wag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjUqtTQN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94054606A31D;
	Sun, 13 Dec 2026 16:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjUqtTQN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E52C81F00936;
	Sun, 13 Dec 2026 16:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180176;
	bh=oF5NVpOSSEYY1PM8CZIeudDR/cdGYg9QVbgGVGnhEcc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jjUqtTQNqQO+yEuzmiYsZWUJNmW7Oj7UtKu1/aiZJX1aGspFqnGk4xENEGL/ND2pq
	 hj+b+PdpXmprXNx3DG8/7PoblPibc38K/pm2qmqh5iYaJLTuP/keT/gHhoy71lwB2K
	 hMA3Jm3fz3Fm6a7GMK6DU6vGYdN6TyOOqaMRrBP8RzCibhNwyxfKUML/QGWKAv0aNI
	 vW3cil+20l99wjy06/24t3MkE30BWnulnbw4HXCSMh6AyiX4ZL6sL5S6g+8HS9jz0B
	 cjSpfJPAYi9PMeiGgxNk1lxfAWmhNjC2nPnSAVxrQvbs7c/ntCbWvuA9NHdNjvfHgN
	 HX4pfMLToNXzw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Breathitt Gray <vilhelm.gray@gmail.com>,
	Michael Walle <michael@walle.cc>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 9/9] gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
Date: Sun, 13 Dec 2026 16:40:36 +0000
Message-ID: <20261213164134.3360665-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213164134.3360665-1-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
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

IDIO_24_COS_ENABLE uses bits 0 through 3 for rising-edge IRQ enable
and bits 4 through 7 for falling-edge IRQ enable.  COS_ENABLE_RISING
was mistakenly defined as BIT(1) instead of BIT(0), shifting rising
masks onto bits 1 through 4 and colliding with bank 0's falling-edge
enable bit.

Define COS_ENABLE_RISING as BIT(0).

Fixes: 1a200a396617 ("gpio: pcie-idio-24: Migrate to the regmap API")
Closes: https://sashiko.dev/#/bug/linux-edc9fc3f-4844-4c16-94ba-28edaaa120c9
Cc: stable@vger.kernel.org
Acked-by: William Breathitt Gray <wbg@kernel.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/gpio/gpio-pcie-idio-24.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-pcie-idio-24.c b/drivers/gpio/gpio-pcie-idio-24.c
index 8fb34398053d..8eb7f79d513d 100644
--- a/drivers/gpio/gpio-pcie-idio-24.c
+++ b/drivers/gpio/gpio-pcie-idio-24.c
@@ -71,7 +71,7 @@
 
 #define CONTROL_REG_OUT_MODE BIT(1)
 
-#define COS_ENABLE_RISING BIT(1)
+#define COS_ENABLE_RISING BIT(0)
 #define COS_ENABLE_FALLING BIT(4)
 #define COS_ENABLE_BOTH (COS_ENABLE_RISING | COS_ENABLE_FALLING)
 
-- 
2.56.1.987.g2ec0ab4260-goog

