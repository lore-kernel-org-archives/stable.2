Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837660;
	b=iJ1qT2w5NHKbq+w5KbKYlfi6fDVL25SClQUTaKM81f1bolfwiBDjQ3Sul986H7RZ7BD8
	 Ro/Qz1Bce+zV87Ym+X7efKxGn0cmeppZ2U9SgIrUOlgQTarZKW3sKjXizP7zVnpsnUw4z
	 E5Qjre9eEkMDMU93+fR/s9K2KBLh/jdRdhf4YyyQ4fiN93IhdI63bv0S1X1wcRQxm1ouW
	 USsuXxNbgim28vgMN00uyz7UrNYzWNxzsX1ISGJuafDaJ3/cXQIHbRw3fshBbYPhI84fh
	 s9xInrditv/g5wuvKzq1EJA15FrtN9zOBfvCD7UAFiM96bRx4blZ7gC2rmUju4kW7LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837660;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LNfGVfKtqVk0RnP1BzjbuWdLG7ZyTHyUmDST4dw1JnY=;
	b=JVrWO1l6/VvyDXOrzbAd6a2DSB2LbdNCCAPHTRAORdUD/JKTmySC6LqLQ5fELgxapLn2
	 2UELVfKXsY44++nKGdWAcjxOLyFf+EB4Uip7irot4lDSYoIeHRl174jz6TpvyJwp1H/SU
	 df5DPD5d0K2xNldglg6e8ziECEm+R+hSvn4dgQFWdpSApgo7bu2GpkFOG91VZbVKxaGpe
	 j8qcxIIbBfqKWPUzi/dJVoCHJSrg4daAD3WqNX/hOetLnyLPtQZBNHOoEojil2XjCZm12
	 OAglxHLmpXOzmbmbIlTNpEqBf6Uhh6eW+6vMdoDeJUDvCl9Jfc6Cuj3VIMixnIT5hIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGHpICnz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF125606A31D;
	Wed,  9 Dec 2026 17:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGHpICnz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89BCB1F0092B;
	Wed,  9 Dec 2026 17:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837659;
	bh=LNfGVfKtqVk0RnP1BzjbuWdLG7ZyTHyUmDST4dw1JnY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kGHpICnzJUAv9KNQgN1uPKkSdmaNs8AOkCE9gSbVOKw9tFWuNqzXSGxGkU6/ZV9PJ
	 y/nI9j8fT9ABFsA9Wa7/DnmYgT5O5TIy0lzogelec1CIJeKBT0UxkuNPiWvQiGXWVu
	 L9VXHuM01niy3FCi6sHijkop5/dunXWyXMvKl/k7jSe/OUqhAUnZ/66qriYs7kth7+
	 K46CMb7/AUhEsKPPlTnLfQzwflKBDrt3fyMBsst6pa39x1wCfnv3spXbgiKpnpm9BM
	 bvLVuRO0+ytj5sY9X/7gtxBwZjg7CvPqH5Qxw1lb43OGcNby8j2kpBulG7Xql9GO5H
	 +n7ajKmRK8xOA==
Date: Wed, 9 Dec 2026 11:34:17 -0600
From: Rob Herring <robh@kernel.org>
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: Saravana Kannan <saravanak@kernel.org>,
	"Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>,
	Frank Li <Frank.li@oss.nxp.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Herve Codina <herve.codina@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Frieder Schrempf <frieder.schrempf@kontron.de>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	stable@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v4 0/8] of: property: Make fw_devlink follow GPIO, PWM
 and clock nexus maps
Message-ID: <20261209173417.GA3758839-robh@kernel.org>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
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
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>

On Wed, Dec 09, 2026 at 11:24:15AM +0100, Ernest Van Hoecke wrote:
> This series fixes an fw_devlink supplier-resolution problem reported by
> Leonardo Costa while using a Devicetree nexus to describe GPIO and PWM
> resources routed through an LVDS connector. Consumers referencing the
> nexus could remain deferred because fw_devlink linked them to the nexus
> rather than to the providers selected by gpio-map and pwm-map. [1]
> 
> GPIO, PWM and clock consumer APIs use of_parse_phandle_with_args_map()
> to resolve specifiers through gpio-map, pwm-map and clock-map
> properties. The corresponding fw_devlink parsers use direct phandle
> parsing instead. Given a consumer which references a nexus, the consumer
> API and fw_devlink therefore resolve the reference to different nodes:
> 
>   consumer API:  consumer -> nexus -> mapped provider
>   fw_devlink:    consumer -> nexus
> 
> A nexus is a translation node rather than the resource provider and need
> not have a driver. The link to it can consequently remain unresolved and
> defer the consumer even though the mapped provider is available.
> 
> Make the fw_devlink GPIO, PWM and clock parsers use the same map-aware
> resolver as their consumer APIs. The resolver also handles valid direct
> references by returning the original provider when no map is present.
> Use dedicated exact-name and suffix declaration macros to opt these
> bindings into map-aware parsing without changing unrelated property
> parsers. Retain GPIO's existing exclusions and compatibility handling.
> 
> Since fw_devlink runs the resolver for every consumer when its device is
> created, patch 1 first fixes a stack buffer overflow in the resolver
> when the provider referenced by the consumer has more than
> MAX_PHANDLE_ARGS cells.
> 
> The regression tests call the OF add_links operation and verify that a
> mapped reference creates exactly one link to the provider selected by
> the referenced map entry, not to the nexus. They also cover valid direct
> references. The GPIO tests exercise all property spellings recognized by
> fw_devlink, including the deprecated singular and unprefixed forms.
> 
> The clock patch fixes aacc54c67869 ("clk: Add support for clock nexus dt
> bindings"), which was merged in v7.4-rc1. The series applies to
> next-20261203.
> 
> Tested with:
>   - The CONFIG_OF_UNITTEST cases under QEMU/x86_64: all passed. With the
>     fw_devlink parser changes reverted, exactly the six mapped consumer
>     cases fail.
>   - W=1 builds of each patch on arm64, including the OF unittest data
>   - Toradex Verdin iMX8M Plus hardware using a connector nexus for the
>     display GPIO and PWM resources (v2, same fw_devlink changes): the
>     display probes successfully
> 
> [1] https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jbauradujrre@gc5nbdhhixaf/
> 
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> ---
> Changes in v4:
> - Patch 1: check list_size against ARRAY_SIZE() and add a BUILD_BUG_ON()
>   for the array sizes instead of using MAX_PHANDLE_ARGS (Herve)
> - Rename DEFINE_SUFFIX_NEXUS_PROP(), DEFINE_SIMPLE_NEXUS_PROP() and
>   parse_nexus_prop() to DEFINE_SUFFIX_MAP_PROP(), DEFINE_SIMPLE_MAP_PROP()
>   and parse_map_prop(): "nexus" names the node, the properties are maps
>   (Saravana)
> - Tests: drop the fwnode_links_purge() before add_links, the test nodes
>   have no fwnode links at that point (Saravana)
> - Collected tags
> - Rebased onto next-20261203; aacc54c67869 ("clk: Add support for clock
>   nexus dt bindings") is in mainline since v7.4-rc1, so patch 7 is now
>   Cc stable
> - Link to v3: https://lore.kernel.org/r/20261020-fw-devlink-nexus-ready-v3-0-fd6f1c17e16d@toradex.com
> 
> Changes in v3:
> - New patch 1 fixing a stack overflow in
>   of_parse_phandle_with_args_map() (Uwe)
> - Tests: route map entries to different providers and reference a
>   non-first entry with non-zero cells (Herve)
> - Collected R-b tags
> - Rebased onto next-20261014
> - Link to v2: https://lore.kernel.org/r/20260910-fw-devlink-nexus-ready-v2-0-17ac82dbe226@toradex.com
> 
> Changes in v2:
> - Split the unit tests into per-resource follow-up commits
> - Added clock nexus as well because the clock nexus series was merged:
>   https://lore.kernel.org/all/20260807-schneider-v7-2-rc1-eip201-upstream-v5-0-8785f9531cf0@bootlin.com/
> - Link to v1: https://lore.kernel.org/r/20260902-fw-devlink-nexus-ready-v1-0-68fe1996e78a@toradex.com
> 
> ---
> Ernest Van Hoecke (8):
>       of: base: Fix stack overflow in of_parse_phandle_with_args_map()
>       of: property: fw_devlink: Follow GPIO nexus maps
>       of: property: fw_devlink: Report unsupported supplier linking
>       of: unittest: Test fw_devlink with GPIO nexus maps
>       of: property: fw_devlink: Follow PWM nexus maps
>       of: unittest: Test fw_devlink with PWM nexus maps
>       of: property: fw_devlink: Follow clock nexus maps
>       of: unittest: Test fw_devlink with clock nexus maps

Series applied, thanks!
