Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656460;
	b=Vz90bLqn5IStLzy+ZTxNldjccrSZF7ZJNtu8qprSVnTydODST8XeYB0kMSzBjnviTT6g
	 uK2AccymU4W6f6+J3Fwrj7tcdXAV2CmHBWSB3chtGqm1eWVe9WVACvL6f+lued7sj+EoG
	 v3egWG09pWf/PsWDI3U+12JGfNYfFK8fbM1u6NhKu4zUclu+wjbB+KAj9ddYXCB4lUCUX
	 ZYPTHw10mlePYaLKGkVI2ftQqTuBcNW9mEls446vpcSR4Tm2ka7c3WgJWhfNa7VcRMOgt
	 WOc4lmGoX6jJSrj59aZwFQnN2KpHDEFwvnFA0FTb53mDaj8hopd5mGrlyb5nzWBmR1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656460;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Zq9k+dk5W2vemBOzvp1R1mNmSzvltvkf6SHj0B08y50=;
	b=AaDEY0NvYED4IU67pX5few9J0vQFSBy0poVOCjmgDnsrQaik3jfdrfz/XvVXpceaMkF8
	 fXYFmyRIfb0kx1bKoNVcpH/KlBrippcC/lsRLOCsfi1Gn1rYshesw4X3mnZrTabcq+dXO
	 HEJCt/wrLWHXi01Bj49yneLIzAci7n53iXzxV10laXKshEwWkAGx/V6vrQNZsvIMYTbvZ
	 hToCYEzgWPvm5QRZ8RezTkFOwlYJ6YMUr1k6W4C1nAgrPVZGy5jMZlEJxWv1e0RrlLth3
	 AeBjzPuA5SQUt1ho3jXQirR3JiCmaqaHuaEhhoNpvBx5EefPdgA3zmap9WAPTePuovw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlXWl8fi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991E2606A32D;
	Sat, 19 Dec 2026 05:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlXWl8fi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C8AE1F000D9;
	Sat, 19 Dec 2026 05:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656460;
	bh=Zq9k+dk5W2vemBOzvp1R1mNmSzvltvkf6SHj0B08y50=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MlXWl8fi+ldK1A2IPUFij0JkOt5t32uRFU4qP0sbEvi/HhYzQ/U4b6WtuXmSvQbVe
	 5v/kWFGuWPMdbjusDO/4cUiUrBTmEcMkt3ZzjA0pu5aqXSkxZIiwwgw/Mt0rpDJghJ
	 jdwJ6msJvfnBD6wHsorf9dpASpQIEjRuBKhPIkSe3ED5rIE/ujk2Rel4qjzUuNttNR
	 kCwOtACY6Zw8GDAG4maf0Be0C5dm2tb+O5vjZf+QWAAEETsQcPoub86hlHm32ZiCD8
	 wGgyRjOWJ+quppgaoi9mbDdTqawQJNXX6sRVP05Yaug9EoqnGgquTWQ5R1vwh0AP4Y
	 MgW3Ni5kOuudQ==
Subject: Re: [PATCH v3 02/10] can: can327: Validate DLC and skip payload copy
 on RTR frames
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: mkl@pengutronix.de, mailhol@kernel.org, pengpeng@iscas.ac.cn,
 haas@ems-wuensche.com, davem@davemloft.net, wg@grandegger.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Sat, 19 Dec 2026 05:00:59 +0000
Message-ID: <179765645912.3144.3279097971287484817@kernel.org>
In-Reply-To: <20261217140440.2825660-3-lee@kernel.org>
References: <20261217140440.2825660-3-lee@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message says that for RTR frames the payload copy loop
  in can327_parse_frame() ends up "overrunning frame->data and reading…

--

can: can327: Validate DLC and skip payload copy on RTR frames

This patch makes can327_parse_frame() reject a non-hex DLC character. It
also clamps frame->len with can_cc_dlc2len() and skips the payload copy
loop for RTR frames. Together these changes stop writes past the 8-byte
frame->data array.

Closes: https://sashiko.dev/#/bug/linux-004d8a99-1cc3-4f80-ad57-254fe43ae341

> For RTR frames, the line-length check is skipped
> entirely and the subsequent payload copy loop still runs for frame->len
> iterations, overrunning frame->data and reading past elm->rxbuf.

[Severity: Low]
Is the "reading past elm->rxbuf" part of this accurate?

Before this patch frame->len is a u8, so it is at most 255. datastart is
either 6 or 14. The highest index the old loop could read is therefore:

    datastart + 3 * (len - 1) + 1 = 14 + 3 * 254 + 1 = 777

elm->rxbuf is declared in struct can327 as:

    #define CAN327_SIZE_RXBUF 1024
    ...
    u8 rxbuf[CAN327_SIZE_RXBUF];

So the old loop could read past the end of the current line (past hexlen)
into stale buffer contents. It could not read past the end of the rxbuf
array. The memory-safety problem is the write overrun into frame->data,
and the message already describes that correctly.

The code change itself looks fine. Since the patch is tagged for stable
and links to a bug tracker, could the commit message drop the out-of-bounds
read claim, or say that the loop reads stale data beyond the current line?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217140440.2825660-1-lee%40kernel.org
