Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677669;
	b=reTqNPEYYkoTLSu3N4GD68UW3dNXeQ01yTmx+qswpu/DpTNDpNuSdkG1fL825Ajz4D5B
	 h8Xc6JOEh9ycS5h18uxdZXvbEvGD43xy8MNSNczxMji6WPVBIsb7xnFRCpOKq4eaNzSfy
	 IjqSzezwHbByB3G5yrM5hVOZ/l1LCv9v3GvEgA34rRElHfXHET6CbMc5OCux11WF4jchL
	 6m2Neh+u7GE8ARUO530pEygCISCLypifPBkMglJW+prHXl4ILuACooQl54LZ4W8h7jwtm
	 6k2/AOb/PI1lFplUG62RN/kk7u0F7o0Ha65AQhc3deBEa6wRsS3Nx4n940J+QBpWgbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677669;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date:Message-Id:In-Reply-To:
	 References;
	bh=eOgVsz3TmRhHspC32atrT6buJTlgpMMLET5jtweEO/I=;
	b=W6MGsDeREdaXh+OVy87sE7pnLge/J1xXDMij1DnHYf9d2b+fniaUk9Me0cq+exD1UJAb
	 4P8z6dX5Ip8RFXA574jgWGSWrf7mDoio/FZ19alTojS4hQm8qkxv/6qrz7qS5yFL8Xtpf
	 LE35IeTysh/VBUwVfkpxEZyLucZImzK9nmPWeqNFdhAReRJOByV7DhM0t5H1xPC4uOYhl
	 EJ5NM4Ienj7w1U5N9EpR4fE5YmUZYt9EkPmkoBs1QJOgBdmkbNXc2zhVRKZoUly+ldKF+
	 FOro/0dgQXwBrWB8zscIj/Rie7xcGyus6lYXX1ZNMDiOWgQrYzIfDiPpRZnw04tYwig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b="Uu/UpFxm";
	arc=none smtp.remote-ip=91.218.175.43
Received: from mta0.migadu.com (out-43.mta0.migadu.com [91.218.175.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526CB606A333
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 21:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526CB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=Uu/UpFxm
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eOgVsz3TmRhHspC32atrT6buJTlgpMMLET5jtweEO/I=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796677667; v=1; x=1797282467;
 b=Uu/UpFxmsTouAex7LLXq7V4hvYQfCK1gg+8SHVo+UtVzwuq74rGJceQQzGjyaG6UvS7aA2fS
 t7QFDoOjGy/PfWFQUiCPPLHcYfFQaeaOaIJ9WzyTgzNGDuHb0QzvtrmRHwLJT6u7nZgBxbc9/rp
 5Rrt06VhxW9aJYpa18IJmXrIyGJj59ujI9NvZaZR+GnHbnl/U2BlI7pP3MD74M4CS/I0diq8/Tb
 urSYZm00peCEiPzrmYJfC/KjDYM6eaurIBcOEv9AoUUcwn4bwvD7LwWw5UdaI6SlKmaW5MI4Mmp
 eer4zBfPf4zJpiKkzJvA+kPOc9gNMSB3lzTQgjr4hSL7A==
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fc18894c4aee3ff8;
	Mon, 07 Dec 2026 21:07:34 +0000
X-Mizu-Trace-ID: fc18894c4aee3ff8
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
To: Kees Cook <kees@kernel.org>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Manivannan Sadhasivam <mani@kernel.org>, Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, Samuel Holland <samuel.holland@sifive.com>, Emil Renner Berthing <kernel@esmil.dk>, Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, linux-riscv@lists.infradead.org, llvm@lists.linux.dev, linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, Changhuang Liang <changhuang.liang@starfivetech.com>, stable@vger.kernel.org
Subject: Re: [PATCH 00/11] clk: Set __counted_by counts before filling the arrays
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
Date: Mon, 07 Dec 2026 13:07:13 -0800
Message-Id: <20261207-re-5fb4b4278814@cressey.dev>
In-Reply-To: <202612041547.9D0124861D@keescook>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
 <202612041547.9D0124861D@keescook>

Hi Kees,

On Fri, Dec 04, 2026 at 03:49:24PM -0800, Kees Cook wrote:
> I was considering moving the Clang version support for counted_by up to
> where counted_by_ref isn't broken, as that would "fix" this too, and be
> "future proof". But it removes coverage for old Clang builds.
>
> I'm fine either way: if the clk patches are tolerable, we can do that.
> I'm just worried there will be more instances of this problem sneaking
> in.

Brian has applied the clk patches, but there is at least one more
instance. I have the same fix for a dmaengine driver, where only Clang
20 and 21 are affected.

Should I send that fix, or would you rather raise the Clang minimum?

Thanks,
Ben
