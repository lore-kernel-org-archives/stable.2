Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591116;
	b=NzGrSrIfLLJKr5La30uNapwUQgLowYV1wePV7mLambXC6Lk6GH7Ooc/qxLeYZ//WUU/9
	 hzY20LJpwNjfFPKFWYy+WLv3WOlkBvoVyYPp9oHWAcd5MG+Xb2WNnwVNZZk021ocgTKgn
	 bsUA2iUmHBoZk2FWRZKYLQD9Ditb5p0O9WqpHKjzRK4/R1MJ0poZtvPjw5lcYRpfIq9mK
	 MkUi9/uA2AB+ROXrXIhApIOtuuN0s8+2HB4A/jb56AqmRVB111Nu3KA4iWd/KSWuuxbu1
	 68E0bk3CxrBfFd8ZmU8ynJffiWOpwJnd1OtTUJCF0FQFo1t8TBKFwW4r6c3v/l5OEFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591116;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B01oML1+dCBYSnzIJ6g46rcc/VJM++i+9anE9XVYjYQ=;
	b=4BDEP5W7EMs8yDGm2cLPUH8IGkiT0P8RuFsdG27naQTj3vaCtw47hhBUqJYPxXTCUDJr
	 K9OuQa7Uo0hLnw9rEbgvYpuwMZ3DFfnfS9dNDbiAlWajNThuuz5g4mCVG3FGwozEEokq9
	 kz6D5Tt62sJ2RvcIYlJKdn4P5nLfXQDpQ5Ph6mLOkXBdQY+Jb41Q15nXVzjZk3B6OH0XK
	 P9Qq9iEL8OJ2DWePvUTo6dQu+TK9x0JqZsqMJ8Uk7RM6kd7+jw8RSC70FAUhQDCTi8UKs
	 OXxzSmMGRvlKh3ZSjdzoXON7/bcSCL74JDQoMNvGiwHjAtsZBRj1iNhSLpj3WoXx/Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gX4uYGoz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 788B7606A32D;
	Fri, 18 Dec 2026 10:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gX4uYGoz
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 53E1E1F000DB;
	Fri, 18 Dec 2026 10:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591116;
	bh=B01oML1+dCBYSnzIJ6g46rcc/VJM++i+9anE9XVYjYQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gX4uYGozEBzN8j6/5KLv4Ts3AvM6xOa1Atyl053gZX8r7kIcY5Epp5RH8vk9ZMS7G
	 3RGgnBNL03ak0SFxO5p9f1n3TKTCsNKjNIHg8LG8iuXDPtkvlcsFxXT6tgd8LXckDB
	 THehOLYYsNPxDj2RowYnkbl10LppR80khGIYR9JNx9sjer1NBo35x9uall8mAYYxzz
	 7RNiv2ZSLNe2nOGEiesAJSnYc5CsM2GR92zqLDk1ikGT8NPbuTmqdkZSDgAzVEKwZy
	 VBfA5wnqJ436/RykuijGBWaYwzR101MTkPlmrON+PL8xbIFYl2xY9epoITKGKKsmHl
	 C1eRC9pM/Zjjw==
Date: Fri, 18 Dec 2026 11:51:53 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Michael Walle <mwalle@kernel.org>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Michael Walle <michael@walle.cc>, 
	Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, linux-mtd@lists.infradead.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v7 1/6] nvmem: disconnect published devices before
 registration rollback
Message-ID: <cbe2vxtfomodb4vnboyushwlbx346q4ipvcrmfs4teixlrrf3a@hvxhvjiftl7f>
References: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
 <20261215-submit-nvmem-provider-lifetime-v1-v7-1-091482ce6831@gmail.com>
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
In-Reply-To: <20261215-submit-nvmem-provider-lifetime-v1-v7-1-091482ce6831@gmail.com>

On Tue, Dec 15, 2026 at 05:50:02PM -0700, James Hilliard wrote:
> A consumer can acquire an NVMEM device as soon as device_add()
> succeeds. If sysfs setup then fails, registration can tear down the
> layout while a cell read is still running its post-processing callback.
> Normal unregister disconnects the provider and drains I/O first.
> 
> Use the unregister path if layout or sysfs setup fails after the device
> has been published. Clear the layout pointer if adding the layout
> device failed, and send a removal notification only if registration
> sent the matching add event.
> 
> Draining I/O protects callbacks in progress. It does not pin the layout
> device for a consumer that releases a retained cell after unbind.
> 
> Fixes: fc29fd821d9a ("nvmem: core: Rework layouts to become regular devices")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 
