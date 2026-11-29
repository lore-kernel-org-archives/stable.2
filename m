Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985609;
	b=nTZK0lwlcAMizpqNkbUqoKe/ie6k2uCv9pXMg44fNP7jO39BqHTWojNGRdpEaxdukopy
	 rhD194DgEeEvbHxFUlMSismyw7842X3f+50M0nwAR2DYiPp71AfmhXsYXhLyB7mN/MgTD
	 /QHgtYzyH9k6CXfSZ0dlVgZd4GgB1dE8jXKF8Jw4RdN4TJw4bDzLAGhz1FVTQz+2xRd7T
	 ZIeH1ATWZW0EVciDBm/rI3zlc0CsotspBpaxfSqM5p0renPv63z45xSIX2Z1FU9vYMhi4
	 PZA/cswZu2Sa1mglUadl6I6gurbvjjcQENwg/Mle7IAq01iXELirCBuSaHJRfq1GFbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985609;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=kuA9wt/N9ITd+Ga3XuqIm/kGUzQmamJe3xjl9hwpnqo=;
	b=PFAD+Ub2viBZEUyHgSXLGZxfxP2Hq9P+qGmr7PvWbeL4Lw6tu9Vm7FsAjDpor9FmwCC9
	 yFDnY8Fl8IjFCVi/hQHfEex06NC0lz061oZJkTmnB/lYUQh8uRpqfeR0iehXUffnpIiXl
	 VDMcCZlDI3tBzdNGm8fkEo1IG8lbMriF5vLFjMyqcT/6UuM+wNHBwOLyzMy0iSk8gCamS
	 Tzsh4Xjbs+lQhAxF3hZCapNEbtNrA97iSbGG/fRFZTb7UvyDx1L9NOb7/HrjDfrHj24e+
	 bbjaZWyHzGpoHAfqR7l32aVevHHcv5vHs/h1hafTsKLDGemDG6J+HUBDrca7/6nouGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Da8jekKX;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD68B606A329
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 20:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD68B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Da8jekKX
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-38190551625so18526916eec.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 12:53:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795985608; x=1796590408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kuA9wt/N9ITd+Ga3XuqIm/kGUzQmamJe3xjl9hwpnqo=;
        b=EK5cvZddxIojpITgOJ44Ed2KbxZlLeQHE2sSJpA9khF3azoLesnjr4wT9uE9bQvbsx
         1vVugJDdSLolSdagz1FcbolmqAEdT8Tojo5tnyHtfRzD2WpSEPd65tkQP/QRISwOn4IA
         tgoU8x18BcC+9CP0f1IuyiA+QbDSiMRFDmRo8mWtkjeGJK/k7Mw/s/YA/JAhdqh/Zfx0
         7oS4jC7OMaNXx6oqqZmRsFhuJ/cM/uq6TXarvZRfRqadL7ZSBmmKBOZ277Ezy2P6COwm
         xEEQx3gQmyulhSj6mVy0ekioc4cwZEot5PgHfx65AwOGBiA6+nv+yHPnNXfMEmziNxwf
         Rvaw==
X-Forwarded-Encrypted: i=1; AL+hErFSsGg7fKTI/IlydCa6aHsz2bhCAsa/iFAsQ77GPV9BbD7SKuwWF1M7Lz99fjMEuWf3LJ7nRPQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2Cl3oBuS7Ogzznuf3CXtz/pNPWQtZqO4ehLgplkChm4EVcX7I
	N4LTZyT+1UrRe351sxtT/e2E1NiHdZmhM6HO/kyL0urLSAnT4sWXggBYpA50b9f9eLvlU+9iMDQ
	4XtWX6tvBo/RjgkoB+fRyAhsGjoF7bK32KHtP0W4yosE9gAlwEtv4Lw6D5925lvYFPs39my+SWw
	7SuWVwddScyCWpuru0OmLN7SpVnSH0GRI0j8TvRMVJf35g9bpbBVwpcFbwqz7MFpDxpxhiW9WVE
	WHF9g7Tqurqa8SqTQ==
X-Gm-Gg: AZFdTZdV4kKDsSi59INZ8mixkQ3E7jLgiAVVldG/t2WE+JbwNLAjHLJJwgqea5/z89h
	CGJSIIwmK8wBv7wto8ezAd0u2kfL/J3pGCtL9BhMd6t8ncVWYKM3WcV2zcXexLMYtxDyhMqkQtc
	l9kG+9QXEmPiIZHf+xnhUk1JgR3seN1AOsbOoRHAAmfZ77ol+BHMarkn8YhhBzmabogMBji2WUK
	LVXNx2h49QfxCrAovIO2FgXvEXzjaX2+3vHZnnU0JCipThCPHNSR57RR5JigIHbbHh3wMY4GIqB
	BNAHksP1T0tkhoDXkzKBciVY0ndr5y0hr8ShxN63UzdJJvdL4mN+XIXZ5ZUAhgLlY7obDdBvkbr
	Qu9kWKFhoKHQCRY/QB3Zt0axTITnko2OOxToqk7G9IDKikVJKz7D/HuJKXEXBKZFkr9zxsAkmNH
	faWmj6aUHcCyLXps6q8/rp5jQMkTr+ZdgA0NgkwP9gAw==
X-Received: by 2002:a05:693c:6010:b0:385:2057:eb95 with SMTP id 5a478bee46e88-3857073f2a3mr39918864eec.31.1795985607544;
        Sun, 29 Nov 2026 12:53:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385667dece8sm4825994eec.7.2026.11.29.12.53.27
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:53:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso9774923eec.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 12:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795985605; x=1796590405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kuA9wt/N9ITd+Ga3XuqIm/kGUzQmamJe3xjl9hwpnqo=;
        b=Da8jekKXA8VWhuK4lxz/5xGeIt0zTzJYEmeVWpQ7j9QTAf+Yjacz4wck4h6/a9DNpC
         qip7/noxlH6/Hf5T7NIigSMcpwoW3nCn1V+HLB1fb0hcKSbD7m+jsrckx1RGgVA9yUkc
         Q/on3Sy9KrzURDGguMrIsc1ZyU7yXtcI2PIG0=
X-Forwarded-Encrypted: i=1; AL+hErFfTyMeEkfN/J+x96FgMUP752OCDIsbZqvabiWw+Xnclh8o59pJH5wf2/dYsgflsg1rf5Yri70=@vger.kernel.org
X-Received: by 2002:a05:693c:8209:b0:383:e7af:c28d with SMTP id 5a478bee46e88-3856f14d5b2mr30372345eec.9.1795985605318;
        Sun, 29 Nov 2026 12:53:25 -0800 (PST)
X-Received: by 2002:a05:693c:8209:b0:383:e7af:c28d with SMTP id 5a478bee46e88-3856f14d5b2mr30372321eec.9.1795985604636;
        Sun, 29 Nov 2026 12:53:24 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm104191786eec.21.2026.11.29.12.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 12:53:24 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Tristan Madani <tristmd@gmail.com>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Franky Lin <frankyl@broadcom.com>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH wireless v3] wifi: brcmfmac: zero-pad SDIO write buffer to 4-byte boundary
Date: Sun, 29 Nov 2026 21:53:18 +0100
Message-ID: <20261129205318.811743-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126212416.1397643-1-tristmd@gmail.com>
References: <20261126212416.1397643-1-tristmd@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Thu, 26 Nov 2026 21:24:16 +0000, Tristan Madani <tristmd@gmail.com> wrote:
> brcmf_sdiod_skbuff_write() rounds skb->len up to the next 4-byte
> boundary and passes the larger size to sdio_memcpy_toio().  The 1-3
> padding bytes beyond skb->data + skb->len are sent to the wireless
> device uninitialized.

[...]

> Fixes: 78b3f1c5be8f ("brcmfmac: replace brcmf_sdioh_request_buffer with brcmf_sdio_buffrw")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
> ---

[...]

>  .../net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)

The original patch was already applied to wireless/main as
f935e48bd9a6 ("wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary").
That actually was my mistake. I acked it, but left it in my todo list.
So I had a second look at it. As a consequence this patch no longer
applies. Please send a new incremental fix on top of current wireless/main
and use f935e48bd9a6 in the Fixes tag.

The version history is also off: the original unversioned posting was v1
and I could not find a v2. Since this is now a fix for f935e48bd9a6,
I suggest sending it as a new unversioned patch with a subject such as
"wifi: brcmfmac: ensure tailroom before zero-padding SDIO writes".

[...]

> @@ -317,12 +317,23 @@ static int brcmf_sdiod_skbuff_write(struct brcmf_sdio_dev *sdiodev,
>  				    struct sk_buff *skb)
>  {
>  	unsigned int req_sz;
> +	unsigned int pad;
>  	int err;
>  
>  	/* Single skb use the standard mmc interface */
>  	req_sz = skb->len + 3;
>  	req_sz &= (uint)~3;
>  
> +	pad = req_sz - skb->len;
> +	if (pad > 0) {
> +		if (skb_tailroom(skb) < pad) {
> +			err = pskb_expand_head(skb, 0, pad, GFP_ATOMIC);
> +			if (err)
> +				return err;
> +		}
> +		memset(skb->data + skb->len, 0, pad);
> +	}
> +
>  	err = sdio_memcpy_toio(func, addr, ((u8 *)(skb->data)), req_sz);

The tailroom handling itself looks correct, but GFP_ATOMIC is not needed
here. This function is always called in thread context, so please use
GFP_KERNEL.

Has this patch with pskb_expand_head() in place been tested or do you not
have a device for testing with this driver.

Regards,
Arend
