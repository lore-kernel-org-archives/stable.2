Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129813;
	b=naLHBiOiE3eBgF9HR2cvvKXIYzTbHyJBWfMv2TUltmi8Kc85UyJjC2odvh3VZFfuOzS4
	 dy7KhnDawcCu7btGcVL+NfUuh2ujNXYnRrWCJkFWbN3OS3MGonAyT/kO8S9+LKVy+6xH3
	 HzmjAddmwA53ZEV9m6hrRAe67JCVtWjW/TAF33RAD7anJQ1+q9GHt1qnxGr+Fac0cygH7
	 CJwyqAUaY09LI0RQ4sbj9GEns+KYWPCCGQhXGVAadGTVJ8QIHCGqhMwkvMBCnP0YGySPH
	 3ZZB/nXc+1qllyfSIFLcve4wJd2wN13alRFDD//clELfhfx6Q0FBzVh3Ijzo8o08Lrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129813;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=kZMbBrccnLlFq91S5h0HQQAXUkXfARqbz9yPaJ9w0OE=;
	b=Ni1xvKX/NXHcGjK8sA55wPUZy4wZfnPc4ERZCEhXBKRMSgkBVsHKP4ifgMaHjc5UKM+v
	 Hs10d+Z4ncpJ9+X4pioMAP0EpMlRUY+R2DG4MQmzDnr049ieHKYs6XlfQekmOR0SLKxI+
	 /vFGyoQpIJTc17r8BTAjL6dVfMG47rtFb12W7qL34BDk01n+tOHytJ9Axd2Uoaj8xUooE
	 e2qY0E1e3Yj6Iz2BuPFgsIfXsAYbSTVI2N1+gtxTCh48qAn+gWMhCBsK72UhyA19diLg6
	 lWM5T1bpfVt0Kq3rqjRVvvT2s8rL0LCcVQyBPSpWGMwChaSHDEwkqyZGOTvEuA8wEPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6MuluAE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A022606A31A;
	Tue,  1 Dec 2026 12:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6MuluAE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 869431F00897;
	Tue,  1 Dec 2026 12:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129812;
	bh=kZMbBrccnLlFq91S5h0HQQAXUkXfARqbz9yPaJ9w0OE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=S6MuluAEhCqa1dHGG/BsJ5P3/CNIRknPp+Qi71uTvzZcDV+EwJcUEGtR4r5QA+CKq
	 2gzC7olIhfCnxqxkMXUNAG+HxwV5ACu1o3t9e3gRpJCaofHcDauab06EJgM1s/KqGm
	 fqydYCZLK4WwJ1dax2FwKx9lSTsTTph46MUCLEnrr7WvDCAylj/cGLGXjgbcKywjQh
	 wWk6NSU+rdL2FjtYsBdG1l3u6TlvvIK5aKpAPjHZuEpNQ9Sh8+UIiRQ6f2BCYlam1B
	 1yCsb8CRgrFMlWtHeAXuwFFuHH82HCx/oYDZeHXrf022fX5CnX46TXYOZgegtVGXTP
	 XrBfxoibub3nA==
From: Christian Brauner <brauner@kernel.org>
To: Oleg Nesterov <oleg@redhat.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Henry Martin <bsdhenrymartin@gmail.com>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261123091329.3658965-1-bsdhenrymartin@gmail.com>
References: <20261123091329.3658965-1-bsdhenrymartin@gmail.com>
Subject: Re: [PATCH] signal: initialize k_sigaction in sys_signal()
Message-Id: <20261201-stadt-beehrt-tarnt-fa3990bfee74@brauner>
Date: Tue, 01 Dec 2026 13:56:49 +0100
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

On Mon, 23 Nov 2026 17:13:29 +0800, Henry Martin wrote:
> sys_signal() builds a struct k_sigaction on the stack and only sets
> sa_handler, sa_flags and sa_mask.  sa_restorer (and, on sparc,
> ka_restorer) keep whatever the previous syscall left at the same stack
> slot, and do_sigaction() stores the whole struct into
> sighand->action[sig - 1].
> 
> A 32-bit process can read sa_restorer back through compat
> rt_sigaction(oact), which always copies it to userspace.  The leaked low
> 32 bits are stale kernel stack content, in practice a kernel text return
> address, so the two syscalls reveal the KASLR slide.
> 
> [...]

Applied to the master branch of the vfs/vfs.git tree.
Patches in the master branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: master

[1/1] signal: initialize k_sigaction in sys_signal()
      https://git.kernel.org/vfs/vfs/c/792614349ea5

