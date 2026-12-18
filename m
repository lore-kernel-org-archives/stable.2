Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588503;
	b=W6E47VgN5G52jas2cyvdtyYOT43bZJjzcfbgRKybPNNdIJ0JgZA3vA0zAHhVEjAqhcbF
	 wHPp6kVwgFrAeFYRXtUXjXzh3BBlfZNW9GMhSaNicSB4rc+/sQkX0VKkUx+vdXO3K8hGz
	 265eBQFWu2ApuUWJoQGzpgE5ZRKwt/vEA3SePS2lbqOf0qVF9kC7tgEMK2RcRZu1RigdC
	 +7Jco/31JkaBD4k+elNxebqxMYSCHDH5dsCAFPFH/5nSYe9jmUx6cmnX9V+XsOaqhvdix
	 evTvPHebVuc1KYRjOP5IMj6YM5bKTu95+gi75MPv1YotIV1i7U0zWEJuByIF16pKdwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588503;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Y5OLww67lCYBCDyaFfZ75FquUN4tCeJmK0pnbh/OI08=;
	b=iV4DVMxA56kqjIQDxd8xqxqzV4dLs3JXU8pXcoGlTvZ81OXZOg4ccjeNSpIHEenhIgS9
	 Ov6blvdaCalrkJYqiQzKga0yq039Fm959p0iwcXqREHXLs63KlW/eof9mqqcMtCtOIzB8
	 8w0sv0QyY5boYIobivrU1hGZyY9UHXWpjncxtwryt9Gl6ThHkeUNLLFqZDxd9/We1dyDu
	 HOZldWqcJBVk8NTb8b9PBYPsrhSF2jvBqfhKbk7LDh3TLNXv7BGlKbhT6ZSh866vvs3oX
	 1/YSW0GIA9icN+9PXhMgBQIXlWyIQQqN8xtBnzfbhyNr8WFCYKQVj9C46UYZYt90mIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8M4JE15;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E105E606A333;
	Fri, 18 Dec 2026 10:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8M4JE15
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 542011F000D9;
	Fri, 18 Dec 2026 10:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588502;
	bh=Y5OLww67lCYBCDyaFfZ75FquUN4tCeJmK0pnbh/OI08=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=K8M4JE150a0GRPLta6Jm11UoHuKy7txKLz8zboc3ERbhfXiDqHJ1b6uiqykjzSLB/
	 6iqS35Tq8KPzAJI9KwT0TKT//g/zq8eum5Wxx/bykzz8UUigzi2jpNomIKr4Sj6Zj6
	 0w0K3isTKi6ByBtrmZEGdE0nJNfeQqt5FYkNeVjMvjDsTqYRm45xgTp9bG8QRp3LDD
	 u/REvIZgmoCWRAcSUJSnq5b70kvRYDa0yBSjUABbW52HRb/vvatY03viG3S9vk5zSi
	 5+r2tXP3qh+ni/muwyj8HOmKMXKAhvkWb1KmLGc+LH4w2jfMPbjAAwvSIq6blOCWv2
	 mMhVSCbWvPeGA==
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
Subject: Re: [PATCH 08/10] tee: Reject zero or overflowing page_count in
 tee_shm_alloc_dma_mem()
From: Sumit Garg <sumit.garg@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 Kees Cook <kees+treewide@kernel.org>, op-tee@lists.trustedfirmware.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261211104200.3403178-9-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-9-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.12610675043408832208.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=857; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=p55NIpiNCXIsbkjcqSLxm+xWRze1SOKZakveN2slx8w=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWf8Gp+3Uelb4Qevzv70WJx22SLtGHJv2/nOQZChD/
 K+13aevdpSyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBE0osZ/ke6T+ucdm5V2Vdx
 xWdFjw98f7Jq+oRPL7TfqHNZP6r92BHHyLBx0rEJExlafaZE/4zc/5ZX9Y3Cd/m3psd95ljm2+0
 XlWEGAA==
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> tee_shm_alloc_dma_mem() computes page_count * PAGE_SIZE without
> checking for zero or integer overflow, and
> optee_protmem_alloc_dyn_pool() divides min_size by PAGE_SIZE without
> rejecting values smaller than PAGE_SIZE.  Passing page_count == 0 or an
> overflowing count into dma_alloc_pages() leads to zero-sized or
> truncated DMA allocations.
> 
> Validate page_count with a zero check and check_mul_overflow() in
> tee_shm_alloc_dma_mem(), and reject min_size < PAGE_SIZE in
> optee_protmem_alloc_dyn_pool().
> 
> Fixes: ab09dd6d9201 ("tee: add tee_shm_alloc_dma_mem()")
> Closes: https://sashiko.dev/#/bug/linux-e7005ef2-6d1a-4259-92b8-60d62935fc52
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
