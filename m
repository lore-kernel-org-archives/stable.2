Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446557;
	b=NcyLmmuzW4hhqmcNTjD+rXXYoUmqq+3dcgJnBtv4aOT0EdW3cAQnGD4pRDQK/tjoRmQi
	 s/gtaXcdI634VUW3vqb11/X13IsmQyrJmKDLEpJOdmDAgVMgGABKYZpdNSL/2F+dQIMs7
	 EdQSjh5VZfkSjTpgB6AEPyKqwitArFHxRD2ZDHr1NM1IwUVFs8OhYtp7CvVpq+7FepXVm
	 OCn9dkncnFTGMnrGPhdwbnVg7biMn03/6FlmGgWc0duu26ebVHsVnH2XFTWfFElVWHB62
	 lV1d5pRQ+dgQbOMG8PkWzFMIL4DG0XdYGIxDJji/do+BEHbOHwJHzlxsbqw5VCIUKSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=K0jts8bxoZ9Q6FwiV+UWMAJvE5FJs08o61wnZ3dMKqg=;
	b=1HVxRPv2e1ofN1yC/JwSmovKjOLg2kiANnQrpNWj1t10FVvMjLmqpQN+TSgtyFCYABrQ
	 uMsoDF3uzNeE8b4QqfQaDPptqqvKcZBsipQTETEaO8faO2vaNhdn1nq2CJLFMLHwKS/jn
	 hIhbZltpVAt8WIc0ffKfTspnWoEoHoX1nM/2fGnpo+XzqL7VJ8Q/gjj34oH+bDWVANjef
	 4Q0iuMQU+n8YLr1+m4rdp0fu9XVkJZguE8PnRHMaoZJlCGWwT3yb7zstVYVqFCWjnWzg0
	 NzAEDgqGKqmoO/4lFRZKRKaBQpnrBBtbtvtsjElaVfrB712snuy8GYhp1r5dXesAoQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c2a5Fu53;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 661D9606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 661D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c2a5Fu53
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f429e7f22eso3635ad.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797446557; x=1798051357; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K0jts8bxoZ9Q6FwiV+UWMAJvE5FJs08o61wnZ3dMKqg=;
        b=c2a5Fu53SdydhpQBwlHsWCxktpfvTYcDL6DI3KvQdsK7V4iPmJe6OmNFUNTly7Czjq
         Cks5QuXOsHoZvItD9egDhnxh7iM1Z51DhEb1s1za2Azl9hBRm1nxWrACu3NVMCVSXZwH
         Jo7YVbQhKj7F6oHsEe+4bnsu3q9Lm50afF/1W9LbtQNrU6eqEvrLrUHH/dACCdrlirf0
         eHXJ3+Td5vbi6d0bqTU5BNaPTQ2G2yJwR/PWdAzgl+ayM0QBmlUMPoKOlOCrBcEiVJMa
         AN/xvHvlZG+g/an2lNG0PDZdhfNJSQcUrt7sZdDOlpisAuzFNAtTsLUdY8YUDtVnAhaY
         fXaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446557; x=1798051357;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0jts8bxoZ9Q6FwiV+UWMAJvE5FJs08o61wnZ3dMKqg=;
        b=VRNO8OMFX+GVEGoNuOT9SD9D7TO5OWttT0BJ/3nEz4RWLUjAQZK0mvIgoDOesOGK/Z
         wFJDyju76x9gQMbWzIu70U7YJXskuP3636zUJOALdu1AmnOs7nnMH28r4+glSHl/CBkd
         a2oHFYjWkrbDWihYaKj4gHuYLGrG4VPnOnSpEeshtAdyWK4ANB4X1DYJZ+ThU8g0+WVu
         i7v1LviaV/s+k+S3Hh06PUA9ILjXFWGjFEI+2C8cm54CDqqggUocCogs6+PnRWGgSM6j
         SX8ARUSJUaO3bzleTDuE8U98VEaxx7ED5yo4EjZ3qZ0C4rDgjJWSP6Yj/t+EghdWLMzl
         UUfQ==
X-Forwarded-Encrypted: i=1; AL+hErFz4qJsq1Vy1jLWyVyVbBlrKNdZxdXXSjfkBp0mOstIazlHWkt2++nfXZDvwLF496SIR6p0cm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHHB008qMHAEGvc7WUBRFkfrnQ1nGXpizDxLc9VqlboT1j6flS
	O/8s/BabJe9JMco149R+fYwlM65048uuSb9T6OJ26x7ozvf15xdxeNh/VcCiFDTpNQ==
X-Gm-Gg: AZFdTZeR/nUlzP4hrax3vXhnCnJJdP9h3wDljKpwn3VLY5Q33LC3o/Sftf44wT642pt
	DGMPnosu1QYJ3Q9HbZY/DZnOCZPVy6c7mDpwzYR8hTVF72JgCB6wTp6Oh4jENgrOw/BgDtyYjP1
	dpg3fKU0G2zaBSaM9jOoZC9Ur1ImzKifPMjjDPNSSZ43LgEHYr53FRTh+egxof0ghz8rOuTRaKe
	+4DguUvU4FhK5l2uN1QbwlbWvnRgLKs6gsb0QHfJKkyJp0vL3gDnQd0F9gAHgz0OoKbfhMKEulF
	foSbIiYXpfDP1X1wd6JANUImRJV9HbJHcvTCoyaf33YpeUukq2cy9tvzi3a1I7NmmOyzYMK0Y6N
	4BNkPJxuav+4oznr8qG2ubQh4kjZjwT01XEydN/+Evb28gf/tkqtumuAg68BHmJipU9fEgYCprf
	8dbsK6DXi2i5NaTMEhTCey1hOnHTqH8oCfYaD7p0PIPpKvgV5hGmrXaLTOGSnfuUtFe0u8cCJCU
	Q83must2fIv/Zjpngh3HwXVbWKxrXXZ5eI/A7rry1qzB/aB4dNfUzQY6O/0wf0R8L/O2OZayh72
	mnV07Tr1b6F78ajLtlBMN0diAwg43BovV5MlijEt3smcwOa8mIYTVa49w9ugG/LdNu8lMJufs0q
	nr9w1bIHsGEcFz0sM8g+kStBEthIAVFzxR0Pd57gcLzdH9/DiptKcgQ403aqApIj/ZiTIuDJXAu
	KWPk/PUs77m+A6Zn0X1OMVghByB8KCoEgkQ7Ol9fTeMM6J1hu6kGRZsdmnK30lFvIaEU1iJdDYm
	awxfk5GvE2Qoi/Lce8=
X-Received: by 2002:a17:902:e848:b0:2e9:7ba2:a8bb with SMTP id d9443c01a7336-2f53da1e0c7mr456215ad.3.1797446556164;
        Wed, 16 Dec 2026 10:42:36 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm11396786a91.17.2026.12.16.10.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:42:35 -0800 (PST)
Date: Wed, 16 Dec 2026 18:42:31 +0000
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
Subject: Re: [PATCH 3/3] rust_binder: report BR_FAILED_REPLY when reply fd
 fixups fail
Message-ID: <ayLblx133u5xb8b8@google.com>
References: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
 <20261212-binder-batch3-1-functional-v1-20261212-v1-3-4b0c320f9aec@gmail.com>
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
In-Reply-To: <20261212-binder-batch3-1-functional-v1-20261212-v1-3-4b0c320f9aec@gmail.com>

On Sat, Dec 12, 2026 at 10:42:47PM +0800, Shengqiang Zeng wrote:
> If prepare_file_list() fails while delivering a reply, Transaction's
> scope guard cannot notify the waiting thread because reply transactions
> have no target node. The reply is discarded and the thread can remain
> blocked waiting for a response that will never arrive.
> 
> Write BR_FAILED_REPLY to the recipient's read buffer and end the read
> when the failed transaction is a reply, matching C Binder. Retain the
> existing scope guard handling for incoming synchronous transactions and
> the existing cleanup for oneway transactions.
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---
>  drivers/android/binder/transaction.rs | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/android/binder/transaction.rs b/drivers/android/binder/transaction.rs
> index 48ac942bb75a..bd93a1393c60 100644
> --- a/drivers/android/binder/transaction.rs
> +++ b/drivers/android/binder/transaction.rs
> @@ -670,6 +670,12 @@ fn do_work(
>                  self.data_size,
>                  self.offsets_size
>              );
> +            // Reply transactions have no target node, so the scope guard cannot report
> +            // this failure to the waiting thread.
> +            if self.target_node.is_none() {
> +                writer.write_code(BR_FAILED_REPLY)?;
> +                return Ok(false);
> +            }
>              return Ok(true);
>          };
>  
> 
> -- 
> 2.43.0
> 

Similar to the others, drop the empty line between tags. The change
itself LGTM, feel free to add for v2:

Acked-by: Carlos Llamas <cmllamas@google.com>
