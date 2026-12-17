Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531292;
	b=vrcYMWjCKN5KGBfaec/IaIqVgZRqhFO+ile5sO9pjQQ5OmX+7I2n+iPZIBDkPwZhCFmG
	 IUkeHiMoDNonut3fu4MxmPuyoOARbijtujdSmxVl721iDPakHkYIFlD/zH4HIdLZ2OpRZ
	 sC24EardWDelCnzH45Q80WhY2ZE4OeRn7aTOUct6Q+yCnjhiQgrNV/uTmV0HTV23vYjw8
	 tYdJP45lvSqS1bnh6k9vT+KJ8+Xmjttu5iXCLBJqYEXUxqGEKvavxJh+L7IeYLfFiS+Co
	 Y49gqZMYME9wUyXSz4U0O7AjLG5JkvHpVTEews5Cb6u5IjLyya7Mdg20MeqYpMmrE+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531292;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=+sxOMeu3UCUJO6iRX3TWw5FcmAnUXJFtjk0byM+e+Fk=;
	b=I6nMNoaryg3zOScPwyF6EfG3lCdAbnCp75OuqTNBAI+BCjTz7hbtxbHmd1m7y5e59xV7
	 S5ByHTWv05rzMeYdZrilPt2WerpSf9zP8hEUH225U+IDKvYBRjSmy2EI0g52lJuNvS2nl
	 tBMhuyvoWmXIpF/BqT64yCkm+7QUh1LkZ6FnIDMOscZfIldI7fi0eCE7FEiuRcfXlsBAQ
	 qMAPEBMnHjHYnA/oWkKC6ZQyOYg/xnnnDMhkwoJE9JM3V/CQAgyS3eB99XkAlmjjFenya
	 fV7PTfzB97swMR6ZYhzKRAuvGAOVfe+xOXhOzytTu/IZ3sybVdGB5uoMLzq5SABsR1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftmp2IvK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9FE8606A329;
	Thu, 17 Dec 2026 18:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftmp2IvK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531292;
	b=SBVcsYbCjpdxDBM7d0G4DkrV38NKrUDV76dPkSEGSKocP2pSNr0fLuOZWHMfHgJH/7RD
	 p46PNRO8sxphe6NOsO9kN1derNce/4ISaC+IAGirWW19F3phW/93tc73K4U/rkzv3/bpV
	 HGz8M7xKVqdXSOpzWCZz9zMYC6zTC/Qa4I2dggj3IieUogTQcTlD1oUIFpwjTqh9DCFEx
	 j5P2pilCpDs9ut6zAEsktZAdX/qbwXtKdhI3Li9iBhbp9BNNlawAZhOk8XaIjv2LCKyS/
	 ZHJ6gvvkuAypLCu2JE57EFwo2IbJb/GkT8lzNI49k3z6vsWwnbkNpeCD1N75cu50VUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531292;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+sxOMeu3UCUJO6iRX3TWw5FcmAnUXJFtjk0byM+e+Fk=;
	b=SOE6eSmDJKr3re3G+CCN2WA1C8UnpeF/6rNyuWN4MTCuWIPWRz+a8tD1eGCL8pxSK9yZ
	 +vzCQxgU/2M3ezvMTT9ylZbj+QazNhFyy4nzV01lTWuKSJDXCd6PiePECpWWJZdnHEoyv
	 KS8nR/NnYJiv2h9Q9SvngMCJ/4ZFxa5GQ882Ab8dQejps4fQgMxEoHLdd4c2mxmT9coCm
	 rILH6CncHWkPEF7qPysgADQ3pITWZq97mpn6NIIsMyyk7Z/pKGc39USWKtRw3M1XKO3c6
	 5lMNoPF9kDV5pMaPCQW/Pk6qceMCnQneCLGoQOZHjMAKjYEFYfU/17C+MfCBS/YLj5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D38C41F000DA;
	Thu, 17 Dec 2026 18:14:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531292;
	bh=+sxOMeu3UCUJO6iRX3TWw5FcmAnUXJFtjk0byM+e+Fk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ftmp2IvKilLJF63OxBcdI1gZXaUcRk5z6lQ7zI/H4ZH704X5+ac8mpDYPVtmFIUtr
	 6QRxDs0ScY2WR4NQ124NDuSF+gL0tcWOHVttOkoK9nyGEmj4ZvoS/3xtKEbMlhjXqv
	 GgpydTVZGcFdQ1rZM3ByPyDqhyytQG0VUyh9zuR7Q9UDXbCfqIkCPq5z+NbL0y6Ekl
	 3M/KJ0ga0hm2ns+2WecQHEqI17ZJeZzcxSzsNlEQh58fi0YWkuyeeDf35zG/S4Sd2L
	 NsOo2WAsqdNrPuENQ2pO9mWUkipp5QJkRioW4sA6L78Fi9YET6LJHSARxQHidOWvYh
	 ncRwk8cy/m6cA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 640DA411A7;
	Thu, 17 Dec 2026 18:14:51 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Subject: [PATCH 0/2] memory: Remove child devices on driver unbind
Date: Fri, 18 Dec 2026 03:14:50 +0900
Message-Id: <20261218-memory-remove-children-v1-0-5c248f734472@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMBCE4Vche3aTdkmI+CrGg7SDLJFitkg0h
 He36mnyHebfKMMUmU7VRoZVs86pwB8qCsM13cAai0mcNF78kSdMs73ZyqzgMOg9GhI7tHUvdXS
 dNFTOD0Ovr1/4fPk7P7sRYfnWaN8/D9of/3oAAAA=
X-Change-ID: 20261218-memory-remove-children-0e93f23d0b26
To: Santosh Shilimkar <ssantosh@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797531290; l=1158;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=JciEls2jUMfbmCXOf5pSMorIXdNDDFchMyPNq0XE0TA=;
 b=bZBg7WpVnyiG1uoe/hOVO6BrVPgTKPlFjbdENW05+kVPvcP+zZP2NwsGJ8FCCrJX0TC0u/udb
 N6OLdD1DXiZA9ucK3nqV7PmXm/MJunjRmUpLf9ZFBKnci7x7davHxHo
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Reply-To: nemu1.2500.o.o@gmail.com

The TI AEMIF and ARM PL172 memory controller drivers create a platform
device for each chip select child, but their remove callbacks never
remove them. After the controller driver is unbound, the children stay
bound even though the controller has released its clocks and memory. On
ti-aemif, davinci_nand can then use freed data.

Remove the child devices before the controller resources are released.
of_platform_depopulate() cannot be used because the devices come from
the chip select subnodes rather than the controller node.

Tested in User Mode Linux with emulated registers, not on hardware.
Prepared with the help of Claude Code.

Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
Minase Ray (2):
      memory: ti-aemif: Remove child devices on driver unbind
      memory: pl172: Remove child devices on driver unbind

 drivers/memory/pl172.c    | 11 +++++++++++
 drivers/memory/ti-aemif.c | 11 +++++++++++
 2 files changed, 22 insertions(+)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261218-memory-remove-children-0e93f23d0b26

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>


