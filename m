Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007698;
	b=C+L+EAE1dXSBaDk6NUNDP8vvAIKkrSOMzhwpPN8N1zaOI0po6Pp/TciXotG8qfr7b9ZN
	 BM+iCvM7t6mfzAGO2xd+EdxUYA/me2ddAGfbK4f2Z42AWzSFH+J/KXKvPny+PfsexGBC9
	 sC8TmrvZ178YiosEvDTyQf4/3duDdAHS6iy0pMLVo8Fe/lWPBP4J64vCmizWYRf+wIwxt
	 VKiMIaWm46BxaGHhCM4D8ltI4cXz8auaIxVHpqpwOP8li1SekrFCUjpqNstYWFuisNjoV
	 B9wGSZQsZATgvK4ImSg5x4kv+n1x63b6I2vUjlNExfeD4N78nwRAMrAFI5AoFbJR01A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eQnJUL72YdkbombFbyUkTSw1hRkMoy53k4uuiDJmSnQ=;
	b=b8iwk2N8RSM1M7hLth3rshVXu3b1TWiY+1lPlOhagm6m8AGJaPfzwBz8UhK2T3L9DpBr
	 M7H7Y+DhL4m7P3gAUidA4rO+70eLC0mDtD9tcGCbLYX+sOXjqrsPEdmCqjyYJIjRGkCXT
	 BR6ILFbF6feyi+6GS8gkvYRshR1nAwK3bR5VHIwwNOMm+pHk7eN8skAaTOnvQDV4I0MOP
	 3fbscCMa41IRoP/610PYLL2W4csvQXk+eWaKmFf30rRGr+YpWL3U5Q46o0+nfjxhPzdKG
	 crtqwV/wPeRdE1WrugRTDfCY0YiE/h+54bkPIkGizJg+IZrrMR4C+cNLzgGTZSSBL0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHk7qNpP;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24E3606A335
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C24E3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHk7qNpP
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1381214a12.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007696; x=1797612496; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQnJUL72YdkbombFbyUkTSw1hRkMoy53k4uuiDJmSnQ=;
        b=AHk7qNpPlpHKAUFDjPUV5tX+DtKY1z5pFgp2QlfGhD76TIrCmpBrlu6sU9K1oCHeMy
         s3OYFohGf+AHgJU4yBXf4/nISIV7Ixqppwtk3RR68apkhf4jE4T5MKsVd8WGcMmXKN3U
         LYfG+5c6wG0c0WdKjJqB8cvvkv8ZFQ9/kD4VsejKg0CjHz17dQiY9QZSIiNvoprJ9MVD
         Ce+Z5Bdy8hPEFSTDaAT8Ru0JlzvtjR7DG0kZyAzyVQki0bTJY8ePk4mLLOVedGAiegl4
         i2tQt4h6M2tdPMBC4sYhIetp/Z69VancGC95zdgQkRj7oO28xMNbu/Azt89EpLCmeHhw
         oeMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007696; x=1797612496;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eQnJUL72YdkbombFbyUkTSw1hRkMoy53k4uuiDJmSnQ=;
        b=TEYz3jPP2kZFAcYkyGgjj4XQLoEIJajaAjLIqMHnryd33tp5vrD5rofvErD+cbGfoq
         YnQ7yZb+vB6VIrCedaSzwtpurU90VpojsDa8s+NdpMXuYRWqfOT24/Vsa6N3d65IXKMj
         VWN5WPt/r1sIwTByEr7NOzNrbQxiGfjYFTtKx8v6Ka8PXsKnfwKu+D9TeZ8TMqA9GHcW
         orklsY+KYXFJu62I+qrr7iUrsnVhLmyLgtMgELPF7MQX7SUq03e/3EB+Ree/MkBZRdPA
         6tBB3jyfSUgKXSx4QWI1SXs/Gv4HVWPtcdBXdhok6OphmAclV2rmJnaQYw28EB+jyx11
         Z2PQ==
X-Forwarded-Encrypted: i=1; AL+hErEKM+9mLwcHHgEKIP3g8ikglhcOTScI1Q8AvEqWmhSXYCgnpE5oZwi2HGH8ABWsAMXvj9x+9rY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUM961EZAssWdZG3UZWDoynJMZxjHH1DxaCzaF0wcrq+P3l515
	znzBIEBXrqLNYd56ve2QuxQk+BxMbjd7DrzuDU/Z7lmifrnG0i+izKCn
X-Gm-Gg: AZFdTZfbC2eL0mcc72vzR9M7G02rGWkJ3hVFwTMpxjVXanChdNU5h1nadcFhhM5SOKj
	wULcTCgICys4UyusqW5tCq+FtTAlZXPWy0ceVXfiLkmSFNMBhExIF0cQn7MO+CEgijZt9HuePre
	lbsXE74aA/dIgMIlOj9dpdW7zHO5KMKxcaKqIx6gKzBQNELRUALyf1uDrjsdULgCqLeLrKLww00
	8gHzka4BT6pYowBzUcnNWeslzYK6kw5g+gCmuOTQCqRR/4RAit059zRxusTrWIJP8InYgn5IZzi
	47MTD9qVAcDQWzCFJVySzrV7nKN1Np+RnhRMQ6fqbTqXFtS06+oeubjzCGBUvxdJ08KVh51KXcv
	msB9HfPMxAK1WQPa9iXCP9PWI8l1eSDO/LR+WHuqlG3nMPvpyZloj+Q1ndkNAwK3XMf2xXOPxbx
	EduMQWAxSWCcUVlFAxxp77Khwyyz9/Ntmm+h3SniIsPc38lcdqlUL7kZWDKZlvxGkFktjJqg1AG
	nLciTC50DbawSTmdJoZIwfkRc7+NASthh++wFFyvWVxjnHZ2fVX//UFLZVbmzpYGuj2R3yFjlFr
	SSMGOBxF3QQWuLuPSwQcIlQjh77xleZybn74tv7Ds4sV
X-Received: by 2002:a05:6402:1e89:b0:6bb:1300:89fe with SMTP id 4fb4d7f45d1cf-6c2001c0f51mr1436651a12.11.1797007696132;
        Fri, 11 Dec 2026 08:48:16 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:15 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:01 +0200
Subject: [PATCH v4 4/7] soc: qcom: pd-mapper: Add SM7125 support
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-4-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

SM7125 uses the same protection domains as SC7180. Add it to the list of
supported platforms.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index bd050b02afa9..e76ef3b27b08 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -687,6 +687,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,sm6115", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6125", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6350", .data = sm6350_domains, },
+	{ .compatible = "qcom,sm7125", .data = sc7180_domains, },
 	{ .compatible = "qcom,sm7150", .data = sm7150_domains, },
 	{ .compatible = "qcom,sm7225", .data = sm6350_domains, },
 	{ .compatible = "qcom,sm7325", .data = sc7280_domains, },

-- 
2.56.1

