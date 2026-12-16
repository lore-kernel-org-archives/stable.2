Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797458387;
	b=UBqzDSKVsxsOfmm+Nmak36TvHPGeWQfJY2Bq8LV4DOzolEx5CQZUA6dSWWd4cOYLy9TZ
	 avy0VWLkeBc9rR669toh6Hr3jzSt0EbJ6d2nBcET8CfbN5MSTvk7Ly00KNiIy4KSocl0M
	 xAjwq2wlgd+JpyUARABIUN8YzjY+iNvPhZC+UxFaAL/Cx0vN3qBnS3CpFvPBPRk/Izhwy
	 zzgwDF/yYCo1Vr0H7mVGGZebEFO1JK401Ah9aLDfJVEgaRRxB0m6XVwYDIKM4r4Im0kBW
	 ceMEBqvCw5mkfU4R7r96xG/xjo68eiRuPcO5ObM1rVGUtbzUazepAExs9FV3k6LlMQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458387;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=vbkVrJr9wwiEWLmzyukc0YRhhJYAbpmqzR92nEZOg2M=;
	b=sXxRoBLPGrvkUVRNpX2hHsPvqzZaiVTAzjvNXL4BvTExo9ac5UPRGSoKh4HtN8X6S5op
	 2dH4bT/r4c5RpTT3gDMGUh8poceZ1NzjWPl0+Lt2a4wQWFM//gYd+wxT/luln8fCPlnUu
	 NaXaymSFRUTb9VosYXKPs4KNgAVR2UZ/NCmPNU3JUR63CWHN9T2Pn/JtQ5VM/ilmyUfyR
	 YsnY49+f0WcrPUc0vvzl4nzCUpQ1ITuZfVzsg4fICmFjiQuk+Xmu8zV8gn77HpQiBe+Lj
	 xBI/Wb3yhm9ZvSXNOobgaIGu1tiemYN/MMkien1S8k2Hwn4Q2GP17xB+9QgmcK9vv2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UCfi6+wz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 005E6606A339;
	Wed, 16 Dec 2026 21:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 005E6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UCfi6+wz
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EDDDD205A67;
	Wed, 16 Dec 2026 22:59:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797458377;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vbkVrJr9wwiEWLmzyukc0YRhhJYAbpmqzR92nEZOg2M=;
	b=UCfi6+wzn4iZB0j2h9QxW1t8DXATvCy95kxmXo3qvrxpN56NzDonoMYLafnob4yM0zXpaR
	+QL5SGCgN/6eTD4RuB/XlpMvJAbbCfEj3USSM7enyw5xbd776iEP1Bkqpfff2Zlb7v6orZ
	w+GpwT1xG3MK6Eg+T9FL2UsW5zms4Sv6zdFJufVFolVWhXKfyM0IdEvdKqCyKz9tire0LO
	9YbePosFDqVFzJS5MLqPQELKBJSV3wJu1XUfN59CZHUdyAhgsrNsjrpkumNEuFiwx4Nikm
	cQ+TrasqPH4MDOLU0AJIIcshLw0VluuE7FT/LRjdUJLWRn5wyMWbMGuLMTM7Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797458377;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vbkVrJr9wwiEWLmzyukc0YRhhJYAbpmqzR92nEZOg2M=;
	b=CbqdxRiOqk8Y0SxziObtEAkMo8Vw6H+X6fABRa+6e8wQugbUg45gHAsiuFkIdnschYx396
	dL0uRUMzUuRTUfMH8TpzFPQJ2HYya3PMEc3S38C9UFd3bqM2x2QasFk4v7jLbwFmW6qrcP
	YH4QUhGtXBmeYwacNbWww3v3i2DHPnjHXMYRUkBPVbeZouZXoEeh8cr7z9Tlvij+2DE18K
	DYDk1sLg/RW0BDZ++WPgrVKzmcYn6kBkm6N7IFKUdf/HeIl29V7FdG1Iwy63tzuOxksziT
	7rKwWZWcdzbIL1o2HmewST0Fq4Km+h02T/Q68ere5ELnWojo0NNInooEI/jivA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797458377; a=rsa-sha256;
	cv=none;
	b=P46brQszNYDK1B81L8DwnDrvPMwzoYVmXpQsphCvIIUKIjkYyfQ7DIBOhnOFKvOuxOQ/jg
	I/FkA+FQ1BlDs1bSen4qaLGY9QiS+d+HrfXw8+YJGu7+kZG24wlalZDAAD6J0aMJARZeg3
	EU5rY6xDv5+rX+6KV74c3NjgS07HwoAw3ZmMJGQkh9vhRrM+Rs6ULh/gQliJndbCyJhKCZ
	j3fkkUw4q0wpTb5vjNo24ZcD6pMJ7maDkd6pH9NRZMjKUVN/pUsrFwRBqCeO5rWIBkbq6u
	kerJqfSFsQomlNpHGrWwzg8PwIuv40h1B9pJcR52KdlVjPt/mAdG5oiO9vsLaQ==
Date: Wed, 16 Dec 2026 22:59:36 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Thorsten Scherer <t.scherer@eckelmann.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Gavin Schenk <g.schenk@eckelmann.de>, kernel@pengutronix.de, 
	linux-kernel@vger.kernel.org, Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, 
	stable@vger.kernel.org
Subject: Re: [PATCH next 3/3] siox: siox_master_unregister(): fix potential
 polling thread leak on master unregister
Message-ID: <20261216-artificial-velociraptor-of-novelty-db5e52-mkl@pengutronix.de>
References: <20261215-b4-siox-fixes-v1-0-dd1090dfb875@pengutronix.de>
 <20261215-b4-siox-fixes-v1-3-dd1090dfb875@pengutronix.de>
 <ayK8LbOAl1av_eJd@monoceros>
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
	protocol="application/pgp-signature"; boundary="7cvpfi5yn27t7b6y"
Content-Disposition: inline
In-Reply-To: <ayK8LbOAl1av_eJd@monoceros>


--7cvpfi5yn27t7b6y
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH next 3/3] siox: siox_master_unregister(): fix potential
 polling thread leak on master unregister
MIME-Version: 1.0

On 16.12.2026 17:37:08, Uwe Kleine-K=C3=B6nig wrote:
> Hello,
>
> On Tue, Dec 15, 2026 at 05:54:55PM +0100, Marc Kleine-Budde wrote:
> > From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> >
> > siox_master_unregister() stops transfers but leaves the polling thread
> > running. The thread retains its reference to the master and prevents
> > the master from being released.
> >
> > Stop the thread after dropping the master lock, which the thread also
> > takes, and before dropping the registration reference.
> >
> > This issue was found by our static analysis tool under development.
> >
> > Fixes: bbecb07fa0af ("siox: new driver framework for eckelmann SIOX")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> > Reviewed-by: Marc Kleine-Budde <mkl@pengutronix.de>
> > Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
> > ---
> >  drivers/siox/siox-core.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/drivers/siox/siox-core.c b/drivers/siox/siox-core.c
> > index bd50ee9bfce9..f9f677711761 100644
> > --- a/drivers/siox/siox-core.c
> > +++ b/drivers/siox/siox-core.c
> > @@ -799,6 +799,7 @@ void siox_master_unregister(struct siox_master *sma=
ster)
> >
> >  	siox_master_unlock(smaster);
> >
> > +	kthread_stop(smaster->poll_thread);
> >  	put_device(&smaster->dev);
> >  }
> >  EXPORT_SYMBOL_GPL(siox_master_unregister);
>
> Intuitively I would have done that while still holding the lock, not
> sure it matters though.

I think this is OK, holding the lock could theoretically result in a
deadlock.

> static int siox_poll_thread(void *data)
> {
> 	struct siox_master *smaster =3D data;
> 	signed long timeout =3D 0;
>
> 	get_device(&smaster->dev);
>
> 	for (;;) {
> 		if (kthread_should_stop()) {
> 			put_device(&smaster->dev);
> 			return 0;
> 		}

If the siox_master_unregister() holds the lock then the
siox_poll_thread() might theoretically wait here. Then kthread_stop()
would wait forever for the siox_poll_thread() to reach the
kthread_should_stop().

> 		siox_master_lock(smaster);
>
> 		if (smaster->active) {
> 			unsigned long next_poll =3D
> 				smaster->last_poll + smaster->poll_interval;
> 			if (time_is_before_eq_jiffies(next_poll))
> 				siox_poll(smaster);
>
> 			timeout =3D smaster->poll_interval -
> 				(jiffies - smaster->last_poll);
> 		} else {
> 			timeout =3D MAX_SCHEDULE_TIMEOUT;
> 		}
>
> 		/*
> 		 * Set the task to idle while holding the lock. This makes sure
> 		 * that we don't sleep too long when the bus is reenabled before
> 		 * schedule_timeout is reached.
> 		 */
> 		if (timeout > 0)
> 			set_current_state(TASK_IDLE);
>
> 		siox_master_unlock(smaster);
>
> 		if (timeout > 0)
> 			schedule_timeout(timeout);
>
> 		/*
> 		 * I'm not clear if/why it is important to set the state to
> 		 * RUNNING again, but it fixes a "do not call blocking ops when
> 		 * !TASK_RUNNING;"-warning.
> 		 */
> 		set_current_state(TASK_RUNNING);
> 	}
> }

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--7cvpfi5yn27t7b6y
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayMJxgAKCRDMOmT6rpmt
0gmZAQDF7fGEId75M33kzc6xPuvyLj3u23huFrGWLE5GTAyMHwD/cwmjmktFCO3e
NSwmZEoV++N4saTnFVAMH7IXz9ioNA8=
=iXbK
-----END PGP SIGNATURE-----

--7cvpfi5yn27t7b6y--
