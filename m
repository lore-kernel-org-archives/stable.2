Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834240;
	b=ER25XxJd+wtaBcPHbyaG4Oftz2bqUUb5952tKWMA/WjwoLjztW63uFmz+jtvrk66S0hm
	 7Ex4qLI4/1P6QvvMDyE/WsGP31rV74k8gu+kHvrbnnPQPaWd0Rj0wt7Se+7koRw30Gz/M
	 4uSZDKFLTGD/M8xfoDISx06mXR0teSR1f6xRIOfcWPTV7D9YpefhQ0rPDvCD/X0yVG/JW
	 DxqcFJGpwvEP6qlcbhX8WYnfJe3uz/vPGEP7A4jjcZ+qLb23IsHBIoeGmfiAjznfs0puw
	 BlCOEedgUV4e7SAew47g+4GkcSj2plWaQGjaJ4jWKbmmjNQAIq9loay9ljOYXg5VBJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qvvzN79+j3BPJuFRxFER2Qb+/P3CMO4+vr0UNllBnbI=;
	b=TzmcDpITWChTuet8V26AwLioXwQ1KAMXwecTINEetzqOSlzi/XDjliaLufA+UBkZpe0Q
	 8+726eW95wXeefBFqgFldG/rdV/KJ6yB8YNWNcai1Y5dLfZFia9IdIglusUhpT8/mtY/O
	 4aDNeL0ymTiv4qnSob6lhjx3vC4oaCsckGWsJJ+it7YT7JNsndXCN32P5MS8k9S0N/kO6
	 XW2is77th50kLEln+Y4O/+IYFXUB9kCdRz7vtnonERS6/O2zRwcGOxavAjSVsPbh+PWoJ
	 HX31pUMWyuQlopUwYHUCQmCfhD+LI9hZXgPq6EZf/wezza60i7lRjJVIDU9jtfzuoBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DhXI0HFo;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7E4606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 16:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7E4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DhXI0HFo
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc751eddf25so739841a12.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 08:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796834239; x=1797439039; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qvvzN79+j3BPJuFRxFER2Qb+/P3CMO4+vr0UNllBnbI=;
        b=DhXI0HFooMrAKT2kGZuRI8JBd1dp+sAa27ZFe/1u8ubiT5b6U60mDMow+reVJv2vEd
         /6C4rol6DxucepLfyD9sHqAfONsQongR1SRjljuetx2CTteQcVWf8maNcp7Pp0VkKJZk
         tnloqDJlhHNL8tiWRIWKS1g7GETXqknIr0VvaYT7hXawKyRJt7L82sqexusJaUCdlRIV
         vU3tkitkxtiaglCfLwIIpjBlmBqSzqbAsQJY2b/zSK1yYgyYxzjuO3rIjNwrATDZj6Ne
         EVBfusoA7f0eOb2crlLn/Q1i0pq/WWBua3Hzhz6aurK2JtKBnThP9uWLktxdKVh/2IvK
         cgCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834239; x=1797439039;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qvvzN79+j3BPJuFRxFER2Qb+/P3CMO4+vr0UNllBnbI=;
        b=Sq8zvdDk/JH/IMfGZFW4IWDgjsoqJcr598hLqrCAsv3msb/uB+sbdaEhPuUTiR66s7
         GzHVjmclY6BqKcrw4gE+ybVdjUchPnouG3ss50D8TvL+tM9AM45n0msGbKCc6BoirNp/
         gDrS3cUTSM9H5EKYk81Pb/dZYZ682iPnCagkRFCrY/4CS32xo0kgh8Sew7Cm6mvxKprG
         7tPdo94mWg2+wy24yHrr5lxRdy5CMHJfv7tQJrg36i3u3fU/zD2wRD/l2ZgnLUMIsOVa
         1EEUj2djWtOXMUVbQAQ3Fklg513FhZiHlbJyl+czzn6nt6BKTaclp9tkQlua7iD96XJ/
         jk+Q==
X-Forwarded-Encrypted: i=1; AL+hErFjKqUJatu4zv8AVFdWF71XMLKD9OQfIqx/WGoXOGvD6bsQalCxBeoey1bs9+sCKl6tVYWHJkE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uFiXHBtfrtB+cNx+bqoCm/1bbocpoxJiulAvBqarNsE1KflfV
	YFvMiIBnDq5ZxFKmbhPh4GC6fazp92H4i8kab9AUNsncnC5zdxUQet1LLuQrRqB9wRg=
X-Gm-Gg: AZFdTZdH1tnKtLSrYZuHf9EJ+32QaWGxfr9vBcqE0wHdnbBTw4QcKqZ1mFzW1N4Ya2J
	kRtCmBxwzWuvzVSDiJ0iGtFgYoQeWWH/so+dBbnLgPRj0sPO+9bsGk1jZ8boxEionxzsEbgctFN
	b2aLO2xJ9TRTTHL83OqBpF0DAqEKyA7xEqWhra1QT+YiRLeq+23H7o+C55VFXpTYUKyErjCZZO+
	iihOyablYxPNrZY8adNrCB+SGm0cLHEC4/E0WtwqsbDp7/VdCO/yFMQ98WOU+sGpVeEjgwcbckJ
	aXqvgxlgrzTHLslkQuQAp6pI7O8Lb1yAEABQLk1sZTJA6y33ZoiDgqQPiJp+kpG9pR4gNg7cjQI
	bOxc8Gh/nKTAu0sEfcvpDza8lJJwznHB/Kx3LJ/U8oYan0M6x6KOuJ3lJGQ5NSqxmuuwlewBOKZ
	eXbnnbWxwTFpCrO4xCqxz7zCM+TgIihxxH1V4O+fneVYGmyQlvjLhQGYpnGMEG+GkQPLSmwF/U3
	M1xkBcXmevpRC+JNSmuBalEJUL+fd1OXLQXLXVFpJrZs8xYzcJGK5qjL6C2sf5AvSPuzPrDCETp
	icVXTsLL/AK1il+tPc17Y7EUyvAL5BtkwckYtwg9T1ICrq6AtDxS
X-Received: by 2002:a05:6a21:9102:b0:414:254c:866a with SMTP id adf61e73a8af0-41c5c9a0a26mr3353809637.73.1796834238577;
        Wed, 09 Dec 2026 08:37:18 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b96sm1812035a12.13.2026.12.09.08.37.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:37:18 -0800 (PST)
Date: Wed, 9 Dec 2026 10:37:15 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: weidongw@illinois.edu
Cc: Bjorn Andersson <andersson@kernel.org>,
	linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Zijie Zhao <zijie4@illinois.edu>
Subject: Re: [PATCH] remoteproc: elf_loader: Bound the program header table
Message-ID: <axmDuw7WeryMh4CA@p14s>
References: <20261111-c3-n021-v1-1-17c9151d0245@illinois.edu>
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
In-Reply-To: <20261111-c3-n021-v1-1-17c9151d0245@illinois.edu>

On Wed, Nov 11, 2026 at 11:30:25PM -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> rproc_elf_sanity_check() checks that e_phoff lies inside the image, but
> not that the e_phnum program headers after it do.
> rproc_elf_load_segments() then walks all of them, so an image that
> declares more program headers than it contains is read past the end of
> the firmware buffer. Both fields come from the image.
> 
> Commit b32177ead5f8 ("remoteproc: elf_loader: Bound the section header
> table") added the same bound for section headers. Do the same for the
> program header table.
> 
> Found by an AI code review agent (an LLM-based bug-finding tool
> developed by Zijie Zhao and the submitter) and confirmed on an
> unmodified kernel, without error injection, on x86_64 under QEMU with
> KASAN, using an out-of-tree test module that registers a remote
> processor with the stock ELF helpers (rproc_elf_sanity_check,
> rproc_elf_load_segments, rproc_elf_get_boot_addr) and a da_to_va backed
> by a kernel buffer. Booting it with a 120-byte ELF64 image whose header
> claims 64 program headers at e_phoff 64 gives
> 
>   BUG: KASAN: vmalloc-out-of-bounds in rproc_elf_load_segments+0x4e5/0x6a0
>   Read of size 4 at addr ffffc90000035078 by task run/72
> 
> i.e. the first byte past the image, in the buffer allocated by
> kernel_read_file(). The same image with e_phnum 1 boots cleanly.
> 
> With this patch the oversized image is rejected with "Program headers
> are out of bounds", and the e_phnum 1 image still boots.
> 
> The reproducer, fix and changelog were drafted with AI assistance
> (Claude), then reviewed and tested by the submitter.
> 
> Fixes: 400e64df6b23 ("remoteproc: add framework for controlling remote processors")
> Cc: stable@vger.kernel.org
> Cc: Zijie Zhao <zijie4@illinois.edu>
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> Tested on v7.4-rc1 (05441d697f7f), x86_64, KASAN, QEMU/KVM, with an
> out-of-tree test module that registers a remote processor using the
> stock ELF helpers and a da_to_va backed by a kernel buffer. Firmware
> is a 120-byte ELF64 image, program headers at e_phoff 64:
> 
>                e_phnum 64                      e_phnum 1 (control)
>   unpatched    KASAN vmalloc-out-of-bounds     boots
>                read in rproc_elf_load_segments,
>                first byte past the image
>   patched      "Program headers are out of     boots
>                bounds", -EINVAL
> 
> No KASAN/UBSAN reports on the patched kernel. The code is unchanged in
> mainline, linux-next (next-20261111) and rproc-next.
> 
> The reproducer is not attached (AI-found issue, see security-bugs.rst)
> and can be shared on request.
> ---
>  drivers/remoteproc/remoteproc_elf_loader.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
>

Applied.

Thanks,
Mathieu
 
> diff --git a/drivers/remoteproc/remoteproc_elf_loader.c b/drivers/remoteproc/remoteproc_elf_loader.c
> index da3cddbe7..54e1fd4bd 100644
> --- a/drivers/remoteproc/remoteproc_elf_loader.c
> +++ b/drivers/remoteproc/remoteproc_elf_loader.c
> @@ -46,7 +46,7 @@ int rproc_elf_sanity_check(struct rproc *rproc, const struct firmware *fw)
>  	struct elf32_hdr *ehdr;
>  	u32 elf_shdr_get_size;
>  	u64 phoff, shoff;
> -	size_t shend;
> +	size_t shend, phend;
>  	char class;
>  	u16 phnum, shnum, shstrndx;
>  
> @@ -126,6 +126,13 @@ int rproc_elf_sanity_check(struct rproc *rproc, const struct firmware *fw)
>  		return -EINVAL;
>  	}
>  
> +	/* rproc_elf_load_segments() walks all e_phnum program headers */
> +	phend = size_add(size_mul(elf_size_of_phdr(class), phnum), phoff);
> +	if (phend > fw->size) {
> +		dev_err(dev, "Program headers are out of bounds\n");
> +		return -EINVAL;
> +	}
> +
>  	dev_dbg(dev, "Firmware is an elf%d file\n",
>  		class == ELFCLASS32 ? 32 : 64);
>  
> 
> ---
> base-commit: 05441d697f7f9a927264f4058cbbc6a03dfcac9d
> change-id: 20261111-c3-n021-7607944e28a6
> 
> Best regards,
> --  
> Weidong Wang <weidongw@illinois.edu>
> 
> 
