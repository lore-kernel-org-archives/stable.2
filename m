Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908705;
	b=y9pB1Q5X9sdG3LzRR2WM2vQ5uJhNhxWhS+q7d2usmzg8HbLgVo5+w6I5brMoFPbAg288
	 0qX2v3CGiOH6XFAkQCHHdYKhRw/Ta7JZBMCDEyu67xkwIxNa8j4S4a24M4VetPMHsMXpW
	 YsY0gcLmhCfzsQOmiBFmP1QRJYChwQroR83ReOZVSCkZ8iI98OYojIfHzPg33kvgA86Cb
	 hUsDl4qt987vFfBeiJDsbKH0jv0j+SVo3yqgr7bBkJYlZQNIxCVqVJPkKRl1ezLHTa4Wm
	 S2f69LV53dxPjM+TWorFazurKz0B9Dj/VvQsDcO8DE2cyxKo4pVIynfZVj5bmVetl1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908705;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iuySfn1n/AwlytCAfV9MNVHxVCIzGXYrJrGqMqQD7zg=;
	b=HDYuH9pZKZyuC1/zNv6pdp9jn1PvWcYAefMoQ5hofpksuGqPULPQFmAYZKm1yaRX6wpB
	 obzAbyT34319HvjwH9PlaQu5v2uC1ZS8FP7ynEW9CJv5Rq/Hb2vsFMci0SbrVKCmR/Zxm
	 zHiQ/Tx/3OXrZBRavhP8EFeBteFFFQtJVuaamMzh5w4C4lH8yMLKSUOV7FbYnERgzzzUb
	 m1f7DHcaoegl2ReFef4Z7SqFKZlJ7xtdDue0ZzKSCk2C2YPLXb87BtqYc3ZdcEgJ1IbgB
	 V1/Rf+RX8m27WoRhosR+cUvSUX7tebgaovWR9Y5N0Cy3WtzQxSTSeSL2QU0s8006E8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTh5UWSR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF47606A31A;
	Tue, 22 Dec 2026 03:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTh5UWSR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2F781F000D9;
	Tue, 22 Dec 2026 03:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797908705;
	bh=iuySfn1n/AwlytCAfV9MNVHxVCIzGXYrJrGqMqQD7zg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FTh5UWSRGkKOt+JbNsh81fA6Z/NsdyU6y53/Hxy2C8IwazAgKrUEWxbIhXYYbLvkJ
	 HsIV0jbsxg4FkadcJ7N1X7pPNFIQyiD//Ltaw3JVXRiF61xfvuvlZRviXHUvjz0K+k
	 CM6UehI5BfE7FfHo6fyoYMmTqNXu0UVMkAIZCuWimpxOmvSXMSwSO8ePF3+u3D0ssv
	 YxCbC+vSo48PS6ZYQaqmBq0BzyUi0vEMW5D+bbCqXprnGL5ybTEi2rjOAZiW5cXszs
	 P0t2VGtaFBiHYC+4Z1M6tcmHolCvf2f9zRzOZPDp7wvt6AoSXaQtUQcNmWCK5GFzYG
	 /mfo9SD5yYyqg==
Subject: Re: [PATCH net] net: slicoss: make the firmware size checks match
 what the loader reads
From: netdev-bot+sashiko@kernel.org
To: guozh23@xiaopeng.com
Cc: LinoSanfilippo@gmx.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 22 Dec 2026 03:05:04 +0000
Message-ID: <179790870439.3133.14765766115872567484@kernel.org>
In-Reply-To: <20261218022405.136461-1-guozh23@xiaopeng.com>
References: <20261218022405.136461-1-guozh23@xiaopeng.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] slic_load_firmware() in
  drivers/net/ethernet/alacritech/slicoss.c still lets the section-size…
- [Medium] The new check in slic_load_firmware()
  (drivers/net/ethernet/alacritech/slicoss.c, lines 1160-1161) rejects…

--

net: slicoss: make the firmware size checks match what the loader reads

This patch tightens the firmware size checks in slic_load_rcvseq_firmware()
and slic_load_firmware() so they cover the bytes the loaders actually read.
It also changes datalen from unsigned int to size_t so the section-size sum
in slic_load_firmware() does not wrap.

> diff --git a/drivers/net/ethernet/alacritech/slicoss.c b/drivers/net/ethernet/alacritech/slicoss.c
> index 9456ffd5067e8..bc0bf5fbcba26 100644
> --- a/drivers/net/ethernet/alacritech/slicoss.c
> +++ b/drivers/net/ethernet/alacritech/slicoss.c

[ ... ]

> @@ -1112,7 +1112,7 @@ static int slic_load_firmware(struct slic_device *sdev)
>  	u32 sectstart[SLIC_FIRMWARE_MAX_SECTIONS];
>  	u32 sectsize[SLIC_FIRMWARE_MAX_SECTIONS];
>  	const struct firmware *fw;
> -	unsigned int datalen;
> +	size_t datalen;

[Severity: High]

Does this type change stop the wrap on 32-bit kernels? size_t is 32 bits on
i386 and ARM32. SLICOSS only depends on PCI, so those builds are supported.

The sum is still built from unchecked u32 values taken from the image:

	datalen = numsects * 8 + 4;
	for (i = 0; i < numsects; i++) {
		sectsize[i] = slic_read_dword_from_firmware(fw, &idx);
		datalen += sectsize[i];
	}

Take numsects = 1, sectsize[0] = 0xFFFFFFF8 and fw->size = 64. Then datalen
is 12 + 0xFFFFFFF8, which wraps to 4. The new check evaluates as
4 > 64 || 60 < 4, which is false, so the image is accepted.

The first pass then runs with ssize = 0xFFFFFFF8 >> 3 = 0x1FFFFFFF:

	for (addr = 0; addr < ssize; addr++) {
		...
		instr = slic_read_dword_from_firmware(fw, &idx);
		...
		instr = slic_read_dword_from_firmware(fw, &idx);
	}

Can this read gigabytes past the end of fw->data, and overflow the int idx
along the way?

The commit message says the check now works "without wrapping", and the
patch is tagged for stable. Would any of these also cover 32-bit kernels:
doing the sum in u64, using check_add_overflow(), or checking each
sectsize[i] against fw->size before adding it?

>  	const char *file;
>  	int code_start;
>  	unsigned int i;
> @@ -1157,10 +1157,11 @@ static int slic_load_firmware(struct slic_device *sdev)
>  	}
>  
>  	/* do another sanity check against firmware size */
> -	if (datalen > fw->size) {
> +	if (datalen > fw->size ||
> +	    fw->size - datalen < 4 * numsects) {

[Severity: Medium]

Could this reject real firmware images that the old check accepted? Before,
any image with fw->size >= datalen passed, meaning the header plus
contiguous section data. Now the image also needs 4 * numsects bytes of
slack after that.

The extra 4 * numsects comes only from the per-section read in the
SLIC_WCS_COMPARE pass, which advances idx:

	for (sect = 0; sect < numsects; sect++) {
		unsigned int ssize = sectsize[sect] >> 3;

		instr = slic_read_dword_from_firmware(fw, &idx);
		base = sectstart[sect];
		...

This driver was ported from drivers/staging/slicoss/slicoss.c (as of
60c140df15db). That version read this word without advancing the index:

	instruction = *(u32 *)(fw->data + index);

The pass that programs the device reads at most datalen + 4 bytes, and its
last read is a look-ahead dword that is never used.

Suppose slicoss/gbdownload.sys or slicoss/oasisdownload.sys in
linux-firmware is exactly datalen bytes long, or has less than
4 * numsects bytes of trailing slack. Then slic_load_firmware() now returns
-EINVAL. slic_init() calls it at probe and fails through dev_err_probe(),
so the card would never get its microcode.

Whether this happens depends on the real sizes of those files, which I have
not checked. The commit message only mentions synthetic test images. Were
the real images checked against the new bound?

Would it be safer to stop the compare pass (and the trailing look-ahead)
from reading past the section data, rather than requiring images to be
padded to fit the current read pattern?

>  		dev_err(&sdev->pdev->dev,
> -			"invalid firmware size %zu (expected >= %u)\n",
> -			fw->size, datalen);
> +			"invalid firmware size %zu (expected >= %zu)\n",
> +			fw->size, datalen + 4 * numsects);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218022405.136461-1-guozh23%40xiaopeng.com
