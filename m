Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796776333;
	b=wuv9TDELuoALyAXO9P6/yZM2wvTFqNr2crz5Dr0QWb+BYtK+M8gzG/YK0fuPI/vagsQO
	 tmbt3Q/d6Ecw3BItgMLhA1ffyZS/MdirrrkMCOZWC5A3bHv1DcJcw58BRCCCWRTdLT6fm
	 WM30cyQOEDbwM4Xkzc4vsCwaMZ/kXr6brih7nLPCZGVpm9rckZNkEMUjNF4Ttt96IF+eY
	 mzptmVAMdAYddB2+W4S6MLVIq207yv/bOucVTwiYyQOTaFE/ZkUFVBze0csGSBIjsUOf3
	 MiyZJCtfFC3i7ZTQSpvIdJVy+rMP8MXLOB92y+kaCxMmTwDDZJnAkR9BAh9gIQhF2DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IIlNDPBgtJbm2eMHSdEDa5ar8pjBJd0HMCz7EAZ0Jdc=;
	b=K2FynCF0xw52giwrOjWoOLbsaLWR1vsuMC0YfgtkvaAyw/6ueA/m+C7NfKR+W55wJwdS
	 SuhqDbcvxnC2p5WAjC/f0mkpMmYLGSlQ/rWbDHmVE5eLtNWzglSRYwOi/AMg2EsqXAWgr
	 Hgl693BXm4KMITao8s6MuEngt7JN7p2/2/CkxSFDO9ZLo5L3gh245LSeAQOg8ASrjb1sY
	 htVvEWHpLxy4qQ4ukPgPo2M5D8PQIzzHjurlRK64TAFuE0PiaJEvOsjyXZKwA15zgx6M1
	 cVMGGohaItzNV41wi2fSjfCM5QKkHjasct0tVKYnrWRUcvPWkGuO09iZzZ+XDOFjdGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=jCCoL0Ey;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5908606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 00:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5908606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=jCCoL0Ey
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c530a7692bcso30167966b.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 16:32:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796776331; cv=none;
        d=google.com; s=arc-20260327;
        b=kDDnyVgvtu1GpoQudfEcnowzi8FZ24H8k/pARy/PcHSMWjDk3APsuaGb6U1dtlLFwa
         jI2wn8odQsS5ywdkZFmEOgFw2x33Dvjh0O9aSKtIUnBW4Jrd6TCwb6zbbEAgVSSrz0YX
         JAiyVMwNHw7C19BUpIyt00Pd4a9Z3GEL/FNn0z0H6KJ0BrR4KI2VU0+akd3meaRuuBrk
         GJfrQE/loaS31Rv8247hTn5f4mWErJtJ3RCZiO72c59oe8sQtsNVqzDUCNV9xrwNryDX
         TbuMUcgoFbgiiQeDMidw+KKqcVUWVSb5IA1OftBe+YC9JHg6GKly3LgFZFtLw/DlHpwC
         OcEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IIlNDPBgtJbm2eMHSdEDa5ar8pjBJd0HMCz7EAZ0Jdc=;
        fh=pJcUIkXrAklkHe+ohCKuiBit5LNU0NZis9OkZKzFf+0=;
        b=MNFd/XXWxAFl0wpwanTB92e+uxpge04ZEM+egYYlwn65tGSnICydtxTSe5YQ8VRSe7
         pLZFR7VDPXp7qfKGYARHSUJa771faFF9h7dleyllSZ2jw/Cv15CCAApyvQ1x85ov0vdk
         bibnaii3b8xChq9jC3LCChsCrS4ZN2cd5WYEnyL2PJfh4BglZbHGvOgYSrP2/depcpL9
         AC3If9c+VsQ5NnGqXey9A4DH1XtiwkmVpx34IZ2ApMwhndrVG74CLIw4eUwdnr07NBC6
         WqByY5dvyxn/frymPvx/4/wI5EDhvsPxYB2Rz5v1jRzTGckXddVXT+RhDHStMxfA1NLD
         vpjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796776331; x=1797381131; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IIlNDPBgtJbm2eMHSdEDa5ar8pjBJd0HMCz7EAZ0Jdc=;
        b=jCCoL0EyuFVCJRED2nPAt0/n/kqRj/tK+LHSKsvEeb/06S/m9zfEF5KRllt26JJ+99
         2ndBw2VGnkLz7zyN2UaJ9OiYNCIKubb2yMRwLOZHuTBEnjfqz9vzHGowGlNfu8eXp0bP
         SfI5L16Guvs86uOHT/WZ09YPJBJh1Myb0rYTXEYaMdn4OHO45NyjNqie80OASUIV1Gdy
         9ehE0hZe8Y1K0CoSGabm8lPid9ur9cf6HC3uuPTwPIOBOL3OwgLy9wyA28Wlfi2VLm6a
         OZN0aJK20qzgWXwVyTHhWsIL9p3XZu+xGPkImJM925CwFSvyWLgu4Do9hwkRwHTu+OOq
         lTbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776331; x=1797381131;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IIlNDPBgtJbm2eMHSdEDa5ar8pjBJd0HMCz7EAZ0Jdc=;
        b=cyDyzWCLUWmMmzYPk4fvWshbMwKAZAd9OrZA9+Uw38FE15UOwfGKpSYV/40lQmBrtY
         JX77MahiwZuJ7S4SzYQc98r1ZJotiCmjBjs3N5uLbT7xfpP12HSDu1u8nRzWRT4B6NPS
         x+UiJMJS1meqHLS0oabXfvFAkXMvNdWpG/Bdxjw/aYGhkx3OZuFFNSztzNKgC3RyHHkq
         8tKJ4/PhWBNwyADCrF0gf0eLk/52rIxkgDOwMI+wN8m/Vek9xJ/jWCEqPxoj4IcAJEmC
         IYEhQDhM7UTP+F+VLDdRVmU3UBwCtWPB+iWDJnQvKtsF3CQU/v9/Bj2eZCSlUFf8oxn3
         2Q4g==
X-Forwarded-Encrypted: i=1; AL+hErGo+lSgd0zBxGSQVFixkjEKxa/O597jibDALfe8LoVWq7MJvT4PMIn513ZuX/YsAaPuIar8SjI=@vger.kernel.org
X-Gm-Message-State: APuU4Z97Co1OaStrIwlFmDN709Cr7V8xhqka9ijF4X75rZCNXj77EinV
	uc6lU4xWuWDUD9UW39FK3VROIZieJFB3Ud2ydQaS9ClhnHDeRRzmeViHrxMNQrcDvtBqDveqOf/
	e3Vli5WGwSvgmA5Cq2szBZpPL4NbdT67O1DJdtHtCcLwIAM8pyRweX9z/Yg==
X-Gm-Gg: AZFdTZcGJZr8O8JUx2ty108zieaI5yPOZzRl8Mt8y3oXcX6/MU46UC8Srat1nsAp48P
	Vb+FU5lh5ZR6HHxrt5BWRX0YAjdAvFPY37dy26W1pESDU2JdUh38VmkArF/DJNTmATtgvC+ab74
	QB7SHsbmzroHEf8HYZ1jDzkqio9SaFm6gFL28iQlH81TRJLo+H+mV5TLA+QDOWQHsSyUL+o5/MB
	NmeVGy+pQb+W2impB8CELw3sZcWmdScfJegEPNoTX2BRH+E6Qb8JnHrE3+Yff/qLHI1YDZFJXhl
	F8EyKVqxUAFmNR1UY1qS26+pQVlT988sstIJ66vJB80tPXwyqjBlDdVEbNyjHUqk7WQO/Nyci/7
	oGzyJp7c2GEarZXyaqVAYPX2wdFT6adTGnCf9gYR/UyS7E5h3j9MnOSzDMtLpJ9SUnCb5UaxE0b
	JpAo2uBEpGT+sSkqU7LFz5PtzW+tM=
X-Received: by 2002:a17:907:3f0e:b0:c55:9a54:403e with SMTP id
 a640c23a62f3a-c559a544275mr28463366b.15.1796776331232; Tue, 08 Dec 2026
 16:32:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-6-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-6-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 01:31:58 +0100
X-Gm-Features: Aa3M54rcLk7755Pk2cgqTUjAUcP0IFF1CrC1xPBIhMY3m0GHPCD5i7TmkEh1aYE
Message-ID: <CAOJNxR+p1t5eVKLtM_dCrh6-DGjFmvJnNq5918soMLgkQ0UDAw@mail.gmail.com>
Subject: Re: [PATCH 6/8] libceph: reset the sparse read state when a reply starts
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> It is reset from finish_request(), for whichever request finished on that OSD
> and from whatever context: a request that is cancelled, aborted or
> completed from the osdmap or timeout work while the worker is in the
> middle of another request's reply has kfree(sr_extent) run under the
> extent array being read into it, or has the state zeroed so that the
> other request completes with an empty extent map or with its data in
> the wrong place.

Reproduced.  Kill trigger, plain 4 MiB files, sparseread: the base
returned 40 of 599 (crc) and 944 of 14604 (legacy) reads as 4 MiB of
zeros with no error.  With secure, with slow replies and with
512-extent files it hit KASAN in osd_sparse_read(),
prep_next_sparse_read(), ceph_msg_data_next() and
ceph_direct_read_write(), and a double free in
ceph_osdc_release_request(), then wedged.

With the series: no wrong data in 16067 (crc) and 16041 (legacy) reads,
nor in 26018 reads of the 512-extent files, and no KASAN.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
