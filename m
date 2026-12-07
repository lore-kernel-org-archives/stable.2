Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664185;
	b=PXB0ltkI5t7z6ITyvBU0GB3UfF0fCnHsyaOjTGaHgZta9bIfzWSLBgQVVKFTbkClsDdM
	 kWLBXWTJcqdW7BL4ENLlJgH67H7jGh/z0wrAQqe7I7YX9jQEf9MM8J/EUKF6pwgOvAJIR
	 mJJqHzeWKEVytJAcDlWtUsjDt9mir/ch/PXjOuwP1OIe7q5I7IBYKAfVtYRy8tO+saBHg
	 mZNVzEepRl/5U68VQulym0mFuhgSvWdFtLoCihXmigc5RC+9SquMZz1gWzYT6+/GMoqOA
	 sEu1e9lZfAL7PEpt0nM/OGKGlPffO4hjl6Ry5Ml83eWi5iRxXKkhIeR85RwoCiWP4rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
	b=IGzwXe+YOm8eT6XLOKCr9gdG4ZYeTRkXg3cd7hIVKXxQ5MxEkw0Kq3nQ/tchYO+PhjpH
	 rL9DHGlC8uIRK5nbGE4oFZ/a+3lpBWdh9vtG9hIlPnTOKQej1i4O6OzZ2CBA6jY4rcQ7y
	 DR+hJHf+e+w8jIawe9sTEpRhKIZjs76AN+76J/CvMXijX0PfpXFvY2eNQoMIvhm6HSoA7
	 C8/rlNHZInjQSnPNoCK6N/OjDu+avHbjR4ji9z/eK9DYiaLNn9SMd+QS2Y38OnpPfH5tS
	 SAPFfH2v9OJKMB7TVDoMidysrRt0IMKK1Tc1sJoZuNF01NFN48A/uklIqxbd3buVPRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cfYE8X+M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46035606A322
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 17:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46035606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cfYE8X+M
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71b0d330acfso41892eaf.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 09:23:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796664183; cv=none;
        d=google.com; s=arc-20260327;
        b=MOyqmuwV8PtRd4PsABfsDiN1c0pjVMYjUpgnmOoXcdzyI7SOOmta7c5MLwEos9cB1r
         lf4Vbet0CLw4q5D2shZt9VUdd5YlsL98KvH6F4WiKAyMhnoQzurQFAIgub3WIKmhM64a
         UIWNCV96jLK/aRNDE+oHzFQVBqtLlxg0JqLAWsNlnNduRvUI9+mjyjg4sibBRc2f2wGm
         /jGDmChcwAoCcV/ClqNqRJgbv9yI0twyJfKF9QeifDbjbS9T+uPXRmUO9Qc9QjWqCUT7
         Ak6ZYXhj9Qoml74kpa3FkeHlkh5//LlZSkcsVCwzJ2gNrCsBV7nM6gGD0OWrGtplWSwP
         zZYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        fh=FeiTAsAQ18hyKrxEdovPZ6clZhUy/8sdfo70nlDwF4s=;
        b=k5XDS3Ccm13Od1qoxhSqeb1fCZZ2sO4m14TVS0MzZ5O8CHlIWi/7Mc6s0L+LQE39V1
         qSIvZoim9n5BYY3kY6SYcuEU7XY5tAieHdosKGbw59cEUAiwl2hDzrQ1xsshiArjXaDR
         mUe7fkmGUNHCyL810b5laSBZgJURWacWM8x+knjv49hgTXSXxlNFs3E1UFD9b1JY7GpC
         RlR21OLvx5Ym1CM/47BSj7QnV0cy+Lh6StKfBgpR/ooTF1tCNEkX1bVc5usycUqh2VKd
         f4jTimeTwI58efKsNIl/ltf0RyDs8y+/if5rkdKNXmJsb6cHN7uSfc9+axmSGI6NLxNb
         OZ6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796664183; x=1797268983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=cfYE8X+MfD6mxMi1MqC9XrWxct6GVfQW15Ht6FDmnmUYpAJP8knD55Sp4vNz86JImx
         edrbpwUN4I9ItYhnepjSh4SKEeHLW7vojL0Hxe4MHqxdQPUUTNnWQD3HwVAKPbfQqfyZ
         Q+GYrsF1zcur2fDCEDkgaKRjAm9h0n2mpH5p6AI1Z+8PNmsqgd4VLZEKveiyESWAKtQC
         I37OfyHhtZBHBI4gfI4JYAtEG2tt/QExU1emPVLIqalaEFQVzRAksji8BobfXkUKvvQ0
         bbadByNuVFv6BDPXrI/HNOkM24Wmmo8tj0zlJYWtKu6D7AfQdaayfC2JhjpEMeOtrbA3
         L9yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664183; x=1797268983;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=VvBdLHBZIKny9ZO1NmX3F8Ikt3jovfaNRg7f6JHn02NFb1Ivt6PPPNZ5CQuYPvifE7
         LH8aTyCrVxe78aa84Rw1QHhiZLgg7OdIHnK8MI+SG+Gpc+L9yozKdRbHs+LzkkJ+sOI/
         lPbnpZ/hQbVbhSLSDD6sjuCpxexPxut2g2pg+Q9p077c+7xiAf1EAZ3T/kNMX2pDfm+7
         H/mwnz0QWEJv8TVfjS7aEa6r3W8P1TtL0lJ3m7qRDjokOGjJDrTyDsP0BkzAjYyzViMS
         mttvc/7yb4TEx3ebi1zm9bDrlKdA7qWxUrFdVcs3DrV+gwaVXUkYy1CeqHuBAZgVjrJ2
         CV+g==
X-Forwarded-Encrypted: i=1; AL+hErHg9rkz+xKn7qic935LA+l5NweBMNtKNjYIZEcAHpTrYpFKgYBjTMLbleFei6hhdNS4VXHlH7M=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IwXfVr978klX1OuMrcVKBm5sSkAM9+oy2mIL2GM1unxn7U+no
	bTCCF7DriN0BkGDgARKMbJWTWAndPDPBDAl24UpvY1NQH0A+9//wDYb0aFUQnQCIqayLplDrkvM
	75kIlcsPcTEa8S+Ne7Pe8Bv77BOA1cKsOroIr3RjN
X-Gm-Gg: AZFdTZcjnT+jqAXNDohjBLJXgaRgb6jCacYRnGypQheGv14zVZ+KrE2R4taRzlJvQlD
	+gO2JRfTw35rRLcS8d/4NTbH/WQ2rfBrcPsQoX0R30h3NHN6Pj8DdkzidjdhgoMNYVKShZUwKd4
	kY0Rr2lkM1r+46ZRjZTC/tMtnehJraj4n/zWpx9TX9H59aUOMRVQ6JQsRKLS5uP7f8iy8mGLI6Z
	ngVvwLnEW0aDgLnP6J/JL4fptM24PDX0mzavifblWBjh3qXDnAG119u+DXnOof+cRRS3eaXxvdD
	tM6XOF+vly/5FguK24+cn6ccsxW1WAtsLt5kZKPXMP0oopJtJ8p/zKkoyMgm9CPs2lOZ2oG9k3n
	sWWqIxP/GpjxM0W4Hkw0daHK8PbpZT288YUG1JXi/XNmzbwKwPXUje4zO/q97ngm9IOoI639wMz
	/NskVlUw==
X-Received: by 2002:a05:6820:4b04:b0:71a:ef00:9bca with SMTP id
 006d021491bc7-71c1afa2154mr104053eaf.14.1796664182552; Mon, 07 Dec 2026
 09:23:02 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207115153.2995616-1-lee@kernel.org> <20261207115153.2995616-11-lee@kernel.org>
In-Reply-To: <20261207115153.2995616-11-lee@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 7 Dec 2026 12:22:51 -0500
X-Gm-Features: Aa3M54pmkU4TqeFWlRRQVR7udJRWmC7IlwVenG-rWi31KZuli1LN7BTWMJvVa0o
Message-ID: <CAHYDg1RCv6zVs6QsDOUT3+vCZaf_ZV7vr-ntufyVi_b3=FKt-A@mail.gmail.com>
Subject: Re: [PATCH 10/10] RDMA/irdma: Do not set affinity hint when
 request_irq() fails
To: Lee Jones <lee@kernel.org>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, Shiraz Saleem <shiraz.saleem@intel.com>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Mustafa Ismail <mustafa.ismail@intel.com>, 
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Jacob Moroni <jmoroni@google.com>
