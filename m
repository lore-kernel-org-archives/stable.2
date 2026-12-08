Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740732;
	b=HP2dyIoYmUecGx1NDaXkzrQNs7oj9lQw5YBrVQI56WM96j1w9NK6mUZxmojacGshxXoN
	 UwALnfFtY2sKZgpqptX280UlOBPbkPg8PBWzODqlKtOr/jYHpdxE+bAKmWxZ4JpA/rTKd
	 6d8ZDnB7pvDg0fpVJsQfgLBg/snMwSWDFSGDVMado0/I2eii0WWF/IN+GIqbqIJlZvoJ4
	 Ifqxt/q0FSUSKu3M0RgSP4ISs7x2jHPXalrVJ+wlVrMpfqKqKeyAY/nvWVe+uFjcEP7ZX
	 Asn8FG33b4JOjEfP+aLlhexYOCxkM7TLI++sIyyNDxbnpRRHvyspONNYwboLrGEFk6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740732;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=J3keGlUhse0Q6mPe8kImV6wgXSYskOZpweDNe5UMHh4=;
	b=Db6/6iK8TsdmOkrr52qiMKsII4t1eALdtauP1IL0CHXYyXqMAbcPaKPne9HahnBp1Tka
	 e/6majjSLUuhmd4wFNebpLgXak+U6zM++1JZNXitKoIl79f2DjNUApGCjHj2Aw2rwWydS
	 PlbIxge8p+RC5RtPHLwKV0XA6Y5LToLuygky+z4qUr45c8k2EWf55yOVW2h66Fzd2j3CE
	 esZE0V/nd6grvnQPIHG344S/drDkI8TNjns3fZIqhKhub5rAtLxuSIjNfuVPbnAH0tw2p
	 jtYqeXNo0nVWgFEHazYXA4UE6U0Oc4NTrsQ1OHcFyceV7SeilwhkNpPNE58TeR5VhTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qh8XACv8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3C1606A32D;
	Tue,  8 Dec 2026 14:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qh8XACv8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F9E31F00A07;
	Tue,  8 Dec 2026 14:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740732;
	bh=J3keGlUhse0Q6mPe8kImV6wgXSYskOZpweDNe5UMHh4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qh8XACv8IGVBVOoMA86007rfhjsYQyyKYFV1G8hGyXiPm8KP0j/xqm9n+IWkSSc/9
	 skajwTabKU9OwuFd75ZM0TdpFcYOdoyQeBHAZfsKDue1K9RPwFOKIRH1AqLWg10pGC
	 /R/fWDlD5XLJDpOPMb/Y0AFvm59CendyVggff90tYRoZut8m/xbYMmsUws3DozqwW3
	 YLgG6KM28OUmEK0NGzuIsd663sIFuxf/sIGIRckYI+y5S5ewPUAOcfF1a9BmD4u+A6
	 Chr7Qcgzpcq7fC7Snej2WM9HBHgD25UXHdctN0S3pIN7wHPY3Hsgc53IcMjB2moCyJ
	 MpyTsTuKz8gEA==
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
Subject: [PATCH v2 9/9] gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
Date: Tue,  8 Dec 2026 14:36:29 +0000
Message-ID: <20261208143729.732005-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208143729.732005-1-lee@kernel.org>
References: <20261208143729.732005-1-lee@kernel.org>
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

v1 => v2:
 - Collect Acked-by tag from William Breathitt Gray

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

