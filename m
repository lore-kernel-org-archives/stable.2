Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253076;
	b=eTIDZ9aaEdOsuNgeXQQpwqqoPKDMtQLxnHWMM/OFFRq8jImssDO6TKRghPLVSU15HDml
	 HeL7jGGMd/mhoZ0j1ANAoL60dA7DoZVppvkiCIPF8uD8u+HUrKaltOCPnQ8oXxrluJ46S
	 WhrbqZCYeFXBPmC9LSXnvrDn4m+AfezN+dY/ULdv3r+5J8XdTyqWZmzysN/6MBQgjI0h/
	 pBvdGEP12q1mlJQOZTbjdWCLEvjs68lxBLFBxGszTf+RT8QtMAj9TILL9ZsYl5pgRvwKl
	 lUSB9I4bIEK3Y+yfMywsinJg+d6cg0w6qWcX6qUwXIJvMI86OHui2fBO/YUL7mGKYRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253076;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=qm9BoV3m+czJ74c2uhBeIu+tG78a4hu9pvDyIqu2Lrg=;
	b=E+s/m9bH88N+6xvw56dDgxJg0jLUP9kQwGfo2evgRJF34bRFo0Y0vQmD6UzJzdoFP4Jm
	 yGdG8Kc08DrmynAzlOLGFp9+vttyDgKbThkzL1T4SajIdqayUE8ufRE44YgUnRbLnGjBj
	 za3KnXmLah6YIZVwv4cB4siPLgE59tHxLPo10cA0Vm2ZcIy/kc/gIwhYTPiDD8xiQkHLC
	 Ve5wOc9rDjEfs6HzZGmTYR1e5cnc7rKWKjwfOqohuENGbjimkSZnXYt6kd0+88PDXTnaI
	 RxkLjfuwd8JWbT8IxQ0RDJQjdrJv+lW5fQfuVkccCQsV0riUTLz6Q11Q4jPuInJyyvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNezu4Rv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C26E606A329;
	Mon, 14 Dec 2026 12:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNezu4Rv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCFAA1F00936;
	Mon, 14 Dec 2026 12:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253075;
	bh=qm9BoV3m+czJ74c2uhBeIu+tG78a4hu9pvDyIqu2Lrg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mNezu4RvprN/qhl0v5JIf0ax/bHzV8ez9a9bUEX7//SBIvWI9WhtvN8gv1i+h0O3E
	 x/+bNsxGTy9SI2wt2zteMRqa0+GxaCkSio4uCB8n7deappU0D4LVdWCeAnFIAhUaQ2
	 iMsQOY85UV1j2+s/fb+4OrBPFtAbIoFC3UyWsojQg0OOoSGbgjRLVBFYaKTN8k0V8v
	 6/sWtURlY4E9iBtLkptI7ji7Gn8pVhPF/R19n0vurCgmsLNoCUrQc6IEijkuTkYECJ
	 03FApt4sYUTKTSDSYcQtVUdnVxO2I8gFNn6RINBJn2NZycGhG4nilioFlHs/Z6AH7r
	 u/nKymbk8FjBg==
From: Michael Walle <mwalle@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261204-winbond-upstreaming-fix-sr2-einval-v1-1-ab136bfb2129@bootlin.com>
References: <20261204-winbond-upstreaming-fix-sr2-einval-v1-1-ab136bfb2129@bootlin.com>
Subject: Re: [PATCH] mtd: spi-nor: Report missing SR2 support as
 -EOPNOTSUPP
Message-Id: <179725307349.416080.10083342072046289190.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:57:53 +0100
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
X-Mailer: b4 0.16.0


On Fri, 04 Dec 2026 12:08:13 +0100, Miquel Raynal wrote:
> Commit 63489002d397 ("mtd: spi-nor: Refactor Read Status/Write Status
> support") made spi_nor_read_sr2() return -EINVAL when opcodes.read_sr2
> is unset. This does not only happen with flashes lacking SR2, but also
> when the controller cannot issue the read opcode.
> 
> The OTP NVMEM registration path treats -EOPNOTSUPP as "OTP unsupported"
> and ignores it, but not -EINVAL. Probe may therefore fail on Intel SPI
> platforms with chips featuring an OTP region.
> 
> [...]

Applied, thanks!

[1/1] mtd: spi-nor: Report missing SR2 support as -EOPNOTSUPP
      commit: 6c54594c3f8e9513be8f30efdb46a1dfc0c775d0

Best regards,
-- 
Michael Walle <mwalle@kernel.org>

