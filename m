Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417320;
	b=L8LN2l+5o1aETaKrWGGNQF4jzULOW2hVD50mONHC7BP3mWyRauSGG3ZreKG7/e9RASh4
	 GTk2lBtQTYupXLOtN8AcUvaJOzKEFNRAL0t+fqGwfoe2/1b5I26ecfgvE0vyN2XYFVY/y
	 pbH/MGevnFQhP8VIMcXEzpsR/DIULofxus1TRBicw28GZUonAmL3v0zXlSTCuKHu9b7a1
	 YSFBw1f4ob79HRLP1nXO2Vt/0Y+S2me5RsVgg8D7SKJzwk9dG9v43ZhmO/PLtLmYtZITI
	 IKi5Nl4fmQErxBoGtZopZUKrdayks1rlhdFPV5n6jhcFehKVvov1z5fDEoTMLghxopg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417320;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ks8r9mG/T3dVmTKRsURtVLCWJ97QEW00hMvtGa3bv0U=;
	b=DirtwUOvgQO/YovLzm/7+EBmkIQ0XEmZTiPNYdOPQVWiAQ5DDM6AJ3QlJacJ70AG1ht8
	 JBH6hF4A/UnIupN4gRl65fjD5ncVqIVcWOp4K93NZGjnnZns5ytkWlmJpGA92Ky9wQ53U
	 NppGd/c5Z51YncrxRZ/CQashdhoqRTWGOmL2f8dvBYBf/GAzyBjKQcezu/aBXteTfIx/0
	 tMJz0Nj+889S9+UF3MISdnPYREIRLhmFRBnxbcZgYg/rb6Obhbr03onRwC2Br83FkuMSP
	 mwy7Qipf8fFBiNd4A53PhPwhtiTEriLjgRZofXAQ5XhC+nvRaM/Y5iR+CSSDOo55Kmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2IfmsJe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8D9606A337;
	Wed, 16 Dec 2026 10:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2IfmsJe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2803E1F00936;
	Wed, 16 Dec 2026 10:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417319;
	bh=ks8r9mG/T3dVmTKRsURtVLCWJ97QEW00hMvtGa3bv0U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=X2IfmsJeOPWB4puv9RNsLoqvcSJIIbWTVJOrFSI4PRfzL2WXo8Xulu+5EZkziD0Os
	 riyLREBN7gwdyTlvLX2gbz8Ar5ctsbS+wk25VIA5eNv0HxOWrAnoati90LNFXl2YYT
	 Ud1MjOj5ASVRSOdEOhgduv9s+IRkS4zeeU8s/EHc3iaMDNl3TMjXLUZliercrz2Q92
	 gpKm8pDgDGYnZ/GrAq0SNMYnUp7AbHK8rtEUOFer1kXqp/sxJy4H0svFAUcHUmVWct
	 O4slPX8jZdzomSn9JgoZCQAljEhCmqlW5lj4F7AWMuSwp319O5dofx9BfQrIlyc0ln
	 V/eTmCHDPNxiA==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Alexey Charkov <alchark@flipper.net>, Chen-Yu Tsai <wenst@chromium.org>, 
 Rajendra Nayak <rnayak@ti.com>, Corentin Labbe <clabbe@baylibre.com>, 
 linux-kernel@vger.kernel.org, Lee Jones <lee@kernel.org>
Cc: stable@vger.kernel.org
In-Reply-To: <20261213174924.3599594-1-lee@kernel.org>
References: <20261213174924.3599594-1-lee@kernel.org>
Subject: Re: [PATCH v3] regulator: of: Guard against NULL device_node in
 of_regulator_bulk_get_all()
Message-Id: <179734333363.5619.15186662711278332912.b4-ty@b4>
Date: Tue, 15 Dec 2026 14:02:13 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1175; i=broonie@kernel.org;
 h=from:subject:message-id; bh=hRU1fLZaJi+4e4V1s0/9mXdGye4aSFdU/5lGwT1l2QM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMlOa539/2X6lTYWVKShX0PyJhVGLZkTKDV1NX+1Qg
 323s3U6SlkYxLgYZMUUWeKyuF/Wl7xew3dwYRvMHFYmkCEMXJwCMJFXzgz/C6b2+O/yLeute/4l
 orxrybtV9Xf/HVT4rlIxIX2S7ROBk4wMWx93/lq1Y0rnxtnzZWZsn/6P+1941uWdc2VYp65P8Hv
 Kzw0A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 13 Dec 2026 17:49:03 +0000, Lee Jones wrote:
> regulator: of: Guard against NULL device_node in of_regulator_bulk_get_all()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: of: Guard against NULL device_node in of_regulator_bulk_get_all()
      https://git.kernel.org/broonie/regulator/c/c4a85f69f630

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

