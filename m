Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131763;
	b=j/vq27YDkU7WXC3mMH1fVohAqXNscqFsCJQQspiw538Y6SBgqGyPhSNYTp4iPkUctTZR
	 3Ej/qWu0tYsiW2M765HkqTVV0zzkPzCThpnAh2eWZZgbo3YiOeXDopyu0IwAcYuFODvD3
	 x2jqP+3iFVcQFwoWZqlw6uhByceYIy4wY3/vbzB539jShtVmUywfEZ1FpaVWniFhyrSZh
	 k9q6jhNXmxWzGcOxNWozQ+9k+sEBLFxZeKG80JKk7fzfXHV6t96Apgn1gkw8SIswO+Xkt
	 GpO6xJPXNnpp60c8/TaetJJLMkJAwMQcByYF4QT0YbDx/CdYdYbS5WNBGM8EjvQ5VAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131763;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=VQ41CSI+Zt8IJFvZp/066exV5zekMAsrOqS3eq6PWuE=;
	b=oaX5ex0nLk3SINKiJR2lANJgMAtDPPMPD9H+NIwHYLLLuJgQmVTm+3E/yM0ScRCy9/Cs
	 PIK8XiHvbXZm10B81VRywzqctJN/ODEAbVjS23q1NKAf6w1JRzHcJSj5WZyQOzQmFN9xb
	 Ns9qxiAqeY1EGdRCYa3XN8AL5WrNT4teMjT3Z2nAXbA9Z2giDNr5aFTnfF04NjryhjegI
	 cm0gJvCEneeOqUH67C1ZqhGHRaT+gd193OfKjDQmrWP5kBxe0BVrKOcXONRJDvENGRX58
	 ZS2K0kfdy+2IL0bpyUSURm5Gqn+KdzvLbLV3E9nEqAn2oK7fz63rlSu16+uDaKFi3Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCb5Z0Je;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AFF606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 17:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCb5Z0Je
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 592A41F000D9;
	Thu, 24 Dec 2026 17:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798131763;
	bh=VQ41CSI+Zt8IJFvZp/066exV5zekMAsrOqS3eq6PWuE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NCb5Z0Jep1zbauUn1hCfoOQ54RuZ/HPEYXjCejTTwOFFrd3mKihQJ0TpzBHk6d7nN
	 w42m63JSlfufH3RkRHKw5oA0PvM2LwDxNSpq68/WScJzTWbo1ndKQlYMko76A6vueV
	 1QP5ZpITa63aii7KqvCUDnZs7SRht6/yJys6A6hDpd9i/XBkvnmyTGmSCkPvWRjewk
	 m9cSzpnDf4TMtoJ4Oz42ih9zaUWr+IcQ41/2CJw3IUsA2UW+OvW/GnEQKl+RQ/BstL
	 9FB2erq94Jpx+UqHx8cDHqS7n63dB4yF49Q9FVqThMv++M6aQoH80QcEnKA8I0VEbn
	 dPjR7+nKugoqw==
From: Lorenzo Stoakes <ljs@kernel.org>
To: "Liam R. Howlett" <liam@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linux-mm@kvack.org, Manas <manas@hacktron.ai>, stable@vger.kernel.org
In-Reply-To: <20261218-fix-dup-mmap-pgoff-v2-1-1f9e0e4284a8@kernel.org>
References: <20261218-fix-dup-mmap-pgoff-v2-1-1f9e0e4284a8@kernel.org>
Subject: Re: [PATCH v2] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs
 on fork
Message-Id: <179813176004.757838.1057654629190181993.b4-ty@kernel.org>
Date: Thu, 24 Dec 2026 17:02:40 +0000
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
X-Mailer: b4 0.14.3

On Fri, 18 Dec 2026 11:25:24 +0000, Lorenzo Stoakes (ARM) wrote:
> On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
> child, leaving it unfaulted, but retains the parent's page offsets.
> 
> If the parent VMA was faulted in and then mremap()'d, this violates the
> invariant that an unfaulted anonymous VMA has page offset equal to
> vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
> should the child VMA subsequently be split.
> 
> [...]

Applied to mm/vma.git (for-next-fixes), thanks!

[1/1] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on fork
      https://git.kernel.org/mm/vma/c/2ee154cee442

Cheers,
--
Lorenzo Stoakes (ARM) <ljs@kernel.org>

