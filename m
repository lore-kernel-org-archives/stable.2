Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379559;
	b=FTrwncNBg9yjRIytrfBbzhwRJFnyoL8yJTY2idJCpr29spox7kxgjMHsZsJWLYpCT+OF
	 cqfNLFXsyGmedySd1NuwUBEk6q+EnzeourSRsJQl88SyYmdGTRnYFTOQQQScTMOfsi7i2
	 HBulXTsZf+2dU9vksvbTztZg28jRCOzrlfJTZePW48dbw2NI8Xfs5LaQncos9ixQa/7j6
	 heZx4ls/Zt+UGr/7RpproW5cGDZf+1fUxt3oHcoepvdEWLD0bcRBKiM+qPkXbjtWnPN20
	 96hrMoP+7Gzl/8Mr8R7anBEtrx2TA7TxKg4t5T/RhMTph9GTt5mGdVckeLpi2+nBJrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379559;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=Qe5cQpFf/JcTz2yHOIQKfrBBER9fblI4CwLzYBpvCgs=;
	b=jpm40JMoTCPA8+Dt0NgqLYW4tDXTLmZJ9cKZnMmF9u6irC6hqOgqOwKqHKcLHBaFF2J0
	 nMyqtkoEuIRgnBPRgQr1MyyniN3XfuuSnkT42lJJSdSwWwmk9/T+LuoRXwiB1tG/WJqAS
	 LW6IziivLNSgVbW/YGVCxJwjqCEi2tgRQ+UFwRhq00j6tx3hraJivfmfh21DZEvPC/lrX
	 eCb+cRNn32TtwpK18bXXWfTQL1yHE7WwN/Z+fyxepVPNLRz65vpQoUChBI0sXt3OJNVJZ
	 zeu0HCG58H3OsrRKwJLQ/Zum4yrzduyBwZH8W72TUsbAHblqxFYtCryPJVFqRTgNUVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=OB4EKLD7;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03516606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 10:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03516606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=OB4EKLD7
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261204101916euoutp021efd137183f988ae1624ac51b5b2ed3f~uBbBPAXQl2492024920euoutp021
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 10:19:16 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261204101916euoutp021efd137183f988ae1624ac51b5b2ed3f~uBbBPAXQl2492024920euoutp021
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796379556;
	bh=Qe5cQpFf/JcTz2yHOIQKfrBBER9fblI4CwLzYBpvCgs=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=OB4EKLD7q/euFEGdRkl48N4cUWELikXBbMWkOxqysAhVhG/NKatDT2X6n6FFQIE2D
	 BVAnA/sSZLm14DFpfym8SL9S6GxGnDYUrzVKh4PFuLV1f1PSDpdJYcR6j7T8RP4HWK
	 R7KiLu2uSBRdQxThooC6sWrhxiF173EISARDmmhU=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261204101915eucas1p2a0be0c5790d1ce9b85ef882fcb984d0e~uBbAuyLo40718507185eucas1p2a;
	Fri,  4 Dec 2026 10:19:15 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261204101914eusmtip1837df1bf986e696a3d380b52df09662b~uBbABVIu02039720397eusmtip1I;
	Fri,  4 Dec 2026 10:19:14 +0000 (GMT)
Message-ID: <16b23dbc-f929-4e29-b7c9-0418aa0d8915@samsung.com>
Date: Fri, 4 Dec 2026 11:19:14 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] rust: pwm: remove unsound Device::chip helper
To: Franklin-Qi <yusq77@gmail.com>, =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?=
	<ukleinek@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Danilo Krummrich
	<dakr@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, Benno Lossin
	<lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl
	<aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Daniel Almeida
	<daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?=
	<work@onurozkan.dev>, linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org, stable@vger.kernel.org
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <20261203104241.101453-1-yusq77@gmail.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261204101915eucas1p2a0be0c5790d1ce9b85ef882fcb984d0e
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261203104315eucas1p11120dbb54f34d4c9685d7ab8c7482a9d
X-EPHeader: CA
X-CMS-RootMailID: 20261203104315eucas1p11120dbb54f34d4c9685d7ab8c7482a9d
References: <CGME20261203104315eucas1p11120dbb54f34d4c9685d7ab8c7482a9d@eucas1p1.samsung.com>
	<20261203104241.101453-1-yusq77@gmail.com>



On 12/3/26 11:42, Franklin-Qi wrote:
> Device::chip::<T>() is a safe API that forges &Chip<T> for an
> arbitrary PwmOps type, after which Chip::drvdata() reinterprets the
> chip private allocation as &T. Callers can therefore type-confuse
> drvdata from safe Rust; with a larger forged T this is a slab
> out-of-bounds read under KASAN.
> 
> PwmOps callbacks already receive a correctly typed &Chip<Self>, and
> there are no in-tree callers of Device::chip. Remove the helper.
> 
> Fixes: d8046cd50879 ("rust: pwm: Add complete abstraction layer")
> Cc: stable@vger.kernel.org
> Closes: https://protect2.fireeye.com/v1/url?k=3652ee8d-69cec7a7-365365c2-000babe598f7-dc98ce25927ae971&q=1&e=ba59e968-118c-455b-8b55-8c64346ad041&u=https%3A%2F%2Fgithub.com%2FRust-for-Linux%2Flinux%2Fissues%2F1274
> 
> Signed-off-by: Franklin-Qi <yusq77@gmail.com>
> ---
>  rust/kernel/pwm.rs | 8 --------
>  1 file changed, 8 deletions(-)
> 
> diff --git a/rust/kernel/pwm.rs b/rust/kernel/pwm.rs
> index 8aa47304bec3..4cb5a15d0d8e 100644
> --- a/rust/kernel/pwm.rs
> +++ b/rust/kernel/pwm.rs
> @@ -101,14 +101,6 @@ pub fn hwpwm(&self) -> u32 {
>          unsafe { (*self.as_raw()).hwpwm }
>      }
>  
> -    /// Gets a reference to the parent `Chip` that this device belongs to.
> -    pub fn chip<T: PwmOps>(&self) -> &Chip<T> {
> -        // SAFETY: `self.as_raw()` provides a valid pointer. (*self.as_raw()).chip
> -        // is assumed to be a valid pointer to `pwm_chip` managed by the kernel.
> -        // Chip::from_raw's safety conditions must be met.
> -        unsafe { Chip::<T>::from_raw((*self.as_raw()).chip) }
> -    }
> -
>      /// Gets the label for this PWM device, if any.
>      pub fn label(&self) -> Option<&CStr> {
>          // SAFETY: self.as_raw() provides a valid pointer.

Thanks, good catch.
I don't think this needs Cc: stable, as there are no in-tree users.

Reviewed-by: Michal Wilczynski <m.wilczynski@samsung.com>
