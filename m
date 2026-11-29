Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993289;
	b=hqmPRgHXHEm4pge9hHkNrO/CvEO3s2+/H6N6WSpYIpA40w96/iv063jsbBcC+xpQTPbF
	 NYR6hHBEohiM3z7LfG1xydJop5uYLUslSgOe8M3jZxsrfL84ymQbDMpxiuvYjGboCng5b
	 Oc+yUj1F96rcaozGOPb6h7c+G4fiYYTPwTje8VOVYqNir8rBaF10/Fdddowj9cWYDqULV
	 ZORPEJEy7HCnofSXob+958FOAkFpq4S9OFJ4sa00Ddhdhp/qZpI6TdjrQZn+XrZ9Ss8Kr
	 ee1CkbjOvtho8dZ33TAWDCfwva/K8ofvd/ybeGqUKHV82gWAwFGRpV2/3H+o+4LHsPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993289;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aUt3a+9OalIdgT7xwOf9bk+f6lRpWuU3mvhFskDyVtA=;
	b=BvIj8cF0b+SM2PAzVvdtJFtH+5kG8+97hM7/W5oIB8NEerITsV0Sl1ryCkwwGZ1ost+6
	 vltoHRJqonXslQjixAyo218KV43WiJijWlw04y8f0hgrNt99zqiydg2CdTqMvdI9HDfvu
	 mtU8EY+OQb00wpX2ZHC4Nh2Pfcn3txpdZUatducVbkk/S6r2PupT/BB7KoIld4BFTv0cA
	 vdcHMytx/5iVBazBWBpLlRx7lqAuKAYG6mKzar+HuQlzlI2dwNBJUGfRdIfeQebiZLjYS
	 CB36Q25rAEMxKwLi5Uc76An9dzqBxZ1YBlvk01/8z8DDS9LRfdebY/Iwo2dHx7QfHOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DILp+H/t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72C2606A325
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 23:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DILp+H/t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 498C51F0089A
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 23:01:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795993289;
	bh=aUt3a+9OalIdgT7xwOf9bk+f6lRpWuU3mvhFskDyVtA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DILp+H/tKIUtocTVARA7VSCGB9JOpV/FooQpb+c7n81QSovDc5aGXTjlQlcgYa32M
	 /CLh3dg5I2adkBl5Z6d/YkGwepHK1nuqy+KUeqT6kAE4NtaUZOGP9bATlpK4JCtBTk
	 nXGxg5QPpzRCER0Okqt12xV4kh2evC3Hp+seHfpOss1RKpmHQSz8aL1ddEmoVjbjYe
	 Wn6LQfziVamz8bW7qQfPz52KYW7M+wwUtgU3ny698RYcWrYkscdbXlO6rxAvA6l80c
	 X2bDiOSdbEJGyRayvmIWobAcoBrapJTA56gkR7RqS+YB1XRg2XwUZIa3gVe90c6Azp
	 qKg7ob4xk4Kmw==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3adef977ad9so73331561fa.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 15:01:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0uPWYh5Qu8v0u7SYm+gXTe5p47Vc87K/M48UODyrMCo6cc22VOyNMYmfdVdAErvEt/CEFQh4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6oUQbXprxTJttIcp8lKAZxUOZranH2mm3F96xAaPI4BLIbNpH
	a861f6cgmasi+30Rmnzn1AGsZYQ7OygtbJ7UgXYCJ5eT+FUxcEB3L5jjOGNpjjG9p9k2WizhIq+
	bkT0aepk3obWKDFwwVFbgV0BfBXPfizw=
X-Received: by 2002:a05:6512:3e1a:b0:5c1:4f34:922b with SMTP id
 2adb3069b0e04-5c1bc8726b5mr8329650e87.54.1795993288085; Sun, 29 Nov 2026
 15:01:28 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123171557.140944-1-ada.coupriediaz@arm.com> <20261123171557.140944-3-ada.coupriediaz@arm.com>
In-Reply-To: <20261123171557.140944-3-ada.coupriediaz@arm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 00:01:15 +0100
X-Gmail-Original-Message-ID: <CAD++jLmvUg_Qd5AEie9tEWWD3qMBQXpp-BEP=nniwhkh0hfL9g@mail.gmail.com>
X-Gm-Features: Aa3M54r-XfSK9PWJSu797yniYEUwrLhDSwNrgsNAzOW6cbvDdW4ewfG-Bk8xF3s
Message-ID: <CAD++jLmvUg_Qd5AEie9tEWWD3qMBQXpp-BEP=nniwhkh0hfL9g@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] arm64: entry: sdei: save and restore PMR for pseudo-NMI
To: Ada Couprie Diaz <ada.coupriediaz@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Vladimir Murzin <vladimir.murzin@arm.com>, James Morse <james.morse@arm.com>, 
	Usama Arif <usama.arif@linux.dev>, Marc Zyngier <maz@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Breno Leitao <leitao@debian.org>, Jinjie Ruan <ruanjinjie@huawei.com>, 
	Doug Anderson <dianders@chromium.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Huth <thuth@redhat.com>, Dawei Li <dawei.li@linux.dev>, 
	mrigendrachaubey <mrigendra.chaubey@gmail.com>, kernel-team@meta.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 6:16=E2=80=AFPM Ada Couprie Diaz
<ada.coupriediaz@arm.com> wrote:

> When using pseudo-NMIs, the PMR affects if IRQs are disabled
> and is not updated by the CPU on exception entry/exit. It must be saved
> and restored to/from pt_regs, as the DAIF bits are, so that
> `regs_irqs_disabled()` can reliably work with pseudo-NMIs.
>
> We do so in the regular entry path, and set it to a known value
> reflecting that DAIF is masking all interrupts.
> Do the same for SDEI, as it can interrupt the kernel at any point
> and does not mandate firmware to touch PMR, but does mandate masking DAIF=
.
>
> This makes `regs_irqs_disabled()` reliable in the SDEI handler with
> pseudo-NMIs enabled, which is critical as the return path to the kernel
> depends on if the interrupted task had IRQs disabled or not.
> This also avoids returning to the interrupted task with a different PMR
> and a possible DAIF/PMR mismatch, as expected by the rest of the kernel.
>
> Fixes: 133d05186325 ("arm64: Make PMR part of task context")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ada Couprie Diaz <ada.coupriediaz@arm.com>

This looks right.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
