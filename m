Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340308;
	b=a8LeLtEdopj30m/j5QjHmPbU8hSWitRT52dzI0Jx32hGt6jAhwuxh1mljLnIQoc1HVsi
	 jnGZxqdKyLlFXG9HkCkNouVJok1trTx9QrgxDUWJASTQBBjk1CborsMcw0iLYgo9FfJit
	 I74crvFnwCHUl66o2Sohxmi17fPSqpgzGzoLO/TDxM9/yaimRnUzoal6HpCAxVH7sKYHT
	 VV3JwUycvJ1AVL36nMkuAlnptuN/+HsfabGjw0TPlK8Vz8Nfa8cY3sTCvD6mL/mgA9Tab
	 ogMs7sPHDnUYWs3FNayRvi1cIASgv6/mRALl0G2QN/UqmligZBy2GjlFOPieDWdSyFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340308;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IqEpwrcTYnMvYvMX2DIy8EgG9XUAjayg2kXDEOSUA48=;
	b=1AfrwavrdQTiaT0XZCcwq6GgIs/umj3ZIWBlfSTmTcPMapyha/YgU2J47or3NkSKq+Fy
	 KLbvMGYRRlE6lEYuDAca+APHoWGGLy0UuLs229DwGsc6AeOuDdE1xErTg2GI7chQUXrdP
	 7J0n9HH0kfoPE1uEN99Xg4WfDSyJF7t3DEcymeHt06WJozQrGoAApzO7rBUIGPjhI0xrW
	 bOBIv7RDdivJFYZ5cpyj0cleootIbOxjxhLM4ldpJPUQRvJJ3Gv7U6oTWX1bRVVo53WA6
	 OLedRToGOLLRZm3+1wz/MMNsLFmM1SpNmZ42PFc5BOjC9AYwRBXCBWeM+ITzhylUZ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="g7yWb/Si";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2C4606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g7yWb/Si
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B6CF1F00936;
	Tue, 15 Dec 2026 13:11:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340308;
	bh=IqEpwrcTYnMvYvMX2DIy8EgG9XUAjayg2kXDEOSUA48=;
	h=Subject:To:Cc:From:Date;
	b=g7yWb/Si4iV+YFAtbnroAZ7WtBhL6F92HKrNMrR81AuF5hKmgyLZ94mcTA+ghma2/
	 b4LVxtPkBjpb38N6muikMdLC73bn+81iWuM36Ryk0e+hFK5D6I5vkwyS3xo5zXeuf4
	 +jXbSn3w+r+yiPt9HJlEOTepbvwciKOUeOP6b03I=
Subject: FAILED: patch "[PATCH] ARM: dts: samsung: exynos4412-p4note: allow powering off the" failed to apply to 6.1-stable tree
To: thesame.personal@gmail.com,krzk@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:01:54 +0100
Message-ID: <2026121554-styling-construct-482b@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 41fb0e8f340f5b883b67786549a48ff60bcecca0
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121554-styling-construct-482b@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 41fb0e8f340f5b883b67786549a48ff60bcecca0 Mon Sep 17 00:00:00 2001
From: Artem Utkin <thesame.personal@gmail.com>
Date: Mon, 26 Oct 2026 17:09:14 +0100
Subject: [PATCH] ARM: dts: samsung: exynos4412-p4note: allow powering off the
 wifi card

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

diff --git a/arch/arm/boot/dts/samsung/exynos4412-p4note.dtsi b/arch/arm/boot/dts/samsung/exynos4412-p4note.dtsi
index 8d52aa13b862..03b514a82b8a 100644
--- a/arch/arm/boot/dts/samsung/exynos4412-p4note.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos4412-p4note.dtsi
@@ -1232,6 +1232,7 @@ &sdhci_3 {
 	#address-cells = <1>;
 	#size-cells = <0>;
 	non-removable;
+	cap-power-off-card;
 	bus-width = <4>;
 	mmc-pwrseq = <&wlan_pwrseq>;
 

