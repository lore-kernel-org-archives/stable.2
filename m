Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171755;
	b=MXDxX3O2RxzWUEG391+NDj/1gtYal0LXjITRNWdL9ZZwfs58qx6FQ9//T5ssKDQ0H2Gp
	 SSHRczkAtuBlF/NT7Xjl8583j5+LGCS0XydNhyxvDe7iebUT4Fr1CH8ImFtCdbXukq4VT
	 YTh3qcUEEX2j6iqileSP/CJ9Nd1uuYAgptO+EqHskHYxJFeDSHz+Es1RKOUKsHWZ5PU7b
	 4zHNvJx43Ca6VjmUk2YCDx6YaYUMJGhE1zgxTGdfc19Ip+BRrcK90HKnzrNaOPhbaqaW+
	 0FehgOMqkgN3yn3HOhllCmIFHd/sjAplTz9/OjaddJ9AZB1NVHvGUOZpEQBzdfSxTaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=nyDbs5ukZoxJS4kHrTK4jjgsV8s9MEHeJ6L7jlVxqqY=;
	b=N47DKi2ofWV2CZa1itYrlm6kqoDT7v/9jRXjhrSHrM57i7tCgzMCDnt37KVFjH6/3PI6
	 RPvPRWsC64E/2XXTFjlovbn8H211S5iw7YQMdhcWxxh8yZOmGUXJny6uwjMGoUeozQmqx
	 bIe/eST3SFg6FTLbjTIawOwWwTpprgTY0I2xqQOuNkABh3B1w8rmcpRx6ZMKJJIEsGaqh
	 /dJ/HzzUevzuwHkj7F4SoBWgfKZH8KwexLYHr5PAH9bGKaMJBLMu5kcvZs7UMxOymL5oc
	 yOkRq8HU+LnYWrs2b8QcGut7SridgeS0qt49sylTAILTBPcrCBk89lhYq0XeNYNwVBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z421mGg+;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFC0606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFC0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z421mGg+
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b546061d58so5975563c88.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 06:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797171754; x=1797776554; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nyDbs5ukZoxJS4kHrTK4jjgsV8s9MEHeJ6L7jlVxqqY=;
        b=z421mGg+pp9kEphto3pFr5MxRPGfA5pg0Fesv2R0yUGnbRtkEuZDgpwb3WfOwQ3jIf
         Z8ZSI5o+TaOw9R6dzv7EI1rFZb70mVAr+VRlNtfl3JXPa0qkYhHFlfHE1NX+4ECVUoqE
         4MYUmZt3Tokm91cV5ReDw/EXLuErpTLk+ts9oCfhBCAdP34me3LzPdgnICWvFX1r86Xw
         3emQociW8Z/NOL9bVD1gc3n40YQYZfY5KVjaN2vlfB3GKRbZaIZUMQzrXSPnxRD9atHO
         +mskvF+N90BZprKMBPEz6fTsuWc6kE0rHIAumjtOtlabg5tVSropYdZVbuRLNqNOqE5f
         iotw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171754; x=1797776554;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nyDbs5ukZoxJS4kHrTK4jjgsV8s9MEHeJ6L7jlVxqqY=;
        b=y92RvrlCpPL9Wfsihb5cP/xCE4XwebugnH72qgBJNHMEKen/k/i1F1A4w2TsLh9R79
         HtuXudiM63grxlUZ8xz1eJ7oXOT2atIesJYVrMYvYrBXz17Sgnl5NhrL0KDAGcF2tCV2
         L4dMV431uOl3okduUGcBfKq8BljIsjTe4g6fAb9ji79+wZh9VSul97GmK8twpzgzgBSW
         0boUVLHc73y9vpXyxhbwhXO0ORCFwg0Sa83fQBdndU4W0U3tNmH8ZqQ/s9UlQsN3RU+v
         VzEteikyFFFIw9PFbCe4MgoLGKShWnEoOrpxyHNzRa+81FxmNIEXwg8vrKBGbS/9jESD
         Gh5w==
X-Forwarded-Encrypted: i=1; AL+hErGW+RvYjBFXRYVecPX74RjI/rpinbSZEtdhxMRbmfK/7yhzkhrugFJtObq4iOwV41A8FMeA7Qc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DIu8rF1hfL5Fd3BIGhJ4Y4gN3vM1vIOArMKKNGTIyfuF//nEu
	cGLO0Ly3kAwUWuWPPALMyuc20MX2sWgC1KQcQzigMzjVgUkShJ8KZx4I
X-Gm-Gg: AZFdTZfnp4vLeWU+hV45lgIYAnwZSVExyov5fX3VnEPi3tpvSeMPGonjZJ46Y5DnxI4
	8Q7PhhL82Bz+uCr86YZ8jX0HrsZveOCyP1kH3WjyoYDdls+y4GnGvk7snVwUAe5lTXil1qHRb6B
	yPgbYMsY+b/OTzg9vgCph8kdWD/MdoFtloNfZFE/6OAPvAstfdOMtawbphNHjZ/2Bj7mUzefIp9
	3LXLYj0p+FfjeBCJQ2utp2XkmkA4FWlB/HNyoaK9bpZWZxeY1wUapzpnsBq+8nOqfqHZY5NYWy8
	sohuLz2sGqowjKVe5w62PlzDk6+kcT5uenD8FVStoShQPA5dYOrwfw5J8CN7UVtdcvQHYp9ddO8
	/NIFWopBqwNs9BX3PKUFN4Vf+HGgGapIt3EtWxPsBPYXm9cAK5WOSyBciZaqkUMzYD5grWLvIus
	mDoWetir0QwqSirsGce+R9ffPvJZ7kmja5uKUcIbUXIo5adxSydXRWBYM4Pl+9f+9rW61t2HijG
	U3M6L6Lh6E7vaQVcTXg6NV6W4fm7le5ODgUHqIA/RwPxby4QuiLzmaUJK1QyqllH8+Q35LOmMSQ
	XTJu/Nk24+06vzc6s7b2ZJjRoTf7wObxow==
X-Received: by 2002:a05:7022:b15f:20b0:1b6:19f9:2320 with SMTP id a92af1059eb24-1b62518d2e5mr2768976c88.10.1797171753704;
        Sun, 13 Dec 2026 06:22:33 -0800 (PST)
Received: from localhost ([58.84.61.184])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm14438020c88.7.2026.12.13.06.22.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:22:33 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 19:52:26 +0530
Message-Id: <DNJO7QT3MWTP.9WSQMSK27SC6@gmail.com>
To: "Salvatore Bonaccorso" <carnil@debian.org>, <1155086@bugs.debian.org>,
 "Yangtao Li" <frank.li@vivo.com>, "Chao Yu" <chao@kernel.org>, "Jaegeuk
 Kim" <jaegeuk@kernel.org>
Cc: "Julian Lorentz" <zsiamion@hotmail.com>, <regressions@lists.linux.dev>,
 <stable@vger.kernel.org>, <linux-f2fs-devel@lists.sourceforge.net>
Subject: Re: [regression 6.1.y] Linux kernel Oops in  f2fs_issue_flush()
 when booting kernel 6.1.191 and later
From: "Vivek Goutam" <vivekgoutam2003@gmail.com>
X-Mailer: aerc 0.22.0.r34.g0d169b79
References: <179547774043.6733.8633663192363199133.reportbug@WhiteNoise>
 <axVpbm27YlkFOcTe@eldamar.lan> <DNDWBNBD52G9.29MG8F2FH2S47@gmail.com>
 <179547774043.6733.8633663192363199133.reportbug@WhiteNoise>
 <DNIRINFSVVLK.3V8UCUN1SNYNV@gmail.com>
 <179714354022.395102.7075582235184726101@eldamar.lan>
In-Reply-To: <179714354022.395102.7075582235184726101@eldamar.lan>

Hi Salvatore,

On Sun Dec 13, 2026 at 12:03 PM IST, Salvatore Bonaccorso wrote:
> Vivek, it might be helpful for upstream additionally to confirm if the
> problem existrs as well in the latest upstream mainline or at least in
> the latest upstream stable version if you can test that additionally.
> Could you have a look?=20

Mainline kernel 7.4-rc6 boots just fine even with ro in cmdline. I
compiled the tarball from kernel.org with the config from the package
linux-base-7.4-amd64_7.4~rc6-1~exp1_amd64 but I'm yet to test stable.
Interestingly findmnt now says noflush_merge despite fstab not setting
it. In my earlier tests with 6.1.194 I tried setting flush_merge and
noflush_merge explicitly in fstab but the crash still kept happening
when cmdline had ro.

uname: Linux devuan 7.4.0-rc6-f2fs-test #4 SMP PREEMPT_DYNAMIC Sun Dec 13 1=
2:40:44 UTC 2026 x86_64 GNU/Linux
fstab: UUID=3D3b6557ae-2a0c-404c-85ba-056ac78da5c6  /  f2fs  defaults  0  1
findmnt: /dev/nvme0n1p3 f2fs   rw,relatime,lazytime,background_gc=3Don,nogc=
_merge,discard,discard_unit=3Dblock,user_xattr,inline_xattr,acl,inline_data=
,inline_dentry,noflush_merge,barrier,extent_cache,mode=3Dadaptive,active_lo=
gs=3D6,alloc_mode=3Ddefault,checkpoint_merge,fsync_mode=3Dposix,compress_al=
gorithm=3Dlz4,compress_log_size=3D2,compress_mode=3Dfs,memory=3Dnormal,erro=
rs=3Dcontinue,lookup_mode=3Dperf
cmdline: root=3DUUID=3D3b6557ae-2a0c-404c-85ba-056ac78da5c6 ro quiet rootde=
lay=3D8 rootwait

Thanks,
Vivek
