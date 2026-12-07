Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684845;
	b=s5iu4D6I2cCxpq6mVstNheaS4gpw0ccczSf5qEfsNo5PT87TQ8jM7EgGB1IXRcV05CfV
	 op8k2H8OXy8CRcwepo0TQPLwWZmzQfH0TguMSHNe0SP/2xaNo0dKA0SXJcLNCruMJK08O
	 4qE7Aw/zE1fE1vU6ZL8HMFqg6rjae8obudRSkSn38iSgWqsFI0YArC3JVZPPdnsnxBCY0
	 pO2TiPFh6/+HIaA0X5RkOJ6LCFauSAN4ctptNbBH1w0gcqJDQmWLupACRVfVjNrU0Myam
	 7VPHeQL1h0kRnaEmbo+ehPUDu3mylF4pVB7MegNWVFkWI8+hIu5EjIvQPPi9XO9072Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=1mq1TbjP07DG5d74jfuSVqrNuUJ9T1qsTocgDKYDKp8=;
	b=nfmnCRiFL4KN+GXiznb9UyT57hp79TPmO11WWdM0Muigo2/wOWTyLw0x8P7LCeNjnrsa
	 6oHv4s1ZqjnMXhFtj+koRdssTpR/7GDob1pDUwPPZ/jsCsx3TfrOLhoSFXa8f78DQ+DUh
	 c95WR+GkBRdI2l/LrilxxUu2t/fGZvvoUD27W6GrSa2NagsxU4wUf/D3C34giYz8nvTyH
	 yfJSGqFolIUwyNCcMIto9GXj3Ir0KQ3mII4pKJvg7/wYt+e690Utuz/0LPumuHWa/Hk2k
	 hGFGQwkucQ4Rzugp/M83Bg0OWonLOo2usFlmEpCF9Tt2LD0api8CNa6lXk50K7fg+Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WJwVUSMS;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E22606A32D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 23:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E22606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WJwVUSMS
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b2d14968c9so35314777b3.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 15:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796684844; x=1797289644; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1mq1TbjP07DG5d74jfuSVqrNuUJ9T1qsTocgDKYDKp8=;
        b=WJwVUSMSGD6wKfxLOPEaWzbvYgyiu3HnQeKdvRZwHyK1VzUfjZrBjoSKbEDcutFHW0
         0T1Kr+yaIz+++mQ6FwDj1WD1s8sLyEATBd0v/Q24KAEM7ctxacVygaM92NQDz4sPZIhe
         GfIceOY57xJvW6oZj5jrCG+TcC0rz94C3ozGU3mlh8p4gdX9NT0yRmkjqRzANMlzZmUM
         Qu/4P5PiFEeXfV2Ofm12hI9BLAeAP3RjVIZTDLkHA1vQT2GFmxo5baNdWiz+e8MWk8+j
         Typ5yrVYnTIFFbtBmiYw0HKFk/tGerPg7IALOcVTHc36+UkczQKIKD0sb5sQxem78jd+
         bbEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684844; x=1797289644;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1mq1TbjP07DG5d74jfuSVqrNuUJ9T1qsTocgDKYDKp8=;
        b=tWuyFSbKYwsEvS6oicd+tBFSi/4DV+o8UbKbUK/NUpS+alyJP4zc7oT80zLsKuRY47
         v1OAQj02Fc/NeM5+IdNHWuhAi0SfPq2ktO8SAbBL9qjvOxx3uAf6cCfgzRp1wXd1Ueq+
         LyDTs3fR1MlCd6frdFRme6yVSu4E7kEB5OG7Cp3l2fU5M1S05D4CkVRvNudKRDgR3NSV
         67r3XIcqb64dE0vH7c9xP+04uQrp0WuP5Fdq35LbmLUNlZ2gbXZdUZNYA+aspD1H300/
         /kYaBQgq99U3l5cALtTOP5DK04lup41mr5aliZUMsvBALkRZs4hkXzMaxNR9dEDKbsT2
         2ppQ==
X-Forwarded-Encrypted: i=1; AL+hErE3CaxgAqGsK+T96RA5IIYrCZdBGwV/pBAFY4Dk3Mlcxii2DT8Tm6gUDCQoYMaw+CK0H4wxRt0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPeQ2sDxSk0UVlLMjxxvNS68jxUdOMsPx2+Wx9s0zDHCp3dmoa
	VaoBJJ/aqmNKc/B0HSx+4g8GU/kPhXGSnEB0zZm9L477Y2CICOsXf5Vah6+IXBULqmxxjT1JeF/
	QTSOk
X-Gm-Gg: AZFdTZe06ivFB1LRP9oF8IeCuIJfQX7YqFrj7tG5HKq5UCqyDUHqbM31/9nZio3jHe3
	ypeMc5niY4I9hFZ8BgSN6OYU5UyixiS1yPIeR9jZpUH9kGa9oZbSMLbwRYsaqVJEm81DwmNGyzU
	GDKm9oJip9nTlMJSqveT670lztlGC0RwoZ8IuejZ5SDIwGenHgz5DukAelCz8fsjxxZeFOwL5oz
	2Ytfj9Wx6X9ZNYUGIA5VGiFYSZq9prt+pUaxfPC0+9o6ow4bQ6SmkIvTSAejX4daFtZnSAy914w
	5BbMW2alnihvyMynBu0gnbUlVg0qfju+1dVGx93SM7TOBpFOpwGFE3QuEA6E9RjAbyWMpVBRtxC
	M3rF2N9ceavhjrC2DR2THBuO+XRYLvDod+lofMm1CuXQ95iJTHonRHEbY/mg3BCWDNUnayujIbV
	40aNTaXgT/LFkODByM+qLkxqL8uinNmz0+TtqrsvwD/H7yl2sV4jRtL+ngbplaDzOwEVYAka2dt
	he9y3VSJocxGY5cXrDaD2k2rVclWma0044q4/IxKHcxXAploVYD/CQoWQHNdaBxAN9FdVL3s19p
	GQ234MjFXgqHZI50CpsS3xJF8/LeqkPZzYMKK8D2a3En5WLlK81dhwYw8hceFTPxk0qBv4Bqlkm
	TAkc15JvImhpAKEqjUy8FKEDcFfIW7hhZYCNP0/bdlbD8F8Hg7xWejGVcdCfC+WLzXaU8PB1sST
	6jG+RbGIAS/Fq5VPq0OSs=
X-Received: by 2002:a05:690c:45c9:b0:8b4:c71b:e4f5 with SMTP id 00721157ae682-8b659dad9b1mr40745567b3.6.1796684843872;
        Mon, 07 Dec 2026 15:07:23 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:f33d:3145:e744:5227? ([2600:1700:6476:1430:f33d:3145:e744:5227])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d57031sm53016627b3.18.2026.12.07.15.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:07:23 -0800 (PST)
Message-ID: <b30e5df3ff0af8b590d622dfc5ea27ea3a4b6e74.camel@dubeyko.com>
Subject: Re: [PATCH v3] hfs: clamp catalog key name lengths during comparison
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Date: Mon, 07 Dec 2026 15:07:21 -0800
In-Reply-To: <179653694340.214440.12479717968527317326@skku.edu>
References: <179653694340.214440.12479717968527317326@skku.edu>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=mQINBGgaTLYBEADaJc/WqWTeunGetXyyGJ5Za7b23M/ozuDCWCp+yWUa2GqQKH40dxRIR
 zshgOmAue7t9RQJU9lxZ4ZHWbi1Hzz85+0omefEdAKFmxTO6+CYV0g/sapU0wPJws3sC2Pbda9/eJ
 ZcvScAX2n/PlhpTnzJKf3JkHh3nM1ACO3jzSe2/muSQJvqMLG2D71ccekr1RyUh8V+OZdrPtfkDam
 V6GOT6IvyE+d+55fzmo20nJKecvbyvdikWwZvjjCENsG9qOf3TcCJ9DDYwjyYe1To8b+mQM9nHcxp
 jUsUuH074BhISFwt99/htZdSgp4csiGeXr8f9BEotRB6+kjMBHaiJ6B7BIlDmlffyR4f3oR/5hxgy
 dvIxMocqyc03xVyM6tA4ZrshKkwDgZIFEKkx37ec22ZJczNwGywKQW2TGXUTZVbdooiG4tXbRBLxe
 ga/NTZ52ZdEkSxAUGw/l0y0InTtdDIWvfUT+WXtQcEPRBE6HHhoeFehLzWL/o7w5Hog+0hXhNjqte
 fzKpI2fWmYzoIb6ueNmE/8sP9fWXo6Av9m8B5hRvF/hVWfEysr/2LSqN+xjt9NEbg8WNRMLy/Y0MS
 p5fgf9pmGF78waFiBvgZIQNuQnHrM+0BmYOhR0JKoHjt7r5wLyNiKFc8b7xXndyCDYfniO3ljbr0j
 tXWRGxx4to6FwARAQABtCpWaWFjaGVzbGF2IER1YmV5a28gPFNsYXZhLkR1YmV5a29AaWJtLmNvbT
 6JAlQEEwEKAD4WIQRVwwtrZ87KC0La2wQ5XNnC34RAdQUCaBpd7AIbAQUJA8JnAAULCQgHAgYVCgk
 ICwIEFgIDAQIeAQIXgAAKCRA5XNnC34RAdYjFEACiWBEybMt1xjRbEgaZ3UP5i2bSwayDwYDvgWW5
 EbRP7JcqOcZ2vkJwrK3gsqC3FKpjOPh7ecE0I4vrabH1Qobe2N8B2Y396z24mGnkTBbb16Uz3PC93
 nFN1BA0wuOjlr1/oOTy5gBY563vybhnXPfSEUcXRd28jI7z8tRyzXh2tL8ZLdv1u4vQ8E0O7lVJ55
 p9yGxbwgb5vXU4T2irqRKLxRvU80rZIXoEM7zLf5r7RaRxgwjTKdu6rYMUOfoyEQQZTD4Xg9YE/X8
 pZzcbYFs4IlscyK6cXU0pjwr2ssjearOLLDJ7ygvfOiOuCZL+6zHRunLwq2JH/RmwuLVmWWSbgosZ
 D6c5+wu6DxV15y7zZaR3NFPOR5ErpCFUorKzBO1nA4dwOAbNym9OGkhRgLAyxwpea0V0ZlStfp0kf
 VaSZYo7PXd8Bbtyjali0niBjPpEVZdgtVUpBlPr97jBYZ+L5GF3hd6WJFbEYgj+5Af7CUjbX9DHwe
 GQ/tdXWRnJHRzorxzjOS3003ddRnPtQDDN3Z/XzdAZwQAs0RqqXrTeeJrLppFUbAP+HZTyOLVJcAA
 lVQROoq8PbM3ZKIaOygjj6Yw0emJi1D9OsN2UKjoe4W185vamFWX4Ba41jmCPrYJWAWHfAMjjkInI
 Pg7RLGs8FiwxfcpkILP0YbVWHiNAabQmVmlhY2hlc2xhdiBEdWJleWtvIDxzbGF2YUBkdWJleWtvL
 mNvbT6JAlcEEwEKAEECGwEFCQPCZwAFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AWIQRVwwtrZ87KC0
 La2wQ5XNnC34RAdQUCaBpeTwIZAQAKCRA5XNnC34RAdew7D/48vw8dfTLcVjp4j6qUH9rOuXp5A2b
 jCEPeI0oOwRdqkyiGzUfUprHM48owvvye5u1mUZnKp8BWDDsjX4ddmhdloY0+6ecRAG73xlWMFKVK
 4P5XGnHU9A2JOtRhnOWQfPTgFhy69BSYyOeG3e5J+xPyUUBeHajbMVPKnD10NMCx8Ux1D2bv8OWbv
 3DvpUNx9D46UhBmkwIfrQWBkr0OGD2AXFfPqo08c3jcJMOAEc2vBI08Fij9o1gHwP2suFaG0X6jUN
 sy6KPOKg7TVMXtMzxNsKGyFxC1pG7lv+oaEBT6TJSVs/pm71ZrOezQANRzvBeXNUixWienTdAEG8a
 x4uOf3EF5WvYUhDiY8XBJyRv2ZnKJmBxZ3jPStadSuh3Bmo4mNgRVpFXrfb7h8oJC1l1WGdJa9aWi
 xUedku0/nH+nZMTqrtWYkXoLxaMswVM5S4f3pYKd7VlHxtlZiQ95RqQd5uWYcEN6xaSvAO3Cs4Co8
 D6etTHtKPcx1+d0x6BvkBvqNJ5yCiuzPPnKE6E0ss52KKvQt3injPyfe8ffofbW4s2nlEL1s0DoBv
 JslCebuQ6+Orb/Sl6zictIsv3XMq3jGFeZcDg2hXzngOC255+b0Z/To7jINTxYQot8jCOJQOLplxc
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-12-06 at 17:05 +0900, Kyuwon Cho wrote:
> The catalog key comparison trusts the embedded Pascal string lengths.
> A corrupt length can make hfs_strcmp() read beyond the fixed-size
> name
> arrays, including on paths that copy keys through
> hfs_bnode_read_key()
> without calling hfs_brec_keylen().
>=20
> Clamp both operands at the format's HFS_NAMELEN limit at the
> comparison
> boundary. Report the catalog corruption and recommend fsck.hfs when a
> length exceeds that limit. This preserves valid fixed-size catalog
> index
> keys, whose outer key length does not describe the embedded name
> length
> exactly.
>=20
> The malformed-volume reproducer reports:
>=20
> =C2=A0 BUG: KASAN: slab-out-of-bounds in hfs_strcmp (fs/hfs/string.c:87)
> =C2=A0 Read of size 1 at addr ff11000011bd1ace by task test/115
> =C2=A0 hfs_strcmp (fs/hfs/string.c:87)
> =C2=A0 __hfs_brec_find (fs/hfs/bfind.c:78)
> =C2=A0 hfs_brec_find (fs/hfs/bfind.c:147)
> =C2=A0 hfs_readdir (fs/hfs/dir.c:103)
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v3:
> - Report overlong catalog keys with a ratelimited corruption message
> and
> =C2=A0 recommend fsck.hfs, as suggested by Viacheslav Dubeyko.
> - Include the decoded KASAN trace and add Cc: stable@vger.kernel.org.
>=20
> Changes in v2:
> - Replace the record-size equality check with Viacheslav Dubeyko's
> =C2=A0 suggested comparison-boundary fix.
> - Clamp both embedded name lengths to HFS_NAMELEN, covering keys read
> =C2=A0 through hfs_bnode_read_key() while preserving fixed-size index
> keys.
>=20
> Before (decoded with scripts/decode_stacktrace.sh; unreliable frames
> removed):
>=20
> BUG: KASAN: slab-out-of-bounds in hfs_strcmp (fs/hfs/string.c:87)
> Read of size 1 in hfs_strcmp
> hfs_strcmp (fs/hfs/string.c:87)
> __hfs_brec_find (fs/hfs/bfind.c:78)
> hfs_brec_find (fs/hfs/bfind.c:147)
> hfs_readdir (fs/hfs/dir.c:103)
> iterate_dir (fs/readdir.c:114)
> __x64_sys_getdents64 (fs/readdir.c:404 fs/readdir.c:389)
> do_syscall_64 (arch/x86/entry/syscall_64.c:61
> arch/x86/entry/syscall_64.c:89)
> entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
>=20
> After (the v2 fix, retained here): no sanitizer trace was emitted and
> the
> same reproducer completed cleanly.=C2=A0 The new corruption diagnostic wa=
s
> also
> observed.
>=20
> v1:
> https://lore.kernel.org/all/179619831256.1663618.8521911735854986516@skku=
.edu/
> v2:
> https://lore.kernel.org/all/179636379461.1106205.15423253231491526241@skk=
u.edu/
> Review reply:
> https://lore.kernel.org/all/179643157798.1720718.7241695804078445905@skku=
.edu/
>=20
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>=20
> A reproducer is available on request.
>=20
> =C2=A0fs/hfs/catalog.c | 11 +++++++++--
> =C2=A01 file changed, 9 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/hfs/catalog.c b/fs/hfs/catalog.c
> index 76924783b136..5235189566bf 100644
> --- a/fs/hfs/catalog.c
> +++ b/fs/hfs/catalog.c
> @@ -171,6 +171,7 @@ int hfs_cat_create(u32 cnid, struct inode *dir,
> const struct qstr *str, struct i
> =C2=A0int hfs_cat_keycmp(const btree_key *key1, const btree_key *key2)
> =C2=A0{
> =C2=A0	__be32 k1p, k2p;
> +	unsigned int len1, len2;
> =C2=A0
> =C2=A0	k1p =3D key1->cat.ParID;
> =C2=A0	k2p =3D key2->cat.ParID;
> @@ -178,8 +179,14 @@ int hfs_cat_keycmp(const btree_key *key1, const
> btree_key *key2)
> =C2=A0	if (k1p !=3D k2p)
> =C2=A0		return be32_to_cpu(k1p) < be32_to_cpu(k2p) ? -1 : 1;
> =C2=A0
> -	return hfs_strcmp(key1->cat.CName.name, key1->cat.CName.len,
> -			=C2=A0 key2->cat.CName.name, key2-
> >cat.CName.len);
> +	if (key1->cat.CName.len > HFS_NAMELEN ||
> +	=C2=A0=C2=A0=C2=A0 key2->cat.CName.len > HFS_NAMELEN)
> +		pr_err_ratelimited("corrupted catalog key, run
> fsck.hfs\n");
> +
> +	len1 =3D min_t(unsigned int, key1->cat.CName.len,
> HFS_NAMELEN);
> +	len2 =3D min_t(unsigned int, key2->cat.CName.len,
> HFS_NAMELEN);
> +	return hfs_strcmp(key1->cat.CName.name, len1,
> +			=C2=A0 key2->cat.CName.name, len2);
> =C2=A0}
> =C2=A0
> =C2=A0static int hfs_cat_validate_found_cnid(struct hfs_find_data *fd, u3=
2
> cnid)

Looks good. Thanks a lot for the fix.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
