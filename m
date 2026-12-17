Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536055;
	b=qTjic+MkaDr5hp4N4aBo9MkmyClYe9j2rf7mNfP+a9lgQugW9aTLuxjaXXOlURqEZu/9
	 kgwguosU4naWc8uBS6YN6b6eNkFtIcLVgMvC3CBFQqw/whzuV3mgufiMF1Li4H4uKNibh
	 gfLRjAH5MbEi8p+gfqNowZnZU4NLah3D54mRosQ4gMaNHFsFWMuhKHP3BZob65Lv7BJKn
	 aMQJZA8hHsFxqFqTo//2tCAbwRWgrXdnrkiQq5xS5Zc1rYVknvW/ytlEaSI6h0zQyyNVE
	 C1pmG2Ua9Uz+NYdA8vFTBC4GR6m+mkix/1ktbPuvnOcgv9Z9xRHnYsxzDpW5e7nzbwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mQXatBnYhVFMDjkwXZaC4RmfvlNGjRQp5pSC8m1Tz2I=;
	b=av/m18F5QU1MimN3FBdiIUsupOMZ7YLGEx90mYFGjGoqMjVEV0wNsBK+nLyb44cYCc5Q
	 2izrp+viAYla6KYT16nAFnHy4QO/pEMnsM6fsVvP9pOUDsFufivC15IbpXQlOnGIG4+nS
	 YhDgheU+tRRItmHM2zQIaj5RAK6qD7nTvdY52J8ri9S7R2PM7QtVnJj/TDqDYgj/+Y7jk
	 WSKMi8qxQyLG6LIXRcj3l9G/CupMlIBKUkbKMGaozbUXefWaHaMypTpThk9TYcuWL2XHm
	 pfUWEQHjJfGeIVWVpZ0pIQ9JnU3rDZCVtzL6Go4qILA9lE0qAX3FNSsmaZP2ifvPxwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QzOH2cLY;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F22B606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F22B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QzOH2cLY
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f429e7f22eso7145ad.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797536054; x=1798140854; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mQXatBnYhVFMDjkwXZaC4RmfvlNGjRQp5pSC8m1Tz2I=;
        b=QzOH2cLYQdW8FhcEEnqphOEsdZT48rL5YZrPTCEpopMucpmdTK3zRrznjX+oZaDx8K
         X+0RKPjAXU1zHq68T9A0tHR/BmRv92FC2wDoxcygtqCjn+YyKiSwHKGwZWE2c+CKalp1
         8P3Xv4Iv7k8AgY+Vp9QYVINerWES0PnKxYAnMxbMSoreVFofqHLOCViems/q1ljZo5NS
         WmbaT9Zr4mybL4xgHgAyaGTUrVLh8BXgFbG054IamQKjbnH/Dnwl7nrEWHBdxDkJs9oq
         0hnBZoZEROpP9hGfGMell/l1VGgLTu/+XozynwnI34lBe63Nl7IqB0d0loQKfBHU6gkq
         mEPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536054; x=1798140854;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQXatBnYhVFMDjkwXZaC4RmfvlNGjRQp5pSC8m1Tz2I=;
        b=cDFgOiG75lsBr5UinOVfPewbq4zafxpGK7RJNdfI0AjTeHspe/Xd1FN1tINXXSDwTf
         bD3ayW2gaqmgmuv1sH67UpazC3+Sh2Jt6h/3qWF+AlLuewI+2CWB4SG5CO9RMiqTLw00
         DutgxIQS8P4sk1OX63Ku049QYRR2rTacsmBGw9SRue/rIT54AnVxFFy4CWdxY7K8iEQm
         NQ0/I7vaRYU4CjFNtuZgV+3xrJ/adibAoyguQMNNqPPPEx2K58RnJ+J5Yoj3xxD9G8Bx
         Cd9lEEkrT/pp9fx5xBDVqOWNFLfJdK/WhrPUfyj0pvoB/gjdXw9A6/vy0wXSUn0+YBul
         6QeQ==
X-Forwarded-Encrypted: i=1; AL+hErHpuHSZgKHibu4o5KFnEBSGbzNhKKDchbawd0JjA9g146Y1sxttK5V/Pvtr3TUU4Olaeu1pRG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1QFa91onMc1CJ4wN5JTkxnTMmRToA5LZGoPL8rgKODoltgW6b
	ZzvURhN7f2cAuAK9PMyAgQeyz04ge04aT+cKMvmYcXo8IgNuJ73ryrH/p3lB4XngHQ==
X-Gm-Gg: AZFdTZdBdbb0NT8/t64U4JM3YPKkiuKFkTCzNnWHdKdEu/xHTx3fgRIe89rWBAVeG0O
	gCk8nCkda1UmVdIb4zF4QUlS5nMSdwJcgDiWvkuF6yY+kTbE9vfJIeYKsax2COeIIAliDJ9m3o7
	b8Szg6vaIP/hikKeOVRpCmCUAjCkupYjZ+M5a+eX/vfbZ2udu2IF6LZ7Wotua5W2P5TB1C4qfXC
	legP3avlpWhxkNgprLMfDCejhwwJVh3Q1Y5k3NyOACVbj3tSUBlcUXyobhA3y91wL2m5gUEVP+o
	jVthNF2wombZ/ohziwfmVpJRto3WFRPilnS0Azyib5azKFmrQOvwgP6b55h5HJqYty3TmEdJ4KM
	MJFv9mQCFY6edY9bm8Ha73kVg1UBP9wo3T/2L1AlG6/QFjkNix1rKpVvtuLAWWdEIX8GjrvQmYI
	togncpmpiO/muWE0EuVBUIVbc9LpcA4CN9ThjJewACWGE/8a3/t373NQWPwPZH5v5VuMe1Dpix5
	4ipgi0tmvnoiSNtqFWdGJ2D0WEV7A6F39k2lIK2fwIjlcIcSzE52orM2qxq2C5sRhb16E1RAKuV
	uA2uUIW5SgEGwKAdwtGmNZnGSePBW76GHxhrkq+u/1loZkYJ7Gfm0ZuUt6HmDhX2zUKlO56bX+R
	4H5ighTzkQ0cBlB4LpHJXOqbBUzDzWQtIO7ot09BqWXk4ljYvn+oTCWeRdQaq0+wTyDcVKr5E94
	G022emZ1TJwhlyaUttHpH4zGVrTf3RDv9rDhsm6Bd5EjtXsC3We1e3R6hQI40F5/hptz1sYt+LB
	R8Vt/a9NH9/a2WeAGQ=
X-Received: by 2002:a17:902:d2c7:b0:2f5:6142:3651 with SMTP id d9443c01a7336-2f568a5ee23mr270125ad.32.1797536053827;
        Thu, 17 Dec 2026 11:34:13 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd5csm18350345a91.8.2026.12.17.11.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:34:12 -0800 (PST)
Date: Thu, 17 Dec 2026 19:34:07 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 4/4] rust_binder: report EPROTO for transaction-stack
 protocol errors
Message-ID: <ayQ5L9hO4w5LxnEY@google.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <20261217-binder-batch3-2-functional-v1-20261212-v2-4-3508f53cb975@gmail.com>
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
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-4-3508f53cb975@gmail.com>

On Thu, Dec 17, 2026 at 10:20:16AM +0800, Shengqiang Zeng wrote:
> Rust Binder reports EINVAL when a reply has no matching transaction or
> when a synchronous transaction encounters an inconsistent transaction
> stack. C Binder reports EPROTO for these protocol violations, which is
> visible through BINDER_GET_EXTENDED_ERROR.
> 
> Use EPROTO for the corresponding stack checks in
> pop_transaction_to_reply(), top_of_transaction_stack(),
> transaction_inner() and reply_inner().
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---

LGTM, thanks!

Acked-by: Carlos Llamas <cmllamas@google.com>
