Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011615;
	b=CcFj7dj9qZvtsj8kcF/S03TKSIEUPHEQj49JShD+aO3HJVUBx+QZyxfIpBQ5mMFaACd5
	 AoriqmqE+Am2z+wEMwGKPjzatfwTPJkfjJAVrOQzhpotq1EQCwZFziFyLpZYaYwr7etid
	 +Kex0tvCkoGePJc7tXFdiffC2fwEgRkK8YQz3++ELt549jwavOx7ylqwj20tPPZKpwWKq
	 poZiuZ1rHHCa9mSPt2Pj46y9+dqp5gi1qz2K7BDPAAFIUxIiALbuzUbuUx2KpWxWQ5/i4
	 6ZdNEKFZq8z61Xdi8nbregmMWCH9AIq8JCqUOwxjxHISDwM0YsJX/idiLenr78JnU3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BdaHF+/Updz/kfOYidVt0uFvERsXu7aJ5x/jYJfj/kY=;
	b=zrgqUSfRp0inW7X1zlG39lHm+YNsi3+JMQCaJs7ADE7KwENYHw2yEzli25HQa0MzLIYV
	 ju3fW+1iUFXuJwSEWaAEwClDCsPqRg5dw/ph78WZZ9CJi6/YCJtj+khmirETgId8MSpfY
	 VugT2gEuiIcbAvGbloaoRUR2ykt1jccFcfdf72C+5bPCZELfi4qQ0RzchsPvouJcHJMhF
	 KYlc7eho/CwGkhaScwT2AbImQZzcEPz4xWDisKeqCWLvUkTODLV0wGLj8uZdP9flPlUXb
	 iFSNwoFrLNIlZS8Jq1OpQEMvrYfLyDI6tEi210wUhrJRmCxwM7NhkTuuQ3VShfnj/tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=chromium.org;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cDPnfvj0;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC69606A68E
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 17:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC69606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cDPnfvj0
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so814467a91.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797011615; x=1797616415; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BdaHF+/Updz/kfOYidVt0uFvERsXu7aJ5x/jYJfj/kY=;
        b=cDPnfvj0H3urhjwjx1qNJQX+GuD9DoFRKGy86DM3p5KJnaeMqyS+E2Seo2ryEkzi6d
         x8hmjsgFjlAu6ayt3hs86I81Da5ZAK07wex2zBidKTEUI7RVhGDHR8JtZm7tPCoqyM9M
         jG/11ZXSpCLMqhqwpncD+ybDUvqiDu3xk1iOnNNJidnPSTM9bci0C6NqhiMQRG4RRRiE
         IDsgMxxXqgcYFgjHhcjT8CbfEd/LqwdJ1jGO8dEC5NbPcBIdS1ZeHXAi66Ywhv+NGjFg
         UrvJw77Nb4xwcAk7PG0VMbaq07Fda7MmdFd2BneD9bI5nX0c6EQi96bcqlpCn2sfYlKH
         +ckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011615; x=1797616415;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdaHF+/Updz/kfOYidVt0uFvERsXu7aJ5x/jYJfj/kY=;
        b=R2gDOxktYsz4yJ3o9dUdtuHO+KvJ5fm6d+sx0IsInFbL7+0UnJlcsbGrtFVFf3RAgq
         NVBXr+8dYAQckN7BP+FgJ5wASMqDBk9Kqc+F3OLUsj3BuJKeDh4XcBjiyvU9leoMMYRp
         0W8rHnkURkPKSeqSCsel+F6SF+mBVBdeMVJIF/3AhEqVErAH2PkkBoL9jkj/HuQqgGBd
         vBDPLyEuWcP77FMnGOOLde4rEsaWjtFw5/lY95lsBQlCjh0wQxhyq3DxLVK5fMyTxpSN
         GbJcDPeXysL2Lsn0dUmSht8N05y0YoZjTlYura1SvzolZj8pG/E5azla9YPAXkGlgP7T
         SAvg==
X-Forwarded-Encrypted: i=1; AL+hErGdx9duVB3EPCDqjQETAdRoK2qcWSVJ2fs/4esd2rpw0+hHpPK8PR9hiR1HNu6Dgc3c/LLjH5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVrjTCe/b2tzDqTfUqRaQ6G8Kb23dxkN8kqt7v2S1WmU04zsFG
	GLx0N9xZy5cEEeQR8xRNmADL46RHrTJZqPmZWCFM1gFwNdTmxXrAnXP/v5vZ6AdC4A==
X-Gm-Gg: AZFdTZfXITzkrS0hxKjqaZofKVOR49PDblog3KHkj07/KFZaFHNPsUnc/7qn42TT+6P
	VPrSJeCYhmNaXvDcGcWCzw6pLSU/Iuz66yN5R+Qpsy9e5JUYpLYg8UZXxwMF1RKTlOTfB8FYPLT
	vzEmGAPKMczZJp6n4yWsyM0G9plVeJKCSl92+yk7J5bG3cTgeyODnmF5vimM5sohVTzm4JnNcUV
	Gn2yGBlNBN/+ad4mLcHc8rfVrbpEsdktJnM4GOPONVzv04pPE8WkuM+hdgDCdaBlU0JodAN0+sY
	bRtkJiEygBve6jBlwDhQ0SPJrUPFGI12IPgBG1liY9YyRxJ1HALD0iIlCFxt7uRxayxAhqTJSfD
	WPeRfua4o1DHlzrusnuDu1RK9X2LKJmi8y8NaidG7PjlH2rxkErh/G5eDwTC8jd7mfpwe2RuIAw
	5mVvqyVZaI6EU4fEc3poy1gzG/o49fPp1RpcSq3bshRY1fSY+alqjCYxiH4UpX3TQpiPqZKUYfm
	r3tFLkM4k6ocAjANCOy+mGQikHu1nnM7ENgzLfsQ5IaW24s8rA7PWHdvzidrs6h/SG3iG0p9gug
	ZJBRuAuq6axUYj8gppA+E42P+Cc0JuTUZ3ZnNa32s7wOyHSWJgD1ozpBydx5TXyQeqrSSEDWRVf
	ZXMCiskrZzaWHnkY5lvtveh1/P0vEn/E1R8RDU89/TxguN0yc3d/o6ao/LGeac8zW4YHLpWGTC3
	9Ex3eY8byAmsbLLXcwgS2Hve4ZMD4vICCTSg==
X-Received: by 2002:a17:90b:3809:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b8ba807749mr2822406a91.52.1797011614120;
        Fri, 11 Dec 2026 09:53:34 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf34407csm4653932a91.4.2026.12.11.09.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:53:32 -0800 (PST)
Sender: Benson Leung <bleung@google.com>
Date: Fri, 11 Dec 2026 09:53:29 -0800
From: Benson Leung <bleung@chromium.org>
To: luob87709@gmail.com
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>, chrome-platform@lists.linux.dev,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] platform/chrome: cros_typec_altmode: drop lock before
 typec_altmode_vdm()
Message-ID: <axw4mGoYOKrZbKGq@google.com>
References: <20261209050231.387-1-luob87709@gmail.com>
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
	protocol="application/pgp-signature"; boundary="Xrm8Zne/F/mAZEfk"
Content-Disposition: inline
In-Reply-To: <20261209050231.387-1-luob87709@gmail.com>

--Xrm8Zne/F/mAZEfk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Bin,

On Wed, Dec 09, 2026 at 01:02:31PM +0800, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
>=20
> cros_typec_altmode_work() holds &data->lock across typec_altmode_vdm(),
> which invokes the partner altmode driver's .vdm() callback (e.g.
> dp_altmode_vdm()) and acquires &dp->lock. Meanwhile, dp_altmode_work()
> holds &dp->lock when sending a VDM via dp_altmode_configure_vdm() ->
> typec_altmode_vdm() -> cros_typec_altmode_vdm(), which acquires
> &adata->lock.
>=20
> This creates an ABBA lock inversion between &adata->lock and &dp->lock,
> caught by lockdep in QEMU KVM KUnit testing with typec_displayport bound:
>=20
>   WARNING: possible circular locking dependency detected
>   kworker/3:2/60 is trying to acquire lock:
>   ffff88800a577cf8 (&adata->lock){+.+.}-{4:4}, at: cros_typec_altmode_vdm=
+0x2cb/0x650
>   but task is already holding lock:
>   ffff88800a5774b8 (&dp->lock){+.+.}-{4:4}, at: dp_altmode_work+0x96/0x7e0
>   -> #1 (&dp->lock):
>          dp_altmode_vdm+0x64/0x5b0
>          cros_typec_altmode_work+0xd4/0x270
>   -> #0 (&adata->lock):
>          cros_typec_altmode_vdm+0x2cb/0x650
>          dp_altmode_configure_vdm+0x144/0x1f0
>          dp_altmode_work+0x60e/0x7e0
>=20
> Snapshot header, vdo_size, and up to VDO_MAX_OBJECTS VDO words (when
> vdo_data is non-NULL and vdo_size > 1) into a local stack array under
> &data->lock, clear the fields, and unlock &data->lock before calling
> typec_altmode_vdm().
>=20
> Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Reviewed-by: Benson Leung <bleung@chromium.org>
=20

--Xrm8Zne/F/mAZEfk
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxw4mQAKCRBzbaomhzOw
wt1dAPkBctD5Qhxp6UojID+/M3vEGGzJoWGlmhhD4yikcOaSsQEAp0Y+XETFtGtX
K/wGrb09HthgywDziHN1J+IYaLsi2ws=
=uYXN
-----END PGP SIGNATURE-----

--Xrm8Zne/F/mAZEfk--
