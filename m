Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978873;
	b=isjvOQnWQSnkz4eB2M1eV6LbGurxe/qE/h1R25M4dgU3PW9iSg3bnStuNGCygfiM+Yz6
	 CadfIlCtUIG/+DSYsMgrKaBamISSxn1DF533injmbdyTuWe0dObKpXLY/+CzQ5fu6Pscn
	 1w24GEdWAY3g/3lCowXIiYBM1VFlArgTGMsKPoz4LQuJ9kniiATL0BDxOy7+W8KNzmcB7
	 Q70KDliUyyIgTO6FaKE94+iddRIwnh3iv/e9xMLMoAToWMLbkl18D0uQ0o+Dm6BEI2yAs
	 1NFiQmIBRd9asH26lgXmTa6XpMlH/C+23mL0h25Lv+kj1alwzdjzUrOJ6pcPtvDO1sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978873;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=KFJk4kwSR2JaTFw8EMFU00fUiFhwvN3Jw2uzR37oy8E=;
	b=QHVe29Ulcla8G//+l8xfkglYOLiKs0XOfJ36DZgt2Ey7p0ZWoKt8IwE56LgwKWAw9tSk
	 frrpDj+Svb90RMaaOZZeEjeb7y83nC75QE1BnaI+vY5xcu73oqB5DMkShUoRsiEQ4cySP
	 4+h4VyCwtzk2bQJC8n0FHXcU6+MiJbWuOM4wE73Ez3aiWicK5yWRXnKd5dh2HaY9Ov6u1
	 pU6HGU4bzwLXm40MlmU4mYy2qMrboRqACMZla04ZdblUHIRutQy/qOEQ0VjO6aaAfiuQf
	 N3muZEAfqSVJ1OEIed2EIh1vp9fRQP0iNJZNqlXIIOkRs06WebdO7KsXzj9tRx3CnFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPlUlNzr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87304606A33F;
	Fri, 11 Dec 2026 08:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPlUlNzr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014801F0092B;
	Fri, 11 Dec 2026 08:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978873;
	bh=KFJk4kwSR2JaTFw8EMFU00fUiFhwvN3Jw2uzR37oy8E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kPlUlNzrJJR4XZlmblNX6uQpOKvgRiKNmHGII06OK1a9C5a0r4ZZgH2hixYyg5foG
	 IZucVZYHisdlL7epVKx0ukkFC6uHLh5SNAUeRk6BoJUBBu/+KDcYh3VmAUhXBZ8Whh
	 Xk2cejiUrjxiQgkW7LLjmVEs1lKpaI5CUkGMjkkPh1B1C8RgIu5u6LV3VZVGfKmUjk
	 N1X6T8HAKybgjewS2L8gIFfHw8GYRId4zGmL3wOpjM4lTty0p/Do2P9WBrb+gqdRU5
	 8Fzg8imdXC7oQTGnzHbS7jxQbwPktwYUWhfwLVZZZ78UI8CGLWF3kogrP5bJiNnUOI
	 F7LpiLlz+olLw==
Date: Fri, 11 Dec 2026 08:47:48 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 5/9] gpiolib: Avoid undersized array bitmap in set
 fastpath
Message-ID: <20261211084748.GD49569@kernel.org>
References: <20261208143729.732005-1-lee@kernel.org>
 <20261208143729.732005-6-lee@kernel.org>
 <CAD++jLndicBW0MWF+=pun8xTW09bUX2re2C+E87BnO48gZOLeg@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jLndicBW0MWF+=pun8xTW09bUX2re2C+E87BnO48gZOLeg@mail.gmail.com>

On Thu, 10 Dec 2026, Linus Walleij wrote:

> Hi Lee,
> 
> thanks for your patch!
> 
> On Tue, Dec 8, 2026 at 3:38 PM Lee Jones <lee@kernel.org> wrote:
> 
> > gpiod_set_array_value_complex() passes the caller's value_bitmap
> > directly to gpiochip_set_multiple() whenever array_size <=
> > array_info->size.  When the GPIO chip spans more unsigned long words
> > than value_bitmap (BITS_TO_LONGS(gdev->ngpio) >
> > BITS_TO_LONGS(array_size)), drivers operating across gc->ngpio bits
> > read past the end of value_bitmap.
> >
> > Require BITS_TO_LONGS(array_info->gdev->ngpio) <=
> > BITS_TO_LONGS(array_size) before taking the fastpath, mirroring the
> > corresponding check in the get fastpath.
> >
> > Fixes: b17566a6b08b ("gpiolib: Implement fast processing path in get/set array")
> > Closes: https://sashiko.dev/#/bug/linux-9966f9bb-49bb-49d3-b955-762062db0725
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> (...)
> 
> 
> >         if (array_info && array_info->desc == desc_array &&
> >             array_size <= array_info->size &&
> > -           (void *)array_info == desc_array + array_info->size) {
> > +           (void *)array_info == desc_array + array_info->size &&
> > +           BITS_TO_LONGS(array_info->gdev->ngpio) <= BITS_TO_LONGS(array_size)) {
> >                 if (!can_sleep)
> >                         WARN_ON(array_info->gdev->can_sleep);
> 
> This expression gives me the creeps, I would actually create a static
> helper that
> sift through the negative conditions (reversed from the positive
> conditions above) like this:
> 
> bool array_info_valid(array_info)
> {
>     if (!array_info)
>        return false;
>     if (array_info->desc != desc_array)
>         return false;
>     if (array_size > array_info->size)
>         return false;
>     if ((void *)array_info != desc_array + array_info->size)
>         return false;
>     if (BITS_TO_LONGS(array_info->gdev->ngpio) > BITS_TO_LONGS(array_size))
>         return false;
> 
>     return true;
> }
> 
> Then the code above becomes:
> 
> if (array_info_valid(array_info)) {
>     if (!can_sleep)...
> 
> You get the picture.
> 
> Something tells me this is easier to read and maintain.
> 
> Could you fix it like this?

Sure thing, brother!  Leave it with me.

-- 
Lee Jones
