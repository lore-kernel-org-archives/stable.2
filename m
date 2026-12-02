Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203927;
	b=lQxiw/lAemzZb6imUB2nOdi65wlnNUWNKzW3YiQu0IDorbyLFzTW+6jCZJyfCq+F9qnr
	 d3fjk4huqfjHQJOZF+7rh+0NXHDZkSJGLaSl4cxKe0ERqA8mUFmq1BJG5DcOhQ95VHDUK
	 RPe2WJG3+ItPBICclvJaIPdCXoRAo/Tc+sPI0XUpe9/x/K0ljU6ytIUStCb6x6wbzkQ03
	 J6gVuuscWd7xKwg7yDmhQN3yV0b0UPQEek4D3U+jGqZ+krn05FjlR1XtHAhVHohSgFA4f
	 6Dyfl16UZz8RBd63dafhKEAxxDtBRCh/QrzJld7WrfczwASpLDfZ5sMKbH9up8BbOng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=73OO3QDWGDtTlh32piAy7563JdmT+ICFw8/oN1tKjCo=;
	b=rVuj7vbqxdzpW3ldTrO2QO3GICRwiE7e/7I2xAhuc8wBxMk5KIJRC5UXDoaknV6VaIpR
	 PzzAoPNvoAbGBNRtOkquzA2jVcul5/o/IlA37xov5jpkw9IiqLZ6ZkcobHf/QjF2czeBZ
	 MHNFGtmb16N3QwGQBI0unEswexk8UIuziuhMfv3C3n4nRQfpFvBwF4TZhc5X8x+AlmCVQ
	 LsknYJx67ArHgouoniUar/W/nq1hQYv7OEff7XMXxNomNn4a9tFJf4tlGT4vzuDxu/h8a
	 BnxNRkYbjuUTDuSZhFD0PcuJZ04rSgGyFPmhwYGJlDn/BTvXS01jND3+SHtCdvvv8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8ZVJW+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090D5606A333;
	Wed,  2 Dec 2026 09:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8ZVJW+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF6541F00897;
	Wed,  2 Dec 2026 09:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203926;
	bh=73OO3QDWGDtTlh32piAy7563JdmT+ICFw8/oN1tKjCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d8ZVJW+QgQmZ5wP3x118uL8yWYBOOttIQTyWvBS9Q73Xi61ot3qFmUFI+40TnOZHr
	 jDTEYN+Ti+z9FGZ1Qc9cAoOBU6JBzqPUervKBRhmbqI1+Rfx+QaSmLIV5o7VhaPoJ1
	 YPblrNiJ3pshslM0lo6euEIoFZ56jru2+X1qG/dLDli6Ew8LdIPfdXi70wjVu+k/1v
	 0Kp4H18zfxZGIFVGTWQs9uK59o8nLUkM3cPyrP6k+u/pEsy9MeUCCkus9fOyOwyNWy
	 5si6gDR+fiQj8lomcwnudOgwlXYV6vmNu8c0VWT6jVy1vTgAC2uUZSzgNBvNmMCKwc
	 GX7vI1Av6KZkg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Rosen Penev <rosenp@gmail.com>,
	Dmitry Osipenko <digetx@gmail.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 05/12] pinctrl: tegra: Require at least one register bank in tegra_pinctrl_probe()
Date: Wed,  2 Dec 2026 09:29:59 +0000
Message-ID: <925fe53121a55db9d17afa509c97886ef5f7e93b.1796203691.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796203691.git.lee@kernel.org>
References: <cover.1796203691.git.lee@kernel.org>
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

tegra_pinctrl_probe() counts IORESOURCE_MEM resources without checking
that at least one memory bank is present.  If a device tree node omits
the reg property, pmx->nbanks is 0, pmx->regs is allocated as
ZERO_SIZE_PTR, and tegra_pinctrl_resume() unconditionally dereferences
pmx->regs[0] to flush writes.

Return -ENODEV from tegra_pinctrl_probe() if pmx->nbanks is 0.

Fixes: a4873accca05 ("pinctrl: tegra: Flush pinctrl writes during resume")
Closes: https://sashiko.dev/#/bug/linux-dc81d6b3-2c40-4253-b0f9-393c796e6adb
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pinctrl/tegra/pinctrl-tegra.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pinctrl/tegra/pinctrl-tegra.c b/drivers/pinctrl/tegra/pinctrl-tegra.c
index 51684c5dda34..62a19c6eda3a 100644
--- a/drivers/pinctrl/tegra/pinctrl-tegra.c
+++ b/drivers/pinctrl/tegra/pinctrl-tegra.c
@@ -903,6 +903,8 @@ int tegra_pinctrl_probe(struct platform_device *pdev,
 		backup_regs_size += resource_size(res);
 	}
 	pmx->nbanks = i;
+	if (!pmx->nbanks)
+		return -ENODEV;
 
 	pmx->regs = devm_kzalloc_objs(&pdev->dev, *pmx->regs, pmx->nbanks);
 	if (!pmx->regs)
-- 
2.56.1.911.g883d8bcb20-goog

