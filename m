Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=189.12.113.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977830;
	b=ARI8wPMTCgJ2J6YVPtdpzOBJtNyOMjlVgfTtrAsNPoHkkjv3B7P4ik3C1g5/zlMfMztC
	 6UXiVn3AOr/5LH7tVom6sWJwXrpBjjkJs5fbKw1UsyL/d6/Sb7CBZaAOGo4ViiqN+u9xu
	 NukiX2avHD60hw4UcdF3FhAuWXOVwAxy3cNMIiMpy+XpyNnQCPhUaAUx4iuQrEsOG91ca
	 inOywDhKYXqUJCQS7fQtwE0S//7Uw8b6yqlk6IIeGUFSV2bcoC+oT7W9go+mqpf5yGVRb
	 3EBHUEljm8NdHnr+LxVEfsefrp3y9cyJIiv9JOwHTEVI9Qik+a+Fpz8+gYcPQaeXOGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977830;
	h=DMARC-Filter:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=AMTorucETh3r6Wp6PUEQ7Ya3yAM2LNE0RvS2Lzl1ckM=;
	b=1Cs5GaWuHWA7veCPVEebjmkMuJYkBm14jUb6oRwW4by0vy3yLuGBfFJQCSnInH90VJS7
	 RbnDpwYcR2xxEVoK8QOIQ6slZ0PbyYafouoPPvCjUvA0Qb2y+9yvGgw0IqnR9N16CsLMx
	 Y8sQLOxvCuq9jA6KXxJwHE2D6r4jp0aOzuoo4/UgpiL3LhHvm+jEMMv0mDt9WhlpSV0tQ
	 yf4+XWOvSww0isPd6lwMt8meIDUsj18d9rOUOKHuabzwXC4hNBB8nLxO/HosjFAXqA2gL
	 0xHjM96AGlKtJh0Uzi2uuz25ycMI/o8XYC5auaVfR4NLJybUBE3A+L+fZikcNj3FgIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marliere.net;
	spf=pass smtp.mailfrom=marliere.net;
	dkim=pass header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=jnMp5wt0;
	arc=none smtp.remote-ip=189.12.113.213
Received: from mail.marliere.net (srv2254331.hstgr.cloud [189.12.113.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BC7606A31A;
	Tue, 22 Dec 2026 22:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56BC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=marliere.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marliere.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=jnMp5wt0
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 940A6E031C;
	Tue, 22 Dec 2026 22:16:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marliere.net;
	s=dkim; t=1797977821;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=AMTorucETh3r6Wp6PUEQ7Ya3yAM2LNE0RvS2Lzl1ckM=;
	b=jnMp5wt0vMYrKfK3Hc1HPsrARilExrFM829wYaxeum28Ta0BrAW6VEeB+XwkXGBLTKZZIm
	uVmfBNTNdZEdg2cxk0qGIYq/NOikawChXygK7Zvll8ZMZsmU6o6YdcD2a0EOdrqhdFvsAL
	jw+YmTKV+AxMS7Qcjv700qNLH6qtyWhBFWzMnAD9JoKUmYWS8QO0PdjXgbRragL3E8hlIL
	b8C/m2vnqZ4XoMp2kLBy5695DsVO/INDB7eZUi9JcO9q47o5+wJ5lyxFBtIb12qIlCkT5X
	zQjYPEFKkv8k8h/GNJDsuzVuh4jpevT5agbMrwTXCybHWaZe8xEj7RyqrQA5rQ==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 19:16:58 -0300
Message-Id: <DNRLXZ5AXCH4.OWAIXZYZON6T@marliere.net>
Cc: "John Warthog9 Hawley" <warthog9@kernel.org>, <stable@vger.kernel.org>,
 "Steven Rostedt" <skippy-the-bot@goodmis.org>
To: "Steven Rostedt" <rostedt@kernel.org>, <linux-kernel@vger.kernel.org>
From: =?utf-8?b?UmljYXJkbyBCLiBNYXJsacOocmUgKFNVU0Up?=
 <ricardo@marliere.net>
Subject: Re: [PATCH 5/5] [PATCH 5/5] ktest: Do not replace the .config of an
 unconfigured build directory
X-Mailer: aerc 0.22.0-54-g53c95c98ab7f
References: <20261222212037.838167876@kernel.org>
 <20261222212702.664414778@kernel.org>
In-Reply-To: <20261222212702.664414778@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Tue Dec 22, 2026 at 6:20 PM -03, Steven Rostedt wrote:
> get_version() runs "make allnoconfig" when "make kernelrelease" prints
> nothing, which it does whenever the build directory has not been
> configured yet (no include/config/auto.conf), not only when it is empty.
> Options are evaluated at the start of each test, before the build, so a
> ${KERNEL_VERSION} in any option gets there with a .config that has not
> been through olddefconfig yet, and allnoconfig replaces it. With
> BUILD_TYPE =3D oldconfig, that .config was the one to build: the test
> builds an allnoconfig kernel instead, and reports success.
>
> A defconfig .config left in OUTPUT_DIR for BUILD_TYPE =3D oldconfig, with
> TEST_NAME =3D gv-${KERNEL_VERSION}, came out of the build without
> CONFIG_NET.
>
> Run olddefconfig on the .config that is there, as the build does first
> anyway, and only make an allnoconfig one when there is none. Check for
> it with $outputdir: $output_config is set only after the options are
> evaluated.
>
> Cc: stable@vger.kernel.org
> Fixes: a4e17a8f239a ("ktest.pl: Check kernelrelease return in get_version=
")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Steven Rostedt <skippy-the-bot@goodmis.org>
> ---
>  tools/testing/ktest/ktest.pl | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
>
> diff --git a/tools/testing/ktest/ktest.pl b/tools/testing/ktest/ktest.pl
> index 6f4933d..c1213fd 100755
> --- a/tools/testing/ktest/ktest.pl
> +++ b/tools/testing/ktest/ktest.pl
> @@ -2517,7 +2517,14 @@ sub get_version {
>      doprint "$make kernelrelease ... ";
>      $version =3D `$make -s kernelrelease | tail -1`;
>      if (!length($version)) {
> -	run_command "$make allnoconfig" or return 0;
> +	# The build directory is not configured yet. Configure the .config
> +	# that is there (replacing it would build a different kernel than
> +	# the one asked for), and only make one if there is none.
> +	if (-f "$outputdir/.config") {
> +	    run_command "$make olddefconfig" or return 0;
> +	} else {
> +	    run_command "$make allnoconfig" or return 0;
> +	}

Reviewed-by: Ricardo B. Marli=C3=A8re (SUSE) <ricardo@marliere.net>

Thanks!

>  	doprint "$make kernelrelease ... ";
>  	$version =3D `$make -s kernelrelease | tail -1`;
>      }


