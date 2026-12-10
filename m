Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933051;
	b=xqJVJ7pQz4E0YBuJoC5Qw2yHR7xiamvo3u/IJJ2PxYUhCCUzdQh7CVi6cE+5p3pCehDU
	 DDGM72hsd39ctDvj+5qcIJYX4J6H6BVSGioSeyG5QnOcpR8VZlKM+knndB6Kah9gC7F5j
	 Q2T74DVzszFAnlnELhgbEPiKUvjakMrEG8O0dfvbdoIoEH31txPjJeK4MDVhcDOafhwiK
	 w9QbLJGZUMCrEb8UxGGNKqV1AZ8kMZrwQnI06puDhm/NQqI1UHy7r1J0sPgrWifi0i8xZ
	 kzEpXwzWrPKns8d/OwZkfzjUQjuoleF3jtKUwZgcxWj9CncbSNO78tJCInqNgUeEnIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933051;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GI2Cryyds6Mo9A+zgDu4VgGe5o6w/eyHMcsLJ9pgQs4=;
	b=5c12Az1TkmnsW+T7lxG0cGR5olRAS3P5LQ7wlhhMTCn8qXGWdooMe7CRIwBUeTc+rjGL
	 k2u7TGTrUOtLWTXT0XjIm0Cg06P7euyVCWuTBgfTMCQertBb5PRoTvMHZbK9Gaz43bK/S
	 KrH5Cr+eNaU1eTd0RnHDhd87/Vw3fvV3Ua1qliRjaUXFPp4DDKqzpnuQPpkdW6nPyy59Z
	 yaWIOhXnU46djg8dR4L9PF3p1oRWY1BEaRM4su3G+5Ci8IKHO5PhqFC2VSTmqwyafVEAp
	 wVyW2XfDXUeeguvrODiThlTPboAt0NP2eW6W0n7dXHM3fXkWdonTSReE96swUyIXOQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOV0Mj5E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174E5606A331
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 20:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOV0Mj5E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97D351F00936
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 20:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933050;
	bh=GI2Cryyds6Mo9A+zgDu4VgGe5o6w/eyHMcsLJ9pgQs4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NOV0Mj5EIa4sgwro2v1RrdEnu9SHh7Zcdf2mEZc6sYkpe/EzuW5XFQacwXlJjrYH/
	 dUio5Saz893Zkl0QWeMfIVHrg0wn7R/FSChVjrpbnbB9emCGs0d6WEUZnhVvm2D8m+
	 ZDG1h7cSxado9tK6QeCx7sR+vBNFOOqpKeV71KRm+eFwajDDuSKmD9TEZ4l44M3PYP
	 g2hAGIUZZ+P6Mi8P3JtAXaf9bWffJpcs9upcdBE/2lR0PHSagTkMwj0RN3oRiEH12e
	 /bJHkf/rPoE49udH+j0BFvgvKuFlwjwYybVE3qGEWC+S9TpeS+qOVbYmEWtWPV4RZG
	 +k7WhGWhvu6nw==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5273da69b9so43891566b.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:04:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGp7Xo85J7/WcpjL7mBy0p0phqQyS2JwNnt+P2dmczx/KcnuTBLpRZWUsao5aHqH7CwVbDWP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwp2DN3GteCQMmOE3vackVPgelGcc1BluyEvK3+bRNZOccgIuz
	scyRiLpYl5gaUbNp5vGC/cILEqZCHqbfLW9+PRgGorH0TUCvJQPh83FUF12mggI6GesiTTyyXh9
	+eDUV/SiHhNgznkbVPJGZ9cLA1E31VQ8=
X-Received: by 2002:a17:907:7286:b0:c55:8652:d129 with SMTP id
 a640c23a62f3a-c55d10f5b62mr21032466b.17.1796933049604; Thu, 10 Dec 2026
 12:04:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210200303.769043-1-yosry@kernel.org>
In-Reply-To: <20261210200303.769043-1-yosry@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 12:03:57 -0800
X-Gmail-Original-Message-ID: <CAO9r8zO5qGzS7Fd2vW8QhSfbVuq3OxyxZX5mh9HagHAr_m_Q5g@mail.gmail.com>
X-Gm-Features: Aa3M54ofdLvHXumzBDpKllbjU-dmBx_-99hvzIMydZpiKJ4aBTVD1MmiGfpzV4o
Message-ID: <CAO9r8zO5qGzS7Fd2vW8QhSfbVuq3OxyxZX5mh9HagHAr_m_Q5g@mail.gmail.com>
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free
 and VM migration
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Nathan Tempelman <natet@google.com>, 
	Peter Gonda <pgonda@google.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:03=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> Clear per-CPU VMCB pointers for an ASID in sev_vmcbs[] when a vCPU is
> freed or when an SEV VM is migrated, not just when freeing an ASID.
>
> SEV tracks last used VMCB per ASID per pCPU in sev_vmcbs[], to flush the
> ASID when switching vCPUs from the same VM on the same pCPU (as they all
> use the same ASID).  When an SEV VM is destroyed, sev_asid_free() frees
> the ASID and clears all the VMCB pointers in sev_vmcbs[] on all pCPUs.
>
> However, when an SEV VM is mirrored (via
> KVM_CAP_VM_COPY_ENC_CONTEXT_FROM) or migrated (via
> KVM_CAP_VM_MOVE_ENC_CONTEXT_FROM), the VMCBs can be freed but not the
> ASID. This leaves dangling pointers to freed VMCBs in sev_vmcbs[]. If
> the same freed page is re-allocated as a VMCB, the tracking could miss
> that the ASID is now used for a new vCPU, leading to a new VM using
> stale TLB entries of an old one.
>
> Refactor clearing sev_vmcbs[] for a specific ASID out of
> sev_asid_free(), and call it in the vCPU teardown path. This covers the
> mirroring case, since the source VM remains alive and attached to the
> ASID after mirroring, so cleaning up the VMCB pointers can only be done
> when the mirror VM is destroyed. Note that clearing has to be done for
> each vCPU destruction, not on VM destruction, as that would leave a
> window between the VMCB being freed and the dangling pointers being
> cleared.
>
> For the migration case, clear all VMCB pointers for the ASID right away
> as the ASID is detached from the source VM during migration, so it
> cannot wait until vCPU destruction.
>
> Since sev_vmcbs[] can now be written/read concurrently from remote CPUs,
> use READ_ONCE()/WRITE_ONCE() for accesses.
>
> Note that resetting the tracked VMCB pointers is always safe. It can
> cause extra TLB flushes, but never missing a flush.
>
> Fixes: 54526d1fd593 ("KVM: x86: Support KVM VMs sharing SEV context")
> Fixes: b56639318bb2 ("KVM: SEV: Add support for SEV intra host migration"=
)
> Cc: stable@vger.kernel.org
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Sigh.. I resent this one by mistake with v2, please ignore.
