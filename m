Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798381580;
	b=daaBqE6VPvVXFOx3rO4SiXFjZOj4rtnz7bRwm/5prfZQXMl66zXQbJB1zGfQIer3o25o
	 HkF446FNU3bd1nzZ6i5IKmCap1UW9UGcTtaWijoLVl9wwuJiYKKyFN5KdQXCMV3RpfCpI
	 aR3Ombs34Xz5qUAYj4NgWb503p8ilawlwnKLL0KX7i/qiy/wgTP0MwADzccjIwCX5swPe
	 d5TmDUI9WakKebIcVPJ9b/0p+xCylFrUC4ZBH/Xozz3JyOzqiwW0ocClOZpZeYoZGRJEM
	 vtz5MxzySQFXgORQqYjLlAtsXlWKZM6eHX2AIQr/spYuYWT9RdUMKs1kDPbg7JrA3hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798381580;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=yV+pzN002/1LCn+pOuXp/an7LlRU5yyU2RCmCsn49b0=;
	b=XFdrUIo5PoyCxnY3WIE/6VDKG/DyoAYS8qIT7wwVRyl1DIaIdYKCqt77wJmxNIYpi0HD
	 yXZH9TduSLiK3t/jNEZejCknPgkH6VhIbHYIAnH9y+RqkxqQFjNc94ozOmAGyoz2ZbktD
	 uYgKzp6f8H+tTF08Jh8RhCoVNDRzrJ7UPmbZgl8Ox1uiveVTLYrnc/tuOZyZ4bzmeeaeS
	 e7d8AW57bDDf0CwkCPcjWgTCpAlcv1wTdvWbViwbBS2BwSylWVwwTcMwexRUPPe3CkeL5
	 axFIjt7MmqLjdslqRocVJdZsRXUUJaIw+H+IvgtTlv4czatJ/Baa2LYxIKhq8jefPTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=none smtp.mailfrom=master.debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.master header.b=F2GIx+PA;
	arc=none smtp.remote-ip=82.195.75.110
Received: from master.debian.org (master.debian.org [82.195.75.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F0A606A31A;
	Sun, 27 Dec 2026 14:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F0A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=master.debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.master header.b=F2GIx+PA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.master; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	In-Reply-To:References; bh=yV+pzN002/1LCn+pOuXp/an7LlRU5yyU2RCmCsn49b0=; b=F2
	GIx+PA4kHSJMDEf3zPwtSJGglE6bbGdyc+5VDLkSakWSgc5H+eyXnTs0Lhm6jtfDmIYTPK6o7tYcP
	SfprGuXvw6j5ygjTIfd+6tE8YIwvj7kgknop2tBoOu8+a7CX5NkU2b554Ror8xiQ/78b5+V7ZXaoU
	3jHn+DkZ/SbJ5FdnxWvL5KoeIOTYTY7fSunRYTKWahQWQnZS2kT3h3S/J36fXAKhvOyZqd0gGL3U8
	Rl4x0sj2b0rcmvIIrazfAq8H30/l7BwkUfV4uA8bYzvmkHyjWNyztmRszUL6wjR4DsNEMmKTrsb82
	LFRmW9GGtV5BAHiJLa7TsbQLw97Qkm5w==;
Received: from ukleinek by master.debian.org with local (Exim 4.96)
	(envelope-from <ukleinek@master.debian.org>)
	id 1xhpC9-00Dn7U-1I;
	Sun, 27 Dec 2026 14:25:57 +0000
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@debian.org>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Stefan Wahren <wahrenst@gmx.net>,
	Eric Anholt <eric@anholt.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Artem Martus <artemmartus2012@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Arnd Bergmann <arnd@arndb.de>,
	stable@vger.kernel.org
Subject: [PATCH] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback compatible for brcm,bcm2712
Date: Sun, 27 Dec 2026 15:25:37 +0100
Message-ID: <20261227142537.2488276-2-ukleinek@debian.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=2489; i=ukleinek@debian.org; h=from:subject; bh=Yo+W0KJYMp0fb2DOlSpFOzggFSe3/hXU0zv1c9JCEVM=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrMR/hhgPCz6LzSl1X2ny9uKA0p0285QB+23/7h bj5sbb+AryJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCazEf4QAKCRCPgPtYfRL+ TnpKB/41deNj2QYGqI8vNNToTQoPLlcpLj3QrerxPo7g032G6iqkMbpi20P3i3qO+iUHw66YBVp VlxqADRJUAa84SHVMLEW+YSXoshJgjFeLCl/JRpQOp6QWzrAFKUpWiU5yFoJ8NBgx73WTLZ7Jou MVtzX1HyonpZg5+hJ8WI/7Rs7W9hb40ZBLhETaAKQXapgn3DV1IKhX/oxCT0QrKf26tdxVg7ccD T3mKrkLlSaYo/SPdbcDcfIcwOKKKGD75fsW8f3/t19szbVBXkae5rFGiod+R8svIQ8KtTVfGbIV 0vHWvH1uezIZ7p+efS6Lx1eQ9OHxWWs+L8xbkSvWJ1q+e2HA
X-Developer-Key: i=ukleinek@debian.org; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Without brcm,bcm2712 the bootrom loader on my rpi5 logs

	...
	 88.65 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
	 88.86 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2712
	 88.87 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
	 88.80 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,bcm2712
	 88.87
	 88.88 The installed operating system (OS) does not indicate support for Raspberry Pi 5
	 88.95 Update the OS or set os_check=0 in config.txt to skip this check.

and then fails to boot. While some people report that os_check=0 makes
the machine boot, it doesn't for me. Instead of reverting the commit
that switched from brcm,bcm2712 to brcm,bcm2712-d0 add the former as
fallback.

Fixes: ef76568f5191 ("arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible")
Closes: https://lore.kernel.org/all/ay5oircIf0RCLGqV@monoceros
Cc: stable@vger.kernel.org
Signed-off-by: Uwe Kleine-König <ukleinek@debian.org>
---
Hello,

I'm unsure if the binding change should be in a separate change, but as
then both commits should go in together, it feels right to update both
binding and dts in lockstep.

Best regards
Uwe


 Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml | 1 +
 arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts     | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml b/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
index 7ad6583f7fae..a0f61ede0065 100644
--- a/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
@@ -34,6 +34,7 @@ properties:
           - enum:
               - raspberrypi,5-model-b-d0
           - const: brcm,bcm2712-d0
+          - const: brcm,bcm2712
 
       - description: BCM2835 based Boards
         items:
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
index ae4b7c587dbc..b8ebf75a4bd4 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
@@ -4,7 +4,7 @@
 #include "bcm2712-rpi-5-b.dts"
 
 / {
-	compatible = "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0";
+	compatible = "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0", "brcm,bcm2712";
 	model = "Raspberry Pi 5 d0 Stepping";
 };
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.53.0

