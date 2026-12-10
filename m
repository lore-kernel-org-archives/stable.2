Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893725;
	b=P3w8f+rtkO0Qinb2mmjnvj0yLUpjQQOFrrpbb8iFXcKU/D03MIiysUPwBmsJwQE6rteu
	 LskCFlg5W84gSdsHlyBCeHSEVOw4rm3aIay2IczKCulvNcSahN101l0NsPi1s67EodAiy
	 vHmfKtZyu60pHf5G/Zu9eEFCF++lRaoryYqEGQUGS2NlgEbeRO79HaWnUoz4fKoYrjh8A
	 3fY3zpYrveZNkY8+uhRRgejxBbwSGl5r4CkTsRDGV4f4lKY5ow6SgeVTkpfvO3oSNcdcT
	 J3T3/s9ZzJffVafzLIL32Py8gAaZHaIlqRL8fDU72PoWCBwDn8d2+ehtb3GjcGhawYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893725;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fJOvM6IplINRT8aIaKqBgax47Nmmt1V6Jry0s1fNItM=;
	b=v/zmQ/gEKkS3x9wz7vn9vaAOteOIY6J4kd7gjLgisYyb22ynVzM3WxGiyG7oBcjJ6OtA
	 uAmkxIh0LrZiuy6ZtoapUJCp8RzmhIonAkq8Os4jlLyMIdorevu2rcy9h0nDdpwORiaKw
	 BMX0zNa1DscdyEKoLdDzuMtRaYBNIEoawAPM8Iy+2lpE4kwvKk5Ue7TpRARplkckK7/5F
	 ZCjdwbA3wTlP0nyoJrIe8+O3LAFAtpI9QBA3Cec7bJB7EaepUZFh2jx7ZUk+C7CKDW0N2
	 LBeVGOmqwpIzC9Zhy5oHcQlpFIrr+abNphnVplu2LF7A8RnY+bh93t8mrWKxttvCc2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b="lP3Fz/ky";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PTLfIp2G;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8085606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8085606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=lP3Fz/ky;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PTLfIp2G
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E4DC27A034F
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:08:43 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-12.internal (MEProxy); Thu, 10 Dec 2026 04:08:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796893723; x=1796980123; bh=fJOvM6IplI
	NRT8aIaKqBgax47Nmmt1V6Jry0s1fNItM=; b=lP3Fz/kyluElTTHq+1+BQ6N11G
	YG62h+h458HaizY0mMCPFxa0rxnBi8THvvaJ6d6YhufSPMJ8aW2Kb6LKQ7Kkd9Qc
	1d7XGyHLpne9nU9nvhqqMlArTF/c6Ljct3ahOkLkOzSwGNkgUTXmRm1sEN2iKvzq
	SUR7DIe4wzgjerIm77rGC4tG9o1PWDKfQAKOAhLc8Xef2vpqNLmdtaSFYVORRh4U
	nff2D7pe9cLve11QrMDS2WxmkAqrAgf/SIURbaHJ+3dpuTZE4dCfkgkIemS2qdlP
	aoZrdhb4LlMUbTar+GP1fifryclk/79nmAHHuENci4XMvESb9+PLu2/zVN2g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796893723; x=1796980123; bh=fJOvM6IplINRT8aIaKqBgax47Nmmt1V6Jry
	0s1fNItM=; b=PTLfIp2Gr1uBqbzaupWsSemzNAAunbv/gLVGolGDYxC/PFhp7T2
	O71x3p8IvNlcX3WISzu0301xo7n8VD3dgUbCGyZkE6ol4NK+No1Q6AVsFCgSviWg
	3p3QgGXLrf3bZ++KpdYaMxB3Elib+i1D6wwDM0lBkOJhhQnOK19WZgBbv0eQJ6N+
	rmJZqfA8WoGYiRG/7mcXBN6PN3VbZ9V60/w2XydxCtsEUf38aBKrvJj5kVhQoxB/
	H+ehiNc65J3BUJFuc+jQl0UkcZJHShVAGArf4IKlErtah/c1123KG0G55Z1n3XNz
	2DFAQu8zEL8VjwUYg7lHza/8+NHCanugEAQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796893723; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:POzQPpg94e/kX87BSvXvuR6+SCVjIiqIIuWGpb96NwUVDWi
	r7Gteb9rvJGTalR5cKjIE/E2m/n6ep9zgku5QtG3K42VgQ/c5ShYNiZ+391mKZat
	AHYPOP04/11Pj99wlXsXgmJe3djv2ohtLKh3s6UNdPK/caO9ONOmbBd03bJPLSim
	mO2i6xQRIKAGrH2aaoODUxJ44GsbkCkYebcXOd1KJ0lv2tZR8+1nt0mDz+Irb4PF
	8g//owosh+JJH77j2v49xHYTEmgH7Svh5rK8JanJmm89tR+nMBjqQ7n2bp3JG4/w
	I/SCZZhbN9B2jGOHj3FtKZ2U+/++ycqUKhe9vRA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:MHj9Ol6Elyv8yjzAUC/oAwZ6nvxbxMN6eKGxD0CKObk=:LgUhO7MBooRUwPeN52wg+/0kR6smei1YSr6bgwqBlFg=;
X-ME-Sender: <xms:G2waaxmsko7gIsEBrP8h6eM6bR9txafb9-_khaZ0sd70e0ey2tv_Kw>
    <xme:G2waa_69kgCCTjG_OyD2USsrxbPp50ND8OhSHEl-bA8LyAoLaNlxfRVcwbA_xEZuQ
    sRu7TnoG-uNryEFGfTU_7H5bdRvy3r8VXAx01kVHuwnI-KcyyTP>
X-ME-Received: <xmr:G2waayTxctsRTy2urgh-JezxKAyq_zkZ6_fDMnyx45lKn9GZJZ4KDqq2f0vt0KTgd-115YsiqbmNYF2RE-gLFX_d>
X-ME-Proxy-Cause: dmFkZTGzhL+zRU9w6+QtKkHyXpvTgAzIm/X9xQmQEt1xC/VVX4r82YwGICbh5nLze//raO
    Jv2UF7Qd+UcVElOrgDJTFh4KXocgAu8qGeBoovGHOdSFGqugr4Gc3N5F6f1cfGCylsjnPA
    3bZEeHrmrT4+JFOYr/Jx/lsTENfTRzwyGxkTjL9D09vo9w4Hpcw/OwtoVGLMMOmRFuhclR
    HSSir9JhKJewm4UT7VMh38deCGMIgBlWcQK3JIhbdoL3d1zB7kq8sqfhDUJ3jrDzvevKdr
    gDmbNFyo+jXpmSHxgj6+InrvLY2m/U1BmTzjmJMKr8iWkShzzgTlnuFmIU64FFWa3B4ItA
    8mmlJJqP5BgQlE/kJpcEsBwIRpKkOWxXZR7pMOeNXbMGtuJGBi71BjaioyiDj3ARRIOp45
    xs5NUJVM3LZvacV8fxDNO+BX/4Y9uCIRkizXbizGxcsVLP2Hpvl7EFeJUsVQLT0yC3dKDR
    hSb/BRm0Nv4Jr/K5yQKqfKHx7HV+5rds4y21pBubRHyV+u+xoLcYUY3BwMl8WTyq6korHe
    GQv2QHYhmAULdrAVd+pFboDsLwYweunpKZfuOTjVAK9YCBMIo1M4CAUAoYNk6OIxTw5W3q
    f68Hxr4g4h06aj+0258b+Ncpd/ehFPTZFsRVZD5lXBgQUChWMnDAhcDZz9AA
X-ME-Proxy: <xmx:G2waa9x7yRKAIx5ijlH6zwaCK-7fTI6xcTStkmoocuKi6DQZ58Gj9Q>
    <xmx:G2waa6rNoY-EPlcfQW39iZ5zKRm3ybr7uJkupjIHbCYjXfuBPaWaKQ>
    <xmx:G2waaw1e1U2LzEGubebm8o4ooRP4O9t79JEfou1MaETlfJAkmEk5lw>
    <xmx:G2waa6x7z1mke006rD-yQkPgvEYAHKttIywWpzf5KxI-gCa1M-CRiA>
    <xmx:G2waawK_VYbCQB6ajf7kloMOGqgQ1NKFSA_hDKRbCtS-M4qgoCvR4E7O>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 04:08:43 -0500 (EST)
Date: Thu, 10 Dec 2026 10:08:41 +0100
From: Greg KH <greg@kroah.com>
To: Artem Dinaburg <artem@trailofbits.com>
Cc: stable@vger.kernel.org, wgnbuaa@gmail.com, ast@kernel.org,
	kuba@kernel.org
Subject: Re: [6.18.y] Please pick two BPF and bonding XDP fixes
Message-ID: <2026121033-spearman-vanilla-e851@gregkh>
References: <20261209194737.22643-1-artem@trailofbits.com>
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
In-Reply-To: <20261209194737.22643-1-artem@trailofbits.com>

On Wed, Dec 09, 2026 at 02:47:37PM -0500, Artem Dinaburg wrote:
> Hi,
> 
> Please pick the following two commits for 6.18.y. Both apply unchanged
> to 6.18.67.
> 
> commit 593980175389 ("bpf: Use array_map_meta_equal for percpu array
> inner map replacement")
> 
> This fixes CVE-2026-98376. On 6.18.y, percpu_array_map_ops still uses
> bpf_map_meta_equal(), which does not compare max_entries, while
> percpu_array_map_gen_lookup() inlines the original inner map's
> index_mask. Replacing a percpu array inner map with a smaller one lets
> a lookup index past the end of pptrs[]. The commit also adds a selftest.
> It is in mainline from 7.1 and has not been backported to any stable
> tree.
> 
> commit 184b5ddf82d4 ("bonding: fix the program leak when XDP is
> replaced")
> 
> This fixes CVE-2026-98966. On 6.18.y, bond_xdp_set() drops the old
> program's reference only when XDP is being removed. Replacing one
> program with another leaks the old program and increments
> bpf_master_redirect_enabled_key again. It is in mainline from 7.3 and
> in 7.2.y from 7.2.11.

Both now queued up, thanks.

greg k-h
