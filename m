Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427428;
	b=nEojNKobqz/5G5uU/KL6ahERYOYdxXid23zRRQ0zHtWyv8dOU6AHF+6kDK/e/rYz4K5Y
	 fNg9PcAyuhX8jO9EE84rB+3XksMiRfwLZzApdjYFqQiyLgSH+t/Bq4TspPQ+RNkBL0xr1
	 ZWs8TR3uZtAN47OtQFA8QvNdBtmMFBRV2qVLxson7lfXQpVzxjtGWvjOvs42UigcITuIc
	 ne5ymMfHKK/Ywep+SnSU7N7RMKpVr7F7NNQfP/2uEuewZzQaXt/xjXvdkNPVVXEm6kARW
	 u5PqVXXwcn5tmkfcaW6ia0EdU4t8ijPzxZ4MptT73nM9Enbi0KbtSwbCHPIujJOwn6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427428;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sx8OnsmJOWi1XYdH0PB2e81cJELgiD60P8goKcIIAMs=;
	b=XCp44EjglSoBiDJolQnqXG3MO3WntTW8XFDMt4qEFLDf30dZyKNpsknTDjRcyJx1G1rm
	 ahbkSnqAcmTTdwMU7KBTxvAR6OZ+JoTwQw3xMlyR6doa+kSaJ2qJlushLbuN61sACnSPN
	 ZLx13r5PKhAiSHfDCokj0h4CFT2kLAPSfNHT/ItL8SCUxRbGcG/Tdxj9MrbhzO5wXJP+q
	 9iB4K5m4IKJpieWDGELtqdkyGt2RhgMrtcxSpykApxN6eK3H8XJ/tyA2xRQ+lV+2CCiFy
	 mw3pFbhxJHDJyowvns0EOHK4qFkWATYL7IKFjqv/Ql4bh+reoWT2SnkSjOSW6P69tOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QHslPTB/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1DC606C79F;
	Fri,  4 Dec 2026 23:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHslPTB/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A99251F00A12;
	Fri,  4 Dec 2026 23:37:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427427;
	bh=sx8OnsmJOWi1XYdH0PB2e81cJELgiD60P8goKcIIAMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QHslPTB/Oi58Ajkv+nGz1HOd2xQBAHgb7+cK03SfePCu+oruY+Y3/7QRbfmkOTikn
	 bB2PMa+m6ANsgckmtW+w7XqlRHFRhoQNfFkiGlTPvy3Q0U+EAcIDvht4/mZRfBTVPh
	 HTjIosQ2WjnSB3vBG0gFUY8ts+lp6TpGViz4mYs5FW8KJGaP/5MIRm+4V7P9ao1707
	 rPbm3TPDqu6Q8V/pdGfC7o8J7AZ0/gXDQBo6rs7s9FiXj+6MbPcd0nxF8pJagIacol
	 Hoskcscz9oz8QJ3EfG0HbUG+ELTnrn0Vdzq0wSxQ4lRIxEoiTwGaQ+CNAjuEYZKMT/
	 NZeH0WMx0VfcA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Sajna <sajattack@postmarketos.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	~postmarketos/upstreaming@lists.sr.ht,
	phone-devel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-lg-judyln: Set regulator-always-on for ibb
Date: Fri,  4 Dec 2026 17:36:25 -0600
Message-ID: <179642739323.1649732.16951738837080636369.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127-judyln-ibb-always-on-v1-1-9e687e625afd@postmarketos.org>
References: <20261127-judyln-ibb-always-on-v1-1-9e687e625afd@postmarketos.org>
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


On Fri, 27 Nov 2026 13:30:17 -0700, Paul Sajna wrote:
> After resuming from long periods with the screen powered off,
> the display develops hazy shadowy patterns at the edges, that may
> even persist full reboots. It seems the current setup is temporarily
> damaging the display.
> 
> This fix was previously proposed in [1], but rejected due to
> battery/power concerns.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: sdm845-lg-judyln: Set regulator-always-on for ibb
      commit: a7e92bee9812ce8f539b54f86c92de6474983334

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
