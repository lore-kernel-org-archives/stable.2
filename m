Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889128;
	b=RQf+SH8HWmwHv3oqC6s2VJ4n+63TPDK5XCIn/SwIRUrCaF3VKJviebjmWCf9iUlUvUpl
	 O31HSscFsbGq3nC3Nb/XdpXXcdwEg72ZMRk8j3B3q3iQJk3rDNK2aqgPH7Q1THRKjm+uV
	 YvZMgta4kDPJc+p2X7hPRCAHttyJb0/HCJXQDTvvxqdyXXr4DVKG1wrLEjWQ1b6Ai6+uv
	 8T8miBVEtoKN9fEAecRcO7twS9kwALwqXdWNyl7fhBAvhaPNA7cknu02ovSf3XC3AIY3m
	 x0AoIjxpOMogL+DNwAwG4+XKVtTQfphj9lVcIJdGOLXvbQapKx0roAGyq4RBsq+tS6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889128;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=g4H8rB01gmJbH0mO6nIJxGC2qtwCIkXayCp/cRFg1Xc=;
	b=wSDLVA+kMxX51N+8+DiKSy+uQRzNJL6j37sngOUCWbrW/eFciOm4AE0oRLonlzeIw4s9
	 Mkzquoq80nDp7vmWVvnzaZD+NWMki0Ickt7KcPGiIJ3fxxQVz7Zy3JdqmebXU2mff8V77
	 msR5Lrc8Sw6zBVNCtN9QvpqzUCIk2O/D1YWWkVBwhr674E+Bx5HcpBlUJxd2y146aXhcJ
	 ERpWKE2r8x9QdLouKryOAYp9cjOB9KqFOwK/NBvBMp7xyhLz1AxpvxKcbonfXVqRhtVNB
	 J11urkyqPn/0VGu4cwuT2EEoqprG5QSIzxfTKmFBCIMkrtJbPKldi22kkreUxZyXXhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xXJf8646;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A930606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 11:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xXJf8646
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 927571F000C4;
	Sat,  2 Jan 2027 11:25:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798889128;
	bh=g4H8rB01gmJbH0mO6nIJxGC2qtwCIkXayCp/cRFg1Xc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=xXJf8646bITMOpTD9tlAYPJlxmNWu5f1jglbA2Tqvi/2dQuaO98irtFl43Ulc+H8a
	 IOwOKzjAIUH7jHC9zJArT+F4A/XR5UoVUOxwT5vs0qNtged2p2+6nwgdoFB2m4CF59
	 GTesOm7I2ipKQwATF4HJSUrxkjTBISyiOOdXNIAk=
Date: Sat, 2 Jan 2027 12:26:00 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: iNJiR_ <sasaspicin0@gmail.com>
Cc: stable@vger.kernel.org
Subject: Re: [stable request] ftrace: backport 976c208caaf2 to 7.4.y
Message-ID: <2027010245-resolute-kissing-82fa@gregkh>
References: <CAAoS0mBcXiKU32UZUjNFZiipxTeQ57tx0t0hqop518UsY2hCag@mail.gmail.com>
 <2027010143-onslaught-emotion-c2c6@gregkh>
 <CAAoS0mBJcj3nTUhN8zfMUxrTaqhQqyESj+x0p_H-34i=9wOJJg@mail.gmail.com>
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
In-Reply-To: <CAAoS0mBJcj3nTUhN8zfMUxrTaqhQqyESj+x0p_H-34i=9wOJJg@mail.gmail.com>

On Sat, Jan 02, 2027 at 03:33:55AM -0500, iNJiR_ wrote:
> Hi Greg,
> 
> Sorry, I accidentally dropped the mailing list from CC.
> 
> 7.4.y is actually the branch I was asking about :)

Ah, but we have 3000+ pending real bug fixes left to go into 7.4.y, why
ask for new features as the merge window isn't even done yet, so this
proposed change isn't even in any -rc release?

> I checked linux-7.4.y and the stable queue, and I couldn't
> find 976c208caaf2 in either.
> 
> In my KVM tests, tracing showed that ftrace spent most of
> the amdgpu module loading time in find_kallsyms_symbol().
> 
> On my ASUS Vivobook with AMD Rembrandt, the backport to
> 7.3.9-arch1 reduced median Linux boot time from 9.6 to 6.8
> seconds over five boots per build.
> 
> That's a noticeable delay on every boot. Would you consider
> a backport to 7.4.y given these results?

Is this a regression from older kernels, or something "new"?  And if
new, why not just wait for 7.5.y to be released with it in it?

thanks,

greg k-h
