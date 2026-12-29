Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572208;
	b=podEGe6Vni3BrmubqM0asVwi2uphJ+T57IXRCwKd/Ev7cO/hLUuwobBbC68YKunLk+ts
	 Ig8lohanZFeLzwN6NXgOZR+90z7auU1EXcgoXy2alUf6sifiPyDJtCYuvbPaDjwvmR9y4
	 dJEgSsLan9rcqdGSvPHL0ddiKbTcwk9GonY141DgWBkHu/+tZ2vNsFXo9zIC9cFtz5LNM
	 iwp95shz5stj1cdGrYSxiXssfLMNAgtgP5+Qr3fQ4Y6hC6pncDZ3LQ5CN3m8NGVFDPNU1
	 d8+Zaxkwv1JHHPINrdY2br5i+rfimyNp8CxnUU6sEeg0IO4vvvzid2DNyo8NhyZ9/5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vJ86NEK5YznP1uLCbv6PNWEPsw4oiSozjyul3hmiCig=;
	b=rqb1EC5P6Kyai+3n4QrLVI0fAlVwBz9Z9Zrmc5ONgxPpsP5PjNUGdALDqXIOdzOu7gsk
	 67+V3rkpKP2tnxbNGo/Nr+VwrzFJCzufaYXgoKhKycRDsDrb/Zi0VHOlS91qJuiaRWzfQ
	 n1eKGNVBCoygWQKPizBGRfWY3SnZq+BVXCdxMj7tmBqd9Kxs9NXGh+bnFlmg4hgwKcm3C
	 c3EXuP6Rz7juS5qK98QvfHnwDcxlC4g3sxlFaT/zx5W6+XzSsQF+YQxDY1VW0DP9twBkr
	 PRioly/7X5luha3pK10/sjAXfudtqygV+fgergqpL04gn9pd5w11htbQIUQxwBhcDKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Idku0tuK;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2375606A6BD
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 19:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2375606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Idku0tuK
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-7309ee564feso4525310eaf.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 11:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572207; x=1799177007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJ86NEK5YznP1uLCbv6PNWEPsw4oiSozjyul3hmiCig=;
        b=Idku0tuK21ihAaVdvI9IwtgO255b6XMYXjDQtuDpwaim6NbHameDkHhhR4L0dlab6F
         mOe4Cvcd7IyzugMOGNBQEB28l2MFa3FCt4Y6icAjF1+18lxHVway1g398tAW6C0su7a/
         wGyaN8He5luD9qWnvHB0L9uIky+Icy3n6Xz5BAF9w9ZRwrc2anGFWTDvZC4FNltNzPc3
         U/aDC3L+GSm2h23oii26drOU4xGNHv6iy/KbS+XlqAAMXe59sb6Up4zl/k8wlbDpNzXL
         oJAp2BuNPeZ6S4LcqcDcw6VSKHSV+pqrFyOdZLcnMSL0b3hp7GzL5mIds/tQRa9nOAlk
         HgdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572207; x=1799177007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJ86NEK5YznP1uLCbv6PNWEPsw4oiSozjyul3hmiCig=;
        b=XtmGIYtQM1ZJ4r++Uv3uJvWcu+1WPztHnOl7RTwv92zW2K2lwdeWXtMv8YN0hOL5Rt
         btFhlkxcMtyRa2Gtpy1/A0sELjBNISQ2KDw2T1zSaByC4W7nYa8+0VOyCU3fRpj1SUrk
         PkxjCUlhkv3a1WOLq7R58h3TUDl3WV0tcge6pcwVTrigxQ6RO2RdEtz1BHMWeV1ZdPgT
         YJvpnL0c9ZUK3kT7zkJBaDmoDXBIyCSjwg8zN7IgzssvpUy0OqsMliwgPpbA1Frueq1C
         5x1Q+bO5JNqAg9ZwbPVtoknxs5Il/JgyJHmDuQLGGkeHZ5g15GO+iHbF0GyLb/rDtRoy
         NkmA==
X-Forwarded-Encrypted: i=1; AL+hErFRRH7rpawkefAwDhQQVuVqqm+9rMHNnt53yPzmPXyywOaPIH8LAKVE9yfxAWVJxPKHZur/7aY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4FrpIlVokzNDitWzLwj+mkP6OqKYhs5inYeAty+XySO+if5cs
	hffL9JwXXL9hY8jHe51BSQpwhO19tflhzto6pkFP8rm5DRePI00w3Nne
X-Gm-Gg: AZFdTZfhAH1v6FZprkMlaV++ZiOtL5Ce2XnVYWyAjJjBwbY0UTlGgvyrVFuj/OfFq8G
	LwV7YHpoyoHWi+eQkq2ULxkEqImrTWvuxxVE601uPfCb8NzSgJLr9tpCTZVa2SiOdHrV6S2RcBb
	9hyZKzt0vSPoSDMDn2/eOApwjjFzYgRD/ctfHF+i203e3BdasLa0faV9sWz1BSyoAMnT6w+ONW/
	Y4Ax8evjiJ4x8y7Y8NzHfPgAtZFSwbIsjJXnfZOkpz6Ob4PhOnkDq0b8jcey1z7XF9PSAmgKRhx
	KspmWU2ctBH+HxGnLGvU+v7lVYmd1FroZf7GDCETpnnOb6jQHLQ1MHfZjrwggjarESNMV5hgyAU
	SnMqe/j0JoU67KLYVJIox9m5iNX7GjgO7iUOiOAaMCid584+Cek06mnEqKL1V9327ZOCG/L4t1s
	f0jV07ipuwPQxcAj7D8HXVym6cZQIebMED0lG342QyyVcN4ilfhLiSD5J8mgUrc8piAbVzHSIKK
	e7ZBsUxrW7jmu6AXpDBRhGZ5BME30SgEtbQ3bGyLqAhXqj0zSHPUgJdbcyB2M6tB5J93HAsCj1C
	NOVKvbP5uoct+mfY0V0kc4REap2mOkS7/aqb4dyR4gQmDL6inx1o0P6JaRyPvgOkOd9DumJTnJl
	fH2wHml3nw6ZaNkjwyU8fLQITzrGi7MDI9F7yi/bx
X-Received: by 2002:a05:6820:4df7:b0:723:9d30:4f8e with SMTP id 006d021491bc7-7396a71dc5cmr14866453eaf.13.1798572206531;
        Tue, 29 Dec 2026 11:23:26 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767359fac.17.2026.12.29.11.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:26 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org,
	bod@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	mchehab@kernel.org,
	vladimir.zapolskiy@linaro.org,
	loic.poulain@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	James Reilly <jreilly1821@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: qcom: sc8280xp: Require nominal level for CAMSS
Date: Tue, 29 Dec 2026 19:23:20 +0000
Message-ID: <20261229192320.30-3-jreilly1821@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229192320.30-1-jreilly1821@gmail.com>
References: <20261229192320.30-1-jreilly1821@gmail.com>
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

The camss node requires no performance level for its power domains, so
the camera does not raise MMCX. On a ThinkPad X13s running 7.3.11 or
next-20261229, the first capture after boot then hard resets the machine
and nothing is logged.

Require the nominal level. Capture then works. With SVS L1 instead, the
pipeline fails to power up with -5.

The problem was found, and this patch written, with an AI assistant
(OpenCode with Claude Sonnet 5.6).

Fixes: 5994dd60753e ("arm64: dts: qcom: sc8280xp: camss: Add CAMSS block definition")
Cc: stable@vger.kernel.org # v6.9+
Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 6b5d4a065c5f..83f0cf0c9052 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -4583,6 +4583,11 @@ camss: camss@ac5a000 {
 					     "ife2",
 					     "ife3",
 					     "top";
+			required-opps = <&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_nom>;
 
 			clocks = <&camcc CAMCC_CAMNOC_AXI_CLK>,
 				 <&camcc CAMCC_CPAS_AHB_CLK>,
-- 
2.56.0

