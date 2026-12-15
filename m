Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797317875;
	b=aVZEjy5U45uQr0XJEH5DcZGLOO7HGocENbRw36hdu/FNmT65sZ79zlInNkX0roXoZj6u
	 Ecu7ETxsIsC8xN37oFsVf/ujJNTokxM9wtAao0c9OeT+m8IfFIVLZlpYVRD16m6gE0YPH
	 Nl1Q9BN/mn6dbesnotd36n0zvjUoI8vJC4B5aJFdELJAtrQ99CJHjN+1guQeUZAD+lpYR
	 YE3hSuhxfGvFc2B494bOOqEzvYamkqmdexkmilM8BPtX9F0SrViS7nmLksDCjsLfBoZqK
	 yGp9SgaHmuIklXZ1UD/rcMNURaTfBteV7JoJOMHy/+n/Rqsi5Y/7keMyw5BhhlHxnwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317875;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4/4GXRtkf9qb8wPrqJh/3YysNpfwzfxIEujecpZidDk=;
	b=j2wKTOwn3gQqziw8QYtmX7Li7D68BLvXGIrDFBGkSgVkthgS3jMMhzsIlNQIuV3kzL/a
	 Gi7FYGISwF1dkMMJM81hMWknAZbvRLCv3+pls0ho3lmkVVHQtRUht1qM5wWB6vmeYYa85
	 6c4wzpyiI1uHgyI5c7XBJ7/LXL0h9psH2eRqRsrClXB4TOhtFPQ6YwWTSxLv1lycRWYC3
	 ltuv4f6KFq8PhTAduhtLnNq6pJ+q6W6AtUV4/9gBDusoFqVJrTJU99tK9uKDlJ7+CxwfT
	 n6DX+AT9gM6rxX9S7dgeuUUEv/5AIcuftR6OjH9sYmQH6MWzbYsgqMkNuf5pWXTmXCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lp+G5pA4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4999B606A33F;
	Tue, 15 Dec 2026 06:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lp+G5pA4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797317874;
	b=gdCXm4fAk91b8qtN+n4U3dJpE+p6PHb5mP0OlAJXqZuDiueiP6B1PYxUym1gIpfS+k6S
	 a4IqnBr5yQzXdhm0kgrLGvXf+qcCQMHpbIFo89X50JUXpjGUfi2frpJKlnhZ1ascVCBJv
	 j6PhSGwaEqJXn2CrnWVZR2Ga0sVQ/hI+0hwRK3Aqz1UunbxJ+pr1+QNRAB5GZJmzCyn+i
	 wAHiedKck/PzuIWtAMSMHUCLDa151SkSnnC+SNZdHZWaLbAKRFKDAVhTp84+jEfnZAGgU
	 Toqr1I99BXIj2qefvhN8xF3wXQ5uMQyjOES0zgd6D1tAneJZiGAdKxxPPR98jLN8CRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797317874;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4/4GXRtkf9qb8wPrqJh/3YysNpfwzfxIEujecpZidDk=;
	b=bx2pPSSYPkzzo0ZPgMeAL9XNXZsXXFNkRz65nrcu873dayji3dHUP4Ll71x0mxcVo5wL
	 SQOZ34d770cMV6KylnHIbNIpcdT/yRXP6PqOG4+bcAQs4SFZAfHd1Jf810weIXOOnkuAT
	 VpvZJilHEwwtdkiS3zTBAmX5nbUy77cD81RDqSwwKkGL7lVXPN8yq3sM50sBbrujfxR+z
	 bQMKcy3U+/Zp51AdW0NfNlAv3o5lIM4fswqFA9rMp05T5BF+QPJ/psVI2t94J011t5jKm
	 f63XFakbFEVC8ud57N2kyOwDKnauXRI1UQv8Jxb32k8BWwnukH0vg8hEEbHxJbgVd8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 405601F0156A;
	Tue, 15 Dec 2026 06:57:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797317874;
	bh=4/4GXRtkf9qb8wPrqJh/3YysNpfwzfxIEujecpZidDk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Lp+G5pA4V+41eNmMq2Q4rn4oaN68Tag4xSSxWQ4NTVRDRt3cVor1oAQnY2Yva9lQJ
	 seTHqxjBY0ITOwtyEksnA3TSknbt6FUd07Na1haa/QQHv0LHsD9T3hZsHhR0FbiCeo
	 ExxRYux6ZvKfoKX5bMFJfpoq7DAOsxVrY/ujFqXo31aE1nzilnXuhAgJPtQfkVCNey
	 T5j2IurjfSLm5qFVSAC5016aNDPyV5m6QOzIlBnpJyY2Vw+qyy5XHmChuw25cHryLR
	 TiRuTF+3bnjyvsWrlOGhZmEoVOweZVfOXK4rKr2//ymGA9PNteHYoBZdRQDAVA1nfS
	 SOAZAiuZKpv0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BFBC054003;
	Tue, 15 Dec 2026 06:57:53 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 00:57:53 -0600
Subject: [PATCH v3 2/3] usb: musb: sunxi: Clear the PHY_ON flag in
 sunxi_musb_exit()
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
Message-Id: <20261215-musb-sunxi-unbind-v3-2-b3c338e97f5f@gmail.com>
References: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
In-Reply-To: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: regressions@lists.linux.dev, Zijun Hu <zijun.hu@oss.qualcomm.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Maxime Ripard <mripard@kernel.org>, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Rajan Yadav <rajanyadav0307@gmail.com>, Hans de Goede <hansg@kernel.org>, 
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797317872; l=2553;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=GENd+J7L8TkYOrjHCOQNDfS9JAYucBtHQfw9FxPEviw=;
 b=U/rtDCumfSqjMbu7vwCCfbM2d4uFYRf22HOFg5DBAkRo9WAHz4XXEurVw7Dz1wOgu9lt5nLbf
 hVNJwZS1A8/DWqja21DQjWPFTKbge3Yo74DgSPIe6qgvceK1kjP2lmp
X-Developer-Key: i=rajanyadav0307@gmail.com; a=ed25519;
 pk=4ZPeiP5qrv2b44q/Obxi2koUS70Q6npbttJnpUoTlgg=
X-Endpoint-Received: by B4 Relay for rajanyadav0307@gmail.com/20261103 with
 auth_id=1391
X-Original-From: Rajan Yadav <rajanyadav0307@gmail.com>
Reply-To: rajanyadav0307@gmail.com
Content-Transfer-Encoding: 7bit

From: Rajan Yadav <rajanyadav0307@gmail.com>

When the musb-hdrc child is unbound while the PHY is powered on (host
mode), and bound again when the port is no longer in host mode (VBUS
off), the PHY's power count drops below the required value. When the
glue is the PHY's only user, the count goes to -1 and host mode never
powers the PHY on again. phy_power_off() does not warn about this.

glue->flags belongs to the parent device, so it survives a child
unbind. sunxi_musb_exit() powers the PHY off, but leaves
SUNXI_MUSB_FL_PHY_ON set. After the rebind, sunxi_musb_work() trusts
the stale flag and calls phy_power_off() a second time.

Use test_and_clear_bit() in sunxi_musb_exit(), so the flag matches the
PHY again.

Tested on a KickPi K5C with v7.4-rc7 and KASAN, with the whole series
applied (without the next patch the child cannot be bound again). Test
DT: USB-C port in OTG mode with a dummy VBUS regulator, Gadget Zero,
host mode switched through sysfs, 3 unbind/bind cycles. Without the
fix, the PHY power count went negative and the PHY stayed off in host
mode after a rebind. With the fix, the count never went negative and
the PHY was on after every host switch. With EHCI0/OHCI0 also enabled
in the test DT (PHY 0 shared), the PHY was switched off while they used
it without the fix, and stayed on with it. Not tested: the ID pin, real
VBUS, a real board that shares PHY 0.

Fixes: 744543c599c4 ("usb: musb: sunxi: Add support for the Allwinner sunxi musb controller")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-269121@kernel.org/
Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v3:
- New patch, for the issue Sashiko reported on v2.

I used Claude Code (Anthropic, Opus 5.5) on this patch.
Sashiko found the issue and suggested test_and_clear_bit().
Claude traced the code, made the change, and wrote and ran the tests
on my K5C. I reviewed the code.
---
 drivers/usb/musb/sunxi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/musb/sunxi.c b/drivers/usb/musb/sunxi.c
index 285bb7d510a7..c36e6a69f18f 100644
--- a/drivers/usb/musb/sunxi.c
+++ b/drivers/usb/musb/sunxi.c
@@ -281,7 +281,7 @@ static int sunxi_musb_exit(struct musb *musb)
 	pm_runtime_put(musb->controller);
 
 	cancel_work_sync(&glue->work);
-	if (test_bit(SUNXI_MUSB_FL_PHY_ON, &glue->flags))
+	if (test_and_clear_bit(SUNXI_MUSB_FL_PHY_ON, &glue->flags))
 		phy_power_off(glue->phy);
 
 	phy_exit(glue->phy);

-- 
2.34.1


