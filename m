Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269696;
	b=oeyeUjRnhOA1Aap0ZZEdgbjUvXdxXxnG2nfMSFlCMOIOUyaEVWzBaq9QgQMlTeHJnhnm
	 P1xnjHHCMq+SpG499/LsXZl2STDXEVGtXax7mfvDgJuc98h0JXh0DsXWBaA+oOFvDdjjD
	 3TQtN2HMz1eZHV9U3t0NMBv9AkXSuih3TsiWFlWgOCdkyI8XNs3dT/zeLPSqYEQHMMBp2
	 iIvI7WfLFKfF0oDy5Gs0dGV9lahly8i2C0hoITG8bMVVFCP9Dsp8u+za8+EMdcs4hfvxF
	 FKrJzvoz2dCBDGXDXuxS+eGv+JjXudsJeE1qiI3s0VNDdmvRgq2JrKobE1nuLas3OcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kmPWFBoiK3tZDn0ebeS4tK2g8ICNSxSUBs7D2bNMNV0=;
	b=d/mXLwKH+kL26b0aTIlj7EfG2hn1+Cq1rDeu3oFKJ6V56tYWHdQ4y9IGrv2GgGo/IZHT
	 MqvhNFaOVCNt02GshE4A0mVRp/Y3vMPlmHUCkCl5zJ99Uc3koeeNWBSdtecPm1Xn+u4Xd
	 dIORW4Nkz3ib6IpuSjc1zYILeTBRCfd7F533Dn99QDFfAv26DgU29rd1z7DMOWEuJhnJe
	 /F13DEv051Izmpw+nb+8fI/dHuHqkjG89Fe+pTY8dGPqUaCCFu2hp+Pl2WTRSYte0NwVy
	 U3sfi1PMXXgYy6ZWmGuvJb6bMeoE0PeeJBnNEc3EgPdvFPgh7VokdYgcHsJOPEATRlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2OJaMrC;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F60606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 03:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24F60606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2OJaMrC
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f02f04a426so104564535ad.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 19:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269695; x=1796874495; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kmPWFBoiK3tZDn0ebeS4tK2g8ICNSxSUBs7D2bNMNV0=;
        b=X2OJaMrCBC0Z/qJCrNRxim16vVGlpZ81D4R3l6kxe51ymqb6geWLhWr3dEGseNs0Mv
         udiPxZghgpUel3MlV6BBwQSXcZFoLcQ666i4Imu0DgNDt1MnONV0OopErrmcJ48RGWX6
         MNhE2Ks/HHZ+Hp7QAiJUo1BFHKCTuY8lfBBq1EiZ1t/GyDhG1F7V0fEcA5KnmaLB5hU8
         NdmQKenUmKMpE2nNlEaufyMtVlQrCNG+Ma2UKDyiJzIzYmbes2liuF0qNTCBzT0/1ZVT
         DfvxT6/t0dW04aQRt+5t385YHqiP8RMHj8ZhLioG/sub1jFUX/v9ICbTomZw5iQLcbFD
         J7Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269695; x=1796874495;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kmPWFBoiK3tZDn0ebeS4tK2g8ICNSxSUBs7D2bNMNV0=;
        b=guTtNBtPaCwg4BnE4OGgcZay4S1MYqtpA50UNOnKsMVGVKXQG3Tp2+iFGuyCHDoDgg
         A0fQUJLzfVq8/tH3y20LRSclHh5NyF8g3EU+Jf9EydQ9o2NMUjpcg2o7GkQd4EFLjTJD
         hVOBD8fj/RHi3HDwExmZZmsBRAiOXTzFUmI2MRVAHxSjg3HbzSFISGbbOaxbpLx97E88
         uPkpU4kPgTxaNBSsfW/WbqDq+9+kfU80eKPXuin4HJTRjLmW2qxKRHUtdv+ApXAR6mgM
         Jf8/CeRVUgFhXZbT2eE7DvtA9a/BDP6/X9Wug3SOTAbClEjNgLH393/JXI1pLsHLb3zF
         gQKA==
X-Forwarded-Encrypted: i=1; AL+hErH2UBbYlGu2LHQWK3rFvqxEFlb0pO3+rdVKZa/FKpGSfVwf415fHcRNW6IXXrCsp279HB4wCB0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XCIxbQnL+Q+ULs6sBcoi6b22VxEc0p1bthky0bPg9m+zhOk+Y
	tC1JWugvI/OtGKJ2TTM6a0Bj2MWivY7y+FyPPKlBH/qYkbJsD3MXS53j
X-Gm-Gg: AZFdTZd2dcDKFVzFda163VVOUmav05bL+/me+/sZfKScugRxnnu+5WCOcwIL+ylCymt
	Deyq6g4PBjgv92FCR2P/hhh/3CNcwYHrPSSyup4o3AHC6q382OmXIECKHgP9VX+EszuygQhjGbq
	NglWYoZJM+4s+N+BgaJj/lV/ZogWmsEJ5pioaZ8m7eYEswNcLHRKu9oWRam/xKysCaV1UyuJS3q
	aXhaMjcxd3jhmK5awqfWldL1Pe0EzZ0bG9QTWz/71rOheCeYKAUvCN2qxZdzN1jSkWtu/5KxjOl
	HOAIXPZ5zDN4F7PKHF6ZQhdabRt80hycJbm0GPa+ZvZ7KhIBV974YsqD/CUYfI3cd/Rg+LhypO+
	KN/jmgm926+n+6Nc92nvb9GMyl22nv93Hp6WE+etRF9kZmce4F1W9KgmmhUP6Mq+evB/pg6u4sA
	Zc3zg48BpvpOpkMYTHUIHMyPED1SHsWq0b+xbItnDUdVScQiRB0byq893iajRqtiSe1xYvdr9iY
	KN6CcYlKvDUkeeAC4dYFNYZrULCZcMUvZ5M04QQW2xZ/OMOb7jc+uGjTj11dBE61UVhjtStybAz
	mUFQghmcUsepndOjHKYkJ7FcEo1vkGNKlSPLxy6awM/OKW8xjtVdI9OMuxfAK9UpJ53h+urNxUw
	w
X-Received: by 2002:a17:903:2308:b0:2f1:950d:f7df with SMTP id d9443c01a7336-2f1950dff25mr11902875ad.1.1796269695239;
        Wed, 02 Dec 2026 19:48:15 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com ([122.161.48.149])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0c1430b9bsm155020705ad.0.2026.12.02.19.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:48:14 -0800 (PST)
Date: Thu, 3 Dec 2026 09:18:05 +0530
From: Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
To: FUJITA Tomonori <tomo@flapping.org>
Cc: ojeda@kernel.org, a.hindborg@kernel.org, acourbot@nvidia.com, 
	aliceryhl@google.com, bjorn3_gh@protonmail.com, boqun@kernel.org, chleroy@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	linkmauve@linkmauve.fr, linuxppc-dev@lists.ozlabs.org, lossin@kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, ritesh.list@gmail.com, 
	sshegde@linux.ibm.com, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>, 
	stable@vger.kernel.org
Subject: Re: [PATCH v1] rust: bug: use the WARN_ON() helper on powerpc
Message-ID: <axDlwxgajnVZkk3X@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
References: <20261202044915.1463133-1-tomo@flapping.org>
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
In-Reply-To: <20261202044915.1463133-1-tomo@flapping.org>

On Wed, Dec 02, 2026 at 01:49:15PM +0900, FUJITA Tomonori wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
> 
> Commit 73b741adb264 ("rust: Add PowerPC support") allows CONFIG_RUST=y
> on powerpc. But powerpc does not define ARCH_WARN_ASM and
> ARCH_WARN_REACHABLE, which warn_on! needs, so the build fails:
> 
>   error: no rules expected `ARCH_WARN_ASM`
>      --> rust/kernel/generated_arch_warn_asm.rs:1:28
> 
> Until commit 59cf3a5bda61 ("rust: sync: add SRCU abstraction") added
> a user in the kernel crate, only binder used warn_on!, so the default
> build worked. Now every powerpc build with CONFIG_RUST=y fails.
> 
> Use the WARN_ON() helper on powerpc, as LoongArch and ARM already do.
> 
> Fixes: 73b741adb264 ("rust: Add PowerPC support")
> Cc: stable@vger.kernel.org
> Reported-by: Link Mauve <linkmauve@linkmauve.fr>
> Closes: https://lore.kernel.org/all/as08wgiYOGOx5Jzo@desktop/
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> ---
> A patch that adds ARCH_WARN_ASM for powerpc was posted [1], but
> it has not been merged yet. This patch makes the build work until then.
> 
> [1] https://lore.kernel.org/all/20260922054311.906816-1-mkchauras@gmail.com/
> 
This has been picked up for next release. 

Regards,
Mukesh
>  rust/kernel/bug.rs | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
> index 3b40b0bd37b5..4e4e370237f7 100644
> --- a/rust/kernel/bug.rs
> +++ b/rust/kernel/bug.rs
> @@ -9,7 +9,13 @@
>  #[macro_export]
>  #[doc(hidden)]
>  #[cfg(not(testlib))]
> -#[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG_ARM)))]
> +#[cfg(all(
> +    CONFIG_BUG,
> +    not(CONFIG_UML),
> +    not(CONFIG_LOONGARCH),
> +    not(CONFIG_ARM),
> +    not(CONFIG_PPC)
> +))]
>  #[cfg(CONFIG_DEBUG_BUGVERBOSE)]
>  macro_rules! warn_flags {
>      ($file:expr, $flags:expr) => {
> @@ -49,7 +55,13 @@ macro_rules! warn_flags {
>  #[macro_export]
>  #[doc(hidden)]
>  #[cfg(not(testlib))]
> -#[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG_ARM)))]
> +#[cfg(all(
> +    CONFIG_BUG,
> +    not(CONFIG_UML),
> +    not(CONFIG_LOONGARCH),
> +    not(CONFIG_ARM),
> +    not(CONFIG_PPC)
> +))]
>  #[cfg(not(CONFIG_DEBUG_BUGVERBOSE))]
>  macro_rules! warn_flags {
>      ($file:expr, $flags:expr) => {
> @@ -106,7 +118,7 @@ macro_rules! warn_flags {
>  #[macro_export]
>  #[doc(hidden)]
>  #[cfg(not(testlib))]
> -#[cfg(all(CONFIG_BUG, any(CONFIG_LOONGARCH, CONFIG_ARM)))]
> +#[cfg(all(CONFIG_BUG, any(CONFIG_LOONGARCH, CONFIG_ARM, CONFIG_PPC)))]
>  macro_rules! warn_flags {
>      ($file:expr, $flags:expr) => {
>          if false {
> 
> base-commit: 82d8023ec40420ed61d7a96a173ef862741f1753
> -- 
> 2.43.0
> 
