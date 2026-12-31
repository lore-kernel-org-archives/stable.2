Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696074;
	b=vmm7nE1Caf+BpBHf333JwJOf5DaPuZJ/LrLw9lWCv0PxyIWTTAdCNfnyXWxcmo1gbu4Q
	 Iq99sV4SsfxfZEkS7SpCsKI9BG1QhJ+TA47XkXDSwy527T5Ld2G7ysdz6I//CqBNsJ/qt
	 6l8HFfDcxNvbp4OgkSclVQWb0y/5pwnetlASyK0yq5xMcI41oZU10p9ve6JE3KxBARE4N
	 OJmVQ/FNQUUp2SXmU4e3Adngqxfo6emNvtKqVFg4bSl3PR85R+Yqgq8DvwE7CxbFL7sV3
	 nWLQOk5jSWKhJNEEjArj9z4v57ENX1X08OG+NxPXVUHkCjWciiLHigb7Ne3su3/k+2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696074;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8oLFvrd7IujhU4CV5dEwx58Qr/FkB78MZFfNf6Fe9iI=;
	b=NyGyWH/IztvuNH6+EB4aXo1viwAnrdtEjpD80tPxKgO1gfo1JBwcLTcUOTur4DROY/3u
	 6iaR8Axi0TcoE8ve+FdQNSuB2RJaE5GRWqTS+BKC693hscmadipsp8bu7+0yYQB/S0sVX
	 U2R8dTBM2IVlIfUo+3kasNmakwExYvu/Y4PWMxT5cmGxWubWhL9kxi7gfqAgBX09jWmWX
	 FkfBcqCc4ze+V4WEfhv2yDYEobDB9x4fTCr5+qb/w5a82U7IplZtlUN5ImIzA7EAZI3oB
	 hOagNje6LoHX8trzvM6YeJzyOR7EmECLYNKTKj9D+CR2QCUWqRFM9IzdXsTi7gBJ4QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oBjgRX/+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CEB606A31F;
	Thu, 31 Dec 2026 05:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBjgRX/+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D06CB1F000DB;
	Thu, 31 Dec 2026 05:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696074;
	bh=8oLFvrd7IujhU4CV5dEwx58Qr/FkB78MZFfNf6Fe9iI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oBjgRX/+EStgwtETJalQvGlTo6fYUVi+oXUW8UzqCKwcvFJPgv5LIomMl0KBzYa9l
	 jjHXJP0JVSTlsRrIs+NRQ2bzZPDhiCsGzHLuUOcQwHceJfUEMpahijVTlDILwsERD0
	 ERV+qq6mXqy4MOfcJLYcXyTlsxWPKysjeToAP3/KUut4FL0onH0b1SxiJklMpFN4jS
	 JXTXeOGpak6yD/4EnZXM4r2MGpnI90L8Na789FZWFx3pJZEPgvYMzAQZgg62dVtr9u
	 nPTnO0VAFf/acimqv+UwZQMR5O9p3/4HQUTEb1DWp1McxSBIUXHKR8vG7fWhtvCwCa
	 2QDrjHwYo9rWw==
From: Miguel Ojeda <ojeda@kernel.org>
To: gregkh@linuxfoundation.org
Cc: akpm@linux-foundation.org,
	jslaby@suse.cz,
	linux-kernel@vger.kernel.org,
	lwn@lwn.net,
	stable@vger.kernel.org,
	torvalds@linux-foundation.org,
	Miguel Ojeda <ojeda@kernel.org>
Subject: Re: Linux 6.12.124
Date: Thu, 31 Dec 2026 06:47:44 +0100
Message-ID: <20261231054744.53308-1-ojeda@kernel.org>
In-Reply-To: <2026123052-passably-asleep-5e84@gregkh>
References: <2026123052-passably-asleep-5e84@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 30 Dec 2026 14:32:31 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> Just a short note to explain why there was a "no -rc announcement"
> release for 6.1.y, 6.6.y, and 6.12.y....

All three look good here too.

6.12.124: boot-tested under QEMU for Rust x86_64, arm64 and riscv64;
built-tested for loongarch64.

6.6.167 and 6.1.197: boot-tested under QEMU for Rust x86_64.

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Thanks, and happy new year!

Cheers,
Miguel
