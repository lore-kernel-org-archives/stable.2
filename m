Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617790;
	b=m1kiZ52qsJRAqwNt58czKGEZIy9Wdm7VMNbS1di1nVhm3hSK8Gh2nIFWnpSOGjAE4fhe
	 Xi7Q7WBSf782UE4QZSso7Se2XrUgUZ/Wo3jGjedop80LRj0/8ezz4WV29HFtGVsAeTFuT
	 s09vahSUgIj9ZPim1lG0NzXeXrhPgJoBi0vv9s0olmdCb1atpZG1J8Y9AT101C721KBpz
	 q2DWTEkCVqxUMAPvTSlU3GkO6w2XDcAE/05lZREMTH2gG0vmouQjLyRJDWmwjNxgCX2za
	 LcBya7b76+GHmbTxnMc8BOhuvR6IvQxSKW/TXSEzZHSWpPlNoNG+/AbBKJSHKKjPmdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617790;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=wGzkQw7vVmAMdz2gOfdiRukStJgYEqdSAzg2+s56Uls=;
	b=02qeCSShgkLsrnp1ETM8gdEBwhVhPcyOkp+z54HhOm+ZStHCUiRZBf5KUmiAhznnSHzw
	 JrukAWlJL+wLrCVEkLC+kHxMCu0rCmayN6X59F4JjmjLqL5WNxVvGtZ+6eWiosNGMtMxs
	 nJRVSR34qcEi//q2HBGzHznCtFEqRFti0F2R1wiNnwCdnhVv4KJBX6ppkNO4AS8Azr9mE
	 ASWDLuPZJ8vmBBDDUVGPPYs+JlmKQziTxURkX39993lrLHJ/RT0qw76BUhMxvys2jfV0g
	 +KGuuXR/r6s1kE+tj3bjcyBErqruAWozI18wcEjgkCdhZJ9ensbVRfaI+sthL5lMCpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mbaO0Fj/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF77606A32E;
	Fri, 18 Dec 2026 18:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbaO0Fj/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30DF71F000DC;
	Fri, 18 Dec 2026 18:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617789;
	bh=wGzkQw7vVmAMdz2gOfdiRukStJgYEqdSAzg2+s56Uls=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mbaO0Fj/LWJEhzIcBbcSYg/8ujhgaj2qN9Ann5zgCECDswKPlpChcjC5oPvKZMqMh
	 ge0pU/4htwlSIPUwS7ZVKBYe5q5JmJmdQRxLPQI3Oh26UG11QXyhgohrSuMPbzSWs5
	 3lcuTe4MDIgvfxxaFQNp2LFe83UX7C5abBXzEABvM7YEADGEHYSQ2bVZyPJZpk0Th6
	 SvJVWlYh7icT0xwW+2+E/4+Qgf+iMOT3KAJLpbEFl0x3v/+OGkjRjLBtrsF6ai1M1r
	 fnn6bvsUc89neStXjelPfe1zNXWTG4esWKqrVc8qCtbk1JAPEhbAvIRE61CeArs+pc
	 Sbe0VG0oxEHsw==
Date: Fri, 18 Dec 2026 11:16:25 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Nick Desaulniers <ndesaulniers@google.com>
Cc: Nicolas Schier <nsc@kernel.org>, Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, linux-kbuild@vger.kernel.org,
	llvm@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] kbuild: Move clang's -Wunsequenced-volatile to W=2
Message-ID: <20261218181625.GB2122431@ax162>
References: <20261217-kbuild-unsequenced-volatile-v1-1-996659b09cf7@kernel.org>
 <CAKwvOd=gTMhwtkRB-adDSKCBq5Uzg5n+MHeeE7Jyo1dymZSSSA@mail.gmail.com>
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
In-Reply-To: <CAKwvOd=gTMhwtkRB-adDSKCBq5Uzg5n+MHeeE7Jyo1dymZSSSA@mail.gmail.com>

On Fri, Dec 18, 2026 at 09:49:50AM -0800, Nick Desaulniers wrote:
> On Thu, Dec 17, 2026 at 3:36 PM Nathan Chancellor <nathan@kernel.org> wrote:
> > There is a proposed fix on the LLVM side [3] but there is no guarantee
> 
> Ah, good to know! Subscribed. The distinction between "indeterminately
> sequenced" vs "unsequenced" is something perhaps super nuanced I
> haven't yet groked. In plain English those are synonyms in my book.
> I'll let the WG14 folks clarify.

For those following along at home, from C11 5.1.2.3.p3:

  Sequenced before is an asymmetric, transitive, pair-wise relation between
  evaluations executed by a single thread, which induces a partial order among
  those evaluations.  Given any two evaluations A and B, if A is sequenced before
  B, then the execution of A shall precede the execution of B. (Conversely, if A
  is sequenced before B, then B is sequenced after A.) If A is not sequenced
  before or after B, then A and B are unsequenced. Evaluations A and B are
  indeterminately sequenced when A is sequenced either before or after B, but it
  is unspecified which. 13) The presence of a sequence point between the
  evaluation of expressions A and B implies that every value computation and side
  effect associated with A is sequenced before every value computation and side
  effect associated with B.

  13) The executions of unsequenced evaluations can interleave. Indeterminately
  sequenced evaluations cannot interleave, but can be executed in any order.

Certainly language legalese but I think it sort of clarifies the
difference and I can see why it matters for this instance.

> Acked-by: Nick Desaulniers <ndesaulniers@google.com>

Thanks for taking a look.

-- 
Cheers,
Nathan
