Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357332;
	b=sG8IqwHmvzZURFhOdJELSt1AQ8HpiLticreuHGGtNkHlmo/n8Pul62wsH0kqBlFJQAyh
	 FfRVR0W9/sb/cFJ0b6Tq+M65/1yy5OuMBcteQaCM0TbaR+lAU68cBIPnnLHu+E/1Unkha
	 DVLS+V84PU0svZkOtp8AUnlgV6q/nRgswBr7lR+jRZ2syWViQ0c4NWRjeWLtRob3VHPKf
	 AmQFq4ELZ/oBaEL7u4BpTQMP8r2gwj2cHyPkf6NYuOU395kdScA7UmpHoUlNPiXnssiCK
	 /fyckX2I3Vd1dUegmF7CusI5+oSknvyHf8gX5mNdWAX5hmsMhFFXBv8Au3CL0IOZJ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357332;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uZHWxrPtq934kYVuKPBsYHH634qCMK+a1RztJqmDFyo=;
	b=BlAGxKWElqqFtxXmMpgzO3mKE2CRLE5OQjzdQbXnBhX3iKrGQQ07Dz3IX4Mtd2atm9mF
	 3qBC7iiBMS79zsGWjhAfvWo61+vT+TfTTesdJdQydl8VF8/s3bOVs8Dp2TBL1Ol4HR7S2
	 1Gd520VAmEcvfmDBiWW+/fGCHNC5tFefu8GnkjhCsFeOj1LfZsaVHtWMg7KuFGXeDwLab
	 d9eN8pykj9FpRgWmIezgHrFcSPp/iNd4UunDrDj7VVAARqR15bUZQIQYFgAdO7fgExlvm
	 UQUuorlTaAvjm2LoqMdn80A00uxNBYC+WNdqH3HNWYmY3djtqjgkMhkclNk4EDDnQKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=i7DyBsJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315B2606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=i7DyBsJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B7E91F00936;
	Tue, 15 Dec 2026 17:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797357331;
	bh=uZHWxrPtq934kYVuKPBsYHH634qCMK+a1RztJqmDFyo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=i7DyBsJzbOvmQoK2kT5ub69vCACz3oY5H/Swp1+Kf4QAAOVRb3DMFXJgkjCuhEZyS
	 YFYjDfDWmr9SUN4gMCXiKtDJYV9Jd0V2pQOVqDfLgDS8ialn2uJlIw61yxEjE9QGQb
	 t3pRJopFPNWqOucpZNFW55UAzhOOE0G64zIDMVaA=
Date: Tue, 15 Dec 2026 09:55:30 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde
 <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org, Donet Tom
 <donettom@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, stable@vger.kernel.org
Subject: Re: [PATCH] powerpc/mm/radix: map only the requested vmemmap range
 with base pages
Message-Id: <20261215095530.6c3d5868f92710a27827e1a5@linux-foundation.org>
In-Reply-To: <ld5qua2h.ritesh.list@gmail.com>
References: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
	<mrq8tr0b.ritesh.list@gmail.com>
	<BE6E9BB1-3A0D-45CB-898E-5E670A4430B0@linux.dev>
	<ld5qua2h.ritesh.list@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 15:42:22 +0530 Ritesh Harjani (IBM) <ritesh.list@gmail.com> wrote:

> @Andrew,
> If you prefer me to take the current change and propose a v2 as per
> my/Sashiko's above suggestion - I could do that as well. I would like to
> retain you as the author. Let me know if that works for you.

Go for it - treat that patch as a bug report.
