Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426739;
	b=UXnBwRHj/FzvWhlYWSuzA/JTVp3574zS8fVXpqZjiyJxxvm5++39pL+4DO8tPKuxDXj3
	 FQudRkDWfrNA3e7XuAY35Nt9+00eN5wQpZhSTrjPV4d5kALpi5QjW2+BTfhQieckmjr9o
	 AY/ZWNkoAshHLST1F792bOAYd8ccfpoDmnYZlRmROJvA1U32vXvJn06yJvrzwGnz1Fu9m
	 I2EdSjmkXdnDRHANZS7lC/ksaGHs2ARC7tuejZ8YyNJUXPcQassYnYz+yfwEZKGxpx0aL
	 C8hNUsg6uAjOlPfV4m+LfLvqCnw241NwZ4ny8CGso9WxUpabM0SX1Dt4J5lyMNjSeEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426739;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XApcoNz1cnvpoit5YnCxMzmwbSKgdqp0pviAZYOxJbI=;
	b=bIqgMenY+UNxN2TN/bHdlUDS7a2Kg9fbtmhoaHkbsxQm+PaIY6B7mb90headdrNi9khM
	 xWqxCz9wqkb276/WfOY/wg44LzNHB0qefelMSQjKs1Of/nVZayTBY/83S7hrLKREM0vl9
	 YH1MfZoLoRkqakOYsDSJZTcthnG8+t9tr1GEYu+TPUBb7ot/CGfnsCF/SarakoI7WIZKP
	 MDKGgYceASMMOMuvTYBYN3V2K02djhPFznpD7IGrlBS2W+nfYfan1Yyin2r5XVICtUPfn
	 +5kYSdXRsu9QxwT4S6k1EIyaWdjTFy2N2hxEnzVA2E7EYA11YSOS4Vmrqaq7JPFh9XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkRLU0Lv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEE8606A31D;
	Wed, 16 Dec 2026 13:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkRLU0Lv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797426739;
	b=jzf3InJdDGgXfFrUcckLripXsQ8Smouz1LYzHTpox3hRQdFKfD0FRLpG35NuCaNLiXqv
	 GaV4pTr884yW27uepdcs7E8z/lOQWF1z//1Z78QKc1+NKAvEwyofo2uhMqoipSOKTiDmo
	 +28rh0w9FxAyUY1IRWbnBi0VU7O/tjhcny8/ADNxjFwu46F3HnmD59dc6D5BsNmSorf8Y
	 pIBcsyi/jZRFkDyDeO1FS7KKWUVzWXICQRRHQx6hPWw8KrUEpTgtvY/Cs6St/fH6r0Kg8
	 H3iFf9I7mSMX8bjCg1a0RbQkWwiBnJSYPIqIhmmxgL7VENJZpN/1t/hdXuV6aSh1IKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797426739;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XApcoNz1cnvpoit5YnCxMzmwbSKgdqp0pviAZYOxJbI=;
	b=G7Olx48T/y+Ox1gtkQHe6i8qVE8+HvCpqcXkuoMThlL2Ui7yCrzV8NsyZwzJEQ3opUzw
	 aMpEZN4bVCRRTKfyR/EAWRfIlYSkqSLyquzB9NBLYH8FbX9Yb2DioH01UxLy4CZ77HXWS
	 DU0+aLUJEw+ibRLq38N60HGwJucwLM4m9gCqItCI0fOVsumf+DByV/bpWQKqMMmamI9cd
	 gyTbji05lH2BDebnsQ4dxSH+oGES4fZOoT5rCiFrVBN+46RGRs+IdwAzpeGeIq9hwYfwc
	 gEQ8sxQYtBFfowz+TF69L6ooLeHryEq1ZoJ1JSbxfjBjogEPEfKLkFJqNihevNGizHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 93D0A1F00936;
	Wed, 16 Dec 2026 13:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426739;
	bh=XApcoNz1cnvpoit5YnCxMzmwbSKgdqp0pviAZYOxJbI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=mkRLU0LvLluLtWfmJ1J5NVFU1ylxTY4bkHxQEOnKerycG9NrlzjdMOrTC6N6Ugr1v
	 zG8Q4S3it5mYJJehTddKabincVAGYfHhA9hwi93CJjcXSjDu4YbQuh9Ts5MfQ0YiEQ
	 SV0ILuOXv/fpNAqa2XWrj3KM1gCwtlrManV1WW+3dZ+7PmsebCLqSITjFYeOjVedvT
	 4j4jNhZdzsinjSn4Q4g16ODDysq84BwNTXmJdCVqsPKmmEgJRHYqBPwpJPfZKEF02e
	 G7oQDqlpZugJbHkgPaSYHKRqOGc7hOux6uOrOcdqlLB4rvlI6kfTRp/QP4ZWQeqhJH
	 +67Ffkd/gxq+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 238DF546DB;
	Wed, 16 Dec 2026 13:12:18 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Subject: [PATCH 0/2] clk: sophgo: Keep the SG2042 and SG2044 SPI flash AHB
 gates enabled
Date: Wed, 16 Dec 2026 21:12:14 +0800
Message-Id: <20261216-sg2042-sf-gate-v1-0-da9acd6ad1ad@iscas.ac.cn>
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
X-B4-Tracking: v=1; b=H4sIAC6OImsC/x3MPQqAMAxA4atIZgM2aPy5ijgUTWsWlUZEEO9uc
 fyG9x4wSSoGQ/FAkktN9y3DlQXMq9+ioC7ZQBWxI8dokaqa0AJGfwr2HGr23dJz20COjiRB738
 4Tu/7ATJ1JEpgAAAA
X-Change-ID: 20261216-sg2042-sf-gate-96f46a8d9675
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-clk@vger.kernel.org, 
 sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Icenowy Zheng <uwu@icenowy.me>, Yao Zi <me@ziyao.cc>, 
 Han Gao <rabenda.cn@gmail.com>, stable@vger.kernel.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797426737; l=1166;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=/RPpOSnvjdkIzrHfFrKqme7/OgxtA+dydLTDYmLf6qE=;
 b=2YQvszUHk4L8fZGOiBH0zr0twukViDojoPrrZTU55AM7YgzyktxUB+Tr6FrPmyl15pocVt8bE
 86xU+UhJ0yTC6cc5j7UAfQ2gn9aJ5P2Xs2TtmkCag73+oC0dWsRQuGC
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn

The SPI flash controllers on SG2042 and SG2044 share one AHB clock
gate. Firmware can keep using the boot flash after it hands over to
Linux, for example for UEFI runtime variables. Linux disables the gate
when no driver holds it, and the firmware then loses access to the
flash.

These patches mark the gate as critical. Earlier changes do the same
for clocks that firmware uses:

  3f10f49cd9f8 ("clk: mediatek: mt8195-infra_ao: Set pwrmcu clocks as critical")
  1dba74abf3e2 ("clk: sunxi-ng: Mark A523 bus-r-cpucfg clock as critical")

The drivers set the flag directly. They do not read a "clock-critical"
DT property, because of_clk_detect_critical() is only for legacy
bindings.

---
Han Gao (2):
      clk: sophgo: sg2042-clkgen: Keep the SPI flash AHB gate enabled
      clk: sophgo: sg2044: Keep the SPI flash AHB gate enabled

 drivers/clk/sophgo/clk-sg2042-clkgen.c | 2 +-
 drivers/clk/sophgo/clk-sg2044.c        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261216-sg2042-sf-gate-96f46a8d9675

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>


