Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912898;
	b=uIyzpD2/H5pFV+Us+EMVzwCMAUs7CzMe6+M9LoJ7vJYW9lL/radrx1rD6Wt1GuhCmZsJ
	 7nzKrYPmXWOjyHtrF2XBrfC+FRb2UbAeI3YEtAmXvQZUlqPjlqLjUQXnSCsoMZp3Popr0
	 T9g7c2MdsSKMqQfcyBdOq1ivHFglRHbkCD5DZNz/rtuRg9i3xNBdJ8cTjBTlFHkRBdYvE
	 ltBtsVdPj2+ewhw05Z1cmmfQlAjrTsMYIyovAkwehjaIzdmbTPyxeQRTldHHGhEKFKETT
	 j5fBHZ6MDqq41gflv4u3KWgKfrXEgXljY3xHfjOJOeroeVpmb4fhRm4cLWPi9+E16eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912898;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bN3eySNHQkgQO6bnzqP4r3PQfzw/FNLtLbrHSWwhN+c=;
	b=mx69M1Sndt3IS8XscjalM8TwPswnK9Zbw1wkJb9dXR3p2YkgxEnBk+Ao2njEXEiYnCo8
	 xeqjG4j2QwcyExBvRo3ckD7hkXt0pJPYcWuCeUlrZ3q0Q5rGNgZhoYT8y3CrpYuM9ZUHc
	 6SEtBLy0CqoFosS1+ejqUmeIBo13hMqVbgKHbobpspLtYEahRu19qEYOVIyGdpb7klhuR
	 qLLGsXANqOwsNYI2B9ahJOzGCzaH6yWbxt/bG/JhuJbGnE0zZ0XIvPo5yH2rccQABY+Xi
	 SMfaah6PVaEjxKVR9IarqxD7TfIfJXLTteMZQLtAoQMqDyHqiO74KhksqIB/UHA/kaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2fJGKHfG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984E1606A31A;
	Thu, 10 Dec 2026 14:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2fJGKHfG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A17471F0092B;
	Thu, 10 Dec 2026 14:28:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912898;
	bh=bN3eySNHQkgQO6bnzqP4r3PQfzw/FNLtLbrHSWwhN+c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=2fJGKHfGrnmRfMTKGVal4Qc2NY+KO64/7SILbvVT301FJ6eAVVvF7YjdzMK8ScrzU
	 dVSbXH/EPICMIyx+Gi2GNp8PIPhx88yElptGR/KqoMGP+QUy1KgC1mWgl22wsCoXM0
	 MuayIdDmrCD9GAHxYIsJESpx5KtYAoC6a3HcYSsE=
Date: Thu, 10 Dec 2026 15:26:18 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: stable@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH 6.18.y 0/2] io_uring fixes for 6.18-stable
Message-ID: <2026121002-tutu-thud-748c@gregkh>
References: <20261210135042.1301374-1-axboe@kernel.dk>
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
In-Reply-To: <20261210135042.1301374-1-axboe@kernel.dk>

On Thu, Dec 10, 2026 at 01:50:40PM +0000, Jens Axboe wrote:
> Hi Greg,
> 
> Here are 2 io_uring patches for 6.18-stable. Patch 2 is the fix. It
> went to Linus in for-7.4/io_uring-20261021, merge commit fa899d500a0e
> ("Merge tag 'for-7.4/io_uring-20261021' of
> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"). It has a
> Fixes tag but no stable tag, so it was not picked up on its own. Patch 1
> is a cleanup the fix needs in order to apply. It went in
> for-6.19/io_uring-20251201, merge commit 0abcfd8983e3 ("Merge tag
> 'for-6.19/io_uring-20251201' of
> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").
> 
> The series applies on top of v6.18.67 plus queue-6.18 at stable-queue
> commit e962a576858c. It also applies to v6.18.67 alone.

This, and the 7.3 patches, now snuck into the latest round of -rc
releases, thanks!

greg k-h
