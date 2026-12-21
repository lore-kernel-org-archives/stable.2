Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816231;
	b=tGwH1SqhUTnubY0oL3EvPG4bbWHW9DaFXsxlZmjrhanzXt+q0msiHHJ+avYDhhCnaCVH
	 QlT+4JKE+G2N/IvfVIsvlsdcyVZQTwnacI68T8a4dzjCyeGZmU1oHy+rL9qjsbmYz9vJw
	 rAtwJ2+VoKIplTxIg4lZuv9JblBeJTxaQ0iyH0smzfM5vFL+rmsVqRdLaRIKWYJokdOTF
	 IL9LO30E7pdktNRBvpWz5j/VFEte+ygPc467DPbY0eaTWLDAib60oya+d5KxpHxcbw6yq
	 4PL1PWp4ALWgP6/deOk0GWAbMQ8rQC5VCHEC4jAMOJsERPyyVmVRrfL86y4h7s162ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7UsH08e9LueBFNmmifVPPzsu7B5rTPQubM8FFuuLy8s=;
	b=4XYtzDqWtnAZfD4v0l7fXcWkgxWLlXGTHsIO6Q+9GiqhC+gHMinPGV7R3co/iqjDCrx/
	 dga1lrh6DJ4uCO8ogY2fZR23dcgs7J9qOPCqHIKzMcIbdyEIXFTGLCjGwUMeEvnC4xXQG
	 ltDlZoJiGEgRrWnOHY3fjSjF+LnGz7Ot+QHhPFfKB1UHxJVysjxSaeeZCXNiCyp44LIjY
	 sYtFKYlMwBydWamUclkEAQ7KpIv2bJpxGRnuXhfMOoRP/2KhfH15HiGSGKsSyW6SwdDEw
	 8KG7nfH4InryzdR3JO/0eQb2c2JtqnYxMc7H/CIolGrO7NWdZJXI59AuGFfPreRlZjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hp3Io0j1;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D5E606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D5E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hp3Io0j1
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-923f3cc84f5so25443696d6.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816230; x=1798421030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7UsH08e9LueBFNmmifVPPzsu7B5rTPQubM8FFuuLy8s=;
        b=Hp3Io0j1DChuxHA7ogLIP/IdxxkvVY9qBgONUxfiVEs0XbqJ8/nBUbHfVG111alwJ6
         1YLJEqQLOtWZ4IlnWSA2tT/poivqXSk8UuKXeiTgWrByb3TgjU0xnxplPCwTDqxiZ0Fe
         oh4/4cKYqst4Pfx/pL7uhx/oC6fHpqdqOJmYfKXCTuyeLnWq9APZVAGm3E7wPGcmyyZO
         uUxHi0374Aynfe/hqPT/h5p/vc56vvYUOk8NL5sygWVdJitOtODmhyxInvHmmpToswMj
         tXHLS811zGop/4G2Jp5ZWaRJKYzvw4nVREvyophLFep8bcqCc+f51bf04dqHj6aQif/1
         qUiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816230; x=1798421030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7UsH08e9LueBFNmmifVPPzsu7B5rTPQubM8FFuuLy8s=;
        b=d2ADbEJvP4rPZxq40w7qNVgiq9XRmmWmtZeJ5QoBX/37ZJ444PBdKMJ4y6Pi7V3XS5
         X7RHEikym96Zt9U1PbAPDlhkuPA5JCOdklb5e8Hh5Wa6li8fAC5haLrwL+3g5qRtZ8DP
         fHPbIKs8xeBMoX5yVM1OJMlQHh+/oSwwoPFaImZuEF1WyPL8siU25QRLwC8fDlDx+hSS
         TvN+F62C4hG1cJ0YPFB6zKD7se0U2oqUhXb/Afw7FVe83S7vP2myGlIwnzaXz4mKrEvD
         e9SL/sn/cewV4Gjfzha7Xln6w2FPYDC7a+/YJIG5JqTGDvLOoy0Iv4iv0Us/ezW+jSFz
         VqRA==
X-Forwarded-Encrypted: i=1; AL+hErF3PAKHVAx30QBUaPFH/B5+JYuY2IYF5J+TDECwghQL9gK8Ma2+/mst52cXQSWpUqu3r+bVHuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVz7JwR+/DEj3y5je3snljITjRXLHkbfWOAHv1HmNw3gm1Clem
	z/tvEX6vMXZIyRoBZVR3fFM+zZdaE0htbj2NPT4wxwKvxuK0iWu2c8yQcAiLmw==
X-Gm-Gg: AZFdTZfVeXiurpoaW34sSPNbjyvxIZwsTfBFhD2GT01C1u7en7JA4/KUuf7CaoGrwJa
	cfMTDtreMomZD+2qoCNLhwVmJGITONj4NLIVuWVqKoEzgNFQHJ8Pem5ropzj4o++xmOaMingGtJ
	bEbuW/kJmQR/gShS9rJ0KacXPfNA+p8rc/dRKb9py5iCN9tMAUv8rOa5RB4sPmrde47oYLbUQsu
	RiotvfbkbKgLiJh7AlCOALHvPG6UoS8YBBCvluMdWPlVgcKBmEB7u0rFJXcGdLB1FnocvFCwgy5
	dJKuy56O2LdFJ79kix40woctIVK4ydUNYVaNdB9970cjfZKORzOHHhauaE2fRdEYYJiOz+RUGbV
	PxV4P1+CCegGIrmqnM+FFc3V3icR0XN61U0CSgxwve8LWsOhgG338ZH7njdD1bOySn3fWSTxBf7
	b3j53rDIJ7SvIeuZZ47eIK53yXS3Oy0h8QXJjMW85szGrx7lAM3CbIhZ0yiUXFsP+wK27TZ+xKY
	u1sn9MoJ3hyMz87R5Ekk3PeJqy//SsU6JMog4GCumWXW1SvC+JYvU6RxPn8N9LGYiyahOl7a4SO
	pqbDMbQb4acX4S2Dhw8HZIxN6Wa5B3ltQSP5T0P5bKo69IFX/QaZnbLMi7UKNbDiJRT0Oa7bdiE
	ECJmkZKyE83GS37wYLVF+OV6b+RSGKQ==
X-Received: by 2002:a05:6214:1248:b0:921:7815:2632 with SMTP id 6a1803df08f44-9246edc9458mr104943516d6.57.1797816229963;
        Sun, 20 Dec 2026 17:23:49 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm42546856d6.3.2026.12.20.17.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:49 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/5] slimbus: qcom-ngd-ctrl: Prevent manual unbind of the NGD device
Date: Mon, 21 Dec 2026 01:23:33 +0000
Message-ID: <20261221012340.24138-2-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012340.24138-1-gyf161023@gmail.com>
References: <20261221012340.24138-1-gyf161023@gmail.com>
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

The NGD device is created and used by the controller driver, which
keeps the SSR/PDR callbacks, the interrupt and ngd_up_work active until
qcom_slim_ngd_ctrl_remove(). Unbinding only the NGD device through
sysfs frees ctrl->ngd under them, leading to NULL pointer dereferences,
and tears down the QMI handle without ssr_lock, so a concurrent "down"
notification can free it a second time.

Suppress the bind/unbind attributes of the NGD driver.

Found by static analysis.

Fixes: 917809e2280b ("slimbus: ngd: Add qcom SLIMBus NGD driver")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Based on linux-next.
Compile-tested only.

 drivers/slimbus/qcom-ngd-ctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index 9edeeec14..bfd7084c8 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1847,6 +1847,7 @@ static struct platform_driver qcom_slim_ngd_driver = {
 		.name = QCOM_SLIM_NGD_DRV_NAME,
 		.pm = &qcom_slim_ngd_dev_pm_ops,
 		.support_driver_override = true,
+		.suppress_bind_attrs = true,
 	},
 };
 
-- 
2.34.1

