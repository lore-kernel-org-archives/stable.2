Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716529;
	b=X8zcTrnpmXNTgUiWzYBFM6Cxrf3vKs77f5FSs3/dshzbwo3ujRVxpqgoWN5Y9CiIa1He
	 XFb4mAJB9o26lfQ5ejYWGH3dUJrVYnB8dQ3BdgYN2rjAGKUxtW6EZ48/eAmHNqvXFERDy
	 VIInJrZoslhkXkN/KLhVOuN45xTKO7brx3TT+/b/k3tAO7Fhvh8Z9Sbb+sU0BuVR9yP0B
	 kxkB21bJhZRY9ExuZZk2Ct7oKV4KDrGT3uONwRQZiiTr48QiLK/qUUHrOgnC3EXGMOYJz
	 yw3X2DBkNPFZwPH80OLLi912eqcL37ewVVSwtzxkjwzdbagAboXCtRUmi8rPj5l0UHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716529;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t1mzk0gI/2MkFVux6fo+rzesix10RYMtLR2bDTgJZ2w=;
	b=Qc+8iXfyXPMDeRIHxTO0gaHFkN+SCr1MbV6OQWWDfVig7sVOGEvKn7GD8WDX2UYagjOc
	 B6RqCrnyS8jA3BQm4qDoAsxt6hucOUIwcb/WbcWuU2RP7qv3wBE7YXPlb724tzfoFeTS8
	 5velitow7MHrfxwIj1P7W+/V0IgKLIVa+WI9cqJ2epxrN6ZknN7mqqDa1TwSwEtXij5M9
	 bQvpzcWiFc/2hf4XRrieRMuDQSjtAffOQAjw8bK4NB7d+GjFnOZz9CsLBILcNRfEhT13L
	 mquDDXTgyTAAPJGUom6lc2EYzsAtrntF/H6QiF7G1YzYUQMh+eN8Kp+HDzjbn3uOPOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPfaDCTj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB59C606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPfaDCTj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF5FA1F000D9;
	Sat, 19 Dec 2026 21:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797716529;
	bh=t1mzk0gI/2MkFVux6fo+rzesix10RYMtLR2bDTgJZ2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UPfaDCTjhKFbOWYE/iIq8tRp7XYgNDbEoEDRxVvlN6Akr3uWjPdKDScCi1bC6JCX0
	 cG6bgBlfBt8/j1qSJ1EYYeXOArbk2lCP8WLZeR/mzNkG3IEv0ahfU3HL8256jd9/8a
	 PA8GCkApJ7UUEp77xhL6s00c4CowqgcGJ2haJtA2imxI7ShDn/HsrVKEOWWWQuCXqD
	 jlvc4X7xRO357Et32SDNFAAfFuZOVoNv85LrEvZhQL29XNn0Uddkofh/Ts6etYNuPX
	 CkT1zz7N8r2BG9xBumMkv4cvUS6eSOvJSkYkwBPAUYQPZdGkk9RvbhxSwkhmsWYtPN
	 P2sHTzRxggjWA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yuanshen Cao <alex.caoys@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] pmdomain: sunxi: support power domain flags for pck600
Date: Sat, 19 Dec 2026 16:42:06 -0500
Message-ID: <20261219214201.2795342-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121931-pantomime-varmint-d109@gregkh>
References: <2026121931-pantomime-varmint-d109@gregkh>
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

From: Yuanshen Cao <alex.caoys@gmail.com>

[ Upstream commit b462a227d8547d62b1f654bf80b3505a84746b54 ]

While bringing up the PowerVR GPU on the A733 (Radxa Cubie A7Z), we
found that one of the GPU power domains must be configured as "always
on." While the Radxa BSP device tree leaves the GPU power domain nodes
commented out, the GPU driver code contains traces indicating an "always
on" requirement [1].

Currently, sunxi_pck600_desc only supports specifying pd_names. This
patch introduces sunxi_pck600_pd_desc, which stores both the name and
its associated flags. This also (more or less) aligns the implementation
with the existing sun50i PPU handling of always-on domains.

With this change, individual power domains can now be configured more
granularly. In particular, the GPU_CORE domain in sun60i_a733_pck600_pds
can now be explicitly marked with GENPD_FLAG_ALWAYS_ON.

The patch was tested on the Radxa Cubie A7Z, where the GPU now functions
as expected.

Thanks to Icenowy for her support and expertise on sunxi and PowerVR,
and thanks to Mikhail for identifying this exact cause of the GPU
bring-up issue.

[1] https://github.com/radxa/allwinner-bsp/blob/cubie-aiot-v1.4.6/modules/gpu/img-bxm/linux/rogue_km/services/system/rogue/rgx_sunxi/sunxi_platform.c#L62

Signed-off-by: Yuanshen Cao <alex.caoys@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

Replace the array of power domain names with descriptors that carry
both a name and flags. Copy both fields into each generic power domain
before calling pm_genpd_init().

Only the A523 is supported here. Keep its domain names and order and
leave all flags zero. Omit the A733 table and its always-on setting
for GPU_CORE.

This keeps the probe loop ready for the follow-up fix that sets the
controller pointer for each domain.

Stable-dep-of: 1f72ce5236be ("pmdomain: sunxi: pck600: Initialize pd->pck in probe")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pmdomain/sunxi/sun55i-pck600.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/pmdomain/sunxi/sun55i-pck600.c b/drivers/pmdomain/sunxi/sun55i-pck600.c
index c7ab515145315..32b5aebe768ac 100644
--- a/drivers/pmdomain/sunxi/sun55i-pck600.c
+++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
@@ -41,8 +41,13 @@
 
 #define PPU_REG_SIZE	0x1000
 
+struct sunxi_pck600_pd_desc {
+	const char *name;
+	unsigned int flags;
+};
+
 struct sunxi_pck600_desc {
-	const char * const *pd_names;
+	const struct sunxi_pck600_pd_desc *pd_descs;
 	unsigned int num_domains;
 	u32 logic_power_switch0_delay_offset;
 	u32 logic_power_switch1_delay_offset;
@@ -161,10 +166,12 @@ static int sunxi_pck600_probe(struct platform_device *pdev)
 
 	for (i = 0; i < desc->num_domains; i++) {
 		struct sunxi_pck600_pd *pd = &pck->pds[i];
+		const struct sunxi_pck600_pd_desc *pd_desc = &desc->pd_descs[i];
 
-		pd->genpd.name = desc->pd_names[i];
+		pd->genpd.name = pd_desc->name;
 		pd->genpd.power_off = sunxi_pck600_power_off;
 		pd->genpd.power_on = sunxi_pck600_power_on;
+		pd->genpd.flags = pd_desc->flags;
 		pd->base = base + PPU_REG_SIZE * i;
 
 		sunxi_pck600_pd_setup(pd, desc);
@@ -192,13 +199,14 @@ static int sunxi_pck600_probe(struct platform_device *pdev)
 	return ret;
 }
 
-static const char * const sun55i_a523_pck600_pd_names[] = {
-	"VE", "GPU", "VI", "VO0", "VO1", "DE", "NAND", "PCIE"
+static const struct sunxi_pck600_pd_desc sun55i_a523_pck600_pds[] = {
+	{ "VE", }, { "GPU", }, { "VI", }, { "VO0", }, { "VO1", },
+	{ "DE", }, { "NAND", }, { "PCIE", },
 };
 
 static const struct sunxi_pck600_desc sun55i_a523_pck600_desc = {
-	.pd_names = sun55i_a523_pck600_pd_names,
-	.num_domains = ARRAY_SIZE(sun55i_a523_pck600_pd_names),
+	.pd_descs = sun55i_a523_pck600_pds,
+	.num_domains = ARRAY_SIZE(sun55i_a523_pck600_pds),
 	.logic_power_switch0_delay_offset = 0xc00,
 	.logic_power_switch1_delay_offset = 0xc04,
 	.off2on_delay_offset = 0xc10,
-- 
2.53.0

