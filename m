Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127370;
	b=I+Ff46H4odIZ2s1cWZQ6mXchCj2S8XPekoW7ErRhfKQYst8M+hLw0Dkqz572xpv707fk
	 X6FiQ5aSjLZzBDjL7XgDZQwA5d+VAwfvS/KEMyG/xJGf7xhfQVcJWDwA+UGyJvmaUQGnH
	 SESbE18vY7GEtHbkRzIc806KZ5O8e+ND/HQZ2mPg0Q8cOondOrFnjADekVC9Ego1fHbXS
	 HSA+0iy4TTkPLZYOMUNSLVvlDfRz3s1cNtcb4SW30kiLMocoxWbgsZOcY7z490nRx5z8p
	 1t0b5S5D+dv+DNO6p6lc+MBnQsJt0BR6he219SId+f8+8FcBm3uTzdp5u+vKFxCiHdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127370;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NGMxcwSui7pOnpueSqd9FGiu6k4ZnL0CxwyeLKaBMsU=;
	b=ERfZX6QOwnu0CGC1Tw+hJ4kk0s73SgaF656xEWPGskeyAiuDFqeL5bdjxPSucHJyfysJ
	 EGExkMQWKf31k2XbwM8qHG1YfykG7NFU/40UrO1mbacAQWvQO4QuGO9zkTWZbXUGvuMx2
	 Wx6wulAcRe3IXmI/xMDv5QpsO750EWrF3tgkqaQFI7FUdJ0vDC/eLSk7Sy9MSoKcH5se7
	 Rxjq3bYIeVmEMnD+yH7GaOlOqNxbOpHheX5A4JLcBTr0qmOC+xF1pdO8kh4X0pnj/2t30
	 I+vjOtqgGoqazIiqyuQiBBYA85AF+zY/7P5U8lMbSfnt7KefjqlkS2rGzwbbXtoaa2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oi5Xkn6L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF4A606A31A;
	Thu, 24 Dec 2026 15:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oi5Xkn6L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D307A1F000D9;
	Thu, 24 Dec 2026 15:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798127370;
	bh=NGMxcwSui7pOnpueSqd9FGiu6k4ZnL0CxwyeLKaBMsU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oi5Xkn6LycS6l0qUn/verCnR9MatoLhVj9nsW0L59g4UxTWLMKsGQuVUiRtdenknN
	 1neBPhEFOGo99c4A+RERUrQhEMnoR+fPeQVmPLJG34EtnLfWPbcy+1DvG2v6mHK+Qj
	 Ky/4iqMmGVEdi+E+Y8Zi2J27Ka1O1bv9Ge1ZKsSLwSuKF2V+6/s47Wdfs7Vqo9uAkp
	 zAcM6pdU6p24npy6dDnI5aYdC0Jv0isnhZ7BLI1J2ka837f5Gk19eQYBtiNIEDVTEg
	 Zief50jycA1/lrT+3bl3g+XAsLyLolRBZDhVqOIJ0A5oNNPtAQRfzcoMl997T7ts0j
	 HfVkN79vVwQpg==
Subject: Re: [PATCH net v2] net: slicoss: make the firmware size checks match
 what the loader reads
From: netdev-bot+sashiko@kernel.org
To: guozh23@xiaopeng.com
Cc: LinoSanfilippo@gmx.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 24 Dec 2026 15:49:29 +0000
Message-ID: <179812736943.179043.4495664667307590023@kernel.org>
In-Reply-To: <20261222034708.2095714-1-guozh23@xiaopeng.com>
References: <20261222034708.2095714-1-guozh23@xiaopeng.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: slicoss: signed int idx overflow in firmware loaders
- [Low] In slic_load_firmware()
  (drivers/net/ethernet/alacritech/slicoss.c), the new skip in the…
- [Low] The patch changes the data written to SLIC_REG_WCS in the
  SLIC_WCS_COMPARE pass of slic_load_firmware() for every section after…
- [Low] The commit message says that 'With the corrected loaders both
  images are rejected'.

--

net: slicoss: make the firmware size checks match what the loader reads

This commit changes the rcv-sequencer firmware size check to count 5
bytes per instruction. It also widens the main firmware datalen sum to
u64 and drops the dword pre-fetch from both download passes of
slic_load_firmware(), which now advances the read index past sections
skipped in the compare pass.

> With the corrected loaders both images are rejected, and the reads stay
> inside the two shipped main firmware images (gbdownload.sys, 98324 bytes,
> and oasisdownload.sys, 81940 bytes, both exactly datalen long) and the two
> sequencer images (2564 bytes each).

[Severity: Low]
For the 68-byte main image, is the "rejected" part accurate?

With one 56-byte section, slic_load_firmware() computes:

    datalen = numsects * 8 + 4 + sectsize[0] = 8 + 4 + 56 = 68

The patch keeps this check:

	if (datalen > fw->size) {

68 > 68 is false, and 68 bytes also passes the SLIC_FIRMWARE_MIN_SIZE (64)
check. So the corrected loader seems to accept this image. It then reads
offsets 12..68, which is in bounds.

The rejection only seems to hold for the 64-byte sequencer image, where
codelen = 60 > (64 - 4) / 5 = 12.

Could the message say that the main image is now read within bounds,
rather than rejected?

> diff --git a/drivers/net/ethernet/alacritech/slicoss.c b/drivers/net/ethernet/alacritech/slicoss.c
> index 9456ffd5067e8..04b90d7785ae3 100644
> --- a/drivers/net/ethernet/alacritech/slicoss.c
> +++ b/drivers/net/ethernet/alacritech/slicoss.c

[ ... ]

> @@ -1193,21 +1191,22 @@ static int slic_load_firmware(struct slic_device *sdev)
>  	for (sect = 0; sect < numsects; sect++) {
>  		unsigned int ssize = sectsize[sect] >> 3;
>  
> -		instr = slic_read_dword_from_firmware(fw, &idx);

[Severity: Low]
For every section after the first, this changes the words written to
SLIC_REG_WCS in the SLIC_WCS_COMPARE pass. Should the commit message say
so?

Before this patch, the second pass did a pre-read at the top of each
section, skipped sections included. The last read of each inner loop was
never used. As a result, section k >= 1 was compared against data shifted
by one dword. If section 0 was skipped, section 1 was compared against
section 0's code starting at its second dword.

After this patch, section k is compared against the same bytes the load
pass wrote.

The commit message presents this as a bounds fix ("advance the read index
by the section size when the second pass skips a section whose start
address is below 0x8000"). It doesn't say that the verify-mode
instruction stream sent to the hardware is now different, or why the new
stream is correct. The patch is tagged for stable and was "Not tested on
real hardware". Could the message describe this change?

>  		base = sectstart[sect];
> -		if (base < 0x8000)
> +		if (base < 0x8000) {
> +			idx += sectsize[sect];
> +			continue;
> +		}

[Severity: Medium]
Can idx go negative here with a very large firmware image?

The size checks are now done in 64 bits: datalen is u64 in
slic_load_firmware(), and codelen is compared against
(fw->size - 4) / 5 in slic_load_rcvseq_firmware(). But the read cursor
is still a signed 32-bit int everywhere: idx in both loaders, code_start,
and the offset argument of slic_read_dword_from_firmware().

On a 64-bit kernel with fw->size > INT_MAX, both checks can pass while
the offsets still to be read exceed INT_MAX. idx then wraps negative,
either in slic_read_dword_from_firmware():

	idx += 4;
	*offset = idx;

or in the new idx += sectsize[sect] when a large section is skipped.
The next read sign-extends the offset:

	memcpy(&val, fw->data + *offset, sizeof(val));

and reads up to 2 GiB before the start of the firmware buffer. That can
oops, or send unrelated kernel memory to the card through SLIC_REG_WCS.
slic_load_rcvseq_firmware() has the same problem in its download loop,
including the fw->data[idx] access.

Plain uncompressed files are capped at INT_MAX by the firmware loader,
but fw_decompress_zstd(), fw_decompress_xz_pages() and the sysfs
fallback in firmware_data_write() set the size without such a cap.

This needs a privileged user to install a bogus image of more than
2 GiB, so it is a robustness problem rather than a security one, and the
int cursor predates this patch. But since the patch aims to make the
size checks match what the loaders read, should the cursor be fixed too?

Would it work to make idx, code_start and the offset argument of
slic_read_dword_from_firmware() size_t, to match fw->size? Or would you
rather reject images above some sane maximum size up front?

[Severity: Low]
Does this skip advance idx by the same amount as the loops?

In both passes, the inner loop runs ssize = sectsize[sect] >> 3 times and
reads two dwords each time. A processed section therefore moves idx by
sectsize[sect] & ~7, while this skip moves it by the full sectsize[sect].

The only check on the section sizes is the total:

	if (datalen > fw->size) {

So nothing requires sectsize to be a multiple of 8. Take numsects = 2,
sectstart[0] < 0x8000, sectsize[0] = 8k + 4 and sectstart[1] >= 0x8000.
The load pass writes section 1 starting at code_start + 8k, but the
compare pass reads it starting at code_start + 8k + 4.

The reads stay in bounds, but every compare word for section 1 would be
one dword off from what was loaded. The shipped images appear to use
section sizes that are multiples of 8, so only malformed images would hit
this.

Would idx += ssize * 8 keep the skip in step with the loops?

>  
>  		for (addr = 0; addr < ssize; addr++) {
>  			/* write out instruction address */
>  			slic_write(sdev, SLIC_REG_WCS,
>  				   SLIC_WCS_COMPARE | (base + addr));
>  			/* write out instruction to low addr */
> -			slic_write(sdev, SLIC_REG_WCS, instr);
> -			instr = slic_read_dword_from_firmware(fw, &idx);
> +			slic_write(sdev, SLIC_REG_WCS,
> +				   slic_read_dword_from_firmware(fw, &idx));
>  			/* write out instruction to high addr */
> -			slic_write(sdev, SLIC_REG_WCS, instr);
> -			instr = slic_read_dword_from_firmware(fw, &idx);
> +			slic_write(sdev, SLIC_REG_WCS,
> +				   slic_read_dword_from_firmware(fw, &idx));
>  		}
>  	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222034708.2095714-1-guozh23%40xiaopeng.com
