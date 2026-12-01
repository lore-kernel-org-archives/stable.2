Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129215;
	b=i/5M8W7xVWhs5Ef8DiOdQezvkqP++gGAREjWBr6BByyS4gvYrVEsULjbY7kCCBXK6a06
	 ONkepTEKIKlq3Q1Q+QWY9Avf7sRkWdaeC2E+uiLnrYYklX8quE6YW4FFplEiCH/6nkre4
	 +rjaseLKqEFSkwiF7TfLi0zM6K5FnnX0qnO0IBJHJ2Qu+qWrBYr7gtMSsRBnQ5fU+5X9o
	 4wgTWCKufPiEf0Dp3b7WODnKRHFdqujQrpY3fo3va8j7uh5N9KjPjBShj4hdlBkDMKz+h
	 sDHPaMO4Qudmf4TclWCA+ksmDG6RnJ3FwFS/t2ZyVNwGco+5iZrvB5gtwrOCToR5HBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129215;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=xeVCes69Mf10JYiYbwm8s4JC6knlMOSqFwSwr6ETRX4=;
	b=Ldj2/0s6zYGNzL2Yu5PXkweoNICYCx7gS1sCx5YTBNCmTqxXdDnZOT2GNPZ24emXf4ro
	 dI8xfN4Alveh34G8wrpueffhQ66uL0j/e1lqBTF6zK7FKutXw+jLGOYddi/9XcxkbogIH
	 ageOPcP8Cbnaxdu7/x4QhfFuBqnl/fxrJ4KgAWFmHSqVqprhPFF+vsc38zDqSO+q/q2QY
	 W6TVJxyL70aLuPOV2mdDrTGClBiXwWjyGnS4dP09tP8WkFxsxUKKvHehpPPcBbLk5r1xE
	 1Gxay4w21T/qOIaljF1RHCpCQtYclewkmnJ5vyCG0/SYCio0tOapq0LBHlZ9+e5BQwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3VsFLZG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913BE606A69A;
	Tue,  1 Dec 2026 12:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3VsFLZG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3AA01F00893;
	Tue,  1 Dec 2026 12:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129215;
	bh=xeVCes69Mf10JYiYbwm8s4JC6knlMOSqFwSwr6ETRX4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=c3VsFLZGiqJNIAFhgz2ZQEg/fBfJfvKJVx5oCXdQZljWamwxEG6GzGE34So/PEYca
	 jvpuy5vZl84YaJSQYkDdHSFL4TbuyVIs9iMhTM3wmCIeRJLFHCKrbC9Povyk4O7rvd
	 wvbv14VNXtXfiu4b4NCH5Cnw7dBv4/SdOFzL0YhP6zvCLOHFIUZCJ7cKiq83LUT6XP
	 LzX52/KW+sfBG/nkXO3QpY7K/xD9sNAUDBboGZiUsb5Md+whT9GYJhRM26og8I6pdJ
	 YKF3Gh3e/TTxmw0pTPkP+RsphXNj+lUebyJuH/ahl6SKSSriOo70IaY0vm7Jq4P/qT
	 pAbZ75JIn1mGg==
From: David Hildenbrand <david@kernel.org>
To: david@kernel.org, xu.xin@linux.dev
Cc: akpm@linux-foundation.org, chengming.zhou@linux.dev, 
 donettom@linux.ibm.com, kmehltretter@gmail.com, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, stable@vger.kernel.org
In-Reply-To: <20261201074524.539495-1-xu.xin@linux.dev>
References: <20261201074524.539495-1-xu.xin@linux.dev>
Subject: Re: [PATCH v5 0/3] mm/ksm: fix ksm_zero_pages accounting on fork
Message-Id: <179612921262.21066.12624453181739083039.b4-ty@b4>
Date: Tue, 01 Dec 2026 13:46:52 +0100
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Tue, 01 Dec 2026 15:45:24 +0800, xu.xin@linux.dev wrote:
> From: "Xu Xin (vivo)" <xu.xin@linux.dev>
> 
> Currently, fork() wrongly inherits the parent's ksm_zero_pages counter
> and keeps the KSM dirty-bit marker on zero-page PTEs, inflating both the
> child's per-mm counter and the global ksm_zero_pages counter.
> 
> Patch 1 fixes this by resetting the child's mm->ksm_zero_pages to 0 in
> ksm_fork() and clearing the KSM zero-page marker when copying present
> PTEs, and documents the behavior.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: ksm-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/3] mm/ksm: do not inherit ksm_zero_pages counter or PTE markers on fork
      https://git.kernel.org/mm/core/c/61da5a94
[2/3] selftests/mm: fix false-positive and racy KSM fork test
      https://git.kernel.org/mm/core/c/1277a157
[3/3] selftests/mm: verify ksm_zero_pages is not inherited on fork
      https://git.kernel.org/mm/core/c/56e0ea1b

-- 
Cheers,

David

