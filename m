Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845107;
	b=QUTfFM03YwuE3i5RQ/cGKV6GSy/0QpZhATH6FIexo2sUR1TEhoOwUQ6NLbDoyQk1TntL
	 O7bwKZlbZoQh7hOMLugXa8tiGArD/H0JM+DN8ignkCkX6MNp9lljXdX9fKZDHs6uNw5jI
	 FC7WRQismXDb8haXSmjiHFqlVhRnF9vhnv+exCon7rlMarH/LaIATDPMeykf+mA0JhbPH
	 vX6bfMt9sT95jynFRwIVQDpI9aGmh+f52Wv8e2qoVpRJ3m5MiI3j9dxjKvWfdaTRSBGYK
	 7SRhfoYHtGxR77sCPI9XumzxzKcoryyIrtANLs6pLO/oApRVF0b3epjg7EjwdwW7j7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845107;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3qNmhxhrCICJaGMl/ldtlXzsRPtEYla8OvpPcjTS4fM=;
	b=oykhxT4jmOjWayLu+i16KVIkTnOs1CPuJb1Tb3DH7KSo2/4tOk94mEHmS+QvO3skD4Jz
	 ev9BSWZOGSYoGEAreYtq3Q7KBCtGM1qYiWpdn20b/NRhjZz+Sh3oOLugnqypDnnx0nUES
	 vx4KrLLfKZfh3Y9NxNBo8yfOecV/IE2/YZxr49xoyRhhD3dAtC4H4gdri8uzwFr+ursFi
	 z3GovcjmQBtGxhU6CHFzAMGHmYi4Y6iWuT6QlLvk8MsO/rfLcVhqlyWh40JWrOzO6eupa
	 JT+ZzrVhu6oYV3Hl7Ih94vHgJm9BaL8Ndcx1M20jIl18rb8hYdziD8KBQkWp/JE6gWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9YZYTOC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38DB606A31A;
	Mon, 21 Dec 2026 09:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9YZYTOC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27AFF1F000D9;
	Mon, 21 Dec 2026 09:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845106;
	bh=3qNmhxhrCICJaGMl/ldtlXzsRPtEYla8OvpPcjTS4fM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=G9YZYTOCcCxgFtN8GzKKI1RuzKz/CCBflGbDl/Q/GSLBuPkT77QKSDfs9jTbcLDv5
	 H4y5tL4Ag8DXAARx5d4VHV0E8vtwywixkSrMA8micU+yUsLW1FNq+udRZND4Ltp85L
	 veKF1/ddEYFvaXaK/srcqQtaRejYaIc9U8kmaRVlPf6cFvdRvWHnm+wSGg6GA0rcpX
	 /vYzZ8uANKDR7DFd9niYx2Bp3mi6sYxJxIEv5JTTqnOnvZrUNK8h/zrI70xGKYgZX9
	 czjP/12hSW2jQWXeSt7VcQ7FDfhIeAuSZU7D/bSaA0E1iJUaCqEjAp00rnAqtLzpwX
	 cM/6tL3S5tn7g==
Subject:
 Re: [PATCH] net: phy: qt2025: request firmware before starting the MCU
From: netdev-bot+sashiko@kernel.org
To: poilandgginchi@gmail.com
Cc: fujita.tomonori@gmail.com, tmgross@umich.edu, andrew@lunn.ch,
 hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ojeda@kernel.org,
 boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com,
 lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com,
 dakr@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
 acourbot@nvidia.com, work@onurozkan.dev, nathan@kernel.org,
 ndesaulniers@google.com, morbo@google.com, justinstitt@google.com,
 netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, llvm@lists.linux.dev,
 stable@vger.kernel.org
Date: Mon, 21 Dec 2026 09:25:04 +0000
Message-ID: <179784510467.3147.4588076351053127118@kernel.org>
In-Reply-To: <20261217-batch4-work-v1-1-c79d6dcf4262@gmail.com>
References: <20261217-batch4-work-v1-1-c79d6dcf4262@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch is incomplete: other probe() failures still leave
  the micro-controller running.
- [Low] The patch has Fixes: and Cc: stable tags, but the commit message
  never says what goes wrong for a user when the 8051 keeps running…

--

net: phy: qt2025: request firmware before starting the MCU

This moves the firmware request and the size check in the QT2025 probe()
ahead of the MDIO register sequence. With this change, a missing image or
an image larger than 24 KiB makes probe fail before the 8051 is released
from reset.

> probe() starts the 8051 boot ROM before requesting and checking the
> firmware image. A missing image or an image larger than the 24 KiB program
> memory therefore leaves the micro-controller running after probe fails.

[Severity: Low]
This isn't a bug, but the commit carries Fixes: and Cc: stable tags. The
message doesn't say what a user sees when the 8051 keeps running after a
failed probe.

Doesn't the next bind clear that state anyway? probe() always holds the
micro-controller in reset before it configures anything else:

        dev.write(C45::new(Mmd::PMAPMD, 0xc300), 0x0000)?;

Also, phy_probe() re-asserts the optional PHY reset GPIO when drv->probe
fails.

Could the commit message describe the concrete impact, such as link
behaviour, bus traffic, power use, or a failure on re-probe? If there is no
such impact, should the stable tag be dropped?

> diff --git a/drivers/net/phy/qt2025.rs b/drivers/net/phy/qt2025.rs
> index 470d89a0ac006..8bee36c31f873 100644
> --- a/drivers/net/phy/qt2025.rs
> +++ b/drivers/net/phy/qt2025.rs

[ ... ]

> @@ -70,11 +78,6 @@ fn probe(dev: &mut phy::Device) -> Result<()> {
>          // The micro-controller will start running from the boot ROM.
>          dev.write(C45::new(Mmd::PCS, 0xe854), 0x00c0)?;
>  
> -        let fw = Firmware::request(c"qt2025-2.0.3.3.fw", dev.as_ref())?;
> -        if fw.data().len() > SZ_16K + SZ_8K {
> -            return Err(code::EFBIG);
> -        }
> -
>          // The 24kB of program memory space is accessible by MDIO.
>          // The first 16kB of memory is located in the address range 3.8000h - 3.BFFFh.
>          // The next 8kB of memory is located at 4.8000h - 4.9FFFh.

[Severity: Medium]
This covers the missing-image and too-large-image cases. Can probe() still
fail and leave the micro-controller running?

MICRO_RESETN is released (PMAPMD 0xc300 = 0x0002) and the boot ROM is
started just above. Every failure after that point returns through ? and
never writes PMAPMD 0xc300 = 0x0000 again. The rest of probe() looks like
this:

        for (src_idx, val) in fw.data().iter().enumerate() {
            ...
            dev.write(C45::new(dst_mmd, 0x8000 + dst_offset), (*val).into())?;
            ...
        }
        // The micro-controller will start running from SRAM.
        dev.write(C45::new(Mmd::PCS, 0xe854), 0x0040)?;

        read_poll_timeout(
            || dev.read(C45::new(Mmd::PCS, 0xd7fd)),
            |val| *val != 0x00 && *val != 0x10,
            Delta::from_millis(50),
            Delta::from_secs(3),
        )?;

If an MDIO write fails in the download loop or in the SRAM-start write, the
8051 keeps running from its boot ROM with program SRAM only partly written.

If read_poll_timeout() times out on PCS 0xd7fd, probe returns -ETIMEDOUT
while the 8051 runs a freshly loaded but unverified SRAM image. The size
check only enforces an upper bound, so a truncated or corrupt image gets
through it and can reach this path.

When drv->probe fails, phy_probe() in drivers/net/phy/phy_device.c only
does this:

out_reset:
	/* Re-assert the reset signal on error */
	phy_device_reset(phydev, 1);

QT2025 has no remove callback either. On boards without a PHY reset GPIO,
nothing stops the MCU.

The commit message names "leaves the micro-controller running after probe
fails" as the defect. Would it make sense to also add a common error path
that asserts MICRO_RESETN on any failure after it is released?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-batch4-work-v1-1-c79d6dcf4262%40gmail.com
