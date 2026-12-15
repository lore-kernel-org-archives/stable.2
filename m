Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359505;
	b=yOlHGfsdMSKn/MgRodQ3vutkuzhXClCPdhXBTMKhrz3Ync07g7MMnD9ahWYVWc3Dli7N
	 gEl9LFVPsCqnN0Dsn4cbjIyYqcF5/nsz18RcTQ2JzVQsfVD+KbWQoTJoGZmCDjgnkACyv
	 cDoEGsag/iflj4cyQlYrPTgcmew9b/y+EfBrq0mSlddLQDIYkWtB2AIZI80UJtsMjMUmh
	 QIC5q99dOPqhWL7axE0rGUZR3I0UnyYqp82YBsoCXN9nX+EBMR9Y/dfwLGMcFyYVSwcO3
	 v8o+43l/raKV3IuOkasXd7Y2/QJ8ZL1AaC0HlK8bOA36UBP04c7gSL4z8buT0GU/Oyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AMZxAFztCGSPuuCIpj62OXyU6Lrvs3iOKSX155AVZxk=;
	b=YWH1Vk25yr75Xrq1mkiWZ0fR5OkY7pj96OFMLGJM1pTxwk/+Qpb/j+4StQS83pWsPnkW
	 IQtG4015N01NOCyBvBOeM7ZmLJzw7rfCcbdibXW8Ehxliyb+vrw9JWE87wOEViVp/PvU3
	 w940E/xOXB5fd/+FyJx69Gko4bCcJpdrV3JRNhn/GMsLtfep3qJPpOfuveU9hwQuLK1E9
	 GAOm+NT0NVqDb2mxIxVX72VUxXjAb/raVqVQPsAPZfL9VBEUChzMeMdILqHAAYvyYZ6tX
	 V4298UYykkxWMCU9VK5tvLMHY1F6wnaMeqeKeFswK9a01dlwpg64Lo9NR/NZOztxDxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aic2N860;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD6C606A327
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aic2N860
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 267081F00936;
	Tue, 15 Dec 2026 18:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359505;
	bh=AMZxAFztCGSPuuCIpj62OXyU6Lrvs3iOKSX155AVZxk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Aic2N860X/dZQrVy8e2VJoMwjuepyrVyCiGRBF1nTnUTjlMBxQl5ro948nWiaPACD
	 iibc4pmDRSypBsDJpYsWc3Zxo3oxZaQOqP/vzmL7abrzutwWAJPJWp0y1vnuvpUb4Y
	 h4KON9XUHRfkuZ+QWLaK7hhT7GnJDE0IgHe0GiS90aceV75aURiaKaWam2o12/P5F2
	 dys8sxY4ex584EwlW27HvITLjWVoONUzSocz/liLSAvfBIUWpHVSAy5OIyY27nprD1
	 Yu4BE4HPdP7pDXuOZdbVqoo/+Rt9CFY+3qftVQb2OK9oW8OabN0J7Dgu/q0FtZNjmo
	 C4HPiEN+cWzZQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] can: gs_usb: gs_can_start_xmit(): don't leak uninitialized memory over USB
Date: Tue, 15 Dec 2026 13:31:43 -0500
Message-ID: <20261215183134.1353224-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215183134.1353224-1-sashal@kernel.org>
References: <2026121510-wound-bauble-bf85@gregkh>
 <20261215183134.1353224-1-sashal@kernel.org>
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

From: Marc Kleine-Budde <mkl@pengutronix.de>

[ Upstream commit 4dfaa1160683505334c7c1ea5959099679d7dc42 ]

The driver allocates the transmission buffer using kmalloc(), which means
the memory remains uninitialized. Then various headers are filled and, but
only the actual CAN frame data payload (of length cfd->len or cf->len) is
copied into the buffer, leaving the remaining buffer uninitialized.

Fix this information leak, allocate the buffer with kzalloc().

Closes: https://sashiko.dev/#/bug/linux-0a8c0e8a-c623-426a-8db3-f55111f6cd84
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Cc: stable@vger.kernel.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/can/usb/gs_usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 936eb00dc3a88..b28f772293955 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -822,7 +822,7 @@ static netdev_tx_t gs_can_start_xmit(struct sk_buff *skb,
 	if (!urb)
 		goto nomem_urb;
 
-	hf = kmalloc(dev->hf_size_tx, GFP_ATOMIC);
+	hf = kzalloc(dev->hf_size_tx, GFP_ATOMIC);
 	if (!hf)
 		goto nomem_hf;
 
-- 
2.53.0

