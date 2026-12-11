Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007696;
	b=j0ChBaoPekHuEnIO3VQkKXkipBWBDWmnkHUfXuuHNdyJiW0GvAZTrks+rlwRyWYgRmMG
	 A4yhvxsAjnFlJ/EwxPe1+rJ+bPYbRirFnjAuKk9jCU39ZGyZ1euEszB6YUCC3SKSo/CgC
	 w0PzqccaJqWbMNJnPD9JFgvnOzSipqMVE/vlPD/Vsdhk2mUmdMK4qRTxtqT/XtrASZILm
	 zsVky4XDOqToNoWahaILboiOLQORllFquD0jRHHbUS6juEfmLJSbfHEzdMAW7NpDuXc+4
	 aulZU9sOrON+fnfBXighOvXvGrIBrSKYikfzeVUPMFF05lKRs0pxN2sKZfZcCrW3HuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6sOimunsUyanhaE3IdMCKtfUz1LXmL/yDry/3GEYSBk=;
	b=VGTrPpo/1a4T/7EcDhYeFe1I0SdtQwzRVFUfzbHznvot+nrfBjVEc7vvMojQ2VwMImbt
	 ZVLSnQCvqpMAJEX6EV8kRNtBFrRB4ERtDRN/u+3hLpqY2R2kATP6GOZD8VJz0zF1ppe0E
	 aNcg2BNs8WJD5U49pLsZqrrob9YqLWkJmOYYPz+HH9MPym3Ruks1zoUhxtQTk2SlV56Pe
	 zX7nYV75JD3XH34hxlblxo2n1DuZfvC5nkY75C9h9sWK8TVoS+A2KXvdS6WZ1DIj86KAh
	 UhSxZl/gJme22DnBa8TOJDKXMbdJjRdcd9TKHs6LKbh7IIFUgGKswpQZhWiHN9lfNQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSSz1ESZ;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30854606A33C
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30854606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSSz1ESZ
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so1855364a12.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007694; x=1797612494; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6sOimunsUyanhaE3IdMCKtfUz1LXmL/yDry/3GEYSBk=;
        b=JSSz1ESZgbopAHCZRWKL93KY65urSDgkOrjzhXjWV70erpfL8BC7SP4qyBdiYHjcfi
         2IjGMv6KH/7a89ggwMLO7EVbcm2Whoc3G2aNbQ6O8hlio2n1RsX8VDk6ehnr9VdI+Rxp
         qmzCXIFwGck+cz4AMjVTc4Znx9Gl3FlXhimy2izvWYVA6Llkf76Q8lif2uaxi+LeNCi7
         7fVuHivCUJbfRJv18sueWJN+tv/Oqb63S9FfZIwO4lpzHRayMkhIO7Vp0opIykfaYQX/
         Cbwe6w3soDSAm+v8q4U1YzL/uhCsnmqPdRDnJSxS9rDh4G0ncmVzFF3DRnCdMqMPOH5W
         ie0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007694; x=1797612494;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sOimunsUyanhaE3IdMCKtfUz1LXmL/yDry/3GEYSBk=;
        b=gDiCaZoGHue4ot5DM4D/NoN0DZR9PYeYKh4iszYJLxpDVpp818lFIKumJ1+u1ijt8k
         iT6elYeLm7YQFXtLWCzzTWEG5w0uSX8sfKrkCt6dURyfeAMxNkE5PcgZKmZgG1auBo+6
         rp+/JThU7Al4lSJTuwTqPfTphotnwPo1P848O4bYKBKfKkJaN98WSQCBUuqhiEijRmgF
         9U/NdzMBR2UE7f1ubEIR0z6CaJEPvDusp4QGRlY0GDJp+NEDPsNDz946by8n8J4TxtlU
         Nrz0wfd5QT02TB+QEqThSKLB0a54eBf/1gOrXCzyCObbj8X8Gd3/SvIKX8bewHFcRfnu
         UFFw==
X-Forwarded-Encrypted: i=1; AL+hErHhp+V+fCBkYraOlfMEkp5ei9dRvrusmp29zo0i6Y5KduIVGDQU2Ap9a0CRY/umpUhLEbo378g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRbXpYOW7EFpFJi6EQeP9XdiEFpW0MzWsMVEdm54/hls6TCQ5d
	5JOMImxqmeKzz9oTSHmgf+U6GWHo/VXCs0MjWEwHCjItOhhXTGjKDhtI
X-Gm-Gg: AZFdTZcceUO+TolLI/VdDjGB2bqSFi6quD4hN8GT49j+Kz4ictJ3Jx+NcuBR4BC0yrr
	PWRd+otjCTOsh7F34Pk/YAUorAJnuGloPcQ0qSQBpRPDabTnHBMx5BCCwPM93dDMPwv20UY3O4z
	gBcMh68vwv8PneMArLi/zeD7G3bOCx7Gm9n0F0gDR2lIGGxbkoOmfj1ZtYWgAQ9oUyar3o3UGAP
	EiAZ0W4pVeZ/maQfDc3C95Fpq/8iwX5dotmOYVJf6k2qaCx1fpKNJE8JqU+6nowHm4juQfZ7X4Q
	y4bXRBXXJhvIbsmWDfcyRMtnvdOAEW7QKKcKm+BOKlk5qJt/Re5qI/GueEScy/GiwHdTV3Ljfz+
	09OxcZ7vRhuF3/wW4W2BRuvJ6O4RBCSQcCQnm6zncgcG0+Atzol2NMCIefI1yKdYPDA6KbkITMo
	iNzb8ZpNkVuaX4Ht0Cs04WouuX0bTrrpA4H79alFN7vVEaGjVWg8nmU478t4Vq2xa9JTmuyC+Kr
	8J4rL4YOrtMNG0Inp/0q+d1bLURJUJrlTp79MfwpUVbDjQzYxkqWeZPBzNGTorKCcpzTIxkx0g7
	40reBQRBBhbVnTYY2fWWfC/A3aWoWQfl+jVdWOBv0ajt+NW1QQCUuy3+rfLyrU86
X-Received: by 2002:a05:6402:2808:b0:6bd:78a:2fdc with SMTP id 4fb4d7f45d1cf-6c168d61654mr2325922a12.5.1797007694550;
        Fri, 11 Dec 2026 08:48:14 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:13 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:00 +0200
Subject: [PATCH v4 3/7] soc: qcom: pd-mapper: Add CDSP domain to SC7180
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-3-6373edc3cf60@gmail.com>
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

Add CDSP protection domain for SC7180.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 9e2e7c8cf943..bd050b02afa9 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -486,6 +486,7 @@ static const struct qcom_pdm_domain_data *sc7180_domains[] = {
 	&adsp_audio_pd,
 	&adsp_root_pd_pdr,
 	&adsp_sensor_pd,
+	&cdsp_root_pd,
 	&mpss_root_pd_gps_pdr,
 	&mpss_wlan_pd,
 	NULL,

-- 
2.56.1

