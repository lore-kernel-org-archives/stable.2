Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050046;
	b=sAsMRnsNbsy+iJI8ra24RqRnI5anvfZMi3FVIeMpXpN9Bjz0NNElNPt2Zt73Qk7A8hUY
	 pWo1ga0aTbT5jmVvqFzZ9zKKPX3v0vHFqsvj4+sUJ6s9yWal5f9AIe+ReuRiu6/HNPg8c
	 PRYzPhOAuuDg0TOTKJLRviKUqRJr+9yG68b9vgte9x7jI0hOoxO1wgfsF8fc6CHvDIhzW
	 hvlgkIPrN2KFd164mCXjT//6N9SR0Zp5nmhWwX88proInzE5Fre25UZkc2VONblm4ioZn
	 kBd8umJObiglk/hRh7DpH6zEW1xcV+Pe0hp+f1qcq9HVuOSPzKpOHb573LC0Nc9NXUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XAl1H+UcgV9yninv0R30uOPn4vJ/hcdJHd3Ow3fmMSg=;
	b=i17z1Tj+Mhwu1la5LS0mkn5VlPHoOzk+kU9tduGmZNTjK+9K+37uXHDR/zSkx0VrFnDI
	 7rjYCNGttRk0xVJKboa5AlId2TBGakJ1fZ6zehR7Xhvx26szgABqQ+Q0ROm1yStVpOkN4
	 CQj7EoTiYzjpVEu56MXkPX+vJ6cSPDCm2/YnZW2L867VuGdUanxxcf56llvuEsBHP57Vq
	 7GxPhl6iStI0nnnwjdhxt7LuQrlIGuo+gIu5+WqoDGrxLOpCx1GyJIS+JFITUMhwUGwJd
	 DUEqCAEMFfSTMQgaA1gsSaaHGyODpL1sEt6/HJ7X143I+XHjMQXAwlW0o5UWvnnoDFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qriJSRUb;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D45B606A334
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 18:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D45B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qriJSRUb
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1887308c88.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798050045; x=1798654845; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XAl1H+UcgV9yninv0R30uOPn4vJ/hcdJHd3Ow3fmMSg=;
        b=qriJSRUbzCzISYH5wzdATnV07iN0ssK0GXN7hxhzVfGIZPEDwiUjUIyJgZ+6KSHuyG
         U9qPEBVvOIyQIu6HOUg3pGwaTXqsWIIR4VVxJfd/rCk98CkpJkWGJBFj5N3R1EPSez6k
         ntJuu/d7hlFI14F/BJ3Ppm5DCxGxEh4PR1LQ6zZvNSf7Li0kyX8FHIhvjHDC0ItrXJQv
         D1LhU2dlVnyRvh1C5i+H4lw73rDSg8KjUMdnN6aPPDfDUmx1gAAajrUymCuYtCVEvPHK
         +dnhaQXR1pWtP4eB0f+vpYRdINX1MvXjDdYxnij8PmN20MUwHUuBRmqM5tmdfnuGvV5C
         woxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798050045; x=1798654845;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XAl1H+UcgV9yninv0R30uOPn4vJ/hcdJHd3Ow3fmMSg=;
        b=gMYfcMf7NVu7UrJSttDTEhwtyfEdrg+lv4PBI24auoB8zSOlBUe3RdvG+JKqUPF0DB
         hueDOhObYZ/o4xPl/n1gXb9l4Tz/1XcXB7++io21/v3KG0iPtArGEEqpFCplEpLhPebu
         6UI9xgWuWEyMTnI/dlBsFKS0RyCdqUI3IthGNVdOjLYm1wGuDXil1YIAuKGk0ZgxbUG0
         Db8tVr28NA2tiJJLGITW9LbHWhM8coW2TV7Wkfow7S1NVo5YiWmldz4oIZ+1MKVy65rr
         cOBRHp0Mb3nFERVtRZhG4XCgHjlfNRF4O2gvxAlNImbQPeefB2dPMsrw3js2UfWaj+vT
         ho+Q==
X-Forwarded-Encrypted: i=1; AL+hErERYZ7chgFfMu6kkragknuIxdDIhTm1GciRgsQWKITv2jljz1onnKGi2Hrydw6veHl0aD6a6ME=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOqZgjvxHV6HQ9tdzJKb4lvoDg/vGfGe2U0apdKRtLvtZ+8FJe
	NKRQYzanRJdlpfDDJUp9dUiAreAQcxFJpy9fmvMDR1AVdTr7AjHnl72B
X-Gm-Gg: AZFdTZcpqAATkD4B/xfGhcdGdif2csswEp8sdu8tHAPH4u3UtkltA++hBuBs+upjFyI
	lHLYfCX8OeETBm22kQ/jHPSYEE6y9rs5CYpO/tjNAKppvGyDH+AIbMFLgM/UIcs6NYxpdpFdB6G
	+TPBUuT9WwQmoShsoccdqF+1okZqyQEhfEsbNjF/guZBIF7zvCWNdmpefQGp5mRQidbNqcImPDl
	9E4Z0d3+fRzQmUhcEpLYXtALPfNZCH3U7l1N89OZ+MXBj8mgIjALd+6kg6WF9TqJWqD/PUUy/C6
	dJlrTtQ8KQgvGDIOsAylMXwt4c9NfbJuVQfe4ow31R/9S7JDpCvpvJpFFP6nCnTD0nyxzB2lxDc
	GlgvQfxnPPBh4SMOnVi+VjbMih1kKzVjX8Qfh/Kcqnz5lSclFr6uzMvnmo6wpT1scpxL/ayCxk/
	kcq0GP8bw2xTjsynIg8mqsdJqk6kTZlqj6O1WxngjpS0y5E6xRYz+y5LVhwu+dEkUm5r7s0V3Ji
	NuvY8eAwBXtJ31ItbYZ3FCgMIywOTFdgHM5QC902iWZrKU+cVb1au4X91mJNCQ9ZroBg8Cuy8V0
	MDOh5AA6QF+jtR+24n+bohzd29OIvyeNq7NNVj+1puACdtZqjDPso8Qb/WzQVHmNciAq3auQpdT
	ln+PcYWhsBlVEKtT8
X-Received: by 2002:a05:7023:e50:10b0:1c6:fb26:839e with SMTP id a92af1059eb24-1c9b62b83demr5260114c88.9.1798050045104;
        Wed, 23 Dec 2026 10:20:45 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:4f41:b0b6:750d:5ed9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm33407693c88.2.2026.12.23.10.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:20:44 -0800 (PST)
Date: Wed, 23 Dec 2026 10:20:42 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jeff LaBundy <jeff@labundy.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 5/5] Input: goodix_berlin_spi - validate SPI max
 transfer size
Message-ID: <aywQ9TMpqa-b0dZ7@google.com>
References: <20261223152259.2165114-1-lee@kernel.org>
 <20261223152259.2165114-6-lee@kernel.org>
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
In-Reply-To: <20261223152259.2165114-6-lee@kernel.org>

On Wed, Dec 23, 2026 at 03:22:32PM +0000, Lee Jones wrote:
> goodix_berlin_spi_probe() subtracts the SPI read and write prefix
> lengths from spi_max_transfer_size() without checking that max_size
> exceeds both prefix lengths.  A controller reporting a small maximum
> transfer size causes an unsigned size_t underflow (or zero
> max_raw_read/write), bypassing regmap transfer chunking.
> 
> Return -EINVAL if max_size is not strictly greater than both the read
> and write prefix lengths.
> 
> Fixes: 3aa182bbc5b6 ("Input: goodix-berlin - add SPI support for Goodix Berlin Touchscreen IC")
> Closes: https://sashiko.dev/#/bug/linux-a8b8e506-08b4-44c4-bf67-3c8ef31c6da7
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied, thank you.

-- 
Dmitry
