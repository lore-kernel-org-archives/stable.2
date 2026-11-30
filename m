Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796073706;
	b=zD1/qxT7K7eyagvieST+BtcsAkk8SH88O7L/lf6o4y7K4wJtBH+7gW8vpdXcQNtShITW
	 xVGVtsxzWC80T1FLhKYsjW70eLgZ14fDHgL1lqejbepgF0siFqC6KoudvTc2F90rwY8gS
	 ximO8dl4Lid1Vqm5IExCUd2worFITKJlu34ZONOIViGG8TdS3Yw4wgY4MypphJL4pfdg+
	 TlofZI45iYVztFo+nIDmy6PpljwZkx5FR29UNLOkqf40RKzDMQz2qpKZliWMJOzhY6XlE
	 27ezo/c51fgPTbLmrMP2lQcPGt+qitxBg+CRSeI+pDh2NaMP6FvvYtjqPMAZR2WtQsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073706;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yFjM1dQcwQ53NyauMoKMf1mlblsYvxGhhiem9XBAiLc=;
	b=XypcGZDy1/hREXiIGW5topzrcVMoVDY/n03zwz0TUcJu/O9cwgeJZUPMuYPuhrQPs49W
	 Tj/By9cI6ixXOSsOue2mpcHfbeIlLn7lwsDzTubmSSbwW2JAEpbptUWtCnT8u2l8d78vd
	 SwPcdlFqi/RQgXH1ekRNw/h0LHbr3oKNS9g5U6xZZJc6fOtzmeNXJt7ItTTJ2w9zb3BSR
	 qJqANvbCTsfEC7bh0Ilj9hf1N6PqSQqfpojgJFT+Kdz2RUo168/saBKPN81J+YlMny3az
	 W+a1zAtvpK0p7Bw+0qXhRJiiwHRlTNLzgnn36o0CK6KmPhH1AdHPH/Lb4QJE58h6MzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpULZsIu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EFC606A31A;
	Mon, 30 Nov 2026 21:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpULZsIu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796073705;
	b=vhhMI/Ci4JIJp2xVeIsJPcX3Dmo2gB8aknbYt1g3TWrDdOftyT9BvdflBZ5mCoAIg2WE
	 HG54isAx+XA5W8IZEqLJyH3MIl2HWKp+495jpw9eHlMlUzIShvbPxu9aSk+51PIyWfT2v
	 R+bhUHbwy2kqDGRNGII/uAcuZggQeTgHISTDAg34eKJYuuF4QvvA0Pbv1OlES7kAFHf1O
	 1GBzGcW6LepKuwTYZbHqoPznmEGxFy32MQwXTbkEK0wi3zz/lcwNS97W7/aqZWoQIbA0H
	 vx0179MK9EBL3ciCN1HNB+HDlXCyMTnkwb4rb0GNcEq0/EcCz0Hi6rVCnLLoZ7qUbZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796073705;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yFjM1dQcwQ53NyauMoKMf1mlblsYvxGhhiem9XBAiLc=;
	b=WVkb7G8+qae36LOiw0UI0SYI2k8WGwy+6ab/kQr/Zt0DtN48VRFvgyw53Aloq+KqPp5G
	 r8ychCP19r/MBtXn0feOG4HpGTXerQF5k8i7TLJztiI1m97/kcHNtFZGv8P0NbLqde1+4
	 XKMgfX2il1GZGSY1ctJy2hQZ8H8Uxv5tDXZbY75mdH8wifExXTeZd4kq8fcEAySxRG/hr
	 xZPwyGSxrohpazRDLqnZpXhwklVpIoSbG2hZPFAzIOHx18jGjhiAurT/lM+mvCmCdA6py
	 jpfq1lgey1Bykxl+yhM5bvVQYHIHTcAbXPj5/+T+MaXS/CK6LM/+F9N1Wu3J4n3667A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C3DF1F00897;
	Mon, 30 Nov 2026 21:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073705;
	bh=yFjM1dQcwQ53NyauMoKMf1mlblsYvxGhhiem9XBAiLc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lpULZsIuHNfenQ6Z1XhzymemlchbHP0rx8ugCmhzH/el52qKAMg/5Kw/Pn+aZRex3
	 DzcOmT5VEn14wogNltc82SyhuL0CauNP23ULgXtNzbg9gCMw2Mpv+Iwk85Rwo+nOQk
	 L5eOPwYEYxn3vt5jR/4ilD31P4inMrM5NLnuxShIDMgSU+0nTtr3+Fh7BAccBJgj7+
	 1yl71tDipDmp1PeX/afHeCn30Twott/nqkTZz0FiJfEeuIWq4uZHnzZfD95fKYjuVA
	 VU7yvKVpZZ4Gn4+Lo9SOamcZWZqBHvNi90UTe1zSeqRjctuFmlMfARokr2lTZ08KOX
	 5ZI8EUIMgAgrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 753DC4E9F6;
	Mon, 30 Nov 2026 21:21:42 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 01 Dec 2026 05:21:35 +0800
Subject: [PATCH] riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset
 deassert delay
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
Message-Id: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>
X-B4-Tracking: v=1; b=H4sIAN7oDWsC/x3MPQqAMAxA4atIZgNtxd+riENto2ZRSUQU8e4Wx
 2947wElYVLosgeETlbe1gSbZxAWv86EHJPBGVdZZyyqxAKtwX25UUjpwNKPIdSNa2NbQup2oYm
 v/9kP7/sBvXpb/GMAAAA=
X-Change-ID: 20261201-srd3-10-phy-reset-5abcc7829d95
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>
Cc: Han Gao <rabenda.cn@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-riscv@lists.infradead.org, stable@vger.kernel.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796073701; l=1560;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=oLAnNr34IbrsmxU9nLjtzb5K5wYzXYPa8xqKvf/nxvw=;
 b=9HyVrg667FnUZouGTPjfklml7FEPF5SxmkEkhr3nFCyHZ5uPwT3KqKnEEJ24eUCtFD0+x6HQs
 qq92BtwjiFIDuDIrKTNwt8EHWIiq1I5DWgxmLrRbASXxlonCfRKn1rd
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The YT8531 PHY on SRD3-10 is not always ready 10 ms after its reset is
released. When phylib configures the RGMII delays at that point, MDIO
reads can still return 0xffff and the RX delay stays at its reset
value. After the interface is reopened, the link comes up at 1 Gbit/s
but received traffic is broken.

Increase reset-deassert-us to 50 ms so that the PHY is ready before its
registers are accessed.

Fixes: 2c7ef3dc129f ("riscv: dts: sophgo: sg2044: Add ethernet control device")
Cc: stable@vger.kernel.org
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
Give the YT8531 PHY on SRD3-10 50 ms after reset deassertion so that
phylib can reliably program its RGMII delays.
---
 arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts b/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
index 88ddc8e793f62b4119b2df92ba6357c8e6e75c46..f80e703356e4df13aa1e755f6fc4dcf3984bd832 100644
--- a/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
+++ b/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
@@ -47,7 +47,7 @@ phy0: phy@0 {
 			reg = <0>;
 			reset-gpios = <&porta 28 GPIO_ACTIVE_LOW>;
 			reset-assert-us = <10000>;
-			reset-deassert-us = <10000>;
+			reset-deassert-us = <50000>;
 			rx-internal-delay-ps = <2050>;
 		};
 	};

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261201-srd3-10-phy-reset-5abcc7829d95

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>


