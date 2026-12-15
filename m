Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306955;
	b=3J/4DYMdu0pCcQqpI8UPmS56+A8QY0DIj9DDHcNIssjTkPy/oFqu+NR1fvozQJxFFWAP
	 RKzu2X46HJp5scSoY1pW/jpzwXuoqWAXI903ALA/MVZX2R42RJm68LNaHXZP1raRJTHz9
	 QwX7E09AXVSJ10LsPFGvObz463VVyW8pRo2OI2onCORbO21FtVaNsoAu3T2A7dA83nUdC
	 Ym3deoPOfbFxpO8yxsYIXgVRwAlBKM4WVxGiwRc9F/pP/sDafGt5sjUs+Mw1BgJWlsg4I
	 npPShnrEOogJq8Acu6HoQzBbhVNxpEwwvDpidCvxfZ/D/6gT9GY6z3CefxYEYXBJh7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306955;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/Xwg0cFafqnMO1sp3BJGFZ8H5wUbIOQTUHHEYeGGyuU=;
	b=N18gKQi4pelwcWdjMx6dh1nvhcsy5OXY+ZVLJ7Eip7nk4w3l4CVzuN75MXUAh8+LCSu1
	 TQ+e9syrCPfD+JVpPIiotAjA2u5rHXbLAKNZmBUw0Q+VHcufxxVe/po02CIjmtqD7/FfJ
	 WeN73IKA1q5J70TkSGHFZ3DsiFVG7kfwA+iDJY86Lc7fDvINC8JBfsZw/raXupYBlZGVM
	 /CcytfsSoL1nXSWRIaPQdQb4mm/zQ3u8V66sEh8DGoCnQNtMPyP/GXxig6R2rIZqBWo3s
	 q8Hh6084boAkBRNfCr28nLlsR2stIAPAKRo37U5dgeTYJV2Y4gfgcKXSCcza9LLZJsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8iO8PmA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C998D606A31D;
	Tue, 15 Dec 2026 03:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8iO8PmA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D8BE1F01564;
	Tue, 15 Dec 2026 03:55:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306955;
	bh=/Xwg0cFafqnMO1sp3BJGFZ8H5wUbIOQTUHHEYeGGyuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W8iO8PmAXDHPDq9GjWzFKIFgg02IJHvlAmcsuHaZOcSqxPefDpeGYrk+ARqDrExff
	 ZmrqRPb71r7/CKD5t8p7Gr6BYle0QoIVWuXJXPrVMCJhctB9ZjCad885AjTt2LFVVu
	 QMrwWw2RqOslTsWTT8DC56dGKWjKUlPiBtCp1RJ+Nnf1lgdJTs5lEIODAL2k2Vyaic
	 Aca+vkyWrAY1ECFuZoq4t9TS6pARVLL2ZrOnU876v9CoQfNxxXj0wmTDPRr+L/aOTH
	 gmkMOdfHVau+8BFjbLOpXmdL25jCybOVEVWITj/QphRjPNYOR29hBa31H6muqbFxAB
	 FhRb6rxN7f2OQ==
From: Kees Cook <kees@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org,
	kernel test robot <lkp@intel.com>
Subject: Re: [PATCH] lkdtm/bugs: Remove volatile from element_count
Date: Mon, 14 Dec 2026 19:55:52 -0800
Message-ID: <179730694559.3544522.548966867425730611.b4-ty@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261114-lkdtm-bugs-wunsequenced-v1-1-b24f15ce1328@kernel.org>
References: <20261114-lkdtm-bugs-wunsequenced-v1-1-b24f15ce1328@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Sat, 14 Nov 2026 21:35:33 -0700, Nathan Chancellor wrote:
> After a recent improvement in clang to warn on unsequenced accesses to
> volatile variables [1], an instance appears in lkdtm_FAM_BOUNDS(), which
> can break the build with CONFIG_WERROR=y / W=e:
> 
>   drivers/misc/lkdtm/bugs.c:493:31: error: unsequenced accesses to volatile qualified 'element_count' [-Werror,-Wunsequenced]
>     493 |         inst->array[element_count] = element_count;
>         |                     ~~~~~~~~~~~~~    ^
> 
> [...]

Applied to for-linus/hardening, thanks!

[1/1] lkdtm/bugs: Remove volatile from element_count
      https://git.kernel.org/kees/c/848eef0b4eda

Take care,

-- 
Kees Cook

