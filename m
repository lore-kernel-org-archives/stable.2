Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007694;
	b=wh9WBTv9iOQcDZcRS+rk9kVWIKhMbKEJwFMww5l9UcwxR0J3i0kugSFQZEZm9DNlyGfM
	 z3lGHMxoi/9HggGSxxXF/+9Qw/VvoIdUm3n4TbWPmHmyNM4T5b3pyPUHA6J/AEmkzycJq
	 jCLjUzUyTa0gkzgiAVpqD5r/vNYmwmmszMFG6tZRpcONDrYznTZN67Ai4MwzyAWgv3D5F
	 3HT2bRH4sav38ENuewrs05EHQAjVk5lFsZf7E+3BAfSA+34FwjKdp9gO88lzN0WzowkEP
	 2J1m5TsnSEfhXzpdTO4+csyG6H6Toga8aoS5uaF+6n6DMSg+RB79G4zQR1GEneGgTpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3dNEwetdJLiniYbLSKvXd/RrkrtSSl3L6HzQU2Yq5+s=;
	b=0mlP/M535wQfBwHOXSQiqMIvPd4Z6VcYVPgg5yOXYKvPIJYsrrsw/8YlO81Ffg4EKm3M
	 tzQD46QOb1gF4Q+1YgOOAu8VRihcJv8P8vF08xZmAMAJh4Wnl9F+OTU81oQaGqR03XOUJ
	 Iv+HD/GjdNHu5N1vmRfI+78rsRV6Zl5O+xlQz3djobzgooIcr66GPt+E0pDKYkbOOqA9u
	 2dBKkNF958vfe8e/efaVVRz5cTtAM5vUmWIH980WJcEbFLvWOvFkqiqBzYxiAhvbF/Se7
	 GurIGwc8vxrmqncGcZjFrFKP8HA3J1xJfc0ahZNtd8XtW43G1aXaJ7j1qKiOO9LLmqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZbE5x6w;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B71606A335
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81B71606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZbE5x6w
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1333791a12.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007693; x=1797612493; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3dNEwetdJLiniYbLSKvXd/RrkrtSSl3L6HzQU2Yq5+s=;
        b=xZbE5x6wMwKYMNBmSv+XQdGbB6/IW1gpiKtZDmik3FpYzLan7jf86sNzxiFoEsbUdl
         yGsdxeaUCu0bMj0r2/8dMOIrLjEEaStiMsh/m1gFIsTDc0Ew3qI85ev2b1IS346aBdDD
         vp4ukMXlxOhnUYewdvWToKmOitSbrcOtDLCbWthQDyWaFjKaqbJVISq5LWv4DNSZ5KoR
         z8iTtwxn9FqX/juhgyLt8kP7Ydd/M8z27SGtvPkVbWU6KjhvEDDgTiosx+qz+pbPQuzB
         7rX9L5r9kiQT/m+qJH33j6gYd5ap8Jzk43aLQHrPzZzYe13t6c1Q9wk9gJnjif89BkwU
         6eHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007693; x=1797612493;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3dNEwetdJLiniYbLSKvXd/RrkrtSSl3L6HzQU2Yq5+s=;
        b=11N881oZTLwazYQmIpD9zorLj525YD4YiXXkWIZnuVRiarT7oRiX7HdbB23WKKhyNG
         q0IBpwdNzoxwcN5cZTkPh+a0sEXdgnUMHunVv1CnSgf4SeDneOpff5rviatUVNsnpUGp
         6AqHtcAC9nPs6kbslK4fAFIGxRhQvldg7arxKuwW+d8gHtuAqEORwq/RXRmgEeZ9TNBG
         XL+lRway7EhpFyhEyOHAaDy8Zgw3TAGyYE5mDPe23kTJM5LBN3n9Z8bbbiJHe4B5XGan
         Oy9bKFL+ihKm8YTMX0zMj7PpqOdHRnABwvcp9ZoCMFUGpf0Zrzt55Zfa3i0Oq7RzUT3H
         OLRQ==
X-Forwarded-Encrypted: i=1; AL+hErE750iuihbrOKSG5y9L8SpOdI196Dqgo6EqK9sPJATBG3mtRhw0XdcRRs4XPCxXa3VD7r6sJJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKY3bkLhc2C6aNw0dUEOpK+rj5386Tr8LS1HWNWaWa04Kba/uS
	clEin9FOhLRfQZ4rTVLcdkSfhzuMOVxaS63ZQ+DZ30i7zfSA/6OjM7S5
X-Gm-Gg: AZFdTZeO60Hkkz7jLJjDa4uUvdiDOAahhBr3I/pVvLu+KiwAMcJbU7BNOEGUQsM7eBa
	YFXJikkiaAvt6oLmE2YnvgBbhn7yUBG34mn/zJ9865ejJATKGvO7z3Kzo5NXO2c8Tt+DR7fB6Ud
	t1dFVz+fXiCjMEFtIhNqRZd6zxJVSXB/Im2qso4qtRLnXvF3XR1m5ExZZaTxp1F8RBk+nGBEroE
	DK6Xr4GtHz1iCuhvNLX4VIItX4BPrxi9tWtuu5FeKKPm4uhV+ss15lJ+qwMRAYJfxs/bu11QaIS
	VgrkseWiPOp79e1SZAiNYpCtBwdvyF+5fPXDql0KooraV67rLwlcrSGkLNhy3M07+AcM+Xxjl6A
	TbsJs6qvl9A7d3u61h/3bvUkrkzY9Urtp7s6/qeAOnnnCsceNjme/e46l7MPTIf8hBw0quYIgYI
	XGt7CW9w5gPiHu4rZnC8RxabAnd3z21SnGmyYXiHNjs2sgA1zhgRIslzLRGDAN6o4XWwpP5EjBy
	Di/1+5G2TJgFS99g9lM65T8KmSqUU7P0T/csH7vmObxsT6eq5VqH/wsT6gVVw6FH5UQjZpcidPc
	G3sY3HsVlCawyAs5UAtqRazF9x+AqDyuJ2Vu9xNDnkY=
X-Received: by 2002:a05:6402:90c:b0:6b6:f22a:8def with SMTP id 4fb4d7f45d1cf-6c16d64eeffmr2334130a12.34.1797007692881;
        Fri, 11 Dec 2026 08:48:12 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:12 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:47:59 +0200
Subject: [PATCH v4 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-2-6373edc3cf60@gmail.com>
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
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

Mark SC7180 as non-secure so user can run arbitrary programs in
non-secure contexts on it.

Fixes: a3d5fb3b084c ("arm64: dts: qcom: sc7180: Add ADSP")
Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index edb5575976c6..81aa0edf9dd2 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -4026,6 +4026,7 @@ fastrpc {
 					compatible = "qcom,fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "adsp";
+					qcom,non-secure-domain;
 					#address-cells = <1>;
 					#size-cells = <0>;
 

-- 
2.56.1

