Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743996;
	b=mWpW33S3XJTd3gRZiNO+hbcL5H6AWS8j0kObo6MsmRA+Vr4cFyQR+EJehQpDhHEZvnrZ
	 Spn2OuUJJ2u+xhwGRBAPe9K2YAL8OhL1i0DXiraz/msnJtezHKb9JACUsWOZevGND+Hoi
	 5LXB7kJgRodI3t9y4M66wKZJhJgEhcNokg8sfZT42+eIu0Q1ZW18uew4SoLeQx2YRj+Mj
	 4kOOGSWklx67nPTGHWRltSojyqrbRTw7M0EelN81s96J3GgRPZ42Ekxy7gTQGH9zkyx0B
	 CEgZqfLb5HxVali3FKvwgHUkEcS9a8sJIrbCCioucTrC1pDhwcJk7x0Rokbw582vHAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743996;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c1YCX3z/Hy40NWkwHCe5NuJ7CSGmKoRzhbLNjdfHzJ8=;
	b=Bzi6qPYhPMJXL92BUTpZitwzva8LK8NUmdvi978XMmq1hOn31ROukCJ4h+X3j0+MAwbr
	 GH+NQD9wXIp2RhB2EOQN3ipHDyr+Eb4nIyeJZrlb5CjMk8P55qmoOcmTbpJv5hEVtIWhr
	 4njNE2AtJ7Y00KF+DEM10MtpVN0KHq1HEUqyJxIUlHLzYhjOyJHP5IKobX3S02clfJHWO
	 zamRxS2/SkTttvb1SriDfnjIMctGh/X0bTrE3RsSaECaXvXl2ewSOM+7Mg0OgQgrI+n5o
	 gdTufc+EqvKIHDehW9sHoLJve9MsvpbBqbuj3b43NfUUBCDPT0BdeltDpuBeQnDWTBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lLgAQMk/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB7D606A698;
	Tue,  8 Dec 2026 15:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLgAQMk/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B6F71F00A10;
	Tue,  8 Dec 2026 15:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743996;
	bh=c1YCX3z/Hy40NWkwHCe5NuJ7CSGmKoRzhbLNjdfHzJ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lLgAQMk/zhZTZWLyKFIJRrxeD309PZbjyLBRxNyLJYLysL2TWSYDZOc7t8YOnPDc2
	 2r2V80hyjaqTlDb3DRidfuG4fI0yrECSbKtjjRjiSsdwb2hqcjpLh8JCEPLw4KvyKR
	 7qVIp44RGbPYiAmFwDeuIha4yYM6td3yrE3b7V9W4qb2JBxDYi799RJzztbaa120Wx
	 MhpU7rdNmj7Mk3Kbt8FeJq3kvVI3R4ryhtdIm0nQdJNDrq8rt+UMk/f0yxZmzywj/Z
	 jxUDa6oIEYhdg90spUoza9nw7tPaC1oG8DLEx8+tjgRtRzqfQfl9SkpvbIy4YUAXcK
	 Z4HxWGW3WLmLA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Husaini Zulkifli <muhammad.husaini.zulkifli@intel.com>,
	Vijayakannan Ayyathurai <vijayakannan.ayyathurai@intel.com>,
	Sowjanya D <lakshmi.sowjanya.d@intel.com>,
	Mark Gross <mgross@linux.intel.com>,
	"Vineetha G. Jaya Kumaran" <vineetha.g.jaya.kumaran@intel.com>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 08/11] pinctrl: keembay: Check src before calling keembay_find_free_slot()
Date: Tue,  8 Dec 2026 15:30:22 +0000
Message-ID: <20261208153145.1241156-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208153145.1241156-1-lee@kernel.org>
References: <20261208153145.1241156-1-lee@kernel.org>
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

keembay_gpio_irq_enable() passes the return value of
keembay_find_free_src() straight into keembay_find_free_slot() before
checking whether src is negative.  When all interrupt sources are busy,
keembay_find_free_src() returns -EBUSY, which is implicitly converted to
a large unsigned int in keembay_find_free_slot() and causes an
out-of-bounds MMIO read.

Return early when src is negative before calling
keembay_find_free_slot().

Fixes: ffd4e739358b ("pinctrl: Add Intel Keem Bay pinctrl driver")
Closes: https://sashiko.dev/#/bug/linux-fa91d78e-0d29-4c89-ac5c-9e6a3af3096b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 drivers/pinctrl/pinctrl-keembay.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-keembay.c b/drivers/pinctrl/pinctrl-keembay.c
index cf2a81c3c2cc..78f02693b4fa 100644
--- a/drivers/pinctrl/pinctrl-keembay.c
+++ b/drivers/pinctrl/pinctrl-keembay.c
@@ -1375,9 +1375,11 @@ static void keembay_gpio_irq_enable(struct irq_data *data)
 
 	/* Check which Interrupt source and slot is available */
 	src = keembay_find_free_src(kpc, trig);
+	if (src < 0)
+		return;
+
 	slot = keembay_find_free_slot(kpc, src);
-
-	if (src < 0 || slot < 0)
+	if (slot < 0)
 		return;
 
 	gpiochip_enable_irq(gc, pin);
-- 
2.56.1.987.g2ec0ab4260-goog

