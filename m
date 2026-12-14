Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247997;
	b=BD5y9RH5C0jHk6gJvFpl1qB/0+OYTTBGlCssNBSgeUPX8LBMgZ9WDWHhJQWJMyC5rkyF
	 NvwqcnrPlB7XDlLQovX/RZjEwtYIWiRdQ04VNLqMF4awg8wu/wn4bw9Qknon1Wa6t4jaY
	 ey85Q9dgrXX+q86DZpd8xBqVKG95yk62EYWo3+gGOwBAYsMEaK0xJKHmnV1/ZhRlwRDvP
	 WbJt/o7bRMJEzNg+ghAWRfA485V7C0C8m9Xd/xI8m/jDbNNOZO5jniXAoKtV62AmG4P0y
	 iEmiiUReb2sX9PP+Q8UCGKyxQOYFU3IKKQh53UDE3vEi/6PZJO6omN3z8aOzHzUQgSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0dQ5XaM2WwdK+L9eJFyfHRMkreKcBsgHBl2vaEJWGGo=;
	b=mewsH/ZqL/2hO/cM3j2PHUADg86umkWJbaAFNu9mAdlwme0P4jsmM7VqyvHCTYdoz9O+
	 K5GWvfnfrk2aRrOD4W72oQ0TZzOGs+MXycfPqPVdO5jAA3f2GpN3QDJpMyyj8YHgweeia
	 0rkqnrtjoBaJoRiaTlTYxc2FkYC0LrS2by9B4xkFZQQtCrx5taccLY4W0JP9fvrPR3M7L
	 yGfzI6KaOESsS4XlZrTb94odR/Po8oVHvS2P+Xs8Qim7Yl9i1WYxv9+xBOQ8vwiwEyjAW
	 cwU5lv13go4lkMdSmCFfQeTnMuwa+SXsCW7Kj0SaO/3ixoPqh/eRn3QoZQugmFUg5MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=c7SCQMxx;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAD1606A330
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAD1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=c7SCQMxx
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2486100f8f.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797247992; x=1797852792; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0dQ5XaM2WwdK+L9eJFyfHRMkreKcBsgHBl2vaEJWGGo=;
        b=c7SCQMxxlycqn6YW+hCAW6yDaLNgODEn+mXTDFrKGIdFMn0+0YcVDKFOJHNAO6qywn
         yfFDsueJKi3zBKyezw9amahYyAwrVR1NeoAhlHOQzAqxSTCYpjbxJN2HW77zdJvvRkWW
         K2sfPJv7zatK7yv6sAL5u1sRMJBWolpRPUNc8apaDbghehRKXiQjFquEOFhNdDQrTQoA
         H5PVmNmKNaqGH+/yd9QiJhx7ToNaYUZ6teANsAeriZqX4ExIznwELvXa+etABI3lbfOr
         7AdEWAQjobllUxQiOJZee4T3+/efamz9M2MAFll4J0/bK8Vu9WOJNcP1U5bXcsUqdU4H
         OQxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247992; x=1797852792;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dQ5XaM2WwdK+L9eJFyfHRMkreKcBsgHBl2vaEJWGGo=;
        b=eYXbmuQFDbWTUmD07xG77VwMgZy5cR2iOJFNRK1rQLJ/9n1QeMmMVVjrz4HgVxANg+
         KEoLpGW7LgjBHzjhrLre/wL4Qiwnw5cUwKLz936zn3BbTabBAgPAiJtrrkw0Ouf5lrRJ
         0ZNpR72KQBDZ8B0hr8Fsz92jZQnYJTS5rmTsOsCXniKWrIaELYIFqu+8266hX8aF7039
         n2VxOZOBcS9SXlWxbT+FOZxeLj9A23hNOPvTtpe98euCSRXAM8DiPvjdwnyAeII1GFLY
         2sX9dogpTkfoxI3zPC/1n//yV9HqE3d+4rAhbj30d6eTKaW3Q0iK3QzPXilUok/RDomr
         0YFg==
X-Forwarded-Encrypted: i=1; AL+hErEw5OH01yAIo0+noPAiaTuV8IiYKzvnj3JJDa/W9VuP1BOiNnmw6Big+eREh7xYu1ByZZZAvBE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuHsiSisAgFVGrC5HDBX0nmRV3bXVkSE3CPMA7fjI80J6QY5Q2
	xF/c6klnFTfQmgl/N3W2+oKT9pMTD9vUz4T/FWAxZFHZvtUiRnL6KI5Y3z7pUKzo33g=
X-Gm-Gg: AZFdTZf+kNidkZWWeX7k/JL+jntIAmQb6CwTpKwlTxDcL+9VaxRb9wrT1niMdodIwiw
	nX/69iXjJipYVdwMPucyRbvioXTzYEJ+JqLQJXnNNGvEr5R4e4OgtH1R4a+qpsr8iKwuYNlSv1c
	ftIKAJUtn9UGvkbr2MdFMnh9oYoHBDbM706ahaBYi5w0N9CYXJVpbxdcjNUIM6YNKionAjso2Lo
	e9kdQx/zIs5EeIbloszZe0ekgTZoKqVPnelivK9Dc+s4N9J6Grd8A3FhcMreHeDV15eOREERmWy
	AMJUM8csrqZd4l8SN4jGYISvADVDyT+bo0zYus0LascE50eA6uIca+i5zPC4vTkWnCp9txgd57u
	nYDBqa/F5SJslkstWeoRalbuJd0gU/d/tyC52u7TA2XONqsNFyg+l4KTSoE/XJRiHb9hQk4E5LY
	BYTIsJEjoB0vbsmVvJQEsbueWyAP+u/f93Tgj+VTAQUb5/fhNUSf8MfaEHeuMdgXA+FR60xzlv5
	38D7T9Rq2vGCPWKLdE8ogJFdW94j5kgUfOfb/nDk5MPPMvS/QgmTB46gqJr1Qe7RpkeiMMgoUyx
	VRHVHqAeKuMhc0MgebPiG2t8d1L3h2rzA2pzFy83oltcOuKRBU5eQ7RDrq4iMjiBj/pkqaCXa1s
	ZmYWT01B0Lc1/6AajAtv7KjtjexDda0r2
X-Received: by 2002:a05:6000:40e1:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4e55a7d95cfmr9792786f8f.37.1797247992057;
        Mon, 14 Dec 2026 03:33:12 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209221sm8832981f8f.13.2026.12.14.03.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:33:11 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 15:33:02 +0400
Subject: [PATCH 1/2] usb: typec: hd3ss3220: Use the interrupt trigger from
 firmware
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
Message-Id: <20261214-hd3ss3220-irq-v1-1-47cf854dcb42@flipper.net>
References: <20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net>
In-Reply-To: <20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Biju Das <biju.das@bp.renesas.com>
Cc: linux-usb@vger.kernel.org, Alexey Charkov <alchark@flipper.net>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1844; i=alchark@flipper.net;
 h=from:subject:message-id; bh=wYT/HTL2OZKHIZfIOsqlyDbueQ1MhlcdP70YLoi1h9k=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTLX/7O/tGTeUdxnpZjuWRU/dxc5eXnf5dOP7/x4JLDu
 dNN9vFndExkYRDjYrAUU2SZ+22J7VQjvlm7PDy+wsxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkY6xjpGDFycAjDVu3IYGRYvZulOeGh8xf/X2fNrQrU5OKecKQqvO8foc+KVzU6vs2cZ/kpvK9g
 hx58W6P1nm9/roBPOGa/ZPpmcalugYN6vP6l/Dg8A
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The HD3SS3220 holds INT_N low until software clears INTERRUPT_STATUS, and
seven of the eight device trees that wire up its interrupt describe it as
level-low, but the driver requests a falling edge regardless.

Behind a PCAL6416A I/O expander, an event that comes shortly after the
handler has cleared the previous one gets lost: INT_N rises at the clear
and falls again before the expander next reads its inputs, and the
expander reports both changes as one interrupt carrying the latched
rise. Nothing clears the new event, so INT_N stays low, and the port
misses that attach or detach, and every later one, until something else
makes the expander read its inputs again. On a Flipper One with a
partner switching its Rd on and off, this happened 9 times in 2800 attach
and detach cycles, and never with the trigger from the device tree.

Request the interrupt without a trigger type, so that the one from
firmware applies. lemans-evk, the one that asks for a falling edge,
keeps it.

Fixes: 1c48c759ef4b ("usb: typec: driver for TI HD3SS3220 USB Type-C DRP port controller")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/usb/typec/hd3ss3220.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/typec/hd3ss3220.c b/drivers/usb/typec/hd3ss3220.c
index bdd4eaeca753..f8204b4a9c0b 100644
--- a/drivers/usb/typec/hd3ss3220.c
+++ b/drivers/usb/typec/hd3ss3220.c
@@ -530,8 +530,7 @@ static int hd3ss3220_probe(struct i2c_client *client)
 
 	if (client->irq > 0) {
 		ret = devm_request_threaded_irq(&client->dev, client->irq, NULL,
-					hd3ss3220_irq_handler,
-					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
+					hd3ss3220_irq_handler, IRQF_ONESHOT,
 					"hd3ss3220", &client->dev);
 		if (ret)
 			goto err_unreg_port;

-- 
2.56.1

