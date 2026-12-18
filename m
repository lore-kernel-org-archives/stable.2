Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576553;
	b=tR5nHVikfEspd2scekATouxBUUX44k8EX1r7IpwnCQYSdcHAqPzQ+OTUK4GqlxrHg4Ga
	 0ocHcblMyDEQXkFmWWBTaQOI1cnHDK3ZUgN4n19bk+n07U2F2+Kj5Np7umh6SUMrHw1OS
	 F/7fRzR7/QJO5MzCpWLZvGBzghZRg2rYShl7gJjIUceup4TCgC8AUDegVJ4c3QUkFSaKw
	 FNBOohfiELzS53KLAsVWMogNQkLkiBZkjy8ZF+gE2Z9pEsMiXs/uxAyws4tUc9bBsRa4c
	 S+hn6bD5lC4p9X+oGptNrvGlYbh2/GmYzJWI0lqy7qrcydLdbK1peR875MHrjQBJUgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576553;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2x4qWxheX2rqoMbXDbJ8P2/i7AFaKTGq3X49T6LJXN4=;
	b=yjU5P4+gkoOtNYnSZ+qDdj+Nu49OiADH9OmUvxeuw89jrXfcrBQTIwqs/eFIAI5CgQ25
	 tgp42M8GbPj0/QOszCkAQD0zA3ENzR8qd3iciPVMjDFuCCLtlRgXAHo890XxK7/QZ/cDs
	 YnouSsA13puSKA/n8ShEWm599MoXHr0G3SDLcUR2dCsOQ2zvQU/lBOgwuVavyolUClSK3
	 Beazb0fzgusaKn8w6YIX+hsN3bL39SCHfAA79sTExYCoeITyIymiCFaFVH+bcSK95DeZ3
	 Z48QxCJqhtH8GBRxL4cgguCxTg+X99PGW0ham30Q+Q7uceNUF6p5HwtlX6HTcn/ZO+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f0Ws3rIX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F212D606A32D;
	Fri, 18 Dec 2026 06:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f0Ws3rIX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD1461F000D9;
	Fri, 18 Dec 2026 06:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797576552;
	bh=2x4qWxheX2rqoMbXDbJ8P2/i7AFaKTGq3X49T6LJXN4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f0Ws3rIXMLBeXaewjEKwqmC3sYe+sjvxBoCVn+dN5RmVRvyyou2gJdRFnCSu0YvPg
	 +7W6N2L6RK1utFkyBi1OgnGbAGnhdlZCTWyeQIcOrAlSfdMVZUrrHHuLOgFXu6Nxow
	 URtpnaKzEYfuP1gkccLydt/IcQyji3eJB438aRwc=
Date: Fri, 18 Dec 2026 07:49:08 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Carlos Llamas <cmllamas@google.com>
Cc: Shengqiang Zeng <poilandgginchi@gmail.com>,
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
Subject: Re: [PATCH v2 0/4] rust_binder: align userspace ABI identifiers and
 error codes
Message-ID: <2026121856-landed-rubbing-0f34@gregkh>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <ayRpm13gXXt7GPmk@google.com>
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
In-Reply-To: <ayRpm13gXXt7GPmk@google.com>

On Thu, Dec 17, 2026 at 11:00:43PM +0000, Carlos Llamas wrote:
> On Thu, Dec 17, 2026 at 10:20:12AM +0800, Shengqiang Zeng wrote:
> > These four commits align userspace-visible identifiers and error codes
> > with the existing Binder interfaces and corresponding C implementation.
> > 
> > Patch 1 makes binderfs report the BINDERFS_SUPER_MAGIC UAPI value.
> > Patch 2 maps copy failures in three ioctls to EINVAL, retaining later
> > validation errors from set_as_manager().
> 
> Greg, could you drop Patch 2 and apply the rest? Or is a clean v3 respin
> without the patch prefered?

Clean respin please.

thanks,

greg k-h
