Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446363;
	b=xcZM0zZ8wTLQzzIDLjV1ayRf2yHYVMm3K4xYcQ86BmcoQ0jYFMdsEpJWsnQu33y3k7hD
	 3oo/zQ7cLUZpEnJvnWyO/qJRS/oSOHyHOqGQp0H17YhCEnrv+0s6bcng2d42/EqPGqp8C
	 tmEUmo33ryaGzgKmGoROWV/dduzMGpICU+IDgHj8Ci5X4r5Eg3VRGJnOKk3w/jH99E9gr
	 ArKYTc96zqN7PeNbWCXhSDrxHhl4eI2u5/M2yvGeJcAyYMAS4zP2YW31FMQYdc5sWzBkA
	 yMKZviU2pZf+P/pSaE2Pgg8uYmQS0v2T95ujXSFZ4XF2XKGc0SNFnldzCpJHmoLFrGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YVp2T7g7R3TMlZIfZdV+Cos06wvNzjp1gL6yJY2v4L8=;
	b=u8/fDWB0+SLG/n08iLFFTN8h0ZmHyqSV+BDxbQZneLA+dPHtX1kcHq/zRNI0m0uuewQO
	 uUE2rtOhqJsoDKBlXkgpSjgkIX0BXSg6CMP+XACs2VufrI2pVkejcdMU9/aPy3kosqXDR
	 CVdVWhKldwup8DH6s854UAQHni20dMvDecK2KcKuEPHb+jpQ55E2MlxtvYicSawTJ8qqC
	 H9GxgzI7Xc7tVW39W6CyIfsVFMltsFBHDljO7UdfqCNvxGVSZq06CAe1ROoctNP0t8Ov3
	 1lnUBxtpX5oAF0QJkNd3tofeCiZcdctt8C+BqEfBoxeF9ZYbUe9JKVjw0b3F0gDeJ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lwvG6i+4;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1371C606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1371C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lwvG6i+4
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f429e7f22eso3335ad.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797446361; x=1798051161; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YVp2T7g7R3TMlZIfZdV+Cos06wvNzjp1gL6yJY2v4L8=;
        b=lwvG6i+4dykTiUCjZXCL/vWUxozDG01jlSULqb/nOMP3MDYgNc3GFh/E77wvP3i+Dg
         mi23JCRtbNgU2qqaj3qQ0zPCh1MKbi6s9Vzan/BmA34Ytw+DogNprSSuzipUZwf0wghf
         BWmdlwcsumLlR7KWZXEqucLysugPnUc2qBhMsoB5+C8Dyg4onOXfz7WaDUxTd8UTqMKM
         3fY1DRcXeQvQ5h+J8EHI+H4yV9dRFtQ2M7iw2HJV0Oyxtg2LmDYlP0YIe6luKyPhKgCt
         GVqE+UdAgBr1+VXKztAEtyoCLWYoek8hJ9QaJrHYycjNWyHAt9Aha/5lyfVk5ucr+IOn
         kg/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446361; x=1798051161;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YVp2T7g7R3TMlZIfZdV+Cos06wvNzjp1gL6yJY2v4L8=;
        b=wqaQyu1inZB7/sF/HtmWXPIfp3a5+GCx8798W5DI79zRo028ROYV8eGqsuXJxYTsD2
         9Ku9DYEnI+XxdI9azli8YeAyxmUxroq3u7YR+l76R85vBYHDmixSsNpATpffiNdKDQ8y
         3+2UG4aJAdUw08+jA+Je9oMIjLCfONR+u1m/xhX9Ldg/kHAg7kcCTFcTJOIB12BLYtCH
         PmIdU9/nMyQf7qry64/cwtambVIvSlOkGmCRHUNNqRtsZmAEwAcY7crSJ3FzkgbA0w4c
         qGDRRmO1PbbA4GeqYPqs9Gk2CzUEbTy2XfKzDZVhxA6BybtmcNyAAGMsLR6sWLgfUeCv
         169A==
X-Forwarded-Encrypted: i=1; AL+hErGcGTql+H8gBm58r7IANXG0rT5Avgut7JQwv9I7NoI77R9DIlA3cKZdIjwQ5qLqPvXllaeYOPU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJTTvd/FNXqvAYA3k1QBzEYMJhL+fooEBQffEn8/FG3bmNgh8t
	IRt34uanjF6f3+xOPh60d/wN8lAcxy9RGItLgyXnoW5eR1u4BhnQxsC8rqwr7wdM7A==
X-Gm-Gg: AZFdTZfZu+/wKjdwmrr66+mphuSBoUe33pYqoiF5t8yZ2nNazgGb6WR2Q2/zEnz7QZC
	TRmhveif3TlBdQdAU63pkEZrrgPaWiamxfivyj8dF9PXzRAnVKqHB9o3jfOMhNLC8w5StEa3xiz
	xD1HHJg6a2wx1Gw+16/PHQjf5RIaWE/Av0u3cUDBurYRKLS/q3zd2p68gb74VBF+N3bt7bgSq42
	Oh0/Encj/5xl19tBc3une5MTYcM/ELO2diH8U5uVS/1LcAVv3hGeAW4pxZL+g+0cNzU4//LSby7
	+SJLHvtn13MFUmTJGAeeNyFRiuKWBczGeh85ewMOcLFbtRavOVBGt7x0iQ1NBZY8JDZ71lF3Bly
	t9Fd0YfcN5/HyXUgQlzVBpXmJI6v1S5PnIkUSuSEi2gVZu1/Ck93MziracXklgjhYdyPGfLCmgT
	isMHOT7t4C6y05kCRze5UfyUHbac3iDfeJyYBl2b2lJIOwwhSp2rsHs8EkOnMG1PNmvrL6c4qrx
	9rWbGVqmAo8eDSEK/dX3ylbOcas7Meha3Di6u8Icdqf0Y3Y/KAPaFEOqYM5NZCk5YZE7urZKZYi
	BlqOWM4le1fun2wVXrpnvJ1F8KjhFuh+qjFxHkA6l9HQhbLwvwAeCQdbpE6tM+o71gXFZLSQYQg
	9KLGBwB7fxUnKo6MuKdy44Pyr47gl6lDbI7FBdBzYehxm8QC6U0EMubA6RmFUzEk5k3/3fUPWuv
	/riqqhsrZu0ENGF/EMcEd8XvIWUxWBrk6szhyF0dhv+Nd8/prKsoXftmr2WKy7WxfAWcHisf5V6
	j9Tpbog7kiRhsz3i/I=
X-Received: by 2002:a17:903:1c6:b0:2e6:1013:ad57 with SMTP id d9443c01a7336-2f53decb183mr375005ad.12.1797446360462;
        Wed, 16 Dec 2026 10:39:20 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef9b5sm12012445a91.11.2026.12.16.10.39.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:39:19 -0800 (PST)
Date: Wed, 16 Dec 2026 18:39:15 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	Paul Moore <paul@paul-moore.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/3] rust_binder: record extended error for failures
 without errno
Message-ID: <ayLa05F5aQFYFJr6@google.com>
References: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
 <20261212-binder-batch3-1-functional-v1-20261212-v1-2-4b0c320f9aec@gmail.com>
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
In-Reply-To: <20261212-binder-batch3-1-functional-v1-20261212-v1-2-4b0c320f9aec@gmail.com>

On Sat, Dec 12, 2026 at 10:42:46PM +0800, Shengqiang Zeng wrote:
> Thread::transaction() updates extended_error only when BinderError has
> an errno source. BR_DEAD_REPLY and BR_FROZEN_REPLY have no source, so
> BINDER_GET_EXTENDED_ERROR reports the BR_OK value installed before the
> transaction despite returning a failure to the caller.
> 
> Record these failures with param set to zero, matching C Binder and the
> existing reply error handling. Leave the extended error at BR_OK for
> BR_TRANSACTION_PENDING_FROZEN because that transaction was queued.
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---
>  drivers/android/binder/thread.rs | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
> index 4ce6fc533203..5f60bbaff681 100644
> --- a/drivers/android/binder/thread.rs
> +++ b/drivers/android/binder/thread.rs
> @@ -1337,11 +1337,15 @@ fn transaction(self: &Arc<Self>, cmd: u32, reader: &mut UserSliceReader) -> Resu
>              self.push_return_work(err.reply);
>              info.reply = err.reply;
>              info.error_line = Some(err.line);
> +            let param = err.source.as_ref().map_or(0, |e| e.to_errno());
>              if let Some(source) = err.source {
>                  info.errno = Some(source);
> +            }
>  
> +            // A queued frozen oneway transaction leaves the extended error at BR_OK.
> +            if err.reply != BR_TRANSACTION_PENDING_FROZEN {
>                  self.inner.lock().extended_error =
> -                    ExtendedError::new(info.debug_id as u32, err.reply, source.to_errno());
> +                    ExtendedError::new(info.debug_id as u32, err.reply, param);
>              }
>          }

Yeap, this is correct thanks. Same nit about the blank line after Fixes:
tag though. With that fixed please add to v2:

Acked-by: Carlos Llamas <cmllamas@google.com>
