Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798141718;
	b=VlFOnQbmhgTn+sggEYXoEO5YiLi1QFBJtEtnnw5/RwU4q5CZCgGisSb7cTy6lvdWZuGl
	 sNSkhbvqJ5LfgjxmDA8qWlWK/4tuB+iB5qJoj5UPlRZRXLNIwlrJVA23samzqNcKBTFGn
	 w/CrTTnE+q6YCQk18Li+WxhXthWCJt+ZhAq7LimtfLQFI162/CBmFOhB+3JTNhDMeDXme
	 buZl8XadzxjvvIt+En65dzdGRDdUPlFYvsKjQrR+5w1LuNpoO+MBR01L00mmNbCC52oYe
	 g37WHNWQQjQtKVk/KxoqEJckuzUiMUsoozylMJBJuhFh4CWs3QvrpcCx0H8dGvH3/Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798141718;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=hPaYjIQSPfAqeKN0awkp4h4xV6zHQl+0IWdQejhS60A=;
	b=uu0YxYe/18nkp/nFDTgqSJcpk/fn+u7ysshcr4DcGKv2IwiY33beRUDSbEvzo+jXEVEf
	 e/CCjjf1IwORhj+wznGXjzPLHSIGYA1pWOutmMdI9YFLCamdkffo8hTsQ4OhObD40XoP6
	 qy8KNcqzK2wayDjTAHnsq79/bT6wHPBwWn+LBtYlBID/GYpeomfZlaMz/zqOhSbbBVbb9
	 5altkDsMjGmBhR8z32ZfpZTY7F8tRSEHXjVtDWxJor7CQpzbeLYfkYfH1h7nDEV0juK43
	 Ef5oamH4x5oqm9S5lo995k/DZhPt2QHRSqDz4prD2uGdN1/EO29ofQO0JlkaQZLt0ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=ed+CEikN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
Received: from sender5-pp-e109.zoho.com (sender5-pp-e109.zoho.com [165.173.182.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD677606A320;
	Thu, 24 Dec 2026 19:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD677606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=ed+CEikN
ARC-Seal: i=1; a=rsa-sha256; t=1798141694; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=YpMkUUibNr13HtjjB6rTFcY+vue/Qxc1eVka5cXFr75zUBv3RlTwD+qNBAu+6DTyJjeKlrfhYxdOGndiCazBorfXo/7XqBTPHkUVhPQwF/0mR/Hn1z2RonJ0R7TJix5mr+Vj2de0J3JfdrX6PWBwvgMlQNodhZ+NCeaiV8XyrXI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798141694; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=hPaYjIQSPfAqeKN0awkp4h4xV6zHQl+0IWdQejhS60A=; 
	b=jtv2feCbeKQyLglGe0zSFXZwNLUzvjMGkr+Ndg63O1rKtDJ9QNdpd04ecgTtXzdZBSxQteco2gcJpIfXLVeCt6iXr77X0e4PLGAbs0yRqwcQghw9kat6j5ZyErxlGfa+ROSRRlfHaagwe6zKPLPSNXjvvXeppyWThjeH69dk7tg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=ed+CEikNygZ5/1Lhq/yZia3X1d55Xs43lL0vujKzhjlHW6T/x1jdWpSiQVLEyqY0zd+kDXUeuQQ4PfeODjlVCaFt1N3Eafpl+2B3wBWZRHUoO9IL1Ef+qhslzqH3iyfQdcI0SLnnqD9r9OEkjEJYD24a8HK2NEB2FY2Y+ylEp/A=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=hPaYjIQSPfAqeKN0awkp4h4xV6zHQl+0IWdQejhS60A=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798141692644692.9053774229825;
	Thu, 24 Dec 2026 11:48:12 -0800 (PST)
Date: Thu, 24 Dec 2026 11:48:10 -0800
From: Brian Mak <brian@bmak.me>
To: Jingyi Sun <1045704958@qq.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	David Hildenbrand <david@kernel.org>, Pavee Zheng <pavee.zheng@gmail.com>, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH RESEND] riscv: mm: make pud_leaf() only care about the
 leaf bits
Message-ID: <ay10-UVMJblwp4hf@bmak.me>
References: <tencent_7367D11A5AF64E6FDC8F74BD2A6884C6E009@qq.com>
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
In-Reply-To: <tencent_7367D11A5AF64E6FDC8F74BD2A6884C6E009@qq.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.138.61
X-ZohoMailClient: External

On Thu, Dec 10, 2026 at 07:23:39PM +0800, Jingyi Sun wrote:
> Since commit c3cc2a4a3a23 ("riscv: Add support for PUD THP"), riscv can
> map huge PUDs, e.g. 1G pfnmaps of VFIO BARs. mprotect(PROT_NONE) on such
> a mapping goes through change_huge_pud(), which writes back
> pud_modify(pud, PAGE_NONE). PAGE_NONE does not have _PAGE_PRESENT, and
> pud_leaf() requires pud_present(), so afterwards pud_leaf() and
> pud_trans_huge() return false for an entry that still maps 1G.
> 
> Core mm then treats the leaf entry as a pointer to a PMD table:
> 
> - munmap(): zap_pud_range() skips zap_huge_pud(), and
>   pud_none_or_clear_bad() reports "bad pud 00000001000001e2." and clears
>   the entry.
> 
> - mprotect() back to PROT_READ|PROT_WRITE: change_pud_range() calls
>   change_pmd_range(), which uses the physical address of the 1G mapping
>   as a PMD table. For a BAR that address is not in the linear map, so
>   the kernel takes a paging fault at 0xff60000380000000 (the linear map
>   alias of the BAR) and oopses:
> 
>     epc : change_protection+0x498/0xf74
>      ra : change_protection+0x2e4/0xf74
>     [<ffffffff80263f4e>] change_protection+0x498/0xf74
>     [<ffffffff80264c18>] mprotect_fixup+0x1ee/0x32c
>     [<ffffffff80264f96>] __riscv_sys_mprotect+0x240/0x344
> 
> pmd_present() already treats _PAGE_PROT_NONE as present, so PMD-sized
> mappings are fine. x86 had the same problem with PUDs and fixed it in
> commit 144bb0aee33a ("mm/x86: make pud_leaf() only care about PSE bit"):
> PROT_NONE entries must still be reported as leaves. Do the same for
> riscv and only check _PAGE_LEAF in pud_leaf(). pud_present() is left
> alone, so pud_access_permitted() and GUP-fast still reject PROT_NONE
> PUDs.
> 
> Reproduced in QEMU (riscv64 virt, Sv57) on v7.3-rc2 and on mainline as
> of 2026-11-19 (v7.4-rc3+), with an ivshmem-plain device (2G BAR) bound
> to vfio-pci in no-IOMMU mode. The reproducer mmaps the first 1G of BAR2
> at a 1G-aligned address and touches it; vfio-pci dynamic debug shows
> vfio_pci_mmap_huge_fault() with order 18 returning VM_FAULT_NOPAGE.
> Then:
> 
> - mprotect(PROT_NONE) + munmap(): "bad pud" in 3/3 runs, 0/3 with this
>   patch;
> - mprotect(PROT_NONE) + mprotect(PROT_READ|PROT_WRITE) + access: oops in
>   3/3 runs, 0/3 with this patch (the data is read back and written
>   normally);
> - mprotect(PROT_READ) + munmap(): no "bad pud" (control).
> 
> x86_64 with the same reproducer shows neither problem.
> 
> The issue was found with a research static analyzer for
> cross-architecture inconsistencies and confirmed with the QEMU
> reproducer described above.
> 
> Fixes: c3cc2a4a3a23 ("riscv: Add support for PUD THP")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

Seems Pavee Zheng has a series that would also fix this a bit more
broadly:

https://lore.kernel.org/all/20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com/

Thanks,
Brian
