Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728751;
	b=v9QqFtEMtDaZ0k0fCcrCzSxQR6h1uWbs9Vrw2mLSLBn2xFgrfRhiKB9djig5myFVpzBN
	 4vzzRTsxcTh9nyfATfBLvM7EFDACz29pcYGLW+1wIiLwzPtQ/U3qGlgdoSowHQRagHk58
	 vJA+Avh3Wey+IAE28McAliVAml0D55TlSHgw5nQ442ZylrnbWTfQdaZ6ElhAeDV3h/Nf4
	 L9nnrJoc4gcFBZqV1Z5YNrVV7KBgUKKdjY5CGvVdT339p+jq+quCi1pXFnpwDHxoHPkpZ
	 gu8ZViF4e5Si9TQLDpZyb5FKAzS9UnHO1XtRf9uHW2BVBeWb+n0QbG6X68nZ/5+BlkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728751;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=zzkW/AHtYz4ZlzeER9jaYlIG53L8UYijuTMY9dp6S2E=;
	b=ErEEIGj3gPyNba7V3XeX4bJWgyrJuEwFlyO5l1KSJ5kyd1sduBMKixrnBs7Ne0qieWts
	 wPJ4dIY3mFaikiURR/OkCB/CEt+VBBICH+MQYxrHJchiIycCUIGOipszhKIKgyB0PPsJL
	 GpX+Lz3rBunFe/sA3X0olzihjcsOon2D7xT8kPCxYIuQnnPrysECaKspGfMt1Q7phTge6
	 fKJ/oKkRPMK5ZHkw961xCFNAZDl0k48RQN50mGpgtzCcxv28sivgcmNonzBcjyxN2DMMB
	 11Wvi3hPVLnaNiX+MKGKH8G8TNi4dTOC4H1OXVNoJ6MXPoIrpA5rikLrAXrrVo9Sykw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5fbZzAN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5261606A684;
	Thu, 31 Dec 2026 14:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5fbZzAN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728751;
	b=Xxl9yExueslgfcFOH14Sg//pXVk0nQmgEJh/cY5P8WVijhGMybMH8uYlEKu3CmnP8LcE
	 XrijDGSD30oVpgHFaQlDkvTf8TuvDNefVmSbu2fgHOp/sWF2/ey4VjTSYQ38+eSWgiu1a
	 owIbUSKOO5A7xu3aWjyeZZdCdfnCovX24b9xSVvYZqoUAioopUVOO99syUy2oFArlWnNL
	 y+39hdBAg1/quVoZ0Y0aV0wQMJmQt+NM/XDmnsCUywCBUnfwGSPqS1tffvs5oV0uy54NY
	 Czk1RehUsbi21+NALt9tJyiPmYNABaI2jnVZ6F0VPyaYznjBCl/EB1UnaM8oDLKgXlw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728751;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=zzkW/AHtYz4ZlzeER9jaYlIG53L8UYijuTMY9dp6S2E=;
	b=m74Wo1SuWTGPukq8rITb3337O0RdFdyAUV0sVMUdts5Rw1NsM0iVrLHbDEki5YlH6MAc
	 mMTXuQqoX8/LHjSBfv7BzfGV681nAlh+oMCouM5GriF+JZ60WzAFQCy8t71lWi6xi2UCO
	 RCZNCLQr7h8AgQ5M7kZbF7PMdAZuJzBw+w0/xcsRz/Y4XN/2BMLaIHLcnv6LTc5U7VCS+
	 vE06UWCwjvJ1xMhtB766G4xTTwlRASe3fNN97nvZo/7ydfhtaTulubGc3k7vGuAVNUGzr
	 6nu4Kofq1iYMVTB469gYJv44HH50+noKVDkJS1MkOk5LFpB7+rVqW1QSi+zJx36Ue6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1D6FB1F000DA;
	Thu, 31 Dec 2026 14:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728751;
	bh=zzkW/AHtYz4ZlzeER9jaYlIG53L8UYijuTMY9dp6S2E=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=U5fbZzAN6V2FOuD2wK3E88AjBYZ+dHrCEqGd3MrTl7h3l3z4s0a4G7/nu6OT194vl
	 mY8uwIMVMwC7x00VIC8oxotJy9KFNhLJ6febpL18U5/vfDr7CiSKlKfhlV+Jo/peYp
	 kFMlAAOc8mT8yMI/dKuHnEakqXejJIhczXJpk2MIN5rzY9VaZFq+gjLFLMfDjYGLvJ
	 fSXxxiHey97R713Yi4DM5QdylA0Za10CFf/5WGY1l4AKLn8eLY5spTpgiegbI/IgJB
	 uKvfyHjWwBDLaK682PHFwr0F3h2XIdEMWmmyjUx5Ltp/UzjT59qynmMzVopsxtXG0s
	 ipT7Gff7tZpSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A308758EE9;
	Thu, 31 Dec 2026 14:52:30 +0000 (UTC)
From: Soheyb Boulaa via B4 Relay <devnull+commits.soheyb.dev@kernel.org>
Subject: [PATCH v4 0/3] phy: exynos5-usbdrd: fix HS phy init count on
 Exynos2200
Date: Thu, 31 Dec 2026 15:52:25 +0100
Message-Id: <20261231-phy-exynos2200-init-v4-0-c70b649173f1@soheyb.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5EQBBA4atIrVXSXZgJVxELP2WURZMuhIi7a
 2b5Ld47QdkLKxTRCZ43UZlcQBpH0A61+zFKFwxk6GMpsTgPB/J+uEmJjEFxsiCllupvn2VNbiG
 Us+de9vdaVn/r2ozcLs8KrusGTM+/n3cAAAA=
X-Change-ID: 20261231-phy-exynos2200-init-2412a7f55b91
To: Vinod Koul <vkoul@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Ivaylo Ivanov <ivo.ivanov.ivanov1@gmail.com>, linux-phy@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Soheyb Boulaa <commits@soheyb.dev>, 
 Sashiko <sashiko-bot@kernel.org>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3418; i=commits@soheyb.dev;
 h=from:subject:message-id;
 bh=PM1q86i2RPX4vDvqEbHRAm+QPun4u3imMxwv5ySt3yY=;
 b=owGbwMvMwCVm2Sc2W/aqVjjjabUkhmyzHN3N7tMurS8xeMuZcfJ0Stvq3/eqWv48XXZlTWK53
 +bdkRZ3O0pZGMS4GGTFFFlUOw/JL2tjndIU0iIDM4eVCWQIAxenAEwkJJaRYUWviNDMkJkrH6h7
 fff7mvTboqgxZV+naHPBbGOrvtg71gz/7GebtJxnN1nYuvtxWoP8laigFS1MfjsnaWtKXRKxK3B
 mBAA=
X-Developer-Key: i=commits@soheyb.dev; a=openpgp;
 fpr=2589C21FA68605948254841C398E169B1DD52A57
X-Endpoint-Received: by B4 Relay for commits@soheyb.dev/default with
 auth_id=2064
X-Original-From: Soheyb Boulaa <commits@soheyb.dev>
Reply-To: commits@soheyb.dev

The UTMI phy of Exynos2200 initializes the high-speed (eUSB2) phy but
never exits it, so the high-speed phy is not set up again after it lost
power in system sleep (patch 3, v1 [1]).

Sashiko's review of v1 [2] found two error paths that v1 leaves wrong: a
failed init of the high-speed phy is ignored, so the exit that follows
takes its init count below zero; and the high-speed phy exits before
the steps of the UTMI exit that can fail, so a failed exit leaves the
UTMI phy initialized and the high-speed phy not. Patch 2 returns the
init error, and patch 3 exits the high-speed phy last. Patch 1 undoes
the UTMI init when the clocks fail to enable, and patch 2 does so when
the high-speed phy fails.

Mani asked on v3 1/3 whether the place of the error check has a reason:
the clocks go off on both paths, so the result of the phy-specific init
is checked once they are disabled. Patch 3 keeps its stable tag, but its
error path relies on patch 2: alone, a failed init followed by an exit
takes the init count of the high-speed phy below zero. The tag can go
there too.

Changes in v4:
- move the check of the phy-specific init's result from patch 1 to
  patch 2 (Mani); the code after the series is that of v3
- drop the stable tag from patches 1 and 2 (Mani)
- add Mani's Reviewed-by to patches 2 and 3
- patch 2 takes that check, a hunk added since Mani's Reviewed-by
- rebase on next-20261229, no conflict
- use commits@soheyb.dev in From and Signed-off-by; no code change
- Link to v3: https://lore.kernel.org/all/20261114064400.45572-1-soheyb_boulaa@proton.me/

Changes in v3:
- full name in From and Signed-off-by, as Vinod asked [3]; no code
  change
- Link to v2: https://lore.kernel.org/all/20261111032309.3365794-1-soheyb_boulaa@proton.me/

Changes in v2:
- patch 1, new: undo the init on failure
- patch 2, new: return the init error of the high-speed phy
- patch 3: exit the high-speed phy last, once the rest of the exit has
  succeeded; drop the comment (Ivaylo); the Acked-by of v1 is left
  out, since the exit has moved

Tested on a Google Pixel 9 (Tensor G4), an out-of-tree port on 7.3-rc7
that uses the Exynos2200 phy ops and powers USB off in system sleep:
USB comes back after each sleep, and with each error path forced by a
test-only switch, both init counts stay balanced. Not tested on
Exynos2200 hardware. The tests ran with v2, whose code this series ends
in; v4 was built patch by patch on next-20261229 (arm64, clang, W=1),
not run.

An AI coding assistant helped write the code and the changelogs.

[1] https://lore.kernel.org/all/20261109221522.2796426-1-soheyb_boulaa@proton.me/
[2] https://lore.kernel.org/linux-phy/sashiko-outbox-205724@kernel.org/
[3] https://lore.kernel.org/linux-phy/avcPwEEAfCstmORh@parshuram/

Signed-off-by: Soheyb Boulaa <commits@soheyb.dev>
---
Soheyb Boulaa (3):
      phy: exynos5-usbdrd: power the Exynos2200 phy down when its init fails
      phy: exynos5-usbdrd: return the Exynos2200 high-speed phy init error
      phy: exynos5-usbdrd: fix HS phy init count imbalance on Exynos2200

 drivers/phy/samsung/phy-exynos5-usbdrd.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261231-phy-exynos2200-init-2412a7f55b91

Best regards,
--  
Soheyb Boulaa <commits@soheyb.dev>


