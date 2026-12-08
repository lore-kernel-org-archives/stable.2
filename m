Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750328;
	b=vZdBGhOlwZMVd5Qr9HEFRRSW9kvaTfWrrbqVBz2GuUYD3Dcs3tj9Oz7sOEUWuR1bptsG
	 7wo6HpyP1Hnk6j+sqBJRcQi2BMaNj/vwSNcutS6AVBQ+ON95ejsdJCA9zoq0Bp8f00Y4r
	 l7iqCOJyTNg33/wv9fUcB+XtCcobaqWjb/cJX8I7qaYAlrex5hoC7KDN4MwX2s6VzYEbH
	 93DZyh16ExpM3aRVtrvo7IyQy1T40QglUwn5i5ryxa4hJYAVqt7fRtRD07BYvSTTrTbqL
	 yKqqe1olDYEhtf9H2Fh7N/8fwrDrtBYrx5bC1CPROTtGHNuiNce2z8UW51aSk1lCG6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=Y0hXyO4RxSoirISW/8gaPH+ov+/3zg8kZuH2lz3MLJQ=;
	b=ObJlxT6yJnKiDtJLnD2m72mng8zHc3VpGftTbR64SG8hdIxrEbbxapNC1EO76VVp8ybS
	 nxr2CnED7XVH3DV/rftjzqhlHYMQm1W0/dgm3mUVHyD3ijKTNNWRGCpv1ZUXfrmbQcy/2
	 DerRNvH8S+oe+5XDJuKwphUV2vWlGXuWwZel/N8QShgv9PEpvsm2DkyseG5hKOeO3yj37
	 V7+FDlUzNBV5CpUT3rRdz7q2zikI/ivwdFjWmNDQwmnY/GBdCGYTvajZ7O3myZKlYSqv8
	 PqMXO9smZtoTYy+1AveHtLspjjCrt3JbX2sANo0fUVrQT0Fgy9T+0QDSssL+mT/75OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KpqmfiWw;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEE8606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EEE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KpqmfiWw
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so295293eec.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 09:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750328; x=1797355128; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y0hXyO4RxSoirISW/8gaPH+ov+/3zg8kZuH2lz3MLJQ=;
        b=KpqmfiWw2+Q7cQBKI0ACQiWLtGSQ/YDFq5WiGsdLzChOPqDtggJOlbvb2WJyBxZ4rJ
         uTne1c+Cz1cnIX5T5Uj7Qswo6MmrMlCzzmfwrW+nu2pna+7FbLNZaiBmZlbQWc0xOSfe
         hyyfoo7Lc4TYF/Uz0sOqrG68Ww03CNxqIRj8K9/tSpIKy3v2PIPp3ot1AuwjgWtnOxWz
         dsKPnHo2kQ8RVkdzs5KutgT5ZujE+DBL8EE8DjYmKeyepW2ixDJft0e6Of8DYbWkg6HU
         Dli/x2dkNBKy1cwfIcryaQyJ8fKSDcJBdQxsfyaPhfD6YMQPqBmN2LZrSfELUH3aQUfD
         DSoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750328; x=1797355128;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y0hXyO4RxSoirISW/8gaPH+ov+/3zg8kZuH2lz3MLJQ=;
        b=0xCBxFS91KVL2S/XdDu5TtD8HJ2bQIQAUxkI00GNnyF4MOUZeZ8cQg23QjmO34pOGn
         Tb/gHSQo+oM7OZZa9TJ1KS+iMEgpzmcoQADHIdK5fduTe+w3foFvUPpolmyM9BFzJNS1
         cXR3QMAzeo4uJySEqhoDZ9bXhgDsskbh4fi1hDS8FD4ijJRTdcjQBW8oSLvmv8hB+w6Q
         BUNFbRVjkrjxDd1ZLInPB4eRx6P1QKZMr6JxxM+ckwIEUtSF9jltBEQdYZc72M329Bp5
         MgGKFcW7VwRiHRJcc7V9wqBogzZULaliv560Rd5Z6T6Z2A4mRo0txqKSNOL9AMXlb6kQ
         UaQw==
X-Forwarded-Encrypted: i=1; AL+hErHr55BCiYN77FLaVqwf2LG93dK0bO4PYRaA7z4ownK2oO9g09k+cwMSothikTchkqlfg3uaPIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGv/VySojoorrY7GAxBFuGTbNyrEC8LNGw0D8o7aK0RsEDVJsQZ
	eTejnKBILGS567IaQUgOOPDFkAt22QMw8O2oe+g27gIWe0WxMIrNqgo+
X-Gm-Gg: AZFdTZdZRgu2zAnM5gpQnD1WGtpxoK2aLL7VwybqIV0TziIiXLaQLDMc0ETctkX8WA/
	LO5cWNhUwFgedAl9qzc9QXZuWeBMK44+GRIU5wJWitjDe7zC+KuaYfgBvrHoiwxSGeYFO+LvG0p
	ZdFcWPDRyfzR1Eqx+KxEh5Z6k+fd1C87DpgYgOn0TRw6nXViFlcOGgui5LvFHMamNU71vvqnSfU
	OsVt5H6PHG/B+3ntl6ecHGvpUN0UVyfTZGpX10JH6yRwMpjpE8owoo8+l/4JYoaBPn+nVK09Wc6
	RdOJ8QKQmth/VqBMNaG2Nh46wxIanpi+Uj/PbC0KD/hpHIei0PEAbPBYQ7jHwKtSkGnTTJ8dy6W
	SAQ0mrwS7y7OTr7R+Qaj81Fve7j4cvRLaLGZQqcHKUziJWsWnwljUZoHSMUnIroAgM173NuQlGv
	aN8x5uhUxCf0ZWMO3TM35OyIqEh9hohoo9bI4UkpGOg3F8/GETcis0k9Lsb1vaZdV1l28bQntpO
	ZtzquVk8wOILUJId19MZLxZTBoZ+K7qJ/cMeGV4u/zc6L29jg3NiwIMvFsBiCm0hlTr+HhaZSyu
	ZqInrziqH/fZ/r+twu4O2ANLgua6EaegszAThP0UCAKBRPkUaGDRJ9Nmpu5PCZ7/gw1BCg==
X-Received: by 2002:a05:693c:40d9:b0:387:4867:8052 with SMTP id 5a478bee46e88-389bc104d05mr251127eec.0.1796750327676;
        Tue, 08 Dec 2026 09:18:47 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c78:e592:4d79:e43d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm58373961eec.11.2026.12.08.09.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:18:47 -0800 (PST)
Date: Tue, 08 Dec 2026 09:18:46 -0800
Message-ID: <064ce56003fd08a2e4c8b5bb3326c001@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	patches@opensource.cirrus.com,
	linux-gpio@vger.kernel.org,
	chrome-platform@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
In-Reply-To: <fr7g3fq5k32ihedzaalm64swytomkn2to25n3fvmnbqh2txou6@zv32bma5dr4f>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com> <axFcB-FEomsVgqOe@ashevche-desk.local> <76b37401fb46d112333b5490740b6dd1@gmail.com> <fr7g3fq5k32ihedzaalm64swytomkn2to25n3fvmnbqh2txou6@zv32bma5dr4f>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Bartosz,

On Tue, Dec 08, 2026 at 03:43:27PM +0100, Bartosz Golaszewski wrote:
> On Thu, Dec 03, 2026 at 11:58:10AM -0800, Dmitry Torokhov wrote:
...
> > I'll leave the decision on combining them to Bart.
> >
>
> We can keep them split. Do you want to address Andy's comments in
> another revision? I'm fine taking this series as is.

Please go ahead and take it as is. The only code comment was a line-wrap
nit in patch 6/6, which does not seem worth a respin.

Thanks.

-- 
Dmitry
