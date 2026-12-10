Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935284;
	b=csaMHnleSJNJpZ/q0lIUonN8fne6PX61fNPbsh5zXZK0zCkODFgFIdLrd99V3UIyOsUX
	 CR2NsuF8rfjRNcriWVx2z91Qx3qg8kYrBdHg0lgfdgvLX7/ozpnzFbCk5aEtAUkQ62Y2y
	 jCRnDZTG1yB2c/6Eo4uo4PlCMqBQKMI6X2TIHDWDLuABN3sgcWK/fsTE0s/U0GFONvQf1
	 aI+lqdsMxapxyzLIJzq6NLNkB3PX17r/Fgq2VG1LUYzUvS0md4Ho0NS/m93VzFOiEm8cG
	 H8NESy4w9fFUch+p6O8WGuhW2vXsFDf6+StkCqenICJE4oU5nVeCTqk9JeVtNlXqhFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935284;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PAahl8c0H7MWJ70fc1H7CD9H/g0EMDnd/3mGmOPedcI=;
	b=SFU8rG58OgVS6fCZzc7TTXQzS0xkXDsntbOqnreinVxGsxLasBwHGRapE95jcwtbfU3D
	 5w08fEPwwjy7w9+AtrAmu+BfSfEzZ7iNJhMfhcpA2b4fS0Lg7xIgi1w1B2em6obi7Gw9q
	 2MzV4ckIbxpVIFmiyJTyvjdnZSoENkbJoO+Unn7+d8sylzLjUmhCGsZ8mCZyfvnk3Mqh/
	 7AMYKYov4JjdU+vWPGops9QWFokfgslQhNivzFomFrzG01TB6PXEXmf7ifiuEW8B9NuXe
	 zzLm2xDr7JhrOiqicoUvQYib5HVJ3ODotGm1asiP4mrSVVUYCPXfRqmuHGz8Y4A8Azw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXyFb04l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D334A606A32F
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 20:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXyFb04l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C1001F00A15
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 20:41:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935284;
	bh=PAahl8c0H7MWJ70fc1H7CD9H/g0EMDnd/3mGmOPedcI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YXyFb04lIaXKeNmwCsK5J3/rOTXqRpSo1JTltmh2yFS3alC5L2Gyv+ja5pASZcQuj
	 I+KaNlYVLJgPiHs13d6cgg4BIaNH9CSd9+eQESmou4aNW+XrF8yo9O69vr+eKp5TcE
	 Jj56wm0brILJ9CXfOaIZvLLn2aNf8eRuP0qq6zPPk03UL+9DG+StmyD5cLaXV84hxF
	 1bmv9Vm6cC3OHPTVyXxIwvgWLCd5CfjcIImKyWtgkdiQV/WIpbkkCsmrCKIYsVPCnF
	 ptcK9sIaNt908zTXbQFUXcj0l8Vrpj+QpOYPwbb36MxcPko/LzUOLGGvFnr1RgySJU
	 0ukBwnesR1Qfw==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5235be7be9so1130166b.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:41:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHVoGpZHem4ZRx/xUwYcVg7Yq9xyyZfFj3r0beNi2GRSRuvaJkgRfLqNXFlXbCAtc8sTpRUxIo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sFyOwFZZHUA8H4wDRD1bZAUytyMf3tKEMbRgZ5rLlTe2QNME/
	eg/UsgLzmqOdb7HzsLMtxI7OsiK3sqOykh3235wL8kKdZj6x6QJ8ZCqMAK04k6Vd9yjwsPztlX7
	W1Q2lubFiW91zbO0/ofiUgKntfMRvuaU=
X-Received: by 2002:a17:907:c1f:b0:c49:df95:f0dc with SMTP id
 a640c23a62f3a-c55d1138f37mr21957366b.19.1796935283396; Thu, 10 Dec 2026
 12:41:23 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210200303.769043-1-yosry@kernel.org> <20261210200303.769043-5-yosry@kernel.org>
In-Reply-To: <20261210200303.769043-5-yosry@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 12:41:10 -0800
X-Gmail-Original-Message-ID: <CAO9r8zP2ftZsZhm_EBG7-2furkc7kDvzyFqfMj86kckAzJTFpQ@mail.gmail.com>
X-Gm-Features: Aa3M54pm9gjd6rl0Vg60OB_YQMHIlASKupJ_iIwS-f8VgcH4OqdEo_S7-yf3Q3Q
Message-ID: <CAO9r8zP2ftZsZhm_EBG7-2furkc7kDvzyFqfMj86kckAzJTFpQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] KVM: SEV: Always clear ASID->VMCB tracking on SEV
 VM destruction
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Nathan Tempelman <natet@google.com>, 
	Peter Gonda <pgonda@google.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:03=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> Clear per-CPU ASID->VMCB tracking for a VM's ASID when it is destroyed
> rather than when the ASID is freed. For mirror VMs, the ASID can outlive
> the VM and its VMCBs, leaving dangling pointers to the freed VMCBs.  If
> the freed VMCBs are re-allocated as VMCBs for a VM using the same ASID
> (e.g. during VM mirroring/migration), the tracking can miss a TLB flush.
>
> Clear the tracking in the pre-destroy hook, before the vCPUs and the
> underlying VMCBs are actually freed.
>
> Fixes: 54526d1fd593 ("KVM: x86: Support KVM VMs sharing SEV context")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Reported-by: Ulfar Erlingsson <ulfar@google.com>
