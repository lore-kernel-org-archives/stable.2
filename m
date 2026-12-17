Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534738;
	b=S9g8BJzhvYAYQseatTFvjR/04BeLXjlUyhOLQMn+hg3Dxq7/YYtfxz6NWUtoZAnpCMep
	 +Ho1v0cupn731y/DRyYC+JFWpUJI+q6lJ6PN/98jmz9amBfG0Nh02VoZ8EnlX9NKhUAgX
	 8D4hiiR9u6jNUdZkN5GhGddKxU7+6Ph8xfXJdKkC5hrf7ha9OLTreKAqVUebbhQgZhuP+
	 y3ofYmfpX49at0bD7TLFO8nUvfxwW+maFI4E2Yv6Hs6uY5TlIzeEX7OSsP1GMLB41Fdy0
	 3sHF2RXnRb+STzye+zmr0EXCE4Jnei8bzOx2z4L/ypi62QNBbfMPHgFPHuF8adVpIFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=b60NFJQ0FLvC4xsiidBYN+o4CWMerbt8PGAB3FzS95g=;
	b=RLKGOJFGtFxb5Oeixzkl6wwMS0Kqde53HCNc8aSAZr0lbvajznLOILegj1TJIO7msJXr
	 etCY4MAzQ68g9WA5wKnqglYX63jRnN3pthhlxuNkoZBPLyYa0BgC1pkwYUBLjAyZPNrzb
	 8EanZk5lsH9BERk4CZvX6LmXj+mym7gc5L8Ktohl8cW00jDIjCvIdkBiXFE6fREocaWil
	 sD7te8IpdnLxX0BStWrljJenHemfu0/XgkWzJho2hOUxouwybOfH4V6bpmIOsCop9MwGo
	 AZrtIEgA0hRg0YLLZdszWW8nMUjN3wiF+h8zFdbPa9OuHtNLwa09hF4vRhfE9PnScOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FxGK7AHJ;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FBF8606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FBF8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FxGK7AHJ
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so5495ad.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534738; x=1798139538; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b60NFJQ0FLvC4xsiidBYN+o4CWMerbt8PGAB3FzS95g=;
        b=FxGK7AHJPy1Qp5m5hu0LJ9vWZ/rOyDmUARh16uguZSuscTuEhPY3UXcyLUqbYKfMsh
         wdI4Etd0dsQD3tDLSM4sDnuxca2Q0b6FtlMiI8XwNvdDVY/63/j0yYPwKsiYI41C4NKl
         X1N+HLz0eEOm06mHhVQeh6HZ4l95unCYH3oRbNo+ixeAEE/KKQ0+RNZFSBEr4ui6SbMg
         1dRA6X+sfWlWwNzQVq7jDp85UGiA+R7Xb4VLUsI28Xl001F3gk6Lorc8nEhmcLvh5UId
         pAbGZiuGvJ9nulkRUpJgXiiW0VErQ2ftpgIBoQC0gGbXqnFYepbCyaoruXH9XpxYIkcR
         Fb9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534738; x=1798139538;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b60NFJQ0FLvC4xsiidBYN+o4CWMerbt8PGAB3FzS95g=;
        b=Tfzb5CwypxjzohkSJdk6AaOvqdpLUmz7uZKY/+e+rA70ak9O8/44JT7mBnjzKEnx8P
         M/uUYN2h9uSVgWRXMBHhF4X34phdlj8CX7OVyFi9Wwe0TpUYnpi6N3JhwCqITu3zlPUT
         rPeBKHDwUBV4oAdja2+SIH0tmOpAkIxFLUATP8kY09w9Ffz3AmMUrKGw/eJqLNYrArGJ
         RtBqfVfIljLK6VE8nq7YNH7HhJCX8/cuI8QHMqyaLAs6SRpS/oibiWrQlWuEGYMjyCZq
         H2QyoyXvGPUH14VQCvU3BXRnPjPr7zNoukXI1DBY/t2vDFHjxRr8bdcPGJPDbhdY9gVW
         l93A==
X-Forwarded-Encrypted: i=1; AL+hErHZkfRvXO/OwLTLPKxk7mDZLlU1oEYoipJmXxtCc2tCrrG1ShqjUOJZR1xSbNNa+mZoghhbY0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDKzC57wxOnB4nUXdBd5NtDE0NpWv5EeGIBTToxoUrCkSgXIoM
	jqIVQGopZ132v/j/PgZWfqQdnNt5JgH5rWUMY4zr39rXHgW877jzH4a2qk3JQd0oPA==
X-Gm-Gg: AZFdTZesIv+rcgdADshB25eooEHUyZuk/NLauayiGe9pI9IHg2Bu8QKDn6B4s6qQ6vc
	T3i3+/vxrRqzpoUNo9kg4DfE22bChoIY9yoH91H3OpORBaT5/2IKzcA8xE1GvaCBD/c5YWn/fzR
	zHSZbZf/fmxaUsG0r1HjXOu3E0BBZyU6/fzBE7OiUUwEcfXslU6p3ARDqty/tAyHHVNUlJy7Na4
	cMAbNWcfuNkNdX/S39EJ9rU//L0VdGpJx3437sJQhlwAQ3TOUO8B4ly1uKKYBVmh9UsQZp6gbjT
	MDIxQnG8oCBgHVErsbET8054s+7xGJ9ii5ZsbUzRdx3NTSm4q3YE0jfe0Mng+exok/V3uw9tKAQ
	Kh1k9DPOsmLit60K1Zjt5muVjgKpRRo/7k1H9TA83FwTRnPMvno2VLzgpVQPXI+KYQgD2grOg4P
	/9CMXCT1X/7QKleCI1BnbONOZsWIXFQNGJIxrASZBN97844SYuRplsfpMQUJhtmpfcEQuoYMctj
	uW81erYGL6o0U4xJORV3CAyfXIgR+e31/AAi5FZsZ/kykW21hV3grl9zctMdY9xYHFByjcGgbvC
	J8QJD0fQlTiANzNLZ1/VD0efLpiZ4N6yeg10R9dKHB/mhnc09Ih6xY5sluT52/DsMnTwtClz2kk
	LYKgOWX0y68/dwqjKrY8cMBMZt82NTzlhdueRcPRU1zqJ0PnedMZ/3BUjed3JGd2W3nPUVbXe3S
	jdi1jIM5Fk25oYFg+3TTCf2k52KfSWBucvl+n+J+bTlhuCBMUAJZGzV2L412KPJyrWIvlIRrAgc
	g+9xyhEurDpOzahk48=
X-Received: by 2002:a17:903:1d1:b0:2f1:b890:506e with SMTP id d9443c01a7336-2f567615eeemr532205ad.21.1797534735846;
        Thu, 17 Dec 2026 11:12:15 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c52b78fsm130567a91.4.2026.12.17.11.12.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:12:15 -0800 (PST)
Date: Thu, 17 Dec 2026 19:12:09 +0000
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
Subject: Re: [PATCH v2 3/4] rust_binder: return EINVAL for overflowing
 transaction sizes
Message-ID: <ayQ0CWJoo3Yl_CxI@google.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <20261217-binder-batch3-2-functional-v1-20261212-v2-3-3508f53cb975@gmail.com>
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
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-3-3508f53cb975@gmail.com>

On Thu, Dec 17, 2026 at 10:20:15AM +0800, Shengqiang Zeng wrote:
> copy_transaction_data() checks the sum of the aligned payload, offsets,
> scatter-gather buffers and security context before allocating a target
> buffer. An overflow currently produces ENOMEM, even though no allocation
> was attempted.

Agreed, EINVAL makes more sense for invalid size input.

Thanks,

Acked-by: Carlos Llamas <cmllamas@google.com>
