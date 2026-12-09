Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802344;
	b=gujKA/5gC+SUVAqsL8UWA3Us/KxmUNrzLrLGuQTeYV19OmRASi1J69+8ktegoqd+/rzC
	 Zs6qJ/3FbHgzBZzzzgz6pAOznbtWwmbwt5skFxWABE9fSRv4sYA5uWouNecS/tqSH9YvS
	 cmDSQ77gC2vdqrRslzJFNjcXp+U9hbMYMhPvzudCGWs77wKq5lQWKS6GLe3emTb7v6eZJ
	 8KoMPuNZOmHdLQy+T0tJ3eBFH+hJlxbskNIzpTnvoq48MdbrQHsrnZ1Ofl6fVk0cMnRke
	 gyZ+zA832PUzclyjvfRCFVswMo5T7c/mt9Mxnecy5NANaR/27+TYMjy051p5ZAuuHtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pWcEgdX/X+H3bRJa1Fv66pbw+GxVLLQIOdds8VRWEUY=;
	b=CHqHZuORtBcEx+bPb2lUH5WHOEswzfyYkPSSza/exh/RGIdi2n5UnnO73W3vJtfkhkit
	 QXQI+gwHup/m/fMeXTulv+qaUW86jOVK3cI5WzThWiFu9ozWTaEKvdfn4KjC8YNOZ6YEd
	 Gu1o//PrfUbVXn7L1mmLhbC5f1hm6zBNRKfwnyhDH8zqxQBuiwN1o0lx5Yd5ZWpLtCiNu
	 OjDleWfIbblNUiTWB2B+Y1m8dDK/pXYreg7vBHkTJhrUYCMcpmxfYLiP7+YcpgGDotfyv
	 NDi8vG+tEJ2bkpc4ld6OKn4cr656kWKnDK2nspLGToPqGrYZQ6lL6lBfWgxePgxPWrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=chromium.org;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AQYgcRP9;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B37606A338
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 07:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B37606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AQYgcRP9
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso514681b3a.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 23:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796802344; x=1797407144; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pWcEgdX/X+H3bRJa1Fv66pbw+GxVLLQIOdds8VRWEUY=;
        b=AQYgcRP9MQQKAh4NwQBK/3meJjagqoXPi8fdMARicdKEqxTEO5eWNaIo2rEgeWIoHv
         qFVNzQdrDePQNCTQGa/Yw4YV1rxix+hAFUb1JCcb5Dg9fip8KSJg/nsev/x4s8l0e/UZ
         faFlS+rDmII3QJdRxZI8/V9aUwmDm2yQbVZaB5QiMaID6GU6h0XI0Uq3n7RTCy5KKlI2
         ydj3flgDDtrd3fv+zD+InsFyaLcrHDGm99iOLQOqHjSQfZqk2CQKf2nIyb/E9SRu/mim
         k9uUOdc/I7BddE2/S+fMwGLWvnUdO1VFxs2CgWB7bMypct+QR+XFFFOTa/9ZdTuXCN4D
         kMYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802344; x=1797407144;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pWcEgdX/X+H3bRJa1Fv66pbw+GxVLLQIOdds8VRWEUY=;
        b=kVU5jPjoDlhfPLGSWjjIT8skfJlOyXMDohuDE8OP7alT67ZGNzWOiCX9VWrMo1oPyK
         TCPEPh9tHn/F3yhC+CyUdSfo5CjuHpm0PioGTlAMpWKF4aIbL6ZDuJPjZ3UfEcCj6NWV
         tk+EgEnYA9amvuIWRhLr1gYpsAME4WdstwN6EJVCv7t+YG+zUAPa/YCzpn+P+Q/XEd+Q
         UFz83MjsOw1h4VXCBTa/S8fDjP8Ay0pxMwe85Y5mdC8I4jpz/ZJg2SQAABE6lGlJ38HW
         nbLDnt0Ym0MVPvonxv4c+J0pbfMfeMZ56GYG3YOug5lBrFgcQ5fcAtUdu8Mn0VeI97bZ
         Pb3w==
X-Forwarded-Encrypted: i=1; AL+hErGDH2Gz82+7yvKdE1hrPkdXowuZo31F83sm3aJNJEKGUR8VwiW1eAQA7P7oUvFi1Kwmh6V8h7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz3LdnINaquBYj3GHJkWQoTjaqPRx+U1e8usP8nqbNLa9xilgC
	umCnU1h3xK8Q3WxQ6pdgSXF9kLzs3ErI3AmOewHBIZ9py7+JhUaNND96HF9o24vjZw==
X-Gm-Gg: AZFdTZf0UoOZSQVcwot/S0GtlZWEjzAaqZp9zUb8eaCjzsWfAEozgSt0eDMU+pw/1yK
	Udom+79SMu6wbYyZ5yr3oBgvnWr5uP5QWKmJHkSSDB3dHCVkcnmFQ7DzL1bzZ7ZeRxMIZ/OeedW
	0SKAUm/V4nfQVSy0val0tDSzji8B5G6gMWioga6laHKkn9qH8i7QTqyg4AMjnpXxzjUZ9PJx1L2
	mI2PGy8XeVtmqKqOKeiSJcsMgf/buSluOxGmPYffbwDvDfq6IX+/+BiG1Q7Xz/BmnLhvQXRRQRW
	S5sG+yjPft7nEZt4aaEwaygfL610EzWBe4ljcmityI3CE2reSxBog6kfcSgMFY48aofSOBdEYkt
	TJKAJZjunNIVyYah4DEw0sIE6OrWtSD2Of5c8uuop/fVF1phuXZmXY1ieG0VMpa+0GvegF4diOc
	+6qTNINiKguIk1RW8/OxiZV9EJGMQtRbCZl5//1ofmXGJkK4EHHC2z8zN96BgmztS+d36xKZ1va
	DkvRFrDSkviTUU7+8jquhHG1jRNLPDg4P+bd8t1gbr36fliMrufvXbQQTwdZIcN0hPQsVKea+J+
	xCJkr/YA5qXv2xjHG8LeeMnRGv1y2Qj98j7MKMIJMIzapRHbRfEXFJg8La3hZ00zGRPb8YUZER8
	Q1MLHRGN0kSVmKJpw1sbd+8urbOCRbEUv/45ztmI33Ztlql+jKfLHEjiInNrZJ0BpUONjvwFfeW
	LswFmaeTkmi7Oes63q5xKqUdSVfIg0Onl3
X-Received: by 2002:a05:6a00:8017:b0:8e1:21a1:75be with SMTP id d2e1a72fcca58-8e4fe13c79cmr2181395b3a.46.1796802342823;
        Tue, 08 Dec 2026 23:45:42 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm1159163b3a.56.2026.12.08.23.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:45:41 -0800 (PST)
Sender: Benson Leung <bleung@google.com>
Date: Tue, 8 Dec 2026 23:45:38 -0800
From: Benson Leung <bleung@chromium.org>
To: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, shivakumarmar@google.com
Subject: Re: [PATCH v2] platform/chrome: cros_ec_typec: Re-register cable on
 late SOP' discovery
Message-ID: <axkGfaoLRS2avq39@google.com>
References: <20261204093848.3212079-1-shivakumarmar@chromium.org>
 <20261207074915.918809-1-shivakumarmar@chromium.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="4qSGDFIHvT9Otk8F"
Content-Disposition: inline
In-Reply-To: <20261207074915.918809-1-shivakumarmar@chromium.org>

--4qSGDFIHvT9Otk8F
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Shiva kumar Martalu Gachanti,

On Mon, Dec 07, 2026 at 07:49:15AM +0000, Shiva kumar Martalu Gachanti wrot=
e:
> When the EC negotiates with docks that trigger repeated VCONN swaps
> (such as in DRP Try.SRC mode), SOP' cable discovery can be delayed.
> Currently, cros_ec_typec registers the cable sysfs object early with
> blank (0x0) identity VDOs and marks sop_prime_disc_done =3D true.
> Subsequent SOP' discovery notifications are then ignored, leaving the
> cable identity VDOs blank and core cable descriptor properties (active,
> pd_revision, and plug type) stale.
>=20
> On systems such as Brya/Redrix connected to a Thunderbolt 4 dock with an
> e-marked cable, this blank cable identity causes userspace (typecd) to
> reject USB4 mode entry and fall back to DP Alt Mode. Simply calling
> typec_cable_set_identity() is insufficient because the cable's active
> state, pd_revision, plug_type, and plug alternate modes are all set
> during registration and must be updated cleanly as well.
>=20
> Update cros_typec_handle_status() and cros_typec_handle_sop_prime_disc()
> to re-evaluate SOP' discovery when a placeholder cable with zero
> id_header is present:
> 1. Allow cros_typec_handle_status() to re-invoke SOP' discovery if the
>    registered cable still has a zero id_header.
> 2. Keep the existing placeholder cable if valid identity VDOs are still
>    unavailable on a subsequent check.
> 3. Once valid SOP' identity VDOs arrive, tear down the placeholder cable
>    (along with its plug and altmodes) via cros_typec_remove_cable()
>    before parsing the new identity and re-registering the cable cleanly.
>=20
> Fixes: 8b46a212ad11 ("platform/chrome: cros_ec_typec: Register cable")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
> ---
> Changes in v2:
> - Return ret directly if EC_CMD_TYPEC_DISCOVERY fails so an existing
>   placeholder cable is not removed on transient errors.
> - Expand commit message with hardware impact (Brya/Redrix with TB4 dock)
>   and explain why full re-registration is needed over
>   typec_cable_set_identity().
> - Add Fixes and Cc: stable tags, and rebase onto chrome-platform/for-next.
> - Link to v1: https://lore.kernel.org/chrome-platform/20261204093848.3212=
079-1-shivakumarmar@chromium.org/
>=20
>  drivers/platform/chrome/cros_ec_typec.c | 22 ++++++++++++++++++++--
>  1 file changed, 20 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/platform/chrome/cros_ec_typec.c b/drivers/platform/c=
hrome/cros_ec_typec.c
> index b13b0914a2cea..5378cc1707ec8 100644
> --- a/drivers/platform/chrome/cros_ec_typec.c
> +++ b/drivers/platform/chrome/cros_ec_typec.c
> @@ -1078,7 +1078,23 @@ static int cros_typec_handle_sop_prime_disc(struct=
 cros_typec_data *typec, int p
>  			  disc, EC_PROTO2_MAX_RESPONSE_SIZE);
>  	if (ret < 0) {
>  		dev_err(typec->dev, "Failed to get SOP' discovery data for port: %d\n"=
, port_num);
> -		goto sop_prime_disc_exit;
> +		return rey;

Looks like you introduced a typo. You meant return ret; here.

> +	}
> +
> +	/*
> +	 * If a placeholder cable was registered earlier with zero identity
> +	 * (e.g. when SOP' discovery was delayed by VCONN swaps), keep it if
> +	 * valid VDOs are still unavailable; otherwise tear it down before
> +	 * parsing the new identity so it can be re-registered cleanly.
> +	 */
> +	if (port->cable) {
> +		if (disc->identity_count =3D=3D 0 || disc->discovery_vdo[0] =3D=3D 0)
> +			return 0;
> +
> +		dev_dbg(typec->dev,
> +			"Port %d: Re-registering cable with valid identity (0x%08x)\n",
> +			port_num, disc->discovery_vdo[0]);
> +		cros_typec_remove_cable(typec, port_num);
>  	}
> =20
>  	/* Parse the PD identity data, even if only 0s were returned. */
> @@ -1292,7 +1308,9 @@ static void cros_typec_handle_status(struct cros_ty=
pec_data *typec, int port_num
>  	}
> =20
>  	if (resp.events & PD_STATUS_EVENT_SOP_PRIME_DISC_DONE &&
> -	    !typec->ports[port_num]->sop_prime_disc_done) {
> +	    (!typec->ports[port_num]->sop_prime_disc_done ||
> +	     (typec->ports[port_num]->cable &&
> +	      typec->ports[port_num]->c_identity.id_header =3D=3D 0))) {
>  		u16 sop_prime_revision;
> =20
>  		/* Convert BCD to the format preferred by the TypeC framework */
> --=20
> 2.56.1.915.g69d5ec7298-goog
>=20

--4qSGDFIHvT9Otk8F
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxkHIgAKCRBzbaomhzOw
wkL6AP9RwfnlsKlubWqDCrcwQOwUkihBgXRjf7oErBPpz+qaCgD9HtxN8pEW+FKS
7tEFCXnuqVP1OWwUKpRD8FGJxPiWugs=
=66C0
-----END PGP SIGNATURE-----

--4qSGDFIHvT9Otk8F--
