Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673780;
	b=i4PedGx79Ne9SUgLUXaJ/flDph8DatixaINACag/BZJdy12e2ytdVyc1gXs09Vqqgljm
	 YO//3Cf5feuGIkzkDLUc2EJdvVOFo4roko8LCRGzWmPBeXmEpJBsslRbpiYUZaDuY+3zO
	 8e3XmliTLhH0FcqnxHrzMR341GKM448OeEm5L9/VVQDHcHJuMwpA1lMj89whs1WGwHaSq
	 1lx1s/gD0OiD+NKxkQm+quC7NZzEvWcf7pfaBEtjmKOnXF7pyFR9LrYO+GXMd6NyD/9wL
	 oB5FcLJbTTiYxov8j8GZJyBbqCgpCmXfL2ibvC8lIzr4P4iXXW7rAgYKMd9fovMYsVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dwjTasVSdOcM0VRRymrJimcVaretmtlIkI4tu9bdPCY=;
	b=l3N3KB1zZ+dKaUYnnfwyuqzuUbzSBjXZyKJWKr/d4D929Oq+54dNoFbGos9QuTWP17I3
	 Kzd3aVVEW0g4I3uvG1U3g2fs6EtIGUIFp+zByf4qfWqbkHfpsBGdvOXu2hRekTUCs7VOu
	 Ov1r/npuLR7uuFKirc2E1UjD9Uu8VOSbaTaQDj95BFg4GIJzDiEB9Ndk1YgVCnPcmwkeS
	 ufXS8+jEgYDCPtQOO4+MLsccMrn+1YszzacyuuhZ49fXRu/LTl0pPFp6R8rT74TC622oh
	 q8jy8gfeIQ8KKQ1G7GndvKkvn2cxV+Q/OucNNAVjLdLDZeJXQe4NlqaI/5GNcsmD1Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKJpBhAZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06075606A32F;
	Sat, 19 Dec 2026 09:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKJpBhAZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40E791F000D9;
	Sat, 19 Dec 2026 09:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673779;
	bh=dwjTasVSdOcM0VRRymrJimcVaretmtlIkI4tu9bdPCY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CKJpBhAZxp5opk8i9nUxRhMDU5hSNyNSfIwGQJZMcntaHlP/dMPj31Rv4lGI4j1RK
	 myBi29WRnvAywvphyzmbFvy1PdlJVTaXHJRHxJghrNbcPZ1eXGPTA53ikrPUgekUN4
	 iVFPJn+q/JIJp6IfPx6ZhnnzIGX7Jkop6hG0Zt0/8uQRAmQ/6Fc+zO+bFWQ0/TrGJS
	 CnPFOJG4IfXo6GpvbKG4TFdezPiH0vpIfCMNsP/b9G6kFK9fc3blweUQqEmsS8DB9/
	 qpPjfR4QIqq2pkoDhICy7mg3Oh4hzFrG1hyotZKu2O+E/J9EhnUd3A/syjhYwGbac7
	 0QL3vRdzW6O8w==
From: Imre Kaloz <kaloz@kernel.org>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-usb@vger.kernel.org,
	linux-mips@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] usb: dwc3: dwc3-octeon: fix port power GPIO output select field
Date: Sat, 19 Dec 2026 10:49:34 +0100
Message-ID: <20261219094935.10099-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ayXb81hEYpALyZbo@vbox>
References: <20261214113611.15066-1-kaloz@kernel.org> <ayXb81hEYpALyZbo@vbox>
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

Hi Thinh,

> If OUTPUT_SEL is at 20:16, then a lower field in that union must be
> wrong too. What's the actual register layout?

Good catch, the union mixes two different registers. Its .s member
describes the CN6xxx GPIO_BIT_CFG, which has CLK_SEL at 13:12, CLK_GEN
at 14 and SYNCE_SEL at 16:15 and no OUTPUT_SEL at all. The commit that
added output_sel stacked it on top of those, so it landed at 21:17. On
OCTEON III the register looks like this:

  63:21  reserved
  20:16  OUTPUT_SEL
  15:12  reserved
  11:8   FIL_SEL
   7:4   FIL_CNT
     3   INT_TYPE
     2   INT_EN
     1   RX_XOR
     0   TX_OE

Bits 11:0 are the same on every OCTEON, and those are the only fields
gpio-octeon and octeon-irq use, so they are not affected.

On my board, a Cisco vEdge 100m with a CN7020, the old code leaves
0x80011 in the register: bit 21 of the 0x14 it writes does not stick,
and OUTPUT_SEL reads 0x08. With the patch it reads 0x140011.

> Shouldn't we be fixing the cvmx-gpio-defs.h then?

Agreed, the header should be fixed too. The rest of dwc3-octeon already
uses local masks for its own registers, so I'd like to keep the driver
fix as it is, which also keeps the stable backport to one file, and
send a MIPS patch that takes output_sel back out of the union once this
fix is in.

> Is the output_sel also 20:16 here for these platforms?

The layout is the same on all OCTEON III chips, and Cavium's SDK and
mainline U-Boot both program 0x14/0x15 at 20:16 on these. I haven't run
this branch on hardware, though.

This branch has a second problem. CVMX_GPIO_BIT_CFGX() always gives
0x1070000000800 + (gpio & 15) * 8, but on CN73xx and CNF75xx
GPIO_BIT_CFG(0..31) are at 0x1070000000900 + gpio * 8. So on those
chips this branch reads and writes the wrong register, whatever the
field. I'll send a fix for that separately once I have run it on a
CN7360 board I'm expecting shortly.

> Is this the path your platform uses?

It is. The vEdge has port power on GPIO 4, active high, on the first
controller. Without the patch the GPIO stays low and nothing is
detected, with it a USB stick enumerates. The second controller has no
power GPIO on this board, so 0x19 was not tested.

> Also, did you confirm this path too?

Not on hardware, my board uses GPIO 4. On CN70xx GPIO_XBIT_CFG has the
same layout as GPIO_BIT_CFG, with OUTPUT_SEL at 20:16, and the old code
wrote it through the same union, so it had the same problem.

I'll send a v2 with the layout in the commit message.


Thanks,
Imre
