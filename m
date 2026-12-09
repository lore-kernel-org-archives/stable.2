Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846112;
	b=BCRu2F+fWibjjkn46aGIHLxEy3AjeptJaRVWP2sI2ZxP+U+t/HpWW6CePZGgwfCtuIqX
	 VxKfHk6wISPcElFI2aqQnTxgCNNt061MPn9+EiKB6VJFqyAF8XSY3m0WHH+mUqcbs970o
	 An9Xyr4Znns9HKb5rUn9I3rPMNc+pxA5mu7q58wQ/uDr3wGnXyzI5zbhEGfat5HawPb46
	 Fo+bESj+IMx0vIcfOaq2AI5hTm+f9O6bvBVNdmH1LQbZzobZ7q7gO6d3A6lUpow3rEDrl
	 QYdY2g7etuxioHKE7+fNyifAISOO5TxlM6KLGCtkg2+Iga07JVwlkuWucaAWP+/CV2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846112;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=tbbMOae2i3j++NNEy+j2/uiCv7JEsAZ15+3LqvuEBEQ=;
	b=jrsvqbMMNLOrXCctNUsEz5VYszzRpYGaGiX8U2zfEj4CkWPPacMPRgACIcoUq1ZsI1NH
	 ukJ2kCi2EpGiNerZ5ifGNhNDT8WR8zK9yTw8m/v7g7J2BKWP91pZsYMtx7v7986jz1Z6v
	 x/PWr1VCF/Vw1Ly2YmHWkVeG7/M+i/FM0fj4Mzp43JusvMHPiLEF1JSz1e+AX/SS0+B7L
	 SUvHLbNzmq8e7nCjBDPw/lCBMUbhGUe7M/OOTUTE1yW5ctOsrPwM5Ycpye+h47MGpWlkJ
	 WsgcEWTPtfkFBdvc2eLn6g+ApJu7MmVRtm7C9Gck2xU4NXYMeKcRwlPZI8ZhQwCt0sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFG9TmVy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62857606A31D;
	Wed,  9 Dec 2026 19:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFG9TmVy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ABCD1F00936;
	Wed,  9 Dec 2026 19:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846112;
	bh=tbbMOae2i3j++NNEy+j2/uiCv7JEsAZ15+3LqvuEBEQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=KFG9TmVy7yYxvovD1kv7msqWiRMQltczU9LHP5cSv9R886B2s6havnZGXWnnLakKq
	 Wwlh1mgHcendsl8c0kYW6qPh7QGnDWsGbiTThFll2J4kBXHHVIUkteDxjXqF7ZF2mr
	 AOX77C9R3hBbN5FKBPnY4rwhJ3Qxt8+WbA2DGKjYFKuqZ7DIaMq2L1XGi9aLyWgYU/
	 XJDGgoadT3gnBpscDm0lvo3nT5Ma62AwQVrjb6lO+Lu5650qs/uoZxoNes3bDWb8RL
	 LOlYsuhsYUQo6CwkuOjl6s12/O+o25t+vBwdeMN8+AtcQpR9NYggVu9So1HoDTZD8L
	 K7O2UrW0ysAtA==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 73572198003A;
	Wed,  9 Dec 2026 14:55:09 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Wed, 09 Dec 2026 14:55:09 -0500
X-ME-Sender: <xms:G7IZa3cKa13Rbt-Pi_7ael5Hh7tO9M8c3MIMGcrM6RfvtI3Oc2V1KQ>
    <xme:G7IZa4AyPaXzWPQAvgH2wdH4hMfSGeAXO3O9Nlm_k1JTc6SxTvDLLpxY5cj8_J9s9
    EXKFav7-iVixqhIUZ1NCPV2rkInk-h0h_AzKPUo2q309-kwN3MVWGks>
X-ME-Proxy-Cause: dmFkZTGWJMleeywRXl/NM0IQmGD5+gDIZ2dSomGALResJpZfHRpFenYwThY9m8czKjwN5y
    N6CJnr8QtZffvea50kTadYDBP8qCEVgtv11lUU2CQeBnw+ftchQF54NDnsfUg+gzHKq2je
    NNEC+yFnLxqpJ1PlblwO8SOdmYGunV9XxC8yDLDh5Mxld/dg8t0ClDA+hJcCxIA8fE2h4p
    HW7ivG4UxbzK0bEUf1DRHFGGJoNCZVz+X+rd185rZk4ItOLu2PoiSSYQ6ZLi7C0ndFGr1R
    CuUbFgz72nyQcSZ0N8/05ALwx3mMdLGnqwTDmXFYllq4pEjt9NmiGsPtEcIHKAD2oGrBKO
    jU0cbw0wMFauG1wzam73gc6jHIljieimk+V8/xY18e8vto2bMpBCtu8otMzVNYQMQjwyfy
    kbcXvDj3kdDsK0He36cR5Ryd5Z8l5H/aYY2Sf3hZf4XK2ZXx0gQi8POkX4Y+bSwnoverJ5
    zypW46We8gv6f/3gYM1uvvF4qsdFFpCDQSo86u3u2XV0JO+NvqJSWXZTbRSwPw1tA3+/t6
    axfAuxfF9HWGa4ZoLILibJOsOPweGtpiHpaA8EpRcTOHbjyoA6BJDa6ntWbQi137rGr+Nx
    oYBqf9UM8jBVziPBXQnakdIpUG448cdCg9n1I9PSNWwrg6RZpKTKZJUQ5Orw
X-ME-Proxy: <xmx:HbIZa48ueGbQkCUggtMjx7yjs-Fd9NHD2iJT-FUJ_Q2PLwU6LIm92Q>
    <xmx:HbIZa7prBBi08ulBP6GLPW467fp1PXUxb3qYRqB_D_kTKjWSgDGD5w>
    <xmx:HbIZa9BwK9z95lemJuIXBQVJRQEzWzAOEYZs6LDGTuWenh8ttOc0lA>
    <xmx:HbIZa9zsZyScvGMxXT4VPh8De3RMWyexYhGVFWi3DdpHgJ70MyJMxw>
    <xmx:HbIZa61dIe22TShhm0kjDAB2q2MXaYlXpKKFMCcgBlrTake4HErivjYG>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CCD54F80093; Wed,  9 Dec 2026 14:55:07 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 20:54:47 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Nathan Chancellor" <nathan@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: "Catalin Marinas" <catalin.marinas@arm.com>,
 "Eric Biggers" <ebiggers@kernel.org>, stable-commits@vger.kernel.org,
 stable@vger.kernel.org
Message-Id: <10739acc-5c60-45a0-9e01-cedea43c1080@app.fastmail.com>
In-Reply-To: <20261202212459.GA2007483@ax162>
References: <2026120251-scarce-wrongdoer-3631@gregkh>
 <20261202201303.GA3614410@ax162> <20261202212459.GA2007483@ax162>
Subject: Re: Patch "arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h" has
 been added to the 6.18-stable tree
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Wed, 2 Dec 2026, at 22:24, Nathan Chancellor wrote:
> On Wed, Dec 02, 2026 at 01:13:12PM -0700, Nathan Chancellor wrote:
>> Hi Greg,
>> 
>> On Wed, Dec 02, 2026 at 05:15:52PM +0100, gregkh@linuxfoundation.org wrote:
>> > 
>> > This is a note to let you know that I've just added the patch titled
>> > 
>> >     arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
>> > 
>> > to the 6.18-stable tree which can be found at:
>> >     http://www.kernel.org/git/?p=linux/kernel/git/stable/stable-queue.git;a=summary
>> > 
>> > The filename of the patch is:
>> >      arm64-drop-stdint.h-type-overrides-from-asm-neon-intrinsics.h.patch
>> > and it can be found in the queue-6.18 subdirectory.
>> > 
>> > If you, or anyone else, feels it should not be added to the stable tree,
>> > please let <stable@vger.kernel.org> know about it.
>> > 
>> > 
>> > From a041bdbe1f3a8efa8a527a89c84d3771232b4942 Mon Sep 17 00:00:00 2001
>> > From: Ard Biesheuvel <ardb@kernel.org>
>> > Date: Thu, 29 Oct 2026 14:50:23 +0100
>> > Subject: arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
>> > 
>> > From: Ard Biesheuvel <ardb@kernel.org>
>> > 
>> > commit a041bdbe1f3a8efa8a527a89c84d3771232b4942 upstream.
>> > 
>> > None of the users of NEON intrinsics include <linux/types.h> anymore,
>> > and so there is no longer a need to override __INT64_TYPE__ and
>> > __UINT64_TYPE__ in order to make the definitions of int64_t and uint64_t
>> > provided by the compiler's freestanding <stdint.h> compatible with the
>> > kernel's. So drop the overrides.
>> > 
>> > This also means that uint64_t now matches the type that Clang uses for
>> > 64-bit quantities in the prototypes of its NEON builtins, and so the
>> > -Wincompatible-pointer-types warnings that are currently being disabled
>> > for all NEON intrinsics code will no longer occur. So drop the pragma
>> > that disables them as well.
>> > 
>> > Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
>> > Tested-by: Nathan Chancellor <nathan@kernel.org>
>> > Reviewed-by: Eric Biggers <ebiggers@kernel.org>
>> > Cc: <stable@vger.kernel.org>
>> > Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
>> > Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
>> > ---
>> >  arch/arm64/include/asm/neon-intrinsics.h |   24 +++++-------------------
>> >  1 file changed, 5 insertions(+), 19 deletions(-)
>> > 
>> > --- a/arch/arm64/include/asm/neon-intrinsics.h
>> > +++ b/arch/arm64/include/asm/neon-intrinsics.h
>> > ...
>> 
>> This cannot go to 6.18 without an adaptation of
>> 
>>   14e346032143 ("xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code")
>> 
>> for arch/arm64/lib/xor-neon.c; otherwise, the build just breaks in a
>> different way for everyone:
>> 
>>   In file included from arch/arm64/lib/xor-neon.c:11:
>>   In file included from arch/arm64/include/asm/neon-intrinsics.h:23:
>>   In file included from .../lib/clang/24/include/arm_neon.h:33:
>>   .../lib/clang/24/include/stdint.h:100:24: error: typedef redefinition with different types ('long' vs 's64' (aka 'long long'))
>>     100 | typedef __INT64_TYPE__ int64_t;
>>         |                        ^
>>   include/linux/types.h:116:15: note: previous definition is here
>>     116 | typedef s64                     int64_t;
>>         |                                 ^
>>   In file included from arch/arm64/lib/xor-neon.c:11:
>>   In file included from arch/arm64/include/asm/neon-intrinsics.h:23:
>>   In file included from .../lib/clang/24/include/arm_neon.h:33:
>>   .../lib/clang/24/include/stdint.h:102:25: error: typedef redefinition with different types ('unsigned long' vs 'u64' (aka 'unsigned long long'))
>>     102 | typedef __UINT64_TYPE__ uint64_t;
>>         |                         ^
>>   include/linux/types.h:114:15: note: previous definition is here
>>     114 | typedef u64                     uint64_t;
>>         |                                 ^
>> 
>> Ard, I guess that would be something like this for 6.18 at least? I
>> don't mind sending full patches if it looks right.
>
> Whoops, that one had modpost problems (didn't let my build finish before
> sending...), this one should be better.
>

Yeah that looks like it should work: the intrinsics calls are separated from
the module init code that integrates with the kernel APIs, so that the former
can omit <linux/types.h>

Can you send it out as a patch please? I guess it is still a backport of
said commit, only applied to a previous incarnation of that driver.
