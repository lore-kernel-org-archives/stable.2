Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918893;
	b=keXGNllDnj8PSAj/JiNbKZlm7fJRoOSaT/2ZEUzr2c/+F0sQiFAgu8IITUby4MiG2b5s
	 NqY5FXbhOuhwdv5RvhISp16QwUS2bjrnF9S7XN2z9cPIwXPsMYpDx9HfY7k465aGkbyfW
	 CS9Px4j2mW4cnrFgR/u0MGeYkjVhEmMZzpWsvMX1JlS7K9hW18fubY7mlLlSI9vFQLUVF
	 jUKMscLh2HNk2ghRGsfl7/41bTp2Y1WrJVScPZWWUd8CNyz5JZ5brRgpFejWZ9JBA4ljB
	 TuC16lRkE5E0mFTXFwCfrlDOPfIK1/IjY9ucxc1Lgzt30iER2E++5dA3gBJx5oaxepg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zOEo2qNHdIDHF22Q26+tbFSCnJjy9Pkb+aCuQl2smWc=;
	b=11UvLE/Pst4Hh+zqXecDbBa+2R3R0C3AQaP6pZHOAZzRraVcNTdcTWmoYD4Uiq2IzfEG
	 WXCc5y7b0mUS5kHKrR3ZCQonnLG4vaofY6jDBYGOWzPtnTp0zWPi2pq5GZi/TWNi04aXO
	 IcbpvdFfagqONfA5Ou7/Nu8IVisChg0WnHyCRYTJTetx6d3eSauImg60J9Ys/rKo9TngS
	 OhmrdyzePI7V6XxD8em5CMIsjHfN/yi1JBGnE71vai3GX6F0pj8qJTjoM38y1ew0RpZYW
	 hP53+cCmJF4CcXTX9Ce3rpY+B7hZnSyHUl+ExUgBCgr4jTobBDj1ZuPea/oj+a8etlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XRLrLDsc;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8642606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8642606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XRLrLDsc
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso3496417a12.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796918890; x=1797523690; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zOEo2qNHdIDHF22Q26+tbFSCnJjy9Pkb+aCuQl2smWc=;
        b=XRLrLDsca5WdTdpgBDdRJITDG+IRmibAX+9ATydiu0eQuLcPD8A/jaxASW4sZGVdN3
         Ruz5EKmu3mfPb+RC69Npiih16ZpAIcFwy1UvbmcU8dICOcw5DCv+uZ0LRPtXlGl8Q9z5
         7eCYor1HOPWYq4dbjZsZAyUZ4YT33IbTJToQM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918890; x=1797523690;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zOEo2qNHdIDHF22Q26+tbFSCnJjy9Pkb+aCuQl2smWc=;
        b=AjbFLMM7EqkEkbxa5+PzrBeNKJuaUfSuptm2YIoEol51QcFur8JQ4WvrU2A7j0M5od
         qN/ZE8MyTe47bYxoVb4byi06TBJE2WcXhBBBHKXGBhe5zd5N2QCK2L4wxUU/j9spWSnx
         pDWUt8UTdIk9SMV9ICeS4LOf8oaRLoKFLBL8YEIEGQOUbDMstSO+3xNMhYrS9MWPIHqy
         JjYaeDtHD/Po6WIIak+TCkFkrpSB5/XPKdQ0dBUD/6WXerysDjaaefsOs37hEeMVhYJH
         bopyRnvVGCkhLQRMxOTtcW4T/Oj9h73O2XPRuij6GNDDUc+QMK97DvAArcBOZRfbmkx9
         zPZA==
X-Forwarded-Encrypted: i=1; AL+hErG2dG6PfAhImry+dNlhcoYtaZ8WhRs3O3al/gzk1UH8p2/0JFK/1xNld/IVktqTlWPvHu+euDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDJ1mGGOVW/GO+Jvr8skQ+D9zT9K+xgbqJVG6zMKLp5gkuNwOK
	15BGKrXtDJ8LgItRCjCxhbXcxTXfRj68X6mW9pGsA5GnGZiZHEwWIdea9Psz9lgD95jIAkO/nde
	F5sz9FGk=
X-Gm-Gg: AZFdTZd15GvjP2DQ0bDzalBSm5qQo2GPVBBl8/18Bva0EEySnikxuAGmiWuR0q+hxmb
	RPq2sGpWA6caxgrz0gGgPjAcAYdXPVhcDc72zAl8U1LKk+nQNhO4tn/j3mLEv3EC6TGPw66NyHt
	Hk7LRmr7+OYEOo2aMwc78b33KTbGvfWD/IQq2+Us7TEoHKshvRFBl0Suf6gT9RuzTx/Fw1PN1oN
	3n45oWqojfMTjvCmcw80Zz+VXq7Ar5GyyZl9RUE4LJsXSJu5dGOETLS2+rgnrHWqlwEzAlGTtko
	pltFSThJ8bj3FeeQZDs/DHiDIxId4DQR/jCqVLomVV52Kqdbd7MCoonj+tbBRJlSs77e6aH2YJK
	ukxRIhRRr8goJiyGKqOoYwU5LS1IAJC4WhgeSNlR46glLDRSzYmhqulcNp4cPNGeU/FJCSNoye2
	3AcnfRgIvvpyX0JEr825LM5ARCwUa6cWfz1IOBWvCJtykivsjzSNEA1A27DrWHiysIvkj8i5MRC
	d4JmLeXkXt5rkjHWKJEgKIF2PCaMz0+azgE1JtmECiX5fvsv1semf+qd4JzatsVsa0XsGYqU8ED
	x+v/Z8rqW5t3wrjKvmzy67EFVTbvFlfjbSPjJzDcPwr4/1WGNGXTRA96msxfSpWvEJc7j9OAqr9
	IBac=
X-Received: by 2002:a05:6402:3783:b0:6ba:92c4:2314 with SMTP id 4fb4d7f45d1cf-6be65e1a6eamr4265058a12.11.1796918890299;
        Thu, 10 Dec 2026 08:08:10 -0800 (PST)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com. [209.85.208.42])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66660dc2sm1911298a12.27.2026.12.10.08.08.09
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:08:10 -0800 (PST)
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso3266018a12.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:08:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGZwsilOku9tWnn+reK9uAmuFZTXT5mpb2+TwO/XWdmINoXLl7Y6iJPp1UdwcEhZQsI2ixy9Lc=@vger.kernel.org
X-Received: by 2002:a05:6402:1589:b0:6ba:3738:aa76 with SMTP id
 4fb4d7f45d1cf-6be65f80feamr4451849a12.28.1796918889517; Thu, 10 Dec 2026
 08:08:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 10 Dec 2026 08:07:52 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg=snO3LG+f_9gum-maPGJ8SMXugjoN37Z5-epzGwOyTw@mail.gmail.com>
X-Gm-Features: Aa3M54oDufQxFbE5E6Fyftu1VzYjYjCc1nivhsqjLFKtT_xeKi_lleUZUqrRWNY
Message-ID: <CAHk-=wg=snO3LG+f_9gum-maPGJ8SMXugjoN37Z5-epzGwOyTw@mail.gmail.com>
Subject: Re: [PATCH 00/32] readdir: copy directory entries from a kernel buffer
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 06:02, Christian Brauner <brauner@kernel.org> wrote:
>
> - a 32k buffer and a loop

I think a smaller buffer (and the loop) would still be a better option
- 32kB is PAGE_ALLOC_COSTLY_ORDER, so it still *works* from a MM
standpoint, but it's basically at the cusp of what the page allocator
considers to be "I will fail this if I have any problems at all".

But the series looks fine, and I've killed my
'review/readdir-kernel-buffer' branch since this is all on you now...

            Linus
