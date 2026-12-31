Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738159;
	b=NVU+tDrZjfq+Q5Xq9H4rmredIOpKz2updMCcKUglBGbIqPDBMqBUTi9M/VU3LYS0ZxEJ
	 49I3GAZJNdQMEJYXWcpkfF9dm4AzbnojTnMoEO/G5FYgPQNXtWvws+t0fnXFYZEAAibEc
	 9qeOcVWBTjXPB7G40Md4NaBi3A37Lxan1GuMTziO0nhEyFjRZSU2mGgayxfnmd1qP4LVP
	 MCpfjkLJqsPjykOrCLJkLhUbaR1XGOAgzu6PixO9rk4EK8bT6XVnEUI5I8u0/OkTKe1mR
	 A3Wb6LGRlvJ1iMbgI0E8IWn5w//aPB5Wd5cN+fJc84Z+WQf7jO1TBnQ6hhye5wsM1hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=NjINkmy3+C5EV/X+6kaOxu4VRj24xRM/kls+yzkW5g4=;
	b=MGTHC+u8X+KPXXR5Lvc3+tjPllVgKruH9DVsf43DBvZC9MiXoVkAhfxhDoVUZEeuarWM
	 bG5m6mvayG8gIie+eBFIn5c8QgKwlih9QO/8HW2rZZB7KNoc8vEczeguQF9KeDM+A8s0Q
	 4tZ2m3PAuAwdrwGhqMNKkyI+IFWkKo0aJlskKHwegtQ3syVDksmSdtqY+KCB9ZVzb57kE
	 WOkX7M++cykNAHikdG0nO87fcx7g98DKmY+UbSLk/eajdYxbNb2/KdXtC5fTq/Tf5xYZz
	 5hb5i1Nm0MvQalJBn045WJ5oWHTiHzMJx+2HjFy8gq1rc/vf80o+r5MSxWHKtMYE1fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgfnCTbA;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B64606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 17:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B64606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgfnCTbA
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso3436104f8f.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 09:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738157; x=1799342957; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NjINkmy3+C5EV/X+6kaOxu4VRj24xRM/kls+yzkW5g4=;
        b=DgfnCTbAQuflbew1MRtURtE+b529H6y+amhS7pwJtHksUd474zb+Ct0P0uztOP1Pvn
         wfkfwnYD/emESmHANWjE1nChdOE9wnR+feP0ZrPf+wzxXBemzt1rC6IHPtPohAQGRsbS
         x+hNdwlOf4fyM06g7YR5ML5yoeEwVMwa7HiVgbM1N2JY1Lyi8gphOVW24hFawa0gdVk4
         nEXsOk1ePDllX3sWsIc4vM9Ua635fL37odMHLqiXOApSXnAmkLpN+ocYXESfGvERAJEy
         IxY4WIMZ7ulPSN4d80tmm9rBidum86DIye+03JJRS+pvMyuo3n+xrZYs0oOn8S7XLZI9
         lSrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738157; x=1799342957;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjINkmy3+C5EV/X+6kaOxu4VRj24xRM/kls+yzkW5g4=;
        b=W9ofovxs4uYNsv2GHC9/j9UT827Qd4Mtqb+jyNYc2kC6FmZOfDGfrCxrGKp9UWHuUQ
         pxdNVSlmGLXbuIBC9QCQdd1lw9Y3tACkk9PRABIfZJVrB6e5DI5VEucGORaMsT+cw0di
         f71S2IGqXFQN7jpcVCZAlJMlSNJpKlpQBoztjb3meNJ6mvtvKj/pxKRz6H61Bbcliv8Y
         OtSywciql/wI1UGzRFiuIkmZlnoZ6hfruS5MdM4VZSzeGR2EWKpffjdumMWWsdZXuQwf
         2P6Oyq48r3irtz/2JUT914XHw1bdapl/E0KPxM1b6k7kFdgfw3+CD5fE/7ZLIFH9U9bT
         avow==
X-Forwarded-Encrypted: i=1; AL+hErFzeHP7yleOBBbmSEEWu+2UaUisdjJ1Xk4IgkR3F6OVnjeV4yVlGcrbHzClbpUAXMRHjj0YQv4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuJ7TXJZJDVzo/lisfaGjAKauhU7HEezEEHSHsfMeYoXy1ZT06
	vCH7UHIdowmnPEGxYCvyKu3AUXhUkpu0K8JgQKdO1/hTRSn8ekWATko/1Svp
X-Gm-Gg: AZFdTZeXrr7dDcnnDZa5BUjcAs6zEsIft3Kdw550jWHA3bneyy7Co+Inuc7PN4i91W8
	THqV5hBpe4iRYujzeXDcYkET9wmx8HqFN4aj2pmvq+mzYpn36vwqcgkj7zBm42VMj6LeW9PUNjS
	MAQ0iIcwYBN284PumD1eTo1TAbpQUl372bCxu8OvT5/0nXy2pSv++l2qE4Phr47ouC0+yEgDfwh
	Y1DRIM7OXcBqvRnGmK2a/R7VcTElN58J6Ntf+Xb8t+glBRYtZgGMOr3WSbZ7WD+Vsx3kQGt4iq7
	80bq1iBbB92ZcOpsgSQy9jy1ec+y4MTY3BVvPMkVXomrKfBK+yoLbTks2YN/r3wAj2EIq1azlk8
	abcGZH08Sa1PP1g76X1MohvT1ex+UWsRG8eCnNEP+Ib7oRLPxiyjkRcM1w6a4gokNX1BHQMTKGs
	elIcjDJDlV7IoW/UhwrR6FcPb/gYral7ez/J9Lzucsk8Qr16bYZG13dUzChNdXWkC6O5lEMDnaF
	e1JcDA1RqayUFxNXb2UrIAZ3kaV+zO6Yqcy66OUmwaDvChnjI7ULuwYjR9uTr6Ra7lfEFIwI7Xn
	9f1BANKg6XdHpiRB7QXnHRnS3luzOpUhmyINmVQGe/UDIAtEL9ia9B1GZbSdXkmwBArdvkeiUzY
	5GNL1kYJxH/C+B2tGxU8ozrkDLa4lSf4=
X-Received: by 2002:a05:6000:41d1:b0:4ef:d9c8:f7b2 with SMTP id ffacd0b85a97d-4f00e1d673bmr47348881f8f.49.1798738157230;
        Thu, 31 Dec 2026 09:29:17 -0800 (PST)
Received: from smtpclient.apple ([151.57.14.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm60620856f8f.33.2026.12.31.09.29.14
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:29:15 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] media: rkvdec: Do not keep the clocks enabled from
 probe
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <2AA04ED1-75C6-4187-B18A-AB8F6245384C@gmail.com>
Date: Thu, 31 Dec 2026 18:29:03 +0100
Cc: Jiaxing Hu <gahing@gahingwoo.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 Diederik de Haas <diederik@cknow-tech.com>,
 Jonas Karlman <jonas@kwiboo.se>,
 linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <44C8C556-DFFA-49A1-AA8A-903E732E157E@gmail.com>
References: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv>
 <179606297701.348956.13811482124364500509.b4-ty@collabora.com>
 <20261230041724.3140293-1-gahing@gahingwoo.com>
 <20261230-062009-re-ef6aebf6@iav.lv>
 <2AA04ED1-75C6-4187-B18A-AB8F6245384C@gmail.com>
To: Igor Velkov <iav@iav.lv>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Sorry, wrong thread.


> Il giorno 31 dic 2026, alle ore 18:00, Francesco Saverio Pavone =
<pavone.lawyer@gmail.com> ha scritto:
>=20
> You're right, I missed that path. If the committed state has =
scrambling or FRL, the reconnect already does the modeset, so my hunk =
isn't needed for the case I described.
> The only gap I still see is a mode that runs on TMDS at 340 MHz or =
less, without scrambling. drm_connector_hdmi_sync_scdc() returns early =
there. If the new sink supports FRL and its max TMDS clock is below that =
rate, the next commit with the same mode switches the config to FRL =
without a modeset. This is again from reading the code, and I don't know =
of a display like that, so it probably belongs with your theoretical =
cases.
> I can test the next version on my ROCK 5B+ with an LG C1.
>=20
> Happy new year!
>=20
> Sav
>=20
>> Il giorno 30 dic 2026, alle ore 05:26, Igor Velkov <iav@iav.lv> ha =
scritto:
>>=20
>> On Wed, Dec 30, 2026 at 17:17 +1300, Jiaxing Hu wrote:
>>> The patch itself is fine, but it uncovers a missing clock: vdec_mmu =
in
>>> rk3576.dtsi also needs ACLK_RKVDEC_ROOT_BAK.
>>=20
>> Thanks for tracking this down. Please send the DTS and binding =
change, and
>> mark the DTS part for stable too.
>>=20
>>> Since this is marked for stable,
>>> could you hold it until that is in, or keep the clocks on from probe =
for
>>> the RK3576?
>>=20
>> Holding it is fine with me: it should not reach a release or stable =
before
>> the DTS change.
>>=20
>> Igor
>=20

