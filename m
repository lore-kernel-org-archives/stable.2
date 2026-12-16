Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444088;
	b=Mxa7T5sfiXmbpUX4F6EIY1VDTdrYx3yTIjRooW4BU7gRcq0zHqsPkxTnTbZpuz13Pd6c
	 NnXyIvkxPGs9v+7bXABMuU66LeYMBfLnDPhNNhs9NlqFRFJLm0WYbWcOs7WpZiu8qWvTD
	 Rg9C3CNMHeYUDJcegp20jrHGpz49nUbxrgd+1HF/21F+4sZFVSMMcpffLSOeCKVpkqgAT
	 Ds1QSeVVUpC4SC6ERk5HOPNu9unlHVKeqtrEjA99Ac3rBQd8iubjZdKEm37t8UilyiO2O
	 Af5JDJv/pwqLiWVxBZGMWNwu1Emy7KsQ9WtQRl8EyegDYOdi7mpN08RssxLKE5QmXPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=V4gCj5rZrPwopHKwPqauyudcFhZ2eh8CtjcDGrONNKU=;
	b=ChEEq5eETsQ9ZCGBtG8XHnigwDqJNMmO4yiqvBV+4XUIbnjaOynp+PE+5M9Pgtqx0Dxk
	 wX780XKHvu9DV6W+rThlyUveZxNcOJGLTOjXPqFeBV94DIcf78+Z6pfXvW0TmW85u5nxi
	 PizP+/Mohy4/HbEbr7DLryb2TiaHrS0GDqmq0ARuckkihVGGWoi56AUz9fUoimjBv4XCt
	 Gjdma8zuYwRQRgNuVTI/52eCuquAYwLyeIeOpyem1Il8FVu0YQ7sRpcCvoIH/7va73I5F
	 SwPRc4iSpqHo+iQU15Q+UfLYIqVxW5i+45AHi77WvYlUWyfSk+pHuq1/7gp5ZRZue4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U7kqETDG;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AD6606A683
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47AD6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U7kqETDG
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f146d5607aso11545ad.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797444086; x=1798048886; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V4gCj5rZrPwopHKwPqauyudcFhZ2eh8CtjcDGrONNKU=;
        b=U7kqETDGkbPgmW1UnlDO5MGsBSXqFv2tBvxldC5qYiSj621+Il3z4OT37LBW3i7sCj
         Cie/3IJcQQP+s9KMjLy394kzmyYggsuhs5JOT4K24WZNzjG74VGFn2sW185fDHmWxJNh
         QGNUUQbpvjYMJtRFD2K9N96mWWdp8b3Z+PKLem0jFPcMuY2kdJLI2kAZqc2otNYcbEYx
         50h8Mx3dj4DfhF43VeJQAfJPlqEUDTRdB96sPsJK9kC7olu6SRgSTcMrcrqScVw14AQc
         UZ2x2l3ijeORE5xvYzV8TgD0M7XxhWEFpwgC/VCiOl+PPSaUPjDx5WrUj1Ckz524nvdk
         lkmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444086; x=1798048886;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4gCj5rZrPwopHKwPqauyudcFhZ2eh8CtjcDGrONNKU=;
        b=uoUAN6BI08QkIGpYeyihj6P490+cOP6+JLq6s64pUdzw2Jbn+mNiBY/e9+0iFLLbHK
         2Azb/uj3t6C3RrI2GjM+07TU07AFQaqOW7PEXkM5pvaK2kwO8b8RoWzNUON6BN46LE0W
         lxF1KVukJEdkVGd0Z1piyJV/HIMWfVE5sNamNNzEBCrQ2tCb9Wc1emmZAb9+NocwYmno
         BxHmmODjnYXhKOb0LpAxCbCiVZASoiO6OJtFGh0aCobmLYLMtFRS51NfUN5V/0C6iZg/
         fHEHho1TyQZMQSzn+Md3o7X7fc8TpVUW9ZWNObEoid8ISguMiXMb+eUX8Nf3nfRXZ9+k
         gbRA==
X-Forwarded-Encrypted: i=1; AL+hErEE1t0+GvQ4b0p1q6zGpTb44BF+OboDoTbh/z1Ju/MrMYbgCogxJkaIkVqSja5BlFdq9fL4s7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmgBwSmEdL3R0dVDwWPe81Z7Te1hauDOrgr6YSZJQ77hVEQWTI
	Pop7+QxV6/9mS+MGk2lYBTyjg1JrQlL1oviCWq3kQYeCOPD7iWnUo/LeHENA3WEiug==
X-Gm-Gg: AZFdTZdR64cEGREY/kLl9nicg5GAtFr1nAaX9IvQIYc6rc0VEft2m7jkdVd+/c+lAs/
	lr1vvyt8INvQf+qySAdhmvcZbHrtE15LrPDjIcU6W8ngqXlZCMCCUl1vk+xjwG1bc6NXEVnwbYm
	iYBdir4zqdr0XPZwRwv8EjDrY+TJ+gIqFBQT97T1ZX/CkhT+5Qq6SxXiGkxh7yOO/mhoG3+lLkO
	WYowqSfAeQnGbxess5JOZn/fS1ttfQz3f24j9TizRV5DRhUHat8D+o4EJGgVkmRiBuapv57XNMz
	8DhyQyq3T6hyAMruDXdvDXoHawPXmaSHk2nNIDtOr9bv64ONKTByXe8Q9///GpQacHQTVNZFrNh
	Ds34EGTwKMi9a82MYH5MMBeWS/ZMqzMl7veSkjUWhqUP9r37DNJycpXNgoO+Aac4fBAa0nnBNCS
	M6wjcafu7TiQpr46rGwa1KkTnxbSqbrlQD2NzYCaNb/mV8cjyMvcJn1EnrM9GrJP+wQzwBHeaZS
	sQL99+dnpFu78nuYYYvfk5S35UShf++8YTRvbo1W5B3ClG+wvmPBEmtML1p1bIJ2YYoGZnBUSb8
	JdUV5OvdDm+rEbRRX65zniy+XFU4waTVODGznHgctEjlWCVNTQIUKQuCpZ4cGLEJebL3Y4LjosX
	5EE0IcMvOT0zJURIHk466xWO/StvU2d3XSJ7yy5XU9MnKTVi6tqgD4ZGJXnsbartuzR8nJXf+zT
	Lc+Yemd/bOtGE8UiBTRhHAvb8V93sqhNaB2gWTP6G86e7aPl46RiUXXHxlYbb+m5+Vw1x1owGPt
	D/5b0gjeUZQ2Al0K7is
X-Received: by 2002:a17:903:185:b0:2f1:b8a0:2232 with SMTP id d9443c01a7336-2f5206bdd52mr2417765ad.30.1797444085911;
        Wed, 16 Dec 2026 10:01:25 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm11665516a91.16.2026.12.16.10.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:01:25 -0800 (PST)
Date: Wed, 16 Dec 2026 18:01:20 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/3] rust_binder: use KVVec for debug_print() snapshots
Message-ID: <ayLR8BFqfqfTxHA6@google.com>
References: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
 <20261215-binder-kvvec-v1-2-ff0fc90293bc@google.com>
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
In-Reply-To: <20261215-binder-kvvec-v1-2-ff0fc90293bc@google.com>

On Tue, Dec 15, 2026 at 02:32:25PM +0000, Alice Ryhl wrote:
> Process::debug_print() currently snapshots a process's threads and
> nodes into `KVec`s, so a process with more than 524,288 live nodes
> exceeds `KMALLOC_MAX_SIZE` (4 MiB) and triggers `WARN_ON_ONCE` in
> `___kmalloc_large_node()`. Thus switch to kvmalloc().
> 
> Even with KVVec, `all_nodes` has no hard upper bound, so an unbounded
> snapshot could exceed kvmalloc()'s INT_MAX (2 GiB) limit and also
> iterate indefinitely while holding `self.inner.lock()`. Thus, cap both
> `all_threads` and `all_nodes` at `MAX_DEBUG_PRINT_ITEMS` (65536) and
> print a truncation notice when exceeded.
> 
> Cc: stable@vger.kernel.org
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---

I just had a look at sashiko's feedback about locking around `all_nodes`
and it makes sense to me. wdyt?

--
Carlos Llamas
