Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897550;
	b=uTxp3DK8UsmL7MC5I+lZcCml46et9ZlfAz1+6WQk+Sc+bJ5Qyj47X3++4i84rD2IQFib
	 PL9M/r/zqXayM0AIsFeypNl/AT0mHR/5KTF6uSFis/NdlbaPNzcFsaClavwnYM6GbaHRY
	 j6RHtND72WlFdVrPFOnYkFOCapnqm+q+JkqCN6ublwCXLmv08FmN/d9Mdi6ezfPnVROHn
	 IwbcMV103KLccW7FjRjraA/JR6Z4K1+lutocQcqIZQUBncgG5FNrYDE2aOKI6+FvmnYA5
	 1r7/i8THfWEv1limBchrH4JXrRfUJFlCGdE8fJizbJpolcguU0TRb/qnpSySylLutpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:
	 Content-Transfer-Encoding:Mime-Version:X-Mailer:References:
	 In-Reply-To;
	bh=kc6hQwBSA/KZ9dtYiQhao6+6QEo6hTFwCsZ8u17o9p0=;
	b=M9u/nprO1GDZeIFoWMcVH8lm3TBspt6/8cEAavxp+BBZGGDirmGZkT2/KcBUqmNwkFvQ
	 ID/OMyzb9lSQEFa/qd6E16jlqiewOW1ZnXTUJntUhTVtn7wCXeegTpFlbv86W+4mqLrmk
	 KDm5LQhm+jZovjgFWOGJDur3gB0znYSpVZ7VEDs9lj7DU9krAbAO+V04/023tb4fNI1PW
	 6NazhVAuDpQWTzlqRVxkMbObBpnY2k2fVg5I3FDMII1B09gaPLd9pt7Y+B17JxZlwurJS
	 7gV+iTIIXQIVcUHdO3kMGd++8gguCwJcO9PRWITTjXBoG4gqhJVJF8LWBiWntoYG6Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=UiL6UjbH;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB51606A684
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 13:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB51606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=UiL6UjbH
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so64737945e9.2
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 05:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1798897548; x=1799502348; darn=vger.kernel.org;
        h=in-reply-to:references:mime-version:content-transfer-encoding:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kc6hQwBSA/KZ9dtYiQhao6+6QEo6hTFwCsZ8u17o9p0=;
        b=UiL6UjbHEHDpf5uBtTTMjdK6qzPT1bi3b4lkm8TA8HjYy/Q5nCwOz7R2AQtjJ7xYMU
         mui+pM2vjbL9mvxv5j+EmvExhPc6jPpdSH0wvvyqGoohio/a+NflsGaHPBvEadfESlEa
         WMScZVAVtk7IXF+tkbAW7Ypm3OQaTKDIZlR91cz9DfQP84GwtERLYaR6WzTYD8XEpP/B
         TOUFlazBMCwp+8QS7pSBPl7Yr8RbZsd/96iwdLGsX2PTJBU09T1Mj/U3B5E4e1Q09Yu8
         uCrFrdH/uieAL5EGbMS7yVYlYzVPmItFEsgpT0AJa1oIDNIoKWSgWXf15uufiXD5LobD
         LsYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798897548; x=1799502348;
        h=in-reply-to:references:mime-version:content-transfer-encoding:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kc6hQwBSA/KZ9dtYiQhao6+6QEo6hTFwCsZ8u17o9p0=;
        b=UOA0lc3GfC5qF00Av7P9pTnyPQ0XPCdPXk9JrmgHY9e9XtyK9RGUDCPr9qGD4fRgIy
         j2ge8Yr4U3BKb43ejAAiVnPoUPsT9OCm2JnCLBOFWbN4C2ohBgBag/Azh2WMgJe0yxlG
         XNpkET6o3fXiXXQyodpBeV2Om3p5EDNO6awySQ48bMisba87JW12TDJplzARwfADGgb8
         RpZqjj/+kuYuLEwiMXwD50MsNCfGqEohHRe8DHkjwHev9reWaogPPggMpY5u6pOfgsze
         MAPJuQEw9sVdVL9O5Ps4fY3rMbvUtGHLwo8XvigvRz1O+LEK0WV/8hTCcaQ9/3ibIRnu
         qPtw==
X-Forwarded-Encrypted: i=1; AL+hErGx0MNlT0GAsTaDD8TnHKRGJfBuq+F3QmK2HPYDmJhvyUZYNf70tExlQCNMysW5f2eEGUwwO3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSqLAdM7KjgDJWpct8u2cTyaMXkVxpoMs7eyLfRaov7uKdtluY
	VbWYWhnPpHcugfObOGnBOGOhY+XwNmKyiSpo29ISMQ98in3TCW8+WUZSOSi9wKvdKQ==
X-Gm-Gg: AZFdTZfhISVTF67G5NK90EwQmfg++ZDg8h9bqR/HFrC0DbzelTuVRFT2STZNNPGgwwO
	YGmH7LssKI7rjOpCkclFOl70DoL2lqFgh8ztew3N6DqpDtgIrSU+24jMeRuMrSdtutJTPMb9M42
	IcO7ZYBM4G4Od0kF1HqXqjnfVcKLw8exDnPFyZ9tXotnwjd2EwQR3FRPmHuQhpHCe6jSVJlmuHy
	vgZ68JK1eo5VH3Cca4l+X4tHnI93BrqvNh/TrwT/kwwBMpTRShYGS+s6N1brpS4iFfCX6zvsZoV
	iYsZGOPqLUnZyJyqFLKV4q70ZoIfzmuwonBE/XR5bslrpvEItNFe3HIe45I7BoQhf1u27XMjXHH
	e9xBKcWeSTgASBkbhkajd+pG6LkViH6uVKXfi581OP9jjQXJgtEvxcQEKlzhv3KhW+oTYBFI+MB
	S1WS/56/NmzFFBHcObMEOIcQuHG6tkkPXZZUKkxL1NaHS6H+B41uCRPLRdpVmmx3DrZX+V7+MYE
	dgPn3r39XOiXUIN6yFi4wP7XzdcjxkBg/xMCt4q7uzaiaudCcm4fGQ36VKKSNeWoh0cm8k953iw
	8uiGQgprCDil0F1bqMEr1OPTUZn3wDxxUJ3pVuUXd5jcxfrFDb0N+oOdRq0y3534tsHC+vH+
X-Received: by 2002:a05:600c:e544:b0:4bd:b2e4:98a3 with SMTP id 5b1f17b1804b1-4bdcf8df17bmr390057815e9.29.1798897547903;
        Sat, 02 Jan 2027 05:45:47 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm79731868f8f.24.2027.01.02.05.45.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 05:45:47 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 02 Jan 2027 14:45:43 +0100
Message-Id: <DO0NYIXHHBIH.XV49SJJR2FZ3@9elements.com>
Cc: <netdev@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH net] geneve: use the pulled option length for the tunnel
 metadata
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Nicholas Dudar" <main.kalliope@gmail.com>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Thomas Graf" <tgraf@suug.ch>, "Jesse Gross"
 <jesse@nicira.com>, "Pravin B Shelar" <pshelar@nicira.com>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: aerc 0.22.1
References: <20270101-geneve_rx_opt_len_once_20261230-v1-1-3a79ca8aa0cb@gmail.com>
In-Reply-To: <20270101-geneve_rx_opt_len_once_20261230-v1-1-3a79ca8aa0cb@gmail.com>

On Fri Jan 1, 2027 at 9:21 PM CET, Nicholas Dudar wrote:
> geneve_udp_encap_recv() pulls the geneve header by opt_len, and in
> metadata mode geneve_rx() reads gnvh->opt_len again to size the tunnel
> metadata and once more to copy the options into it. The skb head can be
> shared with a clone here, so a store through the clone can change the
> length between the reads. If it grows after the allocation, the copy
> runs past the metadata.

Isn't clone read-only? If the writer's skip unclone, then this
patch only covers the symptom.

>
> Pass the pulled length to geneve_rx() and use it for the allocation and
> the copy. With one length the copy stays inside the allocation whatever
> writes the header.
>
> Found with an AI coding assistant during a review of receive paths for
> packet length fields that are read more than once. On an unmodified
> kernel KASAN reports a slab-out-of-bounds write in
> geneve_udp_encap_recv() with two different stores into a cloned head;

Could you please specify the which stores these are? As mentioned above,=20
I have a strong suspiction that the actual issue is in how the writers
are handling the cloned skb's.

Best,
Michal
