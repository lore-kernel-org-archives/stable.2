Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741627;
	b=iMnIbMeQgJneVcYdtszwfxeyTLd8qVWAKupd89T82pQbTmopzUvicBMVMY/sFEEBDcew
	 EtwrzhGn2coE3ZLNVyxGl1mNdHoF/YFA5HrfdCxcpySi6LCsTEotFw+rEki+kWriMGjSU
	 aYNhWWMiX5PiW3jYaR7UM056IA9ERA7eaCOrWmkeIup1GfY+RU2aXOL3uJdtAe42rPQEJ
	 INXKKeJaPZLYt2H2MCWJlP+11IGaXuBbGlqJz8gbUPZVgMSyP63JAh0f3/0OkQ0vUO1Rs
	 IMr1suaBj4msBDr2wm9ffmpdqKxctmRTkDWDONGYPaPmMFibsqvDGrGQb8OkGLDTwHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741627;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=08Ldlem0xHxBqZzE0RZ42DyoDMmP7p42l+kswlGf/sM=;
	b=3QQMwksFBDT33sw2tT1dHrs769YX6ZdnvHpw+iA6MWRhND0nZEQfjfzZtZBKM6rty16o
	 pQLGYFP/PAdlMaSoKfC9PGN6MEA2bEvwvNPQtOALWmhPRJUOYjkcUtZtiAB9ZNLIEMIGy
	 keVZJ3tjiE2Exdzaw0/9DtOlmkPrIig1inXc1xY4Tuhh3Yxk6dP2FpryLQDFn98QJTwaq
	 lpo3663fRni6ESS8zUhIe0kC6IPg05h8Uoyzz5Vd20rypPlvWW3UKvoRJj2cd+dJd1Hhn
	 F3EMxUYFi8rx6dMVpCrLE48Ib90tToFC1TI3yHAhCMdF54yv7FB+VZyFCMPxapXkiNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHmL+9GH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9D84C606A330;
	Tue,  8 Dec 2026 14:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHmL+9GH
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6029D1F00A04;
	Tue,  8 Dec 2026 14:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741627;
	bh=08Ldlem0xHxBqZzE0RZ42DyoDMmP7p42l+kswlGf/sM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iHmL+9GHqCNYgg09hIuCT/AZQVyDP13sTHAoZLYWznBvkTau1JsOMIneTFcI8YSts
	 6uRs1lxiA7jjq9ReMwWfYwa8/e1lOcHUtaHlpfBJ4vPXOKPzHqSYMXZ8TlaXs443vU
	 HpBy/RCW3AeOcfV45c6R3eDpxUMu1DGdAxQBHxMjXxikz7jZM4H/KkKJpdWEmaMcSX
	 CAgWOZnGoFreZ52RLV+SP/O2prMGrmboPKFYL+/hwDd5XHrq8oCOfZgHq5D8McynoH
	 IH+RrsJd8gyw0Gp6WUCvj8gwHQeNIO5HJTsBY+IvGLOIOF+mC/K/X2FYlDufdotViV
	 GW94CGpDLkGag==
Date: Tue, 8 Dec 2026 15:53:43 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Maxime Ripard <mripard@kernel.org>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Srinivas Kandagatla <srini@kernel.org>
Subject: Re: [PATCH 02/10] nvmem: core: Prevent integer underflow in
 nvmem_cell_attr_read()
Message-ID: <gcnfbekcqsz7wyr6v3gwerfoippxvusy7sgm5hu5ttotthz24j@ux3m2p5g34h7>
References: <cover.1796286324.git.lee@kernel.org>
 <d52d92bf8280bd77ac04612af783a954be98e8a5.1796286324.git.lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d52d92bf8280bd77ac04612af783a954be98e8a5.1796286324.git.lee@kernel.org>

On Thu, Dec 03, 2026 at 08:26:03AM +0000, Lee Jones wrote:
> sysfs_kf_bin_read() skips its pos >= size check when the binary
> attribute has i_size == 0.  For a zero-length NVMEM cell, a userspace
> read with a non-zero offset therefore reaches nvmem_cell_attr_read(),
> where cell_sz - pos underflows as unsigned int, causing memcpy() to
> dereference ZERO_SIZE_PTR + pos.
> 
> Check whether pos is negative or at least cell_sz before computing
> read_len and copying into buf, returning 0 bytes when out of range.
> 
> Fixes: 0331c611949f ("nvmem: core: Expose cells through sysfs")
> Closes: https://sashiko.dev/#/bug/linux-d9f2bf28-bfff-430b-88b3-f5d6e0263229
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> 

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 
