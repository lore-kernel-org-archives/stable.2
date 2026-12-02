Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203964;
	b=aPyCsfWnpTlVnLl7M7XEiOwB0DRrZiGp2nlBHAf6KkJ3t7w9xq06gMXlkCMO1YoD8YOO
	 f+EcrKQUOPtF/Qp4zaamVxqS9qlR8QFhMVmYqAsqI0hEgvPzsjtu4rHQT4YSrJNHewkrv
	 vx/4C4un88EQ1TSDIPcQf1Y4TCRvU6VXZqEzzVC/OKdTnILcMj+YEm6Jr+wouZ0WhOldD
	 vrx+RvOYBICj72yjdnT1WqOqji7aPxT2tSC5C2G8D1hMVkWDErTxdnuSxz0mTQ0OXku5k
	 o1hoVfMYLeavt+LakgIL2C1LA9Qkw2iwT65vvMZCOfCCUyAOuMEIeKsLGcCGk6n2HBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203964;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7Mo1kF9X1beHdMzCp0oIHTvb/ipOKj2bWNoPOLrl7KE=;
	b=lOD4E06bR+63lMUh77DUyByynqEHCr0INfo7WDX1hTzisTiwFF2uVKojB6USNA7yMUrw
	 4avZNTV6HNZC1HwvPNj39h+key4XPON9m3Jj210aW9MPCUP31Q4Exj68TvXHnJkijBCFb
	 AqTdNvEyc4h60r7iF1lLKnmeDenBold8+FAgm40aJPK05IJLgEOaIgGub1oaIoTd0VQ58
	 oppZ54B8PbOEcQJLZf0vyouW12sG1a3F0YkOnWqr+X//4Hir+DcJiPYoRjq3simhZfjr+
	 OvjoQ7muq8WOsqz9IUTaXBpmgJZb3WvBeICUJ7Pr7BrN2byTegXvpR/zEdF0UwGSsHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2xaJZ6G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10E0606A31A;
	Wed,  2 Dec 2026 09:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2xaJZ6G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACE611F00899;
	Wed,  2 Dec 2026 09:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203963;
	bh=7Mo1kF9X1beHdMzCp0oIHTvb/ipOKj2bWNoPOLrl7KE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n2xaJZ6GfEun4RnWLLxug9mZozDGM5PrTCuIIqycFLZaOh/IvViJjwWWA2nIftc4j
	 D825A2v57zWOjb6XuWophQbwaFkcP5ljz9D/XgT++KiTnq06uF3q6MLDkuxpBDRcP/
	 x2IQpIc4uCu7vVydaBhoODPT3wkdIaZVD65Qi3TnFwy1nanVH+bYrjtJ+AH7WTG8ST
	 +X0AxMitHPStS0ZSkQEE2qxTimtXxSTTa9VbNfNx9t/9E8brpT3xTe8gcQmX3XhWxj
	 LqLjnHzf/sfwcMrZf8/NA07kZFCF8J2YEI2edmdq/2k72MnB1lkjKtlm4mJnZcXrNs
	 INXeHvclGM8PQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Husaini Zulkifli <muhammad.husaini.zulkifli@intel.com>,
	Vijayakannan Ayyathurai <vijayakannan.ayyathurai@intel.com>,
	Sowjanya D <lakshmi.sowjanya.d@intel.com>,
	"Vineetha G. Jaya Kumaran" <vineetha.g.jaya.kumaran@intel.com>,
	Mark Gross <mgross@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 08/12] pinctrl: keembay: Check src before calling keembay_find_free_slot()
Date: Wed,  2 Dec 2026 09:30:02 +0000
Message-ID: <c8236996bdd429b24733341886f1e5f01f263e0b.1796203691.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796203691.git.lee@kernel.org>
References: <cover.1796203691.git.lee@kernel.org>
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
2.56.1.911.g883d8bcb20-goog

