Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331453;
	b=1FThNC58XM22ci1wl/bCuOzAsDw4zIquONaAb+8VewICcsf0ghyHeiuzUdu9WzyPNyxd
	 zfMId9Bt/xhWcEkuZKndY4sYmFeh7u0yGaZvdaPIh5SyRRvRkuu1Z7/LplbKKXUKl8tN4
	 5MUnbK1YB5H8tiIAThTjZcGVe3CHy8AQtTA5boBha7oO827f1qc5oAF+Fp5cu17qBmSr5
	 Dzq1obwygZM5qHSToseFDWy5sEgw/rTih6xTFWGrZblpbYdsfBLTl5FacVZ4oIdM0T2GD
	 PINRYwi/CCj1B6K34qDx/TrWC6PSbtaCGbbU6AoWnDu/KMVMWl20PSzIDJu5sTabHfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eff4CSf69jBS/7rfc9btHmCvDkxa9EVjrrC4stqwLC0=;
	b=jw1v3U6RWa/TwJN4qgZ6gGkzwtc5uYPRWU9bFGisPP0hQyzEldJyOmSBhG44JqN9l+Ia
	 RHEgdWIYodoUAXlpHjPc4prFz4QqXgdiePmJXtO1FmaYoK4y3eTC8Nc0dxhtv+aTGOY9y
	 oxnTTE5r8c5Zt6yD9pok9EddqPYRqmZsDeijPYrlqJc8M56Xk/kxb+TrjWtHcmHQU4W+M
	 e+3+pQ86X+fNF498EvwF8Otcn5jZwd/Q0W76IBtJfQ5j7eHAQtDgHIe8BiD2qloCQArgk
	 GNqJRqjfC+4npBxlTpO52m+uPgfTKUU4l3xYWPBUsU/IDXDDyOVhBz/GV226VGja9cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIzD20yg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A67606A33C;
	Thu,  3 Dec 2026 20:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIzD20yg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E16A1F000C2;
	Thu,  3 Dec 2026 20:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331452;
	bh=eff4CSf69jBS/7rfc9btHmCvDkxa9EVjrrC4stqwLC0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DIzD20ygfDMQLS+qLL5YIwl4zGXmEroBEkES1EsplBMHwhFQz/fsBrqxcD8p5Jozh
	 xFsMFJ0cVZSJxBbFMsUBz9zs3eChiLKChUWfeaeo300hE9JNYqw2ep7bIOYue3EG6R
	 JAJKSdILpo65aXqw7/BTnkSQPeQqyJj/JXXpQ3vxqOZXW9eZxbqDq+UY7yxVbbXxfP
	 tuNA9FoqSInR8T8CzXRfgRH//McqB8NnWYGwqkLU8b8DI7Zg7MbbGUAMx6LerDGciP
	 pwoPbMqtieQAS61t5tkt+ZUCBMQIUqpMqHCLTVZNscn2JAVlg5Av7Ng5cABd5OWfb3
	 2tVC7OaoDKpcw==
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
Subject: [PATCH 10/10] gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
Date: Thu,  3 Dec 2026 20:55:08 +0000
Message-ID: <20261203205606.3905705-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203205606.3905705-1-lee@kernel.org>
References: <20261203205606.3905705-1-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/gpio/gpio-pcie-idio-24.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-pcie-idio-24.c b/drivers/gpio/gpio-pcie-idio-24.c
index 55a7f7653982..c9cc0b243fe7 100644
--- a/drivers/gpio/gpio-pcie-idio-24.c
+++ b/drivers/gpio/gpio-pcie-idio-24.c
@@ -71,7 +71,7 @@
 
 #define CONTROL_REG_OUT_MODE BIT(1)
 
-#define COS_ENABLE_RISING BIT(1)
+#define COS_ENABLE_RISING BIT(0)
 #define COS_ENABLE_FALLING BIT(4)
 #define COS_ENABLE_BOTH (COS_ENABLE_RISING | COS_ENABLE_FALLING)
 
-- 
2.56.1.911.g883d8bcb20-goog

