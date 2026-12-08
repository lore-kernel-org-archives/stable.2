Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773128;
	b=2fn8AZ7ieGW1YzfPo1XTMgjJaAlVA+PvnMYt8798Z1PdIXgNuzDJGb4ou0NO3W2/u0UE
	 lp0Sf9US/gJMQjS9IeTVqTcgs+diS/DgLhO4xZhY7T+J3YkB9g/7ZFzNXePL2VGxgH+SG
	 k1Urm5Y1XQBn7JGUnxzfdFuGIa5xh6iTuLSznut5XAJJBN/vwVm+qhB9wyycbuY3k1CPa
	 2ow5v6zbgTXwcG/vBN0WqyQJcYgXsuL0vxjJXtn1ncoWtFAE3thFoIv2ywWeyV3vFIDUF
	 xaFIdDRF2SVahuxTnI4CyA7ue3QND61bVZgRsTa2OrsNzp7SCF0m41IMXDL5iVNrcdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773128;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RYVJwsBJq+oEOfWjH/lk6x5gNB7veg2CBFH9juCpnTY=;
	b=tYP7qcgiST93lphDtjs2dDfbf78rCw5Cxqiy3GRBugN4OupdWbcSb9foCkMX9fSeiwj3
	 3qMKZAFpnE68CI4Q7e6RzuaU8s0zUrGqtkcGkC39uTNad3EndsoYn0njcA19wlNThkqyK
	 uAva4MVeu7EQJ6pXaC7WYZS3H+pvvtVX4pMxdGE2SNSNr4Snaj4T8MbVc1angxPbZ0tN1
	 X6aCkmYnCBLGlQsaQZh1itI558DnfaONXWLujM+9CZPycM6+4ZoedHAbXQDTFQ1j+KoXi
	 N/RyJjmTY7vBrbKuOx0FAF46P47nFvKq2Bca+lNOhWDp7b4p/6YHX2Ti43aINPdJzpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPqCA09Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FDB606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPqCA09Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D0021F00936
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773127;
	bh=RYVJwsBJq+oEOfWjH/lk6x5gNB7veg2CBFH9juCpnTY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gPqCA09QxMA8mcuoaYBqnQU+aKZmOPyfB7CQ3Wi1drK0quw94yVAKr4QjhTp6kERc
	 PgwUZW2t/FOyMT67WXb/u6iWh/hotm5OgpIglV2LwW1NSW2hkdSSLRUc585f6cesh5
	 NfmlwfiMFkml8E6kfbkx6/bXw6qWNH4LsjjQZ8wU1mhpQvHFVgxng9260yPZ6f37N4
	 3F6NpP10zngFio5jjIkCMQx1IimFD8my8rDJ3n5rz9cGIZ5mIvg7hI6shCUy2wW9j+
	 iP+HyA8vSQWFUDRbIgqUAavujN4r/B2PlrefXt1zEFB0xq7AJKYAMTd/bRjloZ5TVj
	 0c4XQ80D4gCLQ==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3974c774fso113283e87.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 15:38:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEYhGNO2x7DtDLrI+OCv6N25y3VbWCDuz+EeCDkuQwzXLKKYl/1+P4WdUWhZ30Dh2BTQ/ohjFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc46gxSqb0qHeE4iEVmF5Z6+rhEW8SxfCGyLfDV1VsuSKCoYXV
	oD+OC6h5Fe3hnMt3ojOsy0SVjm1uhuGNISa5me69oGQ+vHN83mbRSRNxzr3mCukOdIiVQnJ9Rjl
	XrEOgrmxB6U6/Cq89yLdJSu9P5PKo8lo=
X-Received: by 2002:a05:6512:3090:b0:5c1:53bc:cb65 with SMTP id
 2adb3069b0e04-5c3b4c7b5f2mr182349e87.52.1796773126388; Tue, 08 Dec 2026
 15:38:46 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz> <20261208-max1720x-fixes-v1-1-8fd6760bc8dd@ixit.cz>
In-Reply-To: <20261208-max1720x-fixes-v1-1-8fd6760bc8dd@ixit.cz>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 9 Dec 2026 00:38:34 +0100
X-Gmail-Original-Message-ID: <CAD++jLm-QVcpKDnXaf0d9CeJ+k0S+S0yN4vKUtnaR07RHREFgA@mail.gmail.com>
X-Gm-Features: Aa3M54r-ABx-O_1sazu1lxkI16tcuc1x7mmdZO6l0MinbnWqDlufbW4SmqU1g9Y
Message-ID: <CAD++jLm-QVcpKDnXaf0d9CeJ+k0S+S0yN4vKUtnaR07RHREFgA@mail.gmail.com>
Subject: Re: [PATCH 1/5] power: supply: core: report simple-battery
 temperatures in 0.1 deg C
To: david@ixit.cz
Cc: Sebastian Reichel <sre@kernel.org>, Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
	Dimitri Fedrau <dima.fedrau@gmail.com>, Thomas Antoine <t.antoine@uclouvain.be>, 
	Matti Vaittinen <mazziesaccount@gmail.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, linux-pm@vger.kernel.org, 
	stable@vger.kernel.org, phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 5:35=E2=80=AFPM David Heidelberg via B4 Relay
<devnull+david.ixit.cz@kernel.org> wrote:

> From: David Heidelberg <david@ixit.cz>
>
> struct power_supply_battery_info stores the temperature limits parsed
> from simple-battery ("alert-celsius", "ambient-celsius" and
> "operating-range-celsius") in degrees Celsius.
> The power supply class ABI, however, defines all POWER_SUPPLY_PROP_TEMP*
> properties in tenths of a degree Celsius.
>
> The core serves these properties directly from the battery info when a
> driver does not implement them itself (e.g. max1720x for TEMP_MAX or
> TEMP_ALERT_MAX). The values are passed through unconverted, so with:
>
>   operating-range-celsius =3D <0 55>;
>
> userspace reads temp_max =3D 55, i.e. 5.5 =C2=B0C, instead of 550.
>
> Convert from 1 =C2=B0C to 0.1 =C2=B0C in power_supply_battery_info_get_pr=
op() for
> all six temperature properties. struct power_supply_battery_info keeps
> using degrees Celsius, so drivers consuming the fields directly are
> unaffected.
>
> Fixes: 27a2195efa8d ("power: supply: core: auto-exposure of simple-batter=
y data")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>

First I thought "it can't be true", but of course it is true :/

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
