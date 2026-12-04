Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420419;
	b=VG2UMJ7sjgKsXnYHkM+RhJw78M/wtP3OUg32macydZOKMBXxgr/w+0uVtapljGCU1EGF
	 ZkxxxGcyodvLQOm4KzwokeYyYIIOuYqNWcGnwTrA/F16rWgnf1ooQJXEvx5aB1fqGXJJS
	 Yf1ona2tz/hZGgPOBo9x9dY+6conpkqpud1tgXcJziMs50TkglHizdfcHm/iPEb59CLkE
	 sinrGoXOR13QFo0hAfzUsCJofBiOi3G9/QciFeIPUxi4fdoQSk60pPmv94CulrNKifZUD
	 oa9i8gRS6kFBzBStWnGCF41gnSu22ShSiDp81llH+hwf0fvBlKDHytcKcwUnlt1kzaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420419;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xTWUJuPazs6Sl+RONsjSJ1L7tb4rosidps3aD7lz0F0=;
	b=Fq6LCx3pxgKadrFtGhuBNT3fwK+hpkN3jPWSBPk9iCE1gJebPFqI2bxwbSyV4J8/gL9k
	 wMpck9ISP/0FMITRkU1mRkjMzloHP83JJ2A3a20YDJBV+xP8xbD1p5NXURRw9mvndR38g
	 CLVxnHYuZvpibeUqFfOkhs2qNvA6sTuK8p20xiTysSEMrcdrTlpBe3BQGI2alG4MwP1az
	 UxesRZO6kdHG4dUM0raKvxR+Ndv+ID5TUkwpwlQFuEpmqjQpTdD9uLXGxKCjjSeIo5TU9
	 Pw1OL6NF3ByBwUvmoeqIpqtUTk12SMv0yBy+YuBiQbCYbfzoSJPmf4yXzIrZQeF7VMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8mf0v7G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDD3606A332;
	Fri,  4 Dec 2026 21:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8mf0v7G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 830FC1F0182A;
	Fri,  4 Dec 2026 21:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420418;
	bh=xTWUJuPazs6Sl+RONsjSJ1L7tb4rosidps3aD7lz0F0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b8mf0v7GlbbFu1Y7EnRj7KjCfThLgeJbJIq18+LTKeh/jA9VNf4ghmjmGBlLJk1RS
	 HhKfWLr/NWZrNKFRn8Eit/iHjZYKG1t+vyshjN3XBnBSdz8MLW09DheIujcPbBY44+
	 XykhW6HGSoyM46syIhEoQGpl+uymf/XZ9WFPU0Ig4nmHQRXveqoUdO/f6xau/LsHEc
	 VqYliimkD83hzLsT3+C10koUPxoHbrbf1m8xTfEHYwpDcIT3PPPNw5udl7XNzYqx4Q
	 nKpjxclDbMkEUA2hlHGN/PVUYYlK8g0UZ2rwa2383qD4uVQmGmUxzh2yqaU0k3qivD
	 Ukmsemj8QB7jA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dang Huynh <danct12@riseup.net>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Bhupesh Sharma <bhupesh.sharma@linaro.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: Re: (subset) [PATCH v2 1/2] arm64: dts: qcom: msm8937: Fix CPU4 thermal trip point type
Date: Fri,  4 Dec 2026 15:39:44 -0600
Message-ID: <179642032035.1328189.2093958836989967970.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112120030.99510-3-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261112120030.99510-3-krzysztof.kozlowski@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit


On Thu, 12 Nov 2026 13:00:31 +0100, Krzysztof Kozlowski wrote:
> CPU4 thermal zone, unlike the rest CPU5-7, has reversed types for
> 75 and 85 *C trips: the "passive", not "hot" should be used for alert
> triggering cooling device.  Wrong types could cause missing thermal
> throttling of CPU4.

Applied, thanks!

[2/2] arm64: dts: qcom: sm8150: Fix missing wake-gpios in PCI
      commit: 40ba49ce7387d5090f1db11be4d83dd23788b5d4

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
