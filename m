Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653797;
	b=osxYOUlvvROWw0BeHTKjxoagctYnvLvupQS6WZXsq5W5mmd5fwP45VJ5C7a4bSPoMcVA
	 cfpb2nF0xOXwY/LxJVKJXZ5e8/B9Lxr9t68kv6xo6fPTcxGaLbCRdplaAvjn8AcEYyWSO
	 LFxKZ4Nbarx235kbZR95DQ2t0C8oGe1kRQhxYrLN9tm/U3sS7ixx5f8DXFcat888DdtYe
	 Fn2tg3Vl+foRmbsz0gY1nMCgzNYxZPkBoqo1dxYh9mhYhMD39VyTmYxRGGrlgCgE+FBa5
	 uljpQ2kZ+b2vOkphZvJemfThCqH9euGro0Exc4c1se3vxfMl0lE7FKMnXRCnxusprBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LPFBTEJ945nD06AVt/DOJYzvEMi8Nz3oOR71jp61uPQ=;
	b=uPfYAgoyecP434ikmBd5CTa8aLVI8kUHv/tIPnpe62xuOa+yUc2EH6NTiyprU7A3Y3L8
	 Jy+kKCRzx2W5QZMW8GOqOA7StP49CHm2w2GVvx1CNakv5K1YYuQSouuQWbM9ENI2xdyRH
	 sdZXBuLIQU9HMIGI1qNUlRJeYmrytu6nFi7/spDIKqEVA1nivJxL6mtSV3cPwEO1TI2O1
	 jQenEmQlKiX2WNSrwUVEsV1O66sHGlqB93sLT68+jJ9ueEXGsAGYVb0AaoOdhrnpBb2qJ
	 wAGWBS4BmCB1V0uwEXw9oJ4SS14L3Tx0b4VvHerMhyJb75ohXH3/W7Ziu5Tz4wJvHcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bv7pe/xc";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 547CC606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 14:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 547CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bv7pe/xc
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so23478375e9.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 06:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653796; x=1797258596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LPFBTEJ945nD06AVt/DOJYzvEMi8Nz3oOR71jp61uPQ=;
        b=bv7pe/xcjXGjPhdWcDo0yR2Ow0ADScwiiw6KRbPI7J11J9LUt+TY/AKPXX3tI2usMg
         hU87uHbCdkLFa8Myt2BfTgoqjl/aHO+lEPcmlIsbJ4Ie8jwN+R8dajpx5blMnI8LPMwv
         6T9bBPkIk4rZsRYjtyIXjYg7fKqSiyp2o9A73Ay3J3gKUhUQPSlqGKWEXiYMxjpwNN3C
         2PFOFVhd4fKf2p8LQ9khSF9eiuzOAq6rVzyw1A/kW8iJOp20Es+fCQEI97AVFsjDyYCO
         xt5BBTpiBcyBgrVpFLeGU2nPSENSMQabVR4z2FefDFbUtcEpIFE/2m/uaEtSJzlPWLKZ
         dHgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653796; x=1797258596;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LPFBTEJ945nD06AVt/DOJYzvEMi8Nz3oOR71jp61uPQ=;
        b=SnNz4BnU2r5ysoLnx+ckv00e3+oz/9MmlyOBD7OzWxPgoj39GHbztNY03woQDoAveI
         nh5ua2lQMuvzOosaabfiWYH9tw6HiP5KVISnhzeUjW0dru/ZlaVFfrNcTzMK6X15rbga
         9Iv0lWxQCaVzEdFCnlWH/+1hRXEV5f/QNJUn+8j05FsQSswvsFYDiybBbWRr+dyj1Ax7
         gycAtkFfBZ3a7LZIX8HvODRVfz0TQ03iSGEV+ciE5bsv6EKjazhuXMY5svwPpHLixlvV
         E+aFfkM23MoH/5aQrg79Hntlh7k0+uPi/YyswRbUcl8Tw2y2XKnltUkk2zNy7tDySMx0
         3UXg==
X-Forwarded-Encrypted: i=1; AL+hErG5vvZoZ8w9Oz8rS9pDiEM4QY5U8trb/UZvv+B83PFuLDzhbBHYH+V3rlVM3ErL14ZmKT2CNwg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gtJKD+3Kg08/SQSm9hHXnhG8Y8v4OFZiQ1Rh62/LHRPuDwuJ+
	b5i2relCRb5MtBf0ugctntjRQQGGubTlteR+hCPpxULvw9eKkzjbdgfk
X-Gm-Gg: AZFdTZdFBJLjULFFDXBh3aXVLZuL/hbv+hhGn0mTI1ZITEVpQyoFu5dhKH315FRoeJe
	Eqa5HK0ZZk1imb+FUahnWjchitjrMhlIXb5eaRDAzxhW9hXC3OiI6TQEvgX+XpKlSTR3HmLicOw
	33tNlNCVsz4oxunpR9bYagkml0nB4J/sSKHkBWIkfF5tJH9fGhoKN/40ZopMVgMauPgLqCQJHni
	z8kR5kMoBp/yTMxkHsVlP4tuw9d3DXRwXEPmWdH/lzw7oOWDkQIREqAVxg/hcys278PpbrcAOyv
	bBsT08TLCPmB0YNBiURo2hsFrFrSyjTiKCCcLsEu7E5x7cVAHqwVyPtORkhrLQpo7K/AhFS1GXA
	VqCLRhowTQr7wmNVRWbtze58av/wF5mHtyVlJJPyP342RTneXk79mvPCRecMJcfG4MRxWLoWn9Y
	+eLV4ogGWvbAVOynjairDlhkrpTe5ZFTFu7LYv8dteTd/6s9G1Jr1lBHG3aCTnMCz40y+B/1BRY
	sHb0RjdI/+b7fuzkrlxk1E9mHIECxdMWQSNI+YBk+/07iGP4j+poDqsdT7uQ52FHTzssfCgdSSZ
	6ds0iSw6ctfBS7mJRRr8WDolqU6MAvAkDTQ=
X-Received: by 2002:a05:600c:8b10:b0:4a3:5a98:c279 with SMTP id 5b1f17b1804b1-4bbeb8bd9famr223219785e9.8.1796653795673;
        Mon, 07 Dec 2026 06:29:55 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00daf7fsm428537995e9.13.2026.12.07.06.29.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:29:55 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: Dmitry Antipov <dmantipov@yandex.ru>,
	Kalle Valo <kvalo@kernel.org>,
	Navid Emamdoost <navid.emamdoost@gmail.com>,
	Qiujun Huang <hqjagain@gmail.com>,
	linux-wireless@vger.kernel.org,
	lvc-project@linuxtesting.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH] wifi: ath9k: fix memory leak in ath9k_wmi_cmd() again
Date: Mon,  7 Dec 2026 15:29:54 +0100
Message-ID: <20261207142954.3575931-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <871p7tuqc9.fsf@toke.dk>
References: 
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

Toke Høiland-Jørgensen <toke@toke.dk> writes:

> So this was the second patch, right? In which case, please resend as a
> proper patch.

Yes, the ATH9K_HTC_NONE check from Dmitry's reply, not the first one.
So a new proper patch is required.

Mehmet
