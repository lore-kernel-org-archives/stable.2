Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836204;
	b=1ka+NMgl3KQOYcBu1BU1QV7wDuE5ji10w8KLAgKhKlJpPanIWTm3OaNMfp8abhcMydQi
	 8ZASjy7qsyhHGf5GpsbySHaKmmWTqqwQqYLskhCoUyhTOVtH8IwDC9VdHPasXG1UbKST4
	 23UyPQWcqtdSfjB8mor+Pp7rke+IQb07LrtaSGXyOJLyIsa/Id08JR9mH4COrh5F9VV3t
	 OrS5Ob6WYtF6wGzebdFhWIl094Hu0jGHKa2jQfXuRWNNMcEG+WeQJ0uVjW86HVim7AfTJ
	 cgyl+/9eVzkyf2n+Td6jx0MgKDRCkQNP9VhZ/6u/F4YhWYrbnbAYXUhFjGln0Z6q73g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836204;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=BqzdNvQ4m3aaXBpLaMXjht27HMxhOu8FJp7lkXc++uA=;
	b=cfhqXjpbvGYWGPL/GNplGYMYuYEGkJquh90PdWQRddDawwm4Fr3koYK4oQmvcc4yLkkn
	 hlMOhsKPuwMTyW+Tfm3nY6IvouD8XV5tH6YZ/H1z2TZg0bL8CBMngSoVhgl/65xk7C8/P
	 cJEwZ8jMtBHEcdtPqmkM46yNDKzOKnM1RCylQe7xUzumPCJZr7+UbPO+oeyCo64xYL2T6
	 41BACCbmE7eQNb8bgL//P58wTYqXFIveV85pnaotPrNNFG93UcvrrOT6LVJl6dLAo/l93
	 IatGq0dsQXI30nGjFCJBIrjIBA73TM6NoxwiE8MEhZ+9/Pz5fbP7+PyCDrGsOLXshww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtojE6fd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EA6606A31D;
	Wed,  9 Dec 2026 17:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtojE6fd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7FE1F00936;
	Wed,  9 Dec 2026 17:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836203;
	bh=BqzdNvQ4m3aaXBpLaMXjht27HMxhOu8FJp7lkXc++uA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XtojE6fdhOISVyuexdCHOPNxF5q1zQN4JGSdeCtqV25DE2UfRftmNHv5KuD2x8wr4
	 FPufO44MQeeyzMTsuRxbinHGbfeuEzyEexH/AlNdjdjowo9dPgJP7w4ReBS53NOqbw
	 yOoEJGQHSpHHXwQPqvkupm2OFyaFcHomWTLUiHhvP0xkz1k4zjKoqx8zBG702Wul9k
	 0TQjgYiBcgLdQULwvJkj1Rl1emPw5gGALvWCxPZSuPn6tNdO1KmUs92Y3ySmn/F1+N
	 yC/uO0NAd7tdRXa2k/BNa8nUU4l5v+mQsb9GD7juSQl8IrHZxK/F6JrgEYnB1Ni0EO
	 zkwXrNXZfs8GA==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Priyanka Mani <priyankamani2100@gmail.com>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>, 
 Florian Eckert <fe@dev.tdt.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <ee85f4614c5e030d7636ad60502249478d3c6469.1796024108.git.priyankamani2100@gmail.com>
References: <ee85f4614c5e030d7636ad60502249478d3c6469.1796024108.git.priyankamani2100@gmail.com>
Subject: Re: (subset) [PATCH] leds: ledtrig-tty: Fix memory leak in
 ttyname_store() on timeout
Message-Id: <179683620031.1625.15526674363861485182.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:10:00 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Mon, 30 Nov 2026 07:59:50 +0000, Priyanka Mani wrote:
> ttyname_store() duplicates the user supplied name with kmemdup_nul()
> before waiting for the trigger work to complete. If the wait times out,
> the function returns -ETIMEDOUT without freeing the duplicated name, so
> every timed out write to the ttyname attribute leaks that buffer.
> 
> Free the buffer before returning on the error path.
> 
> [...]

Applied, thanks!

[1/1] leds: ledtrig-tty: Fix memory leak in ttyname_store() on timeout
      https://git.kernel.org/lee/leds/c/78dade4e33cb

--
Lee Jones [李琼斯]

