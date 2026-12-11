Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978978;
	b=YbjYNBZoLpWPmB47f8t0agGBBN48LufS/FUrSnDUZlG0aPgIxO86jzUklgNw7woJLsjl
	 g9zvT+TpmeTKSG5A3sLo47HIeT316Bv+jSD5w0ugpj5En0UkupIyIW0lHyqUmoCxalmDt
	 IeFmYld0b8mdsTRNEUN5gcv6uFl5cGrEfyU8ZYhNqsX806JAs8HmuwHfluDeKSQ/tDaQn
	 EqylUxpyhQS9G2sPzF1pUH/vpUbJfFKaYXXZDXlYX6VCqsGA8yKhPjPnBiQPBkM3qALoC
	 ZzkvJTrBOI7ENP/OBhGMtvEQwLEU3inytOqRW+bpKBtL5L/eXpy5QKful2K7OvRky5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978978;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S01FfXSvxvn6+Sn/yDITfKfBEow8fIGDMfjUWfvfkms=;
	b=DM0jxwwhCzJJ7nkCDd4Tolrea02jm21re5ITFndUKVgNbAZjHvNbSQ1F901+Kg2S1qbd
	 JzWZvXSWNHAdijL0L6QAsusUXR36VqOUD8P22VJmb5WFJvmyMlun19OtjkyjsRGXvmTUs
	 v/tNWvNjTtrfEAceI96blhWktpsfhVTlPxjyr+/oYu1bjuKGz5FURBYiN+r6oICQors/Q
	 8ZjVu76MDJtt6O60TiaZHRDmjkg/BknTt7qmcW1dkXWsXYgMbK6eFkWsq6Ayh1J2t3XWD
	 2LYmuTn8RshJgZRSowwfR0QH8swOWNFVdNJQLrt/sHlX8lNLH4j9+usjrPe7jTkTAfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHbMaUI1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254AB606A68E;
	Fri, 11 Dec 2026 08:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHbMaUI1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02371F0093B;
	Fri, 11 Dec 2026 08:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978978;
	bh=S01FfXSvxvn6+Sn/yDITfKfBEow8fIGDMfjUWfvfkms=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CHbMaUI1mwoMFOnizwfiEZg8JEhNE8/P4QC+CtTZDSXetNBj8fK5FrObrgHLKYPar
	 1+u9mFbbSRrMuTwDMf7u/NHHjWqbpEP1cp75sA2wQFmz2GIc9zmHKt9HQp6kfujoUe
	 bmUcuBtpe2BuzRQjFc2sB9qNSclPPBbshgCDdjE4F5BIUqy6OE9zTLV1uMLc18GhT8
	 Hy0X0iNCM8SLD6RuKKdABuz3LCaEyYfaV6YqqLU5eI0KUqNJoHVQLZyTYo08juL32y
	 hOiVhKxATNhjZXEb1XpAtawBHpUG7Qw2rBVOQIMJ8hMcat3v9zI5+PILk2g3XTz2hv
	 EfZ6uT56MrAeg==
Date: Fri, 11 Dec 2026 08:49:34 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 5/9] gpiolib: Avoid undersized array bitmap in set
 fastpath
Message-ID: <20261211084934.GE49569@kernel.org>
References: <20261208143729.732005-1-lee@kernel.org>
 <20261208143729.732005-6-lee@kernel.org>
 <CAD++jLndicBW0MWF+=pun8xTW09bUX2re2C+E87BnO48gZOLeg@mail.gmail.com>
 <20261211084748.GD49569@kernel.org>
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
In-Reply-To: <20261211084748.GD49569@kernel.org>

[...]

> > You get the picture.
> > 
> > Something tells me this is easier to read and maintain.
> > 
> > Could you fix it like this?
> 
> Sure thing, brother!  Leave it with me.

Now the question is; would whoever is going to apply this like a
full-set respin, or just this one?

-- 
Lee Jones
