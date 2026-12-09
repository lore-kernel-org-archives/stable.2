Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824329;
	b=V80cq5a2ndobeS6W7+vhaN4ezEFaZxISe3CPUpCVo7lPEYahVwMgG1q48v29KXiUSXIC
	 jsoRbbYv6hVFP92eYOW7jcTbUAlGNbLPqkvjv0sGBJMER4uA39Afgp2RmWOWFFwUEG91U
	 HYO4SawST5lVldXRYO1nlWi0gNnZvpB5vuUjpkiOThtrizm/35V9qBvNXlFbeiBzWEjid
	 iiUlnomb07N5AGmZ1VXWNzqlmPl9PZVxt3FeGRpw1Dgqd47PvvDBrU8ob1WSjf9POh5DD
	 kLU64IR9CONKUjG84X3TmZwTJh4JOrbmslnaFFwY6ciCeKxrMQ4VG4PgXPBET0uUI6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824329;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=SQWrXblLsmSGr6XDkrQgGxOJY2XZ3LxLgW4wqddT2OQ=;
	b=l7qFCCCcbkxfZRd8/jsTiAN+cfNZbV0AcYwZljCbXmJfU99j18/m3IJHH1IA/nWihCGV
	 gtXasaeqW3Z1PgoY+SUx0pghiRcolfFGPGvJLfju5cPDiM8hvd5T9K4LUXsh5WsTAdjy4
	 jBA1+fNHwjnoKWI0MSKRfLpXNn3mdQ3kTWVBZHB0Z7aNc29nALnBukD17CAjxrF2Zol2b
	 jxvbt3CMvFunJpNBhJtw6cHfU9jSsCMi+9CeMofbutbegxhO7b9Jb80Mu8azUGpLXBe0U
	 lqerqawXhwXR4eX2GioZWXZKj8cfNp5kDvqmT11hWtLoHfDQvMOnUR3M84/gb0UxtsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v1J3o8qn;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76565606A335;
	Wed,  9 Dec 2026 13:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76565606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v1J3o8qn
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1AF68C08C9F;
	Wed,  9 Dec 2026 13:52:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D892E601DE;
	Wed,  9 Dec 2026 13:52:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id ECAD011ED1856;
	Wed, 09 Dec 2026 14:51:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824319; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=SQWrXblLsmSGr6XDkrQgGxOJY2XZ3LxLgW4wqddT2OQ=;
	b=v1J3o8qn3tTW8UQxyZ0XC+kmY1IuleHuug/fjmJoObg0lmtG32kCA56NuzBo62WDbIrUPD
	rMw0f8yi4bJTbXRoYw2pMaNdwD8Z+f/3GfO8J4qlw2QDfQdqVkFd1vm9DK+MPieRcRUm8f
	BKWgIktVGM/8GDW2QrXu4yPNKhBy84H5bfn8szPX982mJD0JHSgFdbINN/qeFCXRsn7M0E
	eaDufMxn7iYn6BNA/z/JeIXgWuDm6/+kNFDB0KOydnLhkpeUWamIImkSPUewFc8uB5dJ8S
	6IEbryLne+UyDB3ne+27lxFWBKEBw/j7Oul/YiICpWZT0MhAdJJMRq7JkrJeTg==
Date: Wed, 9 Dec 2026 14:51:49 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 "Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, Frank Li
 <Frank.li@oss.nxp.com>, Kieran Bingham <kieran.bingham@ideasonboard.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, Stephen Boyd
 <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, Linus Walleij
 <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Uwe
 =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?= <ukleinek@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Geert Uytterhoeven <geert@linux-m68k.org>,
 Leonardo Costa <leonardo.costa@toradex.com>, Frieder Schrempf
 <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, Ernest Van Hoecke
 <ernest.vanhoecke@toradex.com>, Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?=
 <u.kleine-koenig@baylibre.com>, stable@vger.kernel.org
Subject: Re: [PATCH v4 1/8] of: base: Fix stack overflow in
 of_parse_phandle_with_args_map()
Message-ID: <20261209145149.109ac9bc@bootlin.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
	<20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Ernest,

On Wed, 09 Dec 2026 11:24:16 +0100
Ernest Van Hoecke <ernestvanhoecke@gmail.com> wrote:

> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> of_parse_phandle_with_args_map() reads the #<stem>-cells property of the
> provider referenced by the consumer into list_size. It then copies that
> many cells of the consumer's specifier from out_args->args[] into the
> on-stack initial_match_array[]. Both arrays hold MAX_PHANDLE_ARGS cells,
> but list_size is never checked against that limit. A malformed
> Devicetree with a larger cell count therefore makes the copy read past
> out_args->args[] and write past initial_match_array[].
> 
> Reject a cell count larger than initial_match_array[], as is already
> done for each provider selected by a <stem>-map entry.
> 
> A plain reference to such a provider, without a map, now also fails.
> Previously it succeeded with the specifier truncated to MAX_PHANDLE_ARGS
> cells by __of_parse_phandle_with_args().
> 
> Fixes: bd6f2fd5a1d5 ("of: Support parsing phandle argument lists through a nexus node")
> Suggested-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
> Link: https://lore.kernel.org/all/aq1CSswlo57jZpMH@monoceros/
> Cc: stable@vger.kernel.org
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> ---
> v4: Check against ARRAY_SIZE() and add a BUILD_BUG_ON() (Herve)
> v3: New patch (Uwe)
> ---
>  drivers/of/base.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 

Reviewed-by: Herve Codina <herve.codina@bootlin.com>

Best regards,
Hervé
