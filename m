Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796090399;
	b=yd9W7CL07OZyT+VBjC9HVlk4T4eMIS8ajUfq+PdSUaKlDypOI/D8nXFW4pdsL7xm8kAm
	 FG4OGAuMvZCKmNkioJQwAlx02oFru+sP7tv/jjYDn+cMb9c8WLPZxrXdaBtZYtzh4fmuV
	 uxoygz38pmps2yBpmS/45IsKfN9aEs2+xUDENwjrrtjhtb4co9oQGbBz+iF5Rie9NNgFX
	 xBh93X2eYrFRQZ5p7h0ysNuSXwBTzkgt741xhedsDpBMyzodxMUG3125RVB6G1528ywo7
	 2UOIxM7QmicW9LYP6KD51SLbACOj7hvXZFfshlZvYvAo1uWE2fR3bXlqhYnTijhLnig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9RE5cCpTARn8GLsEXCGn87zXwt9R2MRIsBVugNelhIo=;
	b=BGmmkBL1mreRPH58Yjm7LlIhxvaoLZnlJE4GAoe9heNt3Ly1QVUloIpnkP4EdCZEVkvH
	 ScR1YIBpUwhkrxcpqejnehmU99fO9NN+63LcEHqAvSXNQmzTXGIH5MBXgX5fc8VC0aF5u
	 e8yNtpbbhgOENEeE77n1JKq6QtEpHSKghN1GL1QwjHcUrgjVjnsmJrkhaXiujNwM97sU3
	 E9scHrSknx0WryCWfjj9LlaCr5usMa0H5AFifW/Yh+i2gr8C1/Aj/52TCiplTcuSACtla
	 cA16jWRmz1GwpbYH7siAB1Y/peeZ0xQYZ9ks2h8RPCHLnxQvQjP48CiEv/XbUBB3TNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxiXqLT9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5718606A325
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 01:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5718606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxiXqLT9
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so5213083a12.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 17:59:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796090398; cv=none;
        d=google.com; s=arc-20260327;
        b=YoabH0ioO/2QO6UD0dXibLZCWEca4Gnlb+xmhNpF7n5+kXmulfkoG1of0o2C9EzWm7
         9rzMpEeUXxT6dBL5p3KBPaSWZxViuWVTycPuRuHM/flnlMiqcXpWwjICDrRAuwHqDCEt
         k93iVplu1i30rY+2tGRBMda+zlQUTItu8QTaE7QHhcl18q1806YnRtNYwt0X+Kw9jt01
         efXthRU13bvQ7oUcQ+K5ZIr0fdGH/WOcr0bMwyVHQ7UYXEd5LztbCyES4kz4fMG+Xmxs
         cGRTQ7r8KfLBrUjs/HlFYr+HMuoWBpzLiLi0WRsU0hO2fJZ4t2zvl/OkgIULVHU6BmlZ
         bmFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9RE5cCpTARn8GLsEXCGn87zXwt9R2MRIsBVugNelhIo=;
        fh=E/A8DKEZAO9I1iDWXqUm8vusA7pYyl+Gpt4sH/jgx6k=;
        b=Uu+lah8w0LiR6fIfuQCMBRT1C6M5PeIcHpS6w3jaHgX4T04GF09wKld04Wcm8tEJod
         RBbnQlpEraPTbmiEECS/aNMkSAzmLPi6pJzkwV1VxYHKMMgr4KYqYNIXFEMYoD2h0wym
         4L8t6rgvpflL9C46t0Bu1YFz6s03mAU4eqnPieSEL5bWRncIhAv6H6aBf5Wgl/WNq3ab
         LlGT2kmckAQT7Un+27v+yD+zUkyXuCty4uuCKjsH416eBDYOO6a1mncskkvYn9dGvPb9
         dmDi6MeDxWrzm1FgxHhM+9pKMCOd/NnsuPA8Mld1vs4Woapc/f62lXsLQfAoIqsZGtQD
         29rA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090398; x=1796695198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9RE5cCpTARn8GLsEXCGn87zXwt9R2MRIsBVugNelhIo=;
        b=nxiXqLT9BcWiH4BBCvv2OLP6uoDUzNWcQWUw42Bl5u71jgdfgo//tGjTfN7/wZN84C
         dfRGzZvFSfd28YlOCLviWpfkVvB48+F3IkIaL5enVLhiRZRGZXi4Cn2nNeqSQ6wCll+1
         /mRBnNijpeKKK13MAEwVSC4Meop0rBrJs1FKrRRqh7TdzmztiuTQUrj9g382IXWp5/on
         QD+KgpndKNY0PoB+vzLwpHVTB/O/HxFMxqlkTek1bSs31G9Mn5hjQXGHeXEsl8gDSsVP
         mvbKadf9hjg+BxGvzwdcvGTthy+J0pZ5RjASTa7kx/nUJjfq2hbK3DJl1eo8W9oiepyg
         330g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090398; x=1796695198;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9RE5cCpTARn8GLsEXCGn87zXwt9R2MRIsBVugNelhIo=;
        b=B/MZmmVwwpbthW8NWGmkOVM3XBhaRb9g7aKErDx6UL4Ns3UbcHhezy37djx3Dox21g
         agshd3mKbQozTiPa28zrXTdJlWzHdDl5XrPoPwoeKKp5KeC3601G+KxW4c2HyMy6lK62
         A7+2nneUc2k2GrGWK4e0gA38Gecbg1VmXhGxPU2Sw5KasAeRWlP+DZdLeELvhQEnXN4u
         ysheXpIl5fyE+QKA9qNAprGohRHBc7pn2hEy8FSalwR4gVz0ca4lOEFAgPHedh6jMmbx
         WP+Qn8gv4vsXEtUo0bGVQYyPKsesPNc954ZTk/3mnYq0L2szyvuFvr97BFnpgxgF5P9e
         va8g==
X-Forwarded-Encrypted: i=1; AL+hErEWmWAbdDh2Z8PrmmPfwpvd6ATkNAj7FcISr6VGKSo+0JGdAnetlbhgCX+74HUz4JVFuOwdhKo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KvtdSlHC+1sp24u8XsCHjdcppDWrj8wOLUFIdHfGufffdpB+H
	SwldEwYyp/eBrrzeSngugLejvqLCSzy1d7S06yq1yftMYMk19EIMsaW/O5efKwxMhnwtx+sLmg1
	P840tMQkjvkgWiQcXvDJ/dTRgENl7zq4=
X-Gm-Gg: AZFdTZeAoxR+y63KKJwlRH73yEX9PayVpio0D4cyYlitbpl8/3n351kfTzwTWePLpDN
	r4wQkU72oPZ7np1kPmoc+4nvDgQsvAHFhAF+I9+okzlpVPaCC1oX1NeYSaunuB+EIQut6m/fr/n
	ZkPbvZgd4TfwWVuthCwhyEByRZ8LhdOB1Z/Z0xsySAq+lKQSYpL3/jhmHVakSdvqtoJ83ICQegX
	qtL2rFnPNQjiWwUutVEt8kzNp/OcdnskEgr0CUq6W+86YZX8tBYbXyCP1Zkyvze+ww9/HGKPSAv
	eXHqZmbRhiCcsQcIwIQyJGxT/E47zSlPL1j4ilIflsdryCoUZ8zpIThR89M1Bkj0q/ZkSLzTNms
	ebcphF6kFzDtrzKFXDPRPv5PDDVwhOT1VkRgC7TZr34pzO2UfBqjVuxT893Pukxaif2bqXLKXDN
	3cOJld1DroAZCCxmJRrF5CqDNMc6MAGHGEuWxoewobSPbDDgeR
X-Received: by 2002:a17:90b:3b47:b0:3b1:83d4:5d33 with SMTP id
 98e67ed59e1d1-3b41c99524bmr35688310a91.60.1796090398121; Mon, 30 Nov 2026
 17:59:58 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-s2p-c01-v1-1-12c1ed41896f@mbzuai.ac.ae>
In-Reply-To: <20261129-s2p-c01-v1-1-12c1ed41896f@mbzuai.ac.ae>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 1 Dec 2026 08:59:46 +0700
X-Gm-Features: Aa3M54rKYK2M60a5PZzbcrVH--v3feK2fLDU2bedZQmK3dba68Zihg6P0fzauTg
Message-ID: <CAABR9nGcv_uMJxw71jET6+B9kAEjc8otfi_21oRo=VyWcDp-AQ@mail.gmail.com>
Subject: Re: [PATCH] ASoC: Intel: atom: Fix double unlock in sst_register_dsp()
To: arina.kharlamova@mbzuai.ac.ae
Cc: Cezary Rojewski <cezary.rojewski@intel.com>, 
	Liam Girdwood <liam.r.girdwood@linux.intel.com>, 
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	Bard Liao <yung-chuan.liao@linux.intel.com>, 
	Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 2:27=E2=80=AFPM Arina Kharlamova via B4 Relay
<devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org> wrote:
>
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> Commit 71c0f725d35d ("ASoC: Intel: atom: Use guard() for locking")
> replaced the mutex_lock()/mutex_unlock() pair in sst_register_dsp()
> with guard(mutex), but left the explicit mutex_unlock() on the -EEXIST
> path. When a DSP is already registered, sst_lock is now released twice:
> once by hand and once when the guard goes out of scope.
>
> Drop the explicit unlock and let the guard release the mutex.
>
> Fixes: 71c0f725d35d ("ASoC: Intel: atom: Use guard() for locking")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Thanks for the fix!

Acked-by: bui duc phuc <phucduc.bui@gmail.com>
