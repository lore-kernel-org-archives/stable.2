Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708922;
	b=tpWILeGQx+GDTQ2Rw/DmhP32vC9/7Ck01AaJ5jSW3nzmX2agP87OPRjF4V599Xxh+Y0o
	 ABtjaL2Ak5rkU1/n3F+ixThGUcrxMz8Pbo96DDzZlvVeoHmoooDzg1PBVRhktqw5sVTR2
	 YKdKPndxBgIRMGDk3fuC1er2CqSlwZefPn7d/hzkdOZ3RKj5tYoBpagFR2xyEFYEiuOn6
	 Ed9BTVHq/xYXDJhWoelfMz1tt8BeLGpl+1P4XXKvAWU9CJsqaa+syfIqzNOzfyaPAZJzx
	 eIMG8T0gNNPU0RDqV3UNIy/u/KG0TFoLumSq8/tkg7wKQmRynAP+xuUAPLQcDPk+xmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708922;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NMm7Su5CApfRWJW+ZrnnXHpRJxkcXx+G03yMbVDrXto=;
	b=Cw3j38m42GOsypaU1u/RgC1AAbyLcWbtFfyBPQyEjMFdqjguvSCj8qamDEB7G3wKMCkQ
	 xfzxNC4MDU6gt6jWQWctRzYngr3jNRbCLYWkEtjfw5oIycqG1q2wAzDnrwTBhLNIRu4To
	 lRkfqZDmW4+t3MjjmR8O/7CgOuDUmD/3BX0XSK6lVmBWkbCJfw1ndDLG/iiiEhaMJbM5g
	 vm4sAk22uoYdWDgZ8LyRgbKOO8du26EwyyFXzVJQmgbSjFZV0875g5PPmT1WMh0W8pRw0
	 j3E/zs6pNmiIoobm/vfUTQpKDVx0PDYxbIQBg0uAoar7iGAsthadhWeMUk2W330kBoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IbR443Uk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4187606A31F;
	Thu, 31 Dec 2026 09:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IbR443Uk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE03A1F000DA;
	Thu, 31 Dec 2026 09:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798708921;
	bh=NMm7Su5CApfRWJW+ZrnnXHpRJxkcXx+G03yMbVDrXto=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IbR443UkIPgp1qAbcStc7Pjp4Ni4R0q627nUxtfupb2SZIFq67sFYAmqVBxirIW1F
	 a1TeT/HtTTzwzZM5UHBAXYa/LMWDRGzWVB120i5ztxyYPfAfocr02BMNeFiR1D8SN0
	 44jBYoCbLvDGYi9kNSHLSY1N1FsvQ9xvHwUsXhsw=
Date: Thu, 31 Dec 2026 10:12:22 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: James Sawyer <jamessawyer@outlook.com>
Cc: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Haofeng Li <lihaofeng@kylinos.cn>,
	Orkun Emin =?utf-8?B?U2FyxLE=?= <sariorkunemin@gmail.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: Please backport 44969e9a46ff (usb: dwc2: truncate PIO RX FIFO
 reads)
Message-ID: <2026123108-aim-chef-0334@gregkh>
References: <DU4P194MB29716C3EB2234B6C052323B4A72FA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DU4P194MB29716C3EB2234B6C052323B4A72FA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>

On Thu, Dec 31, 2026 at 09:05:26AM +0000, James Sawyer wrote:
> Hi,
> 
> Please add this commit to 6.1.y, 6.6.y, 6.12.y, 6.18.y and 7.3.y:
> 
>   44969e9a46ff ("usb: dwc2: truncate PIO RX FIFO reads to the request's
>   remaining space")
> 
> It fixes a heap buffer overflow in gadget mode without DMA: a USB host
> that sends more data than the queued request has room for writes past the
> end of the request buffer. The commit has neither a Fixes nor a stable
> tag, so it is only in 7.4.
> 
> It applies to all of these branches without changes. I ran
> dwc2_hsotg_rx_data() from 7.3.y and v7.4 in user space with
> AddressSanitizer, with a 1-byte request and a 64-byte packet: 7.3.y
> overflows, v7.4 doesn't. I have no hardware to test it on.
> 
> The commit reads one FIFO word too many when the space left isn't a
> multiple of 4. Orkun's fix for that is acked by Thinh but not merged yet,
> so please take it as well once it is:
> 
>   https://lore.kernel.org/r/20261208-dwc2-rx-drain-v1-1-8ad7a9051cd6@gmail.com

Why isn't this commit also tagged for stable inclusion?

thanks,

greg k-h
