Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471317;
	b=nO8PH08+8Y5cpQlQLTaOonpi7s2ytrpgugPRN0hLxI636qJLtnEuoYI3ARK/R0eTZlw8
	 Lcxzz43KgoNHsF/KNUVNbPSLFTCTgiJGgWp79KbK/KaJPgyKhXKqIPts91ezBeYFvviTq
	 jLI0B3Jzi3fNpGjZeajUFws7H928zV8o7gQgQXgJBPffLL3brPxWINl6Qz7t6N8Ac6sCm
	 j/CZWfjl+0F+dvtFLiCw3IUkBr1Z73ZKKm3F6+vCvk8GLhh+SY8jIsVo/j3HumckjMiLB
	 Tc3FkDbe/GYA2FeIZnmeaZOJL5goqgcePTRiTOF6v8ssIapwuoFTtpYXPNGF++pUWMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OzUkBBNiCfubkTgL7TTP0l5BaSVXqXDpiwgEutagKnw=;
	b=wDrCOkXd/gi9g+EEzEBCj2DqI27g2J1hsQ5khvAewuo0MPaxAGPTJWkEnPw7S6DJlnpL
	 2MBLalfRLE5Q3GY9bsf70Yp8X7F1V9i9fwzcd5rpcbEJJnPZ3QCDZndZWlKp9xVZJcH3C
	 MdJOumDzo8ZHE0v4+AYhwLfHcM0Q5zFe33KDPhmJqsCHr8Wi2dzjknTwevxuP/I4gOOwu
	 aXTZZtB1mRKp4PExW19jiWMsRcxDslrXCOROy18HgRSNXZB8SKMZDuItVsLjiFP7Kyn+G
	 lt/LDGyKgySnsuQAgQY2C20rczC7kKkkOWdnVbPGTv8FwxP9LedTJnzepRfx0j4goyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xq+mCKhu;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A32606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 15:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xq+mCKhu
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f715bcb8fcso32025355ad.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798471316; x=1799076116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OzUkBBNiCfubkTgL7TTP0l5BaSVXqXDpiwgEutagKnw=;
        b=xq+mCKhuhlW4dOkK9WyWvhs8uFMctA4EVDnQI5KG4cVkdbursEjkaHHJ53c0r28HYZ
         s/8YgqKwNjeVdSY+Vw8h9lvuWqmarEeznkLy+nsq6Hm532HaIFDJ848rNeV26TN87Bq7
         8e7pwwuLDrpj9d8mlkRCehTioznHyvl6mmJyPTiJHu/m6x+MeXPKExhNLM31DgscyU52
         LLG2/pJTApLi+JZhM5vkxGojTJjbfkG6eYmcBkNshPsC13l8VPRqYEbcmXDuY3dsaYd8
         VVlgvrt4SA5cJCZoF0myLa0it2EbXbtiW184mmrNDKhFOGqsdWpx/kKDMR45NJcfRKTm
         KGag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471316; x=1799076116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OzUkBBNiCfubkTgL7TTP0l5BaSVXqXDpiwgEutagKnw=;
        b=hgIM9yHeJ5BqYZMjdk21tOWKEksh9HVUuBZsMbBUSNcpeFApIJ5t3C0Ke+rWxXj0xl
         OasalcKCiG0FQDpxCt62lSiSGai51xzOFsZ9RiEVb4fhU33qRZzoOPbpfoWOPxYW5pqs
         zGfUPGuctklb9+yQqOwrNBmgq67l2OERlGDW3MX3Lf95Islo6lkiEj33NMrxCEXCLF41
         c4e2bCJ65/m2MtKOCHbuoimYhFjIU0/MGgR9TrFexMmOkwA6+Vc+LrmXDrtaaWL5wn3K
         CKiV/dEoe2KDTGPQLSLAVP+MBAbcufOdzCEjaBw7f1gBGmdziXF1F7vEe/5pdHrAVgWT
         e20A==
X-Forwarded-Encrypted: i=1; AL+hErGo4idFYffeOJgPmxLPHuaEem62eRzvFnNId916iNou7U02Nagpw2ZdEv4sVJnHzC1c/C3kk4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEw9eGpD5PHMOjsez5Q45v71D4NqrLLXm50f+S+597cLReZ1QV2
	BkCAu5S3WuXa1CciQlYcgmeMSMS21PkiNQ7TUPR2PpxtCJ7deTMCKd6F
X-Gm-Gg: AZFdTZet0eGQjRELx/XmV50H7x2kaPVPS/rLyqLZhAPILYxHnOOttpFevkc2zPBMYx+
	By8Bazck7YM2crYj1TdVzTltGlR0IKLehaeCHXFjviFyU49yQYza++QdLvGQE/2SmO2A701/F42
	sxOHf5Z28lf+Gayb7AqNKVQsmYfYc/EgLIPQhY6VOAEXVbNFuu4px66GnvFq0MGExmyo3j/HoT3
	3tw3nL5gtBDRoMaqyHjAeDYmeloQOwzPnx1EB0ZCL9vI6vb260mhovmMMwBHyKgyh6SvMwhKk7N
	y4huPkinXSfWJkIu568KqQy8UFYUXcwo02Bf+JVbgT7lzFw7zsC16KjsHTGO9dV9CwS7LWZb+hl
	UPu3eK9oYAazMwhmuyMqUeBIV8oq0pdEWKBKuVvt/LTWrMjQcsrf5i2lMXX/c0e37V19wtieNMb
	Du5z+WYs8OqjQMvI+56r0otPZCRR4zofb+INiZldvGZ2VCxDQK1JU9fF6q1pDJOiGg+3VY9G7db
	pmv5FByrwb5VGZJcC4z7e2PmVAAXcCmlc6wcF9S4wX3dpsyMg9ootZLRa8cmjBpH9aYYoTu/5E7
	jVuG9fG0QI1ZPJZRCEvhttvEt/T89gj1CHAJDLfz1IeVNco+ndvzZ82uS6lqUaA/Rw==
X-Received: by 2002:a17:902:ce01:b0:2f7:6094:2dba with SMTP id d9443c01a7336-2f772373407mr168927875ad.57.1798471316513;
        Mon, 28 Dec 2026 07:21:56 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f76c346984sm135667845ad.43.2026.12.28.07.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:21:56 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Victor Nogueira <victor@mojatatu.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net/sched: sch_frag: fix use-after-free when fragmentation is nested
Date: Tue, 29 Dec 2026 00:21:26 +0900
Message-ID: <20261228152126.1660-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <18a2a619-7896-4d16-b160-eb388eb693ab@mojatatu.com>
References: <18a2a619-7896-4d16-b160-eb388eb693ab@mojatatu.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 28/12/2026 Victor Nogueira wrote:
> I believe this one was already fixed by Jamal in net:
> [...]
> Can you test your reproducer against net?

Yes, it is the same bug, and 11329569f37b fixes it. I had only checked
mainline and stable, not net. Sorry for the duplicate.

I ran the reproducer in QEMU on net main (38541e187605):

- with 11329569f37b: no KASAN report, it runs to the end, also on
  PREEMPT_RT.
- with only that commit reverted: KASAN reports the use-after-free in
  dst_release() again, and PREEMPT_RT hangs after the recursive locking
  report.

Please drop my patch.

One thing that may matter for stable: without the fix this is not only a
wrong header or a deadlock. The nested call can drop the last reference to
the dst that the outer fragments then use, so an unprivileged user with a
network namespace gets a use-after-free write.

This was tested and written with the help of an AI assistant (Claude).

Thanks,
Minjun
