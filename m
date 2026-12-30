Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637518;
	b=1ZRnhwT9wDXZAK7cxlEs94TY9C8XWGap5VmA83wM3fkaPMmhvz5fxMaA0NAfNEX1CnOf
	 uZkje/Yp5wRQ+iRbkG1lKoKvffKcI3MoGpjSxxbNmiBAm8JI1cQw8eojVtKK+fp3zh9oV
	 0WfrxTYrp/8AQyIDKXDlA6MtgU/SXXaDtSUROnER2ylMAcxnp217Y+/kVdYTUmhC4EArl
	 yeXDz5mwdqLPOj6YXxA9TbtBpM266Mmqsr0OjPXXMNLXcOLFKg+qZyZSNV2usgrSYRXcq
	 lsZ5y8sJqlDj9Dw20FSith4Z9UXDsXz7E0xnWTeha/RqM7BIutVewNzVqi4GtqMbn9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637518;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=D7iDozV3HP+hdnrvBaEGqnlQ4UF7ekQlEJ6mLeW2lnI=;
	b=cK4InxEt7gQvGdXCldQBfuaWPx7PadAgYMgtxgb2e7KxomFyRoUB8NlcQfySRgwhgKO6
	 uA7tCHb58jHOs+9cgrrFK7r+scagWC2nA3SfXVQYegIZhZ2aaUIAro4QpHqKBqT/2Uoku
	 wzySat5c/ju+HlzU3ulSnSLA/BBWSjTKH+V3VxOYyKI7f6rBitEzrchxkGIHW2eVlbYvD
	 Za3IYT3dALNLF8ZjSR13NGGKVRZVJwaAU5OCxHxFLJvvnbnCvfuzsGMwMQ6secUt8fYql
	 s3ioGeOMr0N9Ym4zrPf5JtOZG+vmuSd+lMmpcgK8eTZid/QH3Xc0BjlDxW4K/kM32OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6O75sV+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE347606A335;
	Wed, 30 Dec 2026 13:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6O75sV+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF3181F000D9;
	Wed, 30 Dec 2026 13:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798637518;
	bh=D7iDozV3HP+hdnrvBaEGqnlQ4UF7ekQlEJ6mLeW2lnI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z6O75sV+x/fnAANW6ayeOQIdQtEqOgIc+pbCUjuu9uncY9hNvUCKVRdSI74IMzEAZ
	 In8/o4FoL0dbUhKZ7Pg/gVV2XR9H4n1o74sSjNKD9hK+tXA5liK9Hr8W+9rQCVvqJq
	 FxhDTFS1fXxxLtrjTXjGHa6JX++YzV925NrRGbdk=
Date: Wed, 30 Dec 2026 14:32:31 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
	torvalds@linux-foundation.org, stable@vger.kernel.org
Cc: lwn@lwn.net, jslaby@suse.cz
Subject: Re: Linux 6.12.124
Message-ID: <2026123052-passably-asleep-5e84@gregkh>
References: <2026123028-amusement-survey-0212@gregkh>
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
In-Reply-To: <2026123028-amusement-survey-0212@gregkh>

On Wed, Dec 30, 2026 at 02:19:27PM +0100, Greg Kroah-Hartman wrote:
> I'm announcing the release of the 6.12.124 kernel.
> 
> All users of the 6.12 kernel series must upgrade.

Just a short note to explain why there was a "no -rc announcement"
release for 6.1.y, 6.6.y, and 6.12.y....

I was trying to take it a bit easy over the holiday break, but the
constant "why isn't this CVE fix in this older LTS kernel release yet"
emails finally wore me down.  These releases all contain a few handfuls
of known kernel bugfixes that have all been in newer kernel releases
(i.e. 6.18.y and newer) and so users of those kernels have benefited
from those fixes.  But for those odd users who still rely on the older
LTS releases for some reason, here's some releases for these issues that
you are now free to upgrade to in order to feel better (you can just
ignore the other few hundred unfixed CVEs in those trees for some reason
just fine allowing yourself to stick to these old kernel trees, so hey,
whatever makes you sleep better...)

Anyway, that's why these are out, and yes, anyone still using these LTS
kernels should update in order to get these fixes.  Normal -rc stable
release cycles will resume next week when we start to dig out under the
huge onslaught of the -rc1 merge window (I count over 2500 cc: stable
patches so far in that release, with I'm sure more to come...)

thanks,

greg k-h
