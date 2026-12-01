Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131259;
	b=f3X4/5QisPstsEAErLcSLz9UBDGKa9YrB8NCDkJ4DWGXyFSyX8VaeZlIeEcpOl/ff1It
	 TDoPzwuuX5klNMSx3FMeIQEjx8z/iLoVLZgJUmJ7E3yKnDgkfwtYZWfEU9cv+8Wtnajp+
	 TzTDYWB7So1BlTwg53wyt+5LLM319gjOGzMbZQqdYPSzMR4uUFOLNmuTdJliXl00lxWlx
	 BQZ6U7PQcsG5sb8YqwAJdg90keLM1Ffse9yNjja5KgH4VSfY122ADl9ZcnYG8D2NekESo
	 R5aIwIQECyEaVOJpFU2hGD9HH5eGAovovTkvt5aiLc5pnzfFLRuKvY0VzmoMEhpfrkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131259;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=qREm7rIOkM3IZ8ui6wuHMBsGjdn6hyUugHSytxtKsLU=;
	b=kTtZoCjAEUI62D65NhFCm8L3pkBsi55jnnZecsasvxhjxsgfnuGUt/hIlShagfzmOOgN
	 Q5fsxQM0iqfLFdiZ6cugvFoImdYz0BGwpVDFrP2oU+oJj8MJDEHDGDeDETv1C/PXbgDAq
	 13PKEG/0E2uRHvN8+wgjS7DBqzPWWS9Cc6tA5GsYm8wYG71ODKRWiylAe/8aUfTMjGUO1
	 5tr9CqHGTBGmzskv3Z21cLyjiEllCOF5DgGO2qPs7V/6vhW2c+YhhY+wDTHJvtYcoJIxm
	 BwtvjjC+Lc3Y7R5zb9ztu6FkM96j7mtjehKJB4h4y3wPPcxlG/wtOadZqv/hIM8JE8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRwXBTRH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34456606A32E;
	Tue,  1 Dec 2026 13:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRwXBTRH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DBB11F00897;
	Tue,  1 Dec 2026 13:20:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131258;
	bh=qREm7rIOkM3IZ8ui6wuHMBsGjdn6hyUugHSytxtKsLU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JRwXBTRHoZS6rD1RKrgUbxonu2yICCrvtkK7l5Y6JIOsDdaPucLf1WAbAIgX08L+I
	 Ll2q6a1NbVGrPbJZ0AKrPuuvw2oxA4axHWP9RvpkiuSIc7STicCRkHSkupPU0dqsfw
	 gLhwDYCQlh6xVwy+ZbIS5xaCeOyfYLF/5YvU0Q1/oMScOGSCi/ndA16EOHzZNzSsJJ
	 3KNQcUuD2SGm0oYqlEfqEmeXIzWkos//W6LecykaJP1tu1lDe6qup4kkNus5xB+bxt
	 o8lUf5EBbQEa5CvaeLclmHwWZ34K6uO88GJfBk3DA3o7iC1bUbtNYdvhSloPLhPTMU
	 4Mkp2SvkUr41w==
From: Christian Brauner <brauner@kernel.org>
To: gregkh@linuxfoundation.org, tj@kernel.org, Fan Wu <fanwu01@zju.edu.cn>
Cc: driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20260828040348.1809278-1-fanwu01@zju.edu.cn>
References: <20260828040348.1809278-1-fanwu01@zju.edu.cn>
Subject: Re: [PATCH v3] kernfs: recheck of->released after acquiring the
 active reference
Message-Id: <20261201-fiktion-ewiggestrigen-saugt-3aa14ea0f6f7@brauner>
Date: Tue, 01 Dec 2026 14:20:55 +0100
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
X-Mailer: b4 0.17-dev-04696

On Fri, 28 Aug 2026 04:03:48 +0000, Fan Wu wrote:
> kernfs_get_active_of(), added by commit 3c9ba2777d6c ("kernfs: Fix UAF
> in polling when open file is released"), tests @of->released before
> acquiring the active reference on @of->kn. A hide/drain/show cycle can
> run between the two steps: the drain path releases the open file, and
> the reactivation lets kernfs_get_active() succeed again, so a file
> operation can run on an already released open file. On the cgroup
> pressure files, the poll callback dereferences of->priv while forming
> &ctx->psi.trigger and can hit either stale, freed memory or NULL.
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/1] kernfs: recheck of->released after acquiring the active reference
      https://git.kernel.org/vfs/vfs/c/8996b7c8174a

