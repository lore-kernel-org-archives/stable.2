Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349583;
	b=EsfJuhtOZqqgh6JzZaBFZ6v8gOupbUURQtySN+AAzDbflxkLFCjde8/sJoC2XZAd40Fx
	 ZPprorYmvU/YUKgZ3aQ0rW4k6UIdXUGYb2uy0DQC1lld7M+uJcJYLjyvC2PqzfQ/gldtp
	 pRpTreJ5XfPUNNWZEr3jQ+1YDfL967WxBd5Ll0fWfdfu0WCljZ/DddcQlRkiULcL4rz/j
	 IWwj4v5oHBBy/CwwdAXtp6dhjUu2kbM02oB7rn9S3njH43KzZ1pxm2/4eD0hIn/KctjZr
	 IitDkNOPIPLoWqJF5uHhWUiezhNsXEPBySKOfS9wre0EDcB+05hqBqllcmovU2/XZGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349583;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=r620NYTX71a0GHDeB8+fJE1ZwOnnGkV7ycmjOd9qMpg=;
	b=4qw/2e+YlcQvUhRn/e7zK+LJE4gkWaX8FPpWPJwtbt9eO4eKtVHOWmH6Ne/pDWntb1Li
	 OMz+gS+LC21QVylVf+9AnAAY2ukG/PAztrKDPvD+SavC7LgbTTvZZneLlhTN4GMTsZbLz
	 sJs57gtinb6m4VOjnLKELlDsP7F4bxuIIYNGLLtTmsyQuOfAMbbn+CjAar+WvwfHfqVKe
	 dX1g/rOXU0Iqzv/bJFlAXds/LZTYv1U5Mj00vz4gwOeEQiMiy9O0nX7pKBOc1ADxNrVpL
	 tidHFLEZ4jimN+uJ0dL9qtDV545+k84aJvM+UCkC0xYesyKTEBDTIhEcgab1a4TE6VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diaM2qBx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001B3606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diaM2qBx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29BC91F00936;
	Tue, 15 Dec 2026 15:46:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349582;
	bh=r620NYTX71a0GHDeB8+fJE1ZwOnnGkV7ycmjOd9qMpg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=diaM2qBxPjY5DjM2lLbPjNq+v0LlrzlrrKLMatGsOya5ufVXIQdNmSfmHusjvBYI+
	 Nm2tjM+wmRNJPzPFAQfjl341dJR2Z0I91PHBjGXcuXwNca5RXHoEWmqTnh77rsmw44
	 wMVweNCy8mgfuh8rVqxmr8WRQ70FJpc/RL36fD7ynpFz/JKo9yomBA1BjmCC9r+jWR
	 ggimobqfAzti5gjLMQGQEI8BDh1AZbvUzpNGl8ur+/0uXWJs89dOk703HN9Bu47M3w
	 30QXMfTKimxbmtg7iw7QwOfTRqu/hVoKAeaWKU/1eANMrtLxLBmpQrV2Svbekd075w
	 jNx2W3/0Abmog==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Artem Utkin <thesame.personal@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ARM: dts: samsung: exynos4412-p4note: allow powering off the wifi card
Date: Tue, 15 Dec 2026 10:46:21 -0500
Message-ID: <20261215154612.4131908-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121554-styling-construct-482b@gregkh>
References: <2026121554-styling-construct-482b@gregkh>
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

From: Artem Utkin <thesame.personal@gmail.com>

[ Upstream commit 41fb0e8f340f5b883b67786549a48ff60bcecca0 ]

sdhci_3 serving BCM4334 was missing cap-power-off-card.
On my N8000 this resulted in the following messages after sleeping:
[305.759883] PM: suspend entry (deep)
[306.514698] brcmfmac: brcmf_ops_sdio_suspend: Failed to set pm_flags 1
[306.671504] brcmfmac: brcmf_sdio_htclk: HT Avail request error: -110
[307.127267] PM: suspend exit

The regression was triggered by commit 8c3170628a9c ("wifi: brcmfmac:
keep power during suspend if board requires it").
Midas already has a fix in commit 2ff147fdfa99 ("ARM: dts: samsung:
exynos4412-midas: turn off SDIO WLAN chip during system suspend").
exynos4412-p4note.dtsi does not include exynos4412-midas.dtsi,
so p4note did not automatically inherit the Midas fix.

Fixes: 8c3170628a9c ("wifi: brcmfmac: keep power during suspend if board requires it")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Utkin <thesame.personal@gmail.com>
Link: https://patch.msgid.link/20261026-exynos4412-p4note-brcmfmac-v2-1-14b372972163@gmail.com
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm/boot/dts/exynos4412-p4note.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/exynos4412-p4note.dtsi b/arch/arm/boot/dts/exynos4412-p4note.dtsi
index 7a515b87bc7c5..c2cef3131212f 100644
--- a/arch/arm/boot/dts/exynos4412-p4note.dtsi
+++ b/arch/arm/boot/dts/exynos4412-p4note.dtsi
@@ -1177,6 +1177,7 @@ &sdhci_3 {
 	#address-cells = <1>;
 	#size-cells = <0>;
 	non-removable;
+	cap-power-off-card;
 	bus-width = <4>;
 	mmc-pwrseq = <&wlan_pwrseq>;
 
-- 
2.53.0

