Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011074;
	b=hIweUj1JOXCI96JPf9RTxQyG+Usmn21GwrnvOVbwsSdVYsINtIWpRxhRBmIqyQ8m+z8B
	 T817J2bbJ3sJsrYMenEMiFWkjsL9t0cU0f86wv4oDiNF5MVT+jt+nGatBhIr9EM/fWieB
	 fy41Q7fRE6JoqcA4M9FO9dxeosLhyVxvzO1wXzTF7HtnK9fz2Cn37JaBCW8KOEwD3jfr/
	 OhtHn2mtKe/j+Nb3JZ2mvW7xJ0n5r4chE31Gj/J8wZOVoJBwFP3mgche2wU9jdtQsONGf
	 r5khmjurFOuYQdDtRA6yHif7ilo1RAP8gQhaBSOUr0N+zoHq10qkrCCg54onwfJcykg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011074;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cd1l10HvgA/7fPK2PHsfNe3SQxioY+HPGDSrd3aH+x4=;
	b=zYf4oqygc2WVgai0wRz/i3NBlpHrK6Q6b2WKSBmfYGBRssHxZW6q0re1poPswKBgndjT
	 dOQDPXCOULXYbEhJSg2amPiag3v++9w6Z9RBVsVZqwdMGiqEE+nzRtMRWXqctJTrL74I3
	 8s2vwbIkxO2Be3v90rCMv2beK5Igb2JiWE0hA+fZlWswAX76DvpbENpkoyYARlp7J6vA0
	 tMXhKOCr4QYOMtI7dlhVhO1/yPnwniNNsiyQE+iftCO/9/1uhHQKfaNh2skTHaJ/fZjIE
	 JqacVF+jKAshBgJaGIalbrp/7dAwiJxTe/TCxSGzeIxK3qetETdTn6KRhPoQmZNkCGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RYGRDW96;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8AE38606A31A;
	Fri, 11 Dec 2026 17:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RYGRDW96
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 480A21476;
	Fri, 11 Dec 2026 09:44:20 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C12043F7B4;
	Fri, 11 Dec 2026 09:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797011063; bh=Wqm6L55hK2rkino26n/Ab1IH1f7slkpk4JLqWN19UMs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=RYGRDW96T2mD9eWNRaW2HPaOS3yJr0YhmDZTxskrbng2wy5cvtOW4bQ/asymDeI3U
	 nl5nas+wTN/pFRwzgc1RLHcAijpU5/jh+x3pfm65OCFEHNfW3M5KZKzFLiqLkSZ/lx
	 b1pL9Tc6WU6hKOdXYtZqr+IMekAtGPHmstamHNkw=
Date: Fri, 11 Dec 2026 17:44:18 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Nilay Vaish <nilayvaish@google.com>
Cc: will@kernel.org, mark.rutland@arm.com, david@kernel.org,
	yang@os.amperecomputing.com, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] arm64: hibernate: save MTE tags for all pages of a
 hugetlb folio
Message-ID: <axw2cp8WM4Pohou_@arm.com>
References: <20261211002150.826553-1-nilayvaish@google.com>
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
In-Reply-To: <20261211002150.826553-1-nilayvaish@google.com>

On Thu, Dec 10, 2026 at 04:21:50PM -0800, Nilay Vaish wrote:
> hugetlb keeps its MTE state in the folio flags only:
> folio_set_hugetlb_mte_tagged() sets PG_mte_tagged on the head page and
> leaves the tail pages alone. swsusp_mte_save_tags() nevertheless lets
> every page of a tagged hugetlb folio fall through to page_mte_tagged(),
> which tests the per-page flag. That is false for every tail page, so
> only the tags of the head page are saved and the tags of the rest of the
> folio are lost across hibernation. page_mte_tagged() also warns when it
> is called on a hugetlb page.
> 
> Decide on folio_test_hugetlb_mte_tagged() alone for hugetlb folios, and
> use page_mte_tagged() only for other pages.
> 
> Tested with QEMU (virt,mte=on) by hibernating to disk and resuming with
> a tagged 2 MiB hugetlb page mapped: before the change the warning fires
> and 511 of the 512 pages come back without their tags; after it all 512
> keep their tags and there is no warning.
> 
> Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nilay Vaish <nilayvaish@google.com>
> ---
> 
> Notes:
>     This patch was written with the help of an AI coding assistant (Gemini).
> 
>  arch/arm64/kernel/hibernate.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/arm64/kernel/hibernate.c b/arch/arm64/kernel/hibernate.c
> index 8c39863d2d63..763ea1497ec1 100644
> --- a/arch/arm64/kernel/hibernate.c
> +++ b/arch/arm64/kernel/hibernate.c
> @@ -286,12 +286,12 @@ static int swsusp_mte_save_tags(void)
>  				continue;
>  			folio = page_folio(page);
>  
> -			if (folio_test_hugetlb(folio) &&
> -			    !folio_test_hugetlb_mte_tagged(folio))
> -				continue;
> -
> -			if (!page_mte_tagged(page))
> +			if (folio_test_hugetlb(folio)) {
> +				if (!folio_test_hugetlb_mte_tagged(folio))
> +					continue;
> +			} else if (!page_mte_tagged(page)) {
>  				continue;
> +			}

Thanks Nilay. The hibernation fix looks right. The bug goes a couple of
years back, so I think we can leave it for 7.5.

Reviewed-by: Catalin Marinas catalin.marinas@arm.com

While at it, could you also have a look at mte_dump_tag_range()? It
seems to have the same problem. It saves the tags for the head page but
skips the tail pages.

There's a similar check on the !write side of
kvm_vm_ioctl_mte_copy_tags(). It gets the tags right for a tagged
hugetlb folio but for an untagged one it falls through to
page_mte_tagged() which warns. That's just a warning in this case, no
tag loss.

Thanks.

-- 
Catalin
