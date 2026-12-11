Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002111;
	b=u1Ip92FXVSJOJAxcJApF2vacTcyhwYI99DwjWkp/ek6N/jqADKzf0wbmrcnsKSWmuY24
	 Zxqmpl39lrYfoN6G/Gti3PdXlFZfPbO/4ZdEMuwVrSYqq+VEEJgnw8VUTkzn34876wtuU
	 EHh2Q5R2TvNHIJmP2hqd5r4mWb9xGgnfHOiLoTRr9VMGRRcziwdc80/Lb6upVsxJYLhxM
	 wl195G8MRwxzYdv/gJwC20vQd90hpgM3swyGFCwl2zRMD36oHFxKRUGa0yjJd9XKeLZt7
	 GVu29J1HD6LZqvnjVRy9HMJ7lQZfzEGoctZQyr/Lyv2faCph5M1pYV9mBCMoB8bhc0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002111;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5lfLIur7dfT226ckubOwqMfoqo8N5A6Ab2MCz9eGe2w=;
	b=TRuBE8ouTqzF1Rlx3xym7/lpvh9lynDJ+ZOdybUr0GdlnP09MseHuA8fRpIWtqNHd/wf
	 qhppgbc9vMW9fh5hDjhO1TvkZKmZzZcCrdJ4U3hLgYM0Mj8GHAENRI8wvOxICnEqD8mq8
	 1rAM2EqUf/qO5F3pG5zV143BwMwb/F1cU6EXvIGE3tlr3SE7P44zat3usL53+Ci7cnX3r
	 pbjLjxm7w76JEoA+XTR4ws9IDxKgv9+P6LP4pdhUad9ghE0S175t+eX/HeARR/ihtUeEZ
	 xWa9+uY8FAUlzmBfScqrip3UkYZvkSIR9KLkTIkUREAfpZXDB69K/XRtLXhNOvR8S2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x1T5SivI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64A7606A327;
	Fri, 11 Dec 2026 15:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x1T5SivI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 925281F01562;
	Fri, 11 Dec 2026 15:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797002111;
	bh=5lfLIur7dfT226ckubOwqMfoqo8N5A6Ab2MCz9eGe2w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=x1T5SivIITF+3wviomKIeayLKkBtxMWig+bX/4tGsxmOZVq/UpruvuaIpTZNIyNRk
	 XvAD8O1iLm6fu0i3uSunNdqdxNmt9lInRsgiSMaI8IAA5eftRWhdfPxC4vqstGutX3
	 9NglD3xuMEhNLjAMtZdf4f9uI0yljr6lL//iLX1Q=
Date: Fri, 11 Dec 2026 16:15:08 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Poil Zero <poilandgginchi@gmail.com>
Cc: Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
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
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Matt Gilbride <mattgilbride@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Message-ID: <2026121102-deserve-employer-210f@gregkh>
References: <20261211-binder-review-13-v1-1-46874d536171@gmail.com>
 <2026121152-glamour-hunger-82ae@gregkh>
 <CAGdLfDcP8H4T=RYLyHWfJHCyLccAPrT5G2=0Tp8iKduvkE=PEw@mail.gmail.com>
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
In-Reply-To: <CAGdLfDcP8H4T=RYLyHWfJHCyLccAPrT5G2=0Tp8iKduvkE=PEw@mail.gmail.com>


A: http://en.wikipedia.org/wiki/Top_post
Q: Were do I find info about this thing called top-posting?
A: Because it messes up the order in which people normally read text.
Q: Why is top-posting such a bad thing?
A: Top-posting.
Q: What is the most annoying thing in e-mail?

A: No.
Q: Should I include quotations after my reply?


http://daringfireball.net/2007/07/on_top

On Fri, Dec 11, 2026 at 10:44:56PM +0800, Poil Zero wrote:
> Hi Greg,
> 
> Thank you for your feedback. We are sorry for the confusing submission
> and the extra work it has caused you and the other reviewers.
> 
> We're a university research team studying Linux kernel drivers written
> in Rust. Our research builds on the work that has gone into Rust for
> Linux, especially the reusable kernel abstractions that make it
> practical to write drivers in Rust.
> 
> Rust Binder has been particularly valuable to us. It shows how Rust's
> memory-safety guarantees can benefit a driver that handles much of
> Android's interprocess communication while preserving the existing
> userspace interface. Thank you for helping bring the driver into
> mainline and for taking the time to give us feedback.
> 
> We have limited experience contributing kernel patches, and our patch
> management and submission were poorly organized. We will read the
> submission guidelines and b4 documentation, organize the patches into a
> single series, and resubmit as you requested.


Please take the time to read our documentation and get some experience
submitting "simple" patches before attempting to do real stuff with lots
of different commits.  Otherwise you will just make everyone grumpy and
have them ignore your future contributions, much like you would do if
you were in our situation.

thanks,

greg "drowning in llm-generated patches" k-h
