Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797568388;
	b=DOhlnMOTlMKcZ6qpF7gj78v/m16WxncHlN7n49xYMFch5sBK8BNanmaHzkBFlIPojDdp
	 3MECuswPtiMsNidogfX0r8WVDBQEtr6uwwJ9SUsWMwaNptfZbdkmTv6UeGJfjtsxP/CiX
	 wjZvdJwyfXEGPLSmzS+xjdsKM6IvSz9m8aq84B9+ULeS7O+0XQTAGzUSbJNw2bRIHh2rb
	 6CS/sdTUxlvXAzcZEKm+Rc5F9K3J7f3FP25qg8xPJ2U5IkRzxa/Hzo6MgqRbp+T0i/tJK
	 yKJA0YE+r0f0JqYjDeacx338YRuQZ3oaAWkkE9nkvnOPBIf9FlD2qC1GRJZE84T22FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iEeqxYbcJxxfNvlSqxfS/Q3v9+UaNkZF4okAZG5KrNI=;
	b=SnJUKtnZRHEMVqypl4ERVacWQv4o4E9xnWjCvk7puL8BtD9aX3ERzJdsWxTyCM//+jBH
	 W8idoj0HAAfKi/gpd+H82hAfQSrbqaeqh4OjgArmpUYFH7My9GMEjXqougRzUGscm69DH
	 XSfjhqsImVsne23Nkh5Fn/X+brQ3flWd40DVMmDMKMuvxhqXziqSfIqBqM93VNY5EqFDr
	 mjkRx08xauB7VFNZ5whWcA54LaBmHCHQWgbsYskiwqUn44be0ofyobaqlyDv6DeXOAeJf
	 u9jIMf0Urh2FktVbMVOI5KcHQr05Y6bVlqk+TQP2w/E9NJUUaYETR24C+ExOPAryFiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=Qh6xXwyx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBD2606A337
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADBD2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=Qh6xXwyx
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-680c8b8d529so750490d50.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:33:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797568387; cv=none;
        d=google.com; s=arc-20260327;
        b=iYryOMTVbZ51CoXa6hzery7jh4+a4a8PgEpbP8hMJU32xyh9XF/dvaZFQLvACnu1MY
         Sn394KpCO47VftcWLabvJtXEOEriXMF1T/5PdF+0oDX4hsAkoE2dRqU+eKVbc+PIugZE
         WoXZXfGc6B00xClij6p3guN2hX7yyrs4/3ovyz++cp24xs+Z9tsR8dSREZxCkIdR623T
         sICbGefOdf0b7kHIHQTgbow5wqSm3jgwCOe7bY7QXDBZySgeS+BeVvpX+TpCWQhxPQ0F
         gMKyCFDN21d9C+co+scbOpnCUfAiFAkLgAUAgKlms+e+bBBfEFjoJi57NI2BxVJVQ25/
         GANg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iEeqxYbcJxxfNvlSqxfS/Q3v9+UaNkZF4okAZG5KrNI=;
        fh=wZ7P7HE7UapJRfaXvT3U3FMFWnaMOkDa2BijbRFQOfI=;
        b=ms+EvFK+0d4E0KAVogDvUn5Mzu7qKmteF3mkLaW6Womrca8I7yB9/4fai5R4QP5z5X
         FeMCwDMwt3pyaQ/CfY0ym87j3DWN6MnkVXZja4wy7ov40PCoZNHEzvDzlo5stnhiYVx+
         SUEFNISOKeEE+bZ5qiPdrj/HfK0H2RZLjpd1X923lPvyNHms8DGoFhdsAvUder7fVIAj
         vVrtX6DoQE2CCDBlLicGfxzNbE/ubJs06CJGpGhscNaObaC3fKcgsK1g2uCVJSaqhTsL
         alcWuCVtcFlC9QWA5Zq6ksjcMdsaB4dJCC9khV1lHJMafk7iUKs0w1NIqfxpDRE8abH1
         KyyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1797568387; x=1798173187; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iEeqxYbcJxxfNvlSqxfS/Q3v9+UaNkZF4okAZG5KrNI=;
        b=Qh6xXwyxGkVzwHx4IPJuuV5FN+JO8F7Fo7frc/H7BncXl6VDOF8zywJGyMtQPzWyMD
         mJHvaNP/Ds/L7/owFEoMulXqgV8rDQObsm1YOUBNfcSiM1XVGNHqWG9yKxmWRfVHU4zm
         ckCsmyts/FjxLoQWcpQUIWfDBpCIXWNcbhtUBbI4f1zkz0TKMAql+fjd4ji9rm5n0+Cg
         klrF/Y0M4u7DyrS1tODp0HO0srt+n+YUVul/ECy8Ln8N3TQAe2oMZYdQsbZCvlJfGwXY
         edrAuihuS5u3HQlLjeNKgWTQ4+3zLMOXo6J1vjW3Z8KMVaL+Pr3pLlNkNjQokZ5/GZHa
         21BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568387; x=1798173187;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iEeqxYbcJxxfNvlSqxfS/Q3v9+UaNkZF4okAZG5KrNI=;
        b=Pshv8N+sn6W81oUtN+7nsT3Vo66CI6xHtycE9JUqa6wmW2bUtVKPgmo4J6mwEyIoK1
         Sz1yIn4bcdwmbRUZhrWXUOXd2TeCCbOHQoOOQwZOfXS5Opic3inLncnqctDmjD3gYdzM
         0ugW2bKJkI+z1q2r/ZjGvvCYtX6vM1KAuDDFRsfI2mhF1iQqixveFSIfsuIHosVMJsq6
         +jBaIMMt6glZLR5EQBx+g/BGkdI1EGUtThg1J5Zwsj+GTvSgEHhdrEVJP3v2djKBCIfT
         NnaKm7HYxrKnWCilfpNLefzkWJMUAibQYN/PxiByhGp9t3rlJuQne9nHQWFY61GDQj+x
         3zmA==
X-Forwarded-Encrypted: i=1; AL+hErGphJ/exrl2LHJcOGdOo72e/Rndx700GwMXuBz9U1LJrP16AdZTj74I/dLzniRkEG1zjup0ZvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ/3X86TFKAokLjDZwkpsl7X7ZX5042I7rvfxyTvlRc89VrDuL
	h+m/8jXhsUFatLMDnmRZCFemiCBevD3t3FWdoommiEtc8Xpmohe7Gt5Bt+CBLh18rST04LoX7u5
	HjTwgzbWgLBIFazATLJkoiHf3s40wlJlu+sPNVSXPww==
X-Gm-Gg: AZFdTZfCphBTkO07lC9yUAzGgm+dKjc8U8GcjZmgY/dc2JiLulFDvKMuHX0yzNbs2cc
	xtqDyNhnVGlunclwyzG1GPLtBC+UPLsuV2e6Ge9XEVI4iFpOwQBB47XFsoQ1VjqMr/7ndPNhnci
	umV8VXJSjqEa6mveo1mJGf+K8yHRZdmN9AqgaUzHpqBSeP9sFTRzzsfDjYJuRIzCw7W/e8bdPvr
	oP6IIN3SjdqMGYkgKj3muGE92wEOp2A7SNlRDgyQXoJ94TksoG1RZv8xyNprXlJ4QsV40WiyDwf
	Kt4XMTZaVAFpClz2BvUikJQAEQfzWu6GXcKQUGXSNCudOEZ+Ix1vUf+Hjl4ceLy7pnFm28BCtey
	jvITFIOAVvVNPGv0QvHtrEYZ81MQM8xmeH4hGthpzA9W6U0ZQXcvATFHqeXl+fDVN+1DYo8gxK4
	slhH3kZajXOiKmnBIeAcKgU/ZLPqTo7Wb3s55e
X-Received: by 2002:a05:690e:4196:b0:680:6287:e13 with SMTP id
 956f58d0204a3-680bd4b0dadmr1440157d50.38.1797568386549; Thu, 17 Dec 2026
 20:33:06 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-samridh-seqpacket-waitall-v1-1-6f7a890000d6@modal.com> <a90a3ad8-8e50-4af4-8a17-da4cfde9eba5@kernel.dk>
In-Reply-To: <a90a3ad8-8e50-4af4-8a17-da4cfde9eba5@kernel.dk>
From: Fnu Samridh <samridh@modal.com>
Date: Thu, 17 Dec 2026 23:32:55 -0500
X-Gm-Features: Aa3M54qkQgagcRQU781ATLTLWbo3v8g41g_ClfoIWAwIp7803vBH1OOXMhteIi8
Message-ID: <CAKyepcQ_Nj5p_tOgYQuL3i3T-ReGgzQDiN0uMKeV8Kt0gadb1A@mail.gmail.com>
Subject: Re: [PATCH] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, asml.silence@gmail.com, krisman@suse.de, 
	metze@samba.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks for the review!

> Is AF_ALG with MSG_WAITALL something you care to keep working here,
> or is going back to the pre-5.18 short receive fine for it?

Yes, AF_ALG should keep working. I missed it. v2 keeps the retry for
AF_ALG sockets. I also went through the other SOCK_SEQPACKET families.
AF_ALG is the only one where recv(2) waits for more data.

> - The Signed-off-by is a single name, "Samridh <samridh@modal.com>".
>   It's a company address rather than a handle, but it may be worth
>   asking for the full name.

Samridh is my full name. I don't have a last name.

> - The liburing test mentioned below the --- should be sent along with
>   this.

Will do. I'll send the test with v2.

Thanks,
Samridh
