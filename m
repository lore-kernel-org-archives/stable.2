Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015428;
	b=VqE0yokkCTzy/gy7H0vEDqESNtP58AKRjzzyUxqYmpk1mlioNEdkTgt7u7S9zJRl2TQ5
	 n6YMX0n077hqK3PVF8QPwlz0ycI7EPc+9nSHJl9FfpPgY+es0azgGrkGTruXI/DezFptR
	 4IbRKCtUbTQjAUEjnYNHJnZ+tAJMVNYGsyWrAXsNH+KxRJ1DPWSx37/eilDZPDA3otUqN
	 k2UfxhJGpOrObd+BvXb0ujsfpzMxhZHZXawWnG7K/uaWyf6uNVR85jqXogDzy02V7RrXG
	 TY4Wp1ibIcXC0tza7IlvKlpVzcKJ2/cfJFshC9gBSgWo1sVrvy23pC6Ii2//th2XY5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015428;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Y8GZZlaXo5tnMtK2tcC+ceOSn9lgL90JfrvYfmkurWE=;
	b=ifF6LzcesNKj+Chx+t+TMg62hl2L7lqoAtE+WqVL7i7eMotO/KtgXEyM4PbmjQOOxeMa
	 yAr7mxjN2L+EhhaGddGvxlwUrAcyhL6iVyUbPoBYV/IxlneEzUYzE/Xi8v+vL1fwx5lD0
	 /rXl7g4/fJRRLSaIJlgga9mBLf0xgdk66XnXwk5vf2pCxpmqlatkFaMAJKJMdy8m5BuD+
	 S0iMaf+jbe6TPxnXfA5dPK89FrlzoIkG+NlZpZdyPvl1yswFfrZ34n6C2BfqFOEjSbSFV
	 Ux5/d9bFH8RL6X9ybG7Rf6GFR4aInFQh8pc1YkAhdZSJfI4zqh89pZphN8Qy7zN29Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+mfpvY0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D13606A689;
	Fri, 11 Dec 2026 18:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+mfpvY0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 040C31F01563;
	Fri, 11 Dec 2026 18:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015428;
	bh=Y8GZZlaXo5tnMtK2tcC+ceOSn9lgL90JfrvYfmkurWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q+mfpvY0bnWsEmWu/3xAXtEyIFdp5Nk5NIC5fHxFr4t/wv6FVuBFT9egk6y8Gtf5J
	 YpX/ovqVRM8zZ7nKQHpcNNm58Rk5Q6Tu8SyuwJihruBuQXFCv2Xsvzs+HSfWV3xUwv
	 EmOk/MBOApX6cTp12TM2OryMnC3r+aSPesZ5dz1/t6b1LhQZ6SK9vYQXurqWeEF6Fh
	 32s6EuJNkSVZzL9TEjFISoKMcQZrjTChYF4Lu5q7ckYaauIzlKOKtBDmPRUoY3zD6Z
	 3Ei7FvxNGYXBYkS0zkvkNOiqgtHj0QUf1LUIlPOewkdd++nrN3GuAvOwF+GUEVyjIr
	 MF4UWE0LJe6bw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	Arnd Bergmann <arnd@arndb.de>,
	Michael Kelley <mhkelley58@gmail.com>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Radek=20Marci=C5=88a?= <github.unusual340@8alias.com>
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on x86-32 PAE
Date: Fri, 11 Dec 2026 13:56:36 -0500
Message-ID: <2026-12-11-1-daily-reply-0022@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179693390501.7.3488757405834672446.1850839084@8alias.com>
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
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

> I thought the problem was potential impersonation, that's why I
> provided proof of my GitHub account which has a 7 year history. But if
> the problem is the alias itself, I could send a v2 with the only change
> being the email address.

A v2 that only changes the address helps if the Signed-off-by is under your
real name, at an address you stand behind for the DCO.  Switching to another
alias wouldn't help.

The series also still needs an Acked-by from an x86 maintainer before it can be
queued.

-- 
Thanks,
Sasha
