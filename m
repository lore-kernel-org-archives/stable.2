Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310312;
	b=ApHekdWUgGN2oSNvMeDChDBosdyAEEI5nHGp/lNhi+fmWrq+AqAoCS2+i81tiy0PqXm0
	 Tn9qwTfh2HyHIP1yQ9CaSp2vqpWma7i22rfQ7rJQH4F4rMjEZVUXXfTCuX/IdsT6oshcw
	 xwH+xS+gOJaGPcsNlYSZXf3xPmtHRH6wJcFXGi2VU9UuP75o9mp3RJ71wj4v3wfNhNpyi
	 dVyl5sEUo9OPjYs4/LY7CnRk4dOgCc6OwkOabsgxhd1kg3pQhv2ZgGA4XA0euiWaxQU0g
	 DMjGfMTsMygMiv1n14VZC8vh9h8265seqvWThU8lsJLpYKiJVRONIdl6TamQSwzYKpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310312;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=LBLArspjjhJCpZLMKUxmpvZu/nBWpgLXAzGbzPGVe88=;
	b=Np9TWOv6tANSnVeQF22taohU0U5RfxkPBIDcjZDIHjX8HvoTFwbS9KvIhdib9lWJRh8N
	 IyS5swLKi3Rokwbz6ejc2QXcxEk3OvMtJ8SQRD7ysQqK7Kwp7GGkyDTAdMlBE5EKIyRWm
	 QnwLAybeZBEP7nnA2L7oeUitamTMKpF3aKg6xwwJ0ZlxsdrpMmPuMV2y6vEsuTUG2jD2r
	 6kv2T+m3GjFLP+SpFvR6yFvLL5vOBMj+lk7e7Nlgb2Ccz0RcgpEck0xOmRB0Dj9aNdE6z
	 Li3LO0wUWQwmUWb/y1R+T9p5L8Tnm3RwrUpHsDonsz6ahhFHjICtH6awk7mCmTW09HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awvyo+bb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA22F606A332;
	Thu,  3 Dec 2026 15:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awvyo+bb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EA6E1F000C1;
	Thu,  3 Dec 2026 15:05:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310312;
	bh=LBLArspjjhJCpZLMKUxmpvZu/nBWpgLXAzGbzPGVe88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=awvyo+bb3eYdCUPehtiRLFI1BhUumASjddLdmt1bg1rsaTUu7WivvsnIRz8+0huAE
	 OvkJFkrSSNlMefNkzUScSpqrdie+w+crsJhq140FuJ9qSfK/QP4bKjEzdmfkhRPXQx
	 BK1l/EQYRUPL0nBnXZwOCYHPs2WDspONh2VUitStETvuon6c0ZMqUGDT02Mvs3rXlt
	 e2ZG5OblcbFex7Pc9lB0zovbxm+CDUQNX8E6KNoP+pzM0RJUUqZ7coWS2unzv5P175
	 GdFfmh9sNJMuP9D5ZvS41z9ePpk4VdmphyvjeKP5owVEQ0q43Opc04853QQLGEZoQF
	 MZuKfjP2Z/4Rg==
Date: Thu, 3 Dec 2026 15:05:06 +0000
From: Lee Jones <lee@kernel.org>
To: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Anup Patel <apatel@ventanamicro.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	linux-riscv@lists.infradead.org,
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
	Rahul Pathak <rahul@summations.net>
Subject: Re: [PATCH 03/10] mailbox: riscv-sbi-mpxy: Protect per-CPU shmem
 access with irqsave
Message-ID: <20261203150506.GK98551@kernel.org>
References: <cover.1796286447.git.lee@kernel.org>
 <bea0760c0ba24a64096797f8dd377738ce21ec11.1796286447.git.lee@kernel.org>
 <CAFR3w37A48LJkACSMnbmmMwdJR1d_GWwhe4bt+0VBZaEnXFwEA@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAFR3w37A48LJkACSMnbmmMwdJR1d_GWwhe4bt+0VBZaEnXFwEA@mail.gmail.com>

On Thu, 03 Dec 2026, Rahul Pathak wrote:

> On Thu, Dec 3, 2026 at 1:59 PM Lee Jones <lee@kernel.org> wrote:
> >
> > The SBI MPXY helpers evaluate this_cpu_ptr(&mpxy_local) before calling
> > get_cpu(), allowing CPU migration between computing the per-CPU pointer
> > and disabling preemption.  They also leave local interrupts enabled
> > while using the per-CPU shared memory buffer, allowing a hardirq caller
> > (such as mbox_send_message() or mpxy_mbox_msi_write()) to clobber the
> > shared memory buffer mid-operation.
> >
> > Use guard(irqsave)() across all per-CPU shared memory helpers and fetch
> > this_cpu_ptr(&mpxy_local) inside the IRQ-disabled section.
> >
> > Fixes: bf3022a4eb11 ("mailbox: Add RISC-V SBI message proxy (MPXY) based mailbox driver")
> > Closes: https://sashiko.dev/#/bug/linux-d2c1eefe-4777-4ad6-94c5-504e347f3add
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> >
> 
> This patch is not needed as its being
> already taken care by earlier patch sent
> but not yet merged -
> https://lists.infradead.org/pipermail/linux-riscv/2026-November/104034.html

Noted.  Thanks for letting me know.

-- 
Lee Jones
