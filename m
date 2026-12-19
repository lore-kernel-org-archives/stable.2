Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668455;
	b=BRV00YODX9g4FOvZ+IXyTjjo0eXOjn/23Oyo6y8uHI64DiGVfsAKZ52kajHPQsfEi43j
	 nbqdEBALP0w5JuNv3DVU2FBwZQTsd7C/mUV/hWcQ5hxlEOycCAQWp92I5ENEUm0Wjg09l
	 zbNy6VvJjElkPXYeifjzoJXz1VmhgMNqoZVbFXZluIkbQEkfdfi8vOI2BYlla5OiU3k1n
	 tKLN0osbEtwF0WnbEypxrVUht3+wH2T6NwBcVpAKpaQlTmJ3/p6erj32qETKut0I0++/S
	 Pl8qcmsQyBEHFPP2qxP8MQ8PAV6mnNejwBcld0hc+a0gRjVUerW4VUmuTtB6POQVhSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UsORHcCefcHqD/f1BmeQwNdinJWrkQVHtpQuIJjZmYk=;
	b=bYAbeBqDwXsWAYpuL5feBQHiDASy3UDFFrZrHpIunTlgPB3XIDb+KFUCmcPqKvR+LpBZ
	 kGUrG0hx56/lNXo7cr4Gpl1stVxt4U1FhHwl39UBMxiDbpoJgNSIgf43b/1fNagD+2uOV
	 o6M5sQX1gQ9zj3Sx8xn5G90x++2IWjPIhWHUY2vLFYu1o/PbyOAJMwiUqw5H3e2vB/Gc4
	 gErV5bVQ58dJ41sh501jizkBQ6woQyJC0PnJF7JE1Rf4B/sbApSzxLXnNlj6ySb3pu4KF
	 3HXfdS6fzWr/PdGHnxiNZthiE/8bURZOnHCO8TFcl1YmBTc5UGfl9LuyvXn+P95pTPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlrWUKj5;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2461606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 08:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2461606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlrWUKj5
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b997ce4123so775162a91.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 00:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668454; x=1798273254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UsORHcCefcHqD/f1BmeQwNdinJWrkQVHtpQuIJjZmYk=;
        b=ZlrWUKj54FgLgVFNJyDSYvWQbz5fZ//FF8b6CMNSImPb67St9qs7Lj03pyhc/Ln5sc
         ACWwhNHK9PX6FH7ICkVjFHOzrK6ia+0x8CER2BHYM9PecTdwlDVlrcp00ACx7Q35yG7Y
         gjB469cAMgevdWQI7p97oHaHKP7Y/6TA+gD8PGI74kxKHA/5b+EUQars4rUjSB5OzKF4
         4xu5Xg/om9UTLgEPwXVzlQBOW7p4PMYJlwfobWt3qm+WmKspFvOOZWq4jrXOFVad5aGY
         HX8k6v5453E66DnihIdfWsC40vBwSQWUBH9kvzy1YEQI7IMTGGr4EpfLy8ST/OVlQfLB
         C3wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668454; x=1798273254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UsORHcCefcHqD/f1BmeQwNdinJWrkQVHtpQuIJjZmYk=;
        b=y1OuxVvSak6wAW14NeOUeJ3ac3+5r56HpSd5vYe53kHNcr09EPpURa/oy1ANksY5fK
         gLQA523/P+FWDCpV8wyxkDum39ryGXS3HixYZn3liT7ctwHLqVDAJnM36i/z1XyUM75R
         J3vo3HMaN96O94gZTYSXgtiBVF1avD/8xNpfUGA8UfIcTYpYzBRLinTUMmfJFGkAnPx8
         B3dPh/hkWX8i03he5W9zxNPWvTooRPyOikloLZQNVNQam8oo+XBF7h3lbpNFgMzw8+3T
         rtW9oiK5ntCPz5GkbfMXZ1RPCXRJUOEIuR9hnL6UM3eefM3QGFkGUhNdpHLYNRCGpYkE
         dveQ==
X-Forwarded-Encrypted: i=1; AL+hErEZgatQaVXUFkrfa1mCVUsCw5Jki6QW0GvFrv4uWmN0IZH5ziT/Mpq7BLXpuIiiexA09e+R21w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSPM7ovMzatJP9PJvOmAkw+dcWmuToUOMdfhGGB/xoLjAhqelW
	hrstSX+rGakbrTjtIfUnO3AMSlUJS8mp2fRBuT5r3c9H/IVKVo5GEkNG
X-Gm-Gg: AZFdTZc/unpV6q/90njX5neXKIvw0cfzBoBT66e/r7FFa/u8hqZzM/m7mTkcekfXD6I
	C7XmgL2DsI6AP1qDxzQXgR8JiELfJqm8MpW3Mc3VYhQ2AVTEfN7qLg/PZ+xl6XOWuIM/j4MHWnh
	vnh/FkYCzuJGG0v54Z2wJr+m8Y7N7E/8KJ1qt7MwOohGA1uGdt5ptMlVs3MSNc56P/S60TqsNYN
	JMPRw32LWWC8QeF5zOqv8YrQJXivRsxs/CpCZj06s3Nw6THtfybK5zycFxny+cvF+Wj/KYpc+TL
	fLEjV+PxI8A6LxGkMUtjJmdh2aOA1y/w2G3GxnFpZ2QMUKLV0nQVVz2j+lI7wHJgMTXdgGPqfYs
	zKGj99jRKqVoBFsKMq1wGQec9OlwCRaxBzurK2zo8x8lA3cskljlpHzv+geIy+1peJt5p87iqDl
	ZYqsZQ+zKc9PteyGopHz5jOOkqyV5Mu3CzNL4nUhp46nCjYZQLAARhteNZOYt8ptd4uegCYbEUI
	ZJSndEFRxjN2ksGZ3bk4DyrAZa0QiKyZ/G4BmSJEUyEg1AQRxaP75dTLSmtmbfwZp5HoU/KVXxz
	cABgUBK9Gu+JOzXzizkueYLt+CMPgzRmrUStAhv91sDTJTZh4vJvigPkNsZqXpNsYCjm7XO+pr0
	gD/jn
X-Received: by 2002:a05:6a20:7490:b0:428:34f8:a58 with SMTP id adf61e73a8af0-42cb3a93921mr1221343637.2.1797668454302;
        Sat, 19 Dec 2026 00:20:54 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm942042a12.12.2026.12.19.00.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:20:54 -0800 (PST)
From: l1za0.sec@gmail.com
To: joshwash@google.com,
	hramamurthy@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com
Cc: sdf@fomichev.me,
	jordanrhee@google.com,
	nktgrg@google.com,
	kees@kernel.org,
	eddiephillips@google.com,
	maolson@google.com,
	jeroendb@google.com,
	willemb@google.com,
	pkaligineedi@google.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] gve: free XSK buffer when DQO redirect fails
Date: Sat, 19 Dec 2026 16:20:30 +0800
Message-Id: <20261219082030.725312-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

A failed redirect leaves ownership of the XSK buffer with the driver.
Returning only the buffer-state descriptor leaks the UMEM frame and
eventually starves the receive queue. Free the frame on redirect failure.
Keep XDP_TX error handling unchanged because it has separate ownership
and conversion failure cleanup.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -687,8 +687,10 @@
 			goto err;
 		break;
 	case XDP_REDIRECT:
-		if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog)))
+		if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog))) {
+			xsk_buff_free(xdp);
 			goto err;
+		}
 		break;
 	}
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
