Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270701;
	b=bTyZGKF1wbMBsaOa0oZahs6/y/ehIxIKKIQkXlJAgKrPdMULbF8ZhMNxxJVGQLTVmjpb
	 9TaW8aLX23bvRhLM0+HL9q38gNaDZMsV8AAROO3TrvLM+TxTzwS1NAlgmwDlkohhlkXJk
	 hDk90pfklbYEREcguKy+IMLdyaSIi6ogrSfCtFyMwe8eFh56euW6tdfF84ODhumJxPwl/
	 GxQz5g33uD8PNItkiYFhBKwbsv1A6BrPk+0IYUvDSPoRBIvKsM8YlVOsI1yStdVBK608u
	 aQi9s/pOeInkPDGdcXCCZ34bAzmdPWXYRaLgwze5pws0jiGTws+YC39F7bFYrbei16Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270701;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=80uKM4NpbPVbFv2oShYo8c5UBgTRDfPT0sqoOf2wnws=;
	b=vni3MIB59uM2x3PmiyoQUaP5mPOR4pf/4+iOlryphetub+YRnLb4vVvMEaGJWuqymQa9
	 FR2xuKDxPEQsYDOsW1gq2IOpkAZ91ABjcQYZEm8wA9VsXHjGPmsHnqVhAfsNCGBLKC0Xt
	 KUA5ytVengFsCIIB8Udzd+OSKainV+CMrtLVbGxeKk+FJGGqf1VHvA9boLdoGTJPdGXm2
	 LGM1mjMZNRAdfZ4wqirfHPbV/KW9gnFtJo3Ih5mC1V9PHB0zat8YBeP9ZD6uRFO6JXptD
	 T5pw/XlpaK+zOVAQxfXOHBSAgpLBQdNwdKrgCKGywBOQTicHJ/JA1woETjIz0UGOzkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qlKMV7F+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05D2606A338
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 04:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qlKMV7F+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21C501F00893;
	Thu,  3 Dec 2026 04:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796270701;
	bh=80uKM4NpbPVbFv2oShYo8c5UBgTRDfPT0sqoOf2wnws=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=qlKMV7F+jdjkwigtsZQ7+C1cLeLGdh7xi7XnozP67EsCI37ZA8nZzOXC7665VuoN7
	 JOEOQkR5VNyyab31s67m0tB2y6OQ8V2mwRBbYeuG3FBM/OwGJaQpIbszdL8F+unLq6
	 2//dWq18Z/bEQHwPn9QWpcHLHCQE3mSEsHrnuIVA=
Date: Thu, 3 Dec 2026 04:56:18 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: "Venkatesh Reddy, Sushma" <sushma.venkatesh.reddy@intel.com>
Cc: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"matthew.schwartz@linux.dev" <matthew.schwartz@linux.dev>
Subject: Re: Please backport: x86/fred: Reconstruct the #GP context for
 rejected INT instructions
Message-ID: <2026120332-fade-flap-b4bd@gregkh>
References: <CY5PR11MB6318DBCB7517FD6163621A7BCD4C2@CY5PR11MB6318.namprd11.prod.outlook.com>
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
In-Reply-To: <CY5PR11MB6318DBCB7517FD6163621A7BCD4C2@CY5PR11MB6318.namprd11.prod.outlook.com>

On Wed, Dec 02, 2026 at 09:18:30PM +0000, Venkatesh Reddy, Sushma wrote:
> Hi,
> 
> Please consider backporting the following upstream commit to 7.1.y and 7.2.y:
> 
> 93f53499d0b945e8ae447f497faf743d60069f61
> x86/fred: Reconstruct the #GP context for rejected INT instructions
> 
> This fixes a FRED exception-handling regression that affects Wine
> applications. Wine relies on the #GP error code and fault IP matching
> legacy IDT behavior for INT 0x2d handling. Without this fix, affected
> applications can receive an access violation instead of handling the
> breakpoint correctly.
> 
> The commit contains:
>   Fixes: 14619d912b65 ("x86/fred: FRED entry/exit and dispatch code")
> 
> The fix is present in v7.3 but does not appear to be in linux-7.1.y
> or linux-7.2.y.

That would be because both of those kernel trees are long end-of-life.
Always look at the front page of kernel.org for what is still being
maintained.

There is no one that should be using those trees anymore, so you don't
have to worry about this.

hope this helps,

greg k-h
