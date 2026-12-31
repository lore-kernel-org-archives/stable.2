Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736455;
	b=MVGxsQjvpCZEJ64Bf38U9zEef95t1PRrSYinQMrfTRPDzNJEhrZKX5iADRqnIAhiGseR
	 m/+n9/O75QwQ3qQygBjMbzqO/8bv+kk4Eqq9khOebbJC+H1ScvD26wNjpNR4BFc7V23vV
	 r4177jSRP1s/gK+JT9vIaZr42n9kO58ZtvBXYv+1pDc9xwfEY4A296VTqthrrGnkZAIcF
	 w1/K0xCPFptu1RrqFjvsjIoswkdIA9y/2bx+jD35iiy0zvBwW9/aRGVaH2VfkhSLf3AYg
	 udezzsTa5zhyi9iEI3AlO+qzE8tPdl8zyoo7osctQSRbOTbx+7ET1uSIEpXEgx1A5sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=BV2Z7LtYPs/3NVpVV74k5mguGOE2H40OVwit8vElBHY=;
	b=WEZuQIbsJFRtmGEOl0RlzONsSaq+sNDjSZmUtNZafVLbGSkkRGbuY2s9hW2sDcQd6uds
	 mOwetWfSr2+nRFZ5xVnS+DsJOaMkAtr1IR3MUCkRWhgn71by8fH3SH9nW4RTTuOo6aIf0
	 q0UQTx/VsGMXda3APUxd9FJKGnBVqiubwS8aDFYcwfIH+hQIqRG6sFw5qu7SDVdpdoyFp
	 8PYfZMmYcdK960aII3eYgN5Yw2pnsY4q52GPZJpGGE83UA8L+wLV75ZtOY3ly6Zm5XHHH
	 p09hJXOX7jzAQkDp+s0tQOd4pQUZdYdsrK8jPoSzjDVEaBhUdSAEmf0hVDdnG3G+jQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMRQQDsm;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B47606A685
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 17:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B47606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMRQQDsm
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso2884615f8f.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 09:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736453; x=1799341253; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BV2Z7LtYPs/3NVpVV74k5mguGOE2H40OVwit8vElBHY=;
        b=WMRQQDsmXGMwUBEnzm67WByrSfRZk50pdvk4Ip8htBDZ8UnvVtZvga+uvPHVf0QT10
         px0G8lL+XNI9kAJyN5tuRFZQdu/ibXDNhMoSX9ap35hr6xMzI6l23HLRrOSc9jpxvuz3
         hKD1yuNxo5A/IkkJEdP3GLRRIAMEc7J904tAgDCbNCqnIgb2czV57gyGZlv390wbI/B1
         27/auk8NDfHG2IgKmQGSvXlAc7w8QE/MUbjhGa6YGJsx80rP7OyDzT1muuCMmvnr8smI
         +PFiTkCiqYL0ajs8VoRUPi2ZyP3dLfcWIcpNPtwrbhGd53gYTnKh7dB2/eCeMDOAv+uL
         RTwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736453; x=1799341253;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BV2Z7LtYPs/3NVpVV74k5mguGOE2H40OVwit8vElBHY=;
        b=OnIQF+Qj+157Bdt7TdEyJ8sywNCvbkllZft0pgQuK/tSaKnuvvJ5F3y1SzA91SvaUV
         4JbwjQbVieNwAWce66ZFCj1w/z3672mscMpBDlZfRPVVtwyREx9ki4SXyKH+wL1WV2ts
         dpxBk+x+XWFSsK8VgVLG2Gr5pV2UTjPN08o4jaF7WbDZYDAPIxY8RKbB2mEMiQOfQUMH
         vus9lA8jQ8Jm83NM1kWUdn0hiqQPLxasN9mCD6Etl3F24Dl90ZM3Py6zr9WSqTEIxNmP
         MaSAw5Faa0+dwRPt+J7tlFvWSWiD3wSnhRpGUvxtk1gLkmVgjuUKSQ1lZHm6RJ17J0fA
         MGyA==
X-Forwarded-Encrypted: i=1; AL+hErEmyDd47Cr7JM1H2TkP/a5yteNpzBNnWXUDq7iPc8bg7W8rIpDqXZ7wbtaK4fSh/Vru9YFL95k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+VTFtbQydyXVBc5hk98HyIxTHEOFAjwJw5Jogq45n/qpsAYKP
	WkV+plb0zzLRQFOOW1wTQhlqEYTz4pDDDH+wCCyYcwQ3Dd+YaYyP8d166bIs
X-Gm-Gg: AZFdTZeuCZY2MGGoYEdRhbiSmDivyRn64wjljwUcvBJTjzJIqYG9gIIqNjjVTVCfcWf
	GhEw6EopmJCAo/3/65UZlnj9JkGdlC53URTYgdTHIOL+5xg0qPflNIKdD7m66F2+T+I6LM3ee0r
	IWVh/pp07+DjMPXbZ5AFMaaoRcxePKBkLcwdzlzeObK0jaufCzK2m1VRP2Z62WgJcLCbKrdxuAF
	dJ4To/uldG8TK8oFkYi6lrSvzRJzbjxtIepudeDLDMy4rLPE2UbOxohNZSGJ92W5ikDG9iT1QSl
	Z3RL/HWAN46p8bRLCNe8e7s1LC3oH/FtX+7UT48IlElnjD+vAf9PU47CeVKWYxDc72sODMtocQc
	6eId64HVZT+A5kvPZ4vp2rkIxx0g9LmfbW6zRKuUlYrbsW6txTj3BSUedEXoizKsexDdkZNhrck
	r6h7vh0LCnw2IALektXec35AquXh4fZ0JJ2T6QZrZELNphCSNm0cs2KCm3C4FzQNL0TVRzM3Ihm
	fsjGMUGmqGO95plO09Ov+xYYLfeuH7LAgml1iAa3fvkwO7x9BLAKJt7l67KxIJ7dxmUxdzFiwPc
	fwe3cfGXaasZ+NhU81rI4QH81QTRg2w2RQDs5wLidLml0Vhtv1rH7ugf0+21WPUdiGwHqbVCq0O
	QKaijiE9w/rJmwXe2FYi1fDOtjdIskCU=
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr496935795e9.20.1798736452759;
        Thu, 31 Dec 2026 09:00:52 -0800 (PST)
Received: from smtpclient.apple ([151.57.14.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm57236723f8f.51.2026.12.31.09.00.50
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:00:52 -0800 (PST)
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
In-Reply-To: <20261230-062009-re-ef6aebf6@iav.lv>
Date: Thu, 31 Dec 2026 18:00:39 +0100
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
Message-Id: <2AA04ED1-75C6-4187-B18A-AB8F6245384C@gmail.com>
References: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv>
 <179606297701.348956.13811482124364500509.b4-ty@collabora.com>
 <20261230041724.3140293-1-gahing@gahingwoo.com>
 <20261230-062009-re-ef6aebf6@iav.lv>
To: Igor Velkov <iav@iav.lv>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

You're right, I missed that path. If the committed state has scrambling =
or FRL, the reconnect already does the modeset, so my hunk isn't needed =
for the case I described.
The only gap I still see is a mode that runs on TMDS at 340 MHz or less, =
without scrambling. drm_connector_hdmi_sync_scdc() returns early there. =
If the new sink supports FRL and its max TMDS clock is below that rate, =
the next commit with the same mode switches the config to FRL without a =
modeset. This is again from reading the code, and I don't know of a =
display like that, so it probably belongs with your theoretical cases.
I can test the next version on my ROCK 5B+ with an LG C1.

Happy new year!

Sav

> Il giorno 30 dic 2026, alle ore 05:26, Igor Velkov <iav@iav.lv> ha =
scritto:
>=20
> On Wed, Dec 30, 2026 at 17:17 +1300, Jiaxing Hu wrote:
>> The patch itself is fine, but it uncovers a missing clock: vdec_mmu =
in
>> rk3576.dtsi also needs ACLK_RKVDEC_ROOT_BAK.
>=20
> Thanks for tracking this down. Please send the DTS and binding change, =
and
> mark the DTS part for stable too.
>=20
>> Since this is marked for stable,
>> could you hold it until that is in, or keep the clocks on from probe =
for
>> the RK3576?
>=20
> Holding it is fine with me: it should not reach a release or stable =
before
> the DTS change.
>=20
> Igor

