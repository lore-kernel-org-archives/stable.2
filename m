Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796503393;
	b=hPBUfJDnNWBwVTEMtybH37mMefiapXBDe56woBXPHMlKzUlWYfkPEE1TqN/mn5AIKDQ+
	 mW3xNBN/ygYus+dzDIKDOnB7iLRFQRVNKpu16j0WaRVFGHUHXKCZUm0HnwNzdm9aDy8l/
	 kAc+j6NQOe2GwSopvOA3vpcNYTrfOnph7repr3qqDW2zTzPiRPu/2aeaynD1fczKYiAkc
	 cKx+vJcQvI9MVboIPU9y+a3Ert0HFYIxT8s0gFdEWuucBjZ0xJJLnXUOZCCrHVmIV+7Ab
	 VkrSkBqjnvmRZE/kslpjOQMLxSmwbsHWpMzO7jXJwD0MNiXKfCaxjqLWSV3gY25GZAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503393;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wmYHE31BrBsIjTlS4IQWuRf0vQQkJrGTc24GqoxmipQ=;
	b=LbGzYHS00AjnM4+TT4YSx6kpZOpOJPtN7Z3JGkFVJUoIA7pVELwkJKzAuLijxLxyDTxa
	 +GEN3ezW9xnCTziUlIAx8nxCLQGDOM+iA/u43oelTDHXkXmYubifyRg8Rvpg5l+EReyXo
	 oBA2xbhz9HYi9ABFizOS1NXfwtjPmlYf1NqqpnA9ebWcpLVCLeD2G6FRue0gyBQ6r3PFv
	 owkkMvCa1Woa9Kwls+PqrXKKSBZNxVBhUPQZpVfPeFxN8Nff6AjpAtgIxevOLZPyACdF3
	 4V/szTbgzhDUuDEqt4Topjd2Uq4KiusZMhG1KRHYUQMZ3WWhiuqCiUCMMzBSSn+94mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kwU3VARE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833EC606A338;
	Sat,  5 Dec 2026 20:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kwU3VARE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4E31F00A14;
	Sat,  5 Dec 2026 20:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796503393;
	bh=wmYHE31BrBsIjTlS4IQWuRf0vQQkJrGTc24GqoxmipQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kwU3VARE3zfM2ByTssRMiNw7MwZq7KZzEx3a+NnlNDuXdGISOqYJWwiaNAqi89zuu
	 TVDQs+9FH8/HVtJOlyZyhFvtMjJN+beZNjdJ2Magp7GJ4nBrbOOrvXOxPh4lXMVPx5
	 ibrdOTjbBih248PbJk7WdWtx4kbVWA4jk6KsW9dU=
Date: Sat, 5 Dec 2026 21:25:24 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Konstantin Sinyuk <ksinyuk@kernel.org>,
	Koby Elbaz <elbaz.koby@gmail.com>, Oded Gabbay <ogabbay@kernel.org>,
	stable@vger.kernel.org, dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: Fix timestamp record release on reset
Message-ID: <2026120513-showman-humbling-e729@gregkh>
References: <20261205063651.2523441-1-praneethb2002@gmail.com>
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
In-Reply-To: <20261205063651.2523441-1-praneethb2002@gmail.com>

On Fri, Dec 04, 2026 at 10:36:51PM -0800, Praneeth Balasubramanian wrote:
> Notes:
>     This was found by an LLM-based audit, part of research at UCSB SecLab.
>     An LLM turned a kernel comment into a rule, and three LLM votes checked
>     the code against it. The fix and changelog were drafted with GLM-5.3,
>     then checked against the source and partly rewritten with Claude Opus
>     5.5. I reviewed the patch and take responsibility for it.

Note, your "audit" was pretty bad, yet you sent out a ton of patches
without verifying anything first.

Please respond to each one, and ask for them to not be applied.  Then
take the time to do this properly, i.e. do one patch, that you have
tested on real hardware, and get accepted, before attempting to send out
any more.

greg k-h
