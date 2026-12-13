Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173107;
	b=Vuk4FKhH3CPeCKf3O4R45kxVL+uh16xbeECyftqZrZERkRStmdMelxze6hrCXBr54SWB
	 WTWyce3d7GQXFlKpoVWcIs7R3EY4PSTzxQoaKDnAftINRB3Ba0izco8JCweku1e2MY5Ug
	 nB/+xQlT2NHcehgz8O1GbXIVvBgWB6TMVvIS1i1751J0G86mNBHXhIVnz7n/ne/nmkS1W
	 iPDFKzdbharH/d9NwLKNrKzYVANv/aHKKbtAw7aqOdC9n6ZeOwbCTa8iAf3fA8LNTnD5m
	 57tl0QaJYgT0nEj6niR1Lm392dzj0MdpQCJenU6kn/ZK5LRfjPR5Ndgb52Wfb9hPY4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173107;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/7o1pFlpwg8s9aLJxKYBUgHsACKQ0Bd198NjIgXJxPM=;
	b=ObKNXYEJnkyx+v5PtJ34fcG5X2Zbsz/p5IzrgbVEeGKgT1KBvqo+Nw0298PeWQj0rypM
	 Tg6e6SBSL+H3SiizJ1qXzomSoaZWd1sZ/Ld7ja+DsxCKkPDU0lhnhY9PUsu56aoS9Ag0W
	 4aELmEkMvAFR+IuskOVgAABlmwHmSezrbEILe/ibdwPpWJU6hq9tjicQYuLUtNUxyDvOr
	 Vl/P7Thf8mOqDnjEnAhyxXxDbUFvZ5UVW42CFeiYLVB2DYFRMwXvVkAGpLgTka2etHMOq
	 gsJIslgEyqq5TMmLE+rGcOzI17Ho2FyGumaQ/BRazJv9ZjyysUamO8leZYo3K+k7Vig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=XXiOCxRn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sE22pGaE;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D791606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D791606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=XXiOCxRn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sE22pGaE
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id A84901D00121
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 09:45:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Sun, 13 Dec 2026 09:45:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797173104;
	 x=1797259504; bh=/7o1pFlpwg8s9aLJxKYBUgHsACKQ0Bd198NjIgXJxPM=; b=
	XXiOCxRn0gSgS1+VIcNoyYTS+xSYqkRmncD/0Ow7IV2eeA/KoW6djiDVfUxIVg9Z
	/8eFil3oxoYWqSDuIkbzVbxBlI5ERXyGm2K+mKG5DCx5sgTnbJeOM1CycZpg3i6d
	pQ9pmbpXh23tU6FSnedi6Y78FNpDudAxqmZ2V9Egp1WuWEAaDsThj4mVtv9iZnDG
	Enq9UquxfoQDuK9Sxtnb0u8GBD57zBPQqJ6Fm/C0RqZHdAddZsKvdBy6nlSVu/Sq
	7hA0UeGiRMESD7jpF9ZcMSL/85THuh+3igxHDwDiZBqS3WUwg+nmoC+FY8iFxS/o
	UuLkhzY05qZfvCBYJ7NIAA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797173104; x=
	1797259504; bh=/7o1pFlpwg8s9aLJxKYBUgHsACKQ0Bd198NjIgXJxPM=; b=s
	E22pGaE4rfkjimIOiwpBkE1OC3NXXSLUYY2baR0iYFiIOD6Tms/3l+ug4QF4INjg
	D+QPCoponxmXySq/pn2kNstw2yPoygEs7wwPYpqZep5QvHF/NhMLYzJanaLqUcBE
	WR2Z2sLMn0hVaBmkr+Wc98pewdNWe1bSDxHQrSYTn8uOI966oZRf4XxPHlnKhlKS
	2Cd8XoE7mkeAef3xtxE6ZwzuPehQayWAgzkbjvRI3KvB1n5LEzSOP8/OozFkP3Id
	iG7SgWPOXwD3sB0XW5P5VQr6JelJh3eZmUmy79IYo9yk67dQTT4P6+D3d0bEfHFy
	YpI4Rf58GWKS6i6Pje/ng==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797173104; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:aEPRSg5qG6e64Y8rsam8IvRDGsJDLvibgXTAoE1o18GXgQu
	ia4MI6Nh4XsXq7G9Omp8pwwNSZ/7NxIJvh62s7qlMahjU559Qn9oozQyaDYo+z/r
	P1DDlZMj8AkbxlrcJToUhRZVwFyOYlKwgj66NKd7d+gujHNTVs2LHLwPXMMMeQnl
	UW9pRqcnUOarUvo5Rqow8Dp0RaAhlPBTIBes/ICZG8DkjuBYXmn7nCGN7RRsMTeR
	C6ZwFlTUy87mJ42MlHEFtkLDO4NrYS/S9JdvbxKf+TMNK08RXhlv0WEDQ0rZpSto
	MVwKdzGl5EJ8iAmQno3AGQPc2mZbjfKQHtGOkvg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:UqE/rCi3hceBAlsAfGDcitcV89/2751TSdkQIbJNyNQ=:26ydZ9VehatQ0mljcpcwglP3HXuVpxZhTwyTFKwqzew=;
X-ME-Sender: <xms:cK8ea_nk4uBXG00K9DxSgFI1RkMnf10Yck2BA97yA0F4u3NbAb1yKg>
    <xme:cK8ea7BEUWDyp--yjBO07LmTC9k-1m-gPRZXHJY7yLYOCnMVctFZYvLeiVVzGwEcA
    htZTUpotKeldyiwSPagRNcyCqznHAmZp7xaZFNgHvp8nCXXlwsDDisW>
X-ME-Received: <xmr:cK8eaxMhC4JcL6yr1AeLFnFl8YoN4iI-HKjRe77TEok2vjgDZDBz4B9U7HfVMIGBhOwYoUXIgT3xGpNhC59hiOF06EDiTPfb>
X-ME-Proxy-Cause: dmFkZTEAm4LXNKh+yja4xMgStqu5Xwn0iDdl4KOeAthf4shoDgYjnlFE3EdWEjTq2iDFJC
    bWVR0N+KFeEfXKE04gF7LtB+JWPo9FNS4Q8nQ/aA1A1fYHt3bCCb61FTeAWZBT1d7eUEAi
    Utoh+UUpnBzlDayDjZuk7nJ8fAJUaBu4EPnZOmZ/Z5VJfwPP4tcbXVQ+pImutIu3aOPGWm
    mn+IBhO/Fo799p+akwSlPvqZlQbMB9kPjAFBbwYI9piV3nXsoV/AqlaACyEtp4/Fx8wnpc
    mcrel67fKbPacPOwmYjItOVBcVwPBqrcyp6SPF3t83G0dGXp8E6yExx+6psdwU0A0Nniqv
    dsFjJ0KLEe58BOumigQWXIvsg7Zn9mm/hOxdiwUzkmHSC3FTwcq167PLuZLmU/HRbIgbln
    rZowWaa3CGhFqTGkK1IV+1hcEBC8DcYCxUBK3jSD/SyGdQQwnaPU01+sMfK1c4sbozzE+O
    lLaOfY8a6gVHUaXi6rGmd3GqFdrzOW1pdmjBvGx3ykeTCsnQ13qbYkRJCdLNp+7F8lrC9X
    pdpFhoELkBMoklTHDvqOcqrXF0g6dwZqVWV0ARdA3mUV/xQRk2ZQft/rUg3soSBdMwmXMW
    a7RNy7MYkGr3UIKnrTJAMDZ6pFE3oTQie8vcbGCrPsCxu0A8rig3HNSO0zoQ
X-ME-Proxy: <xmx:cK8eayOtcLjrSswy6XuixaIbLeAd08xl-9o_UCPKV20qLDZpmHxy3A>
    <xmx:cK8ea5ltGbF4ZePTLe1jrz9y3Rke_0uuHTEJV45qHkYNM6rJLVLgDw>
    <xmx:cK8eawvzO-5JrhoGpdJnLcqLh4QGMXtXhG-TnlcTFRd6WKQ88dEm2g>
    <xmx:cK8ea8p40bPluidVS5xbFjvrd09Is2Bnviv-9djkkr-x7pj2WI9Qxw>
    <xmx:cK8ea38c-tpnzgEtcyegNB4IxqmALXINbWBKnF5NCv19fSId1j24ci-j>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 09:45:02 -0500 (EST)
Message-ID: <ba94d173-a6e0-46d9-9336-77f0a50d9c07@pobox.com>
Date: Sun, 13 Dec 2026 06:45:01 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [regression 6.1.y] Linux kernel Oops in f2fs_issue_flush() when
 booting kernel 6.1.191 and later
To: Salvatore Bonaccorso <carnil@debian.org>,
 Vivek Goutam <vivekgoutam2003@gmail.com>, 1155086@bugs.debian.org,
 Yangtao Li <frank.li@vivo.com>, Chao Yu <chao@kernel.org>,
 Jaegeuk Kim <jaegeuk@kernel.org>
Cc: Julian Lorentz <zsiamion@hotmail.com>, regressions@lists.linux.dev,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
References: <179547774043.6733.8633663192363199133.reportbug@WhiteNoise>
 <axVpbm27YlkFOcTe@eldamar.lan> <DNDWBNBD52G9.29MG8F2FH2S47@gmail.com>
 <179547774043.6733.8633663192363199133.reportbug@WhiteNoise>
 <DNIRINFSVVLK.3V8UCUN1SNYNV@gmail.com>
 <179714354022.395102.7075582235184726101@eldamar.lan>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <179714354022.395102.7075582235184726101@eldamar.lan>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 10:33 PM, Salvatore Bonaccorso wrote:
> Control: forwarded -1 https://lore.kernel.org/regressions/179714354022.395102.7075582235184726101@eldamar.lan
> 
> Hi,
> 
> In Debian Vivek Goutam, Julian Lorentz and Simon Zh reported a
> regression in f2fs with 6.1.192-1 (this was the first version for us
> relleased after upstream, v6.1.191, which seems to introduce it)  and
> later.
> 
> https://bugs.debian.org/1156535
> https://bugs.debian.org/1155086
> 
> The report from Vivek contains a foll trace:
[snip]
> Vilek later debugged it further:
> 
> On Sat, Dec 12, 2026 at 06:15:04PM +0530, Vivek Goutam wrote:
>> Hi Salvatore,
>>
>> On Mon Dec 7, 2026 at 12:57 AM IST, Vivek Goutam wrote:
>>>
>>> On Sun Dec 6, 2026 at 7:25 PM IST, Salvatore Bonaccorso wrote:
>>>>
>>>> On Tue, Nov 24, 2026 at 12:49:00AM +0100, Julian Lorentz wrote:
>>>>> I am experiencing a kernel crash when booting with Linux kernel 6.1.0-56.
>>>>>
>>>>> The kernel reports an Oops in the F2FS filesystem module, specifically in the
>>>>> f2fs_issue_flush() function.
>>>>>
>>>>> Expected behavior:
>>>>> The system should boot normally without triggering a kernel Oops.
>>>>>
>>>>> Actual behavior
>>>>> The kernel encounters an Oops in f2fs_issue_flush(), apparently during
>>>>> filesystem write or flush operations.
>>>>>
>>>>> 6.1.0-55 won't boot either, 6.1.0-54 works fine, booted into it right now.
>>>>
>>>> As you all three are affected by this f2fs regression, can you please
>>>> bisect the change to isolate the breaking commit? Idealy please as
>>>> well test upstream 6.1.194 to confirm it fixes the issue.
>>>
>>> I'm yet to test upstream 6.1.194 but curiously, replacing ro with rw in
>>> the kernel cmdline seems to have fixed the issue.
>>>
>>> linux-image: linux-image-6.1.0-57-amd64 (6.1.192-3)
>>> fstab: UUID=3b6557ae-2a0c-404c-85ba-056ac78da5c6  /  f2fs  defaults  0  1
>>> findmnt: /dev/nvme0n1p3 f2fs   rw,relatime,lazytime,background_gc=on,discard,no_heap,user_xattr,inline_xattr,acl,inline_data,inline_dentry,flush_merge,extent_cache,mode=adaptive,active_logs=6,alloc_mode=default,checkpoint_merge,fsync_mode=posix,compress_algorithm=lz4,compress_log_size=2,compress_mode=fs,discard_unit=block,memory=normal
>>> /proc/cmdline(before): root=UUID=3b6557ae-2a0c-404c-85ba-056ac78da5c6 ro quiet rootdelay=8 rootwait
>>> /proc/cmdline (after): root=UUID=3b6557ae-2a0c-404c-85ba-056ac78da5c6 rw quiet rootdelay=8 rootwait
>>
>> The issue is still present in linux-image-6.1.0-58-amd64. I reverted the two
>> commits below and the system seems to boot fine now even with ro in the cmdline.
>> I used the 6.1.194 longterm tarball from kernel.org with config-6.1.0-58-amd64
>> from linux-image-6.1.0-58-amd64 as the config
>>
>> - 67bbc929bb058aed0b895883e5baf7628c4d6fe7 ("f2fs: fix to set flush_merge opt and show noflush_merge", upstream 967eaad1fed5)
>> - f6464b3c31344af4964443dbbcb4596ac9b46519 ("f2fs: don't reset unchangable mount option in f2fs_remount()", upstream 458c15dfbce6)
>>
>> findmnt: /dev/nvme0n1p3 f2fs   rw,relatime,lazytime,background_gc=on,discard,no_heap,user_xattr,inline_xattr,acl,inline_data,inline_dentry,flush_merge,extent_cache,mode=adaptive,active_logs=6,alloc_mode=default,checkpoint_merge,fsync_mode=posix,compress_algorithm=lz4,compress_log_size=2,compress_mode=fs,discard_unit=block,memory=normal
>> cmdline: root=UUID=3b6557ae-2a0c-404c-85ba-056ac78da5c6 ro quiet rootdelay=8 rootwait
> 
> So reverting both 67bbc929bb058aed0b895883e5baf7628c4d6fe7 and
> f6464b3c31344af4964443dbbcb4596ac9b46519 did fix the issue fo Vivek.
> 
> Vivek, it might be helpful for upstream additionally to confirm if the
> problem existrs as well in the latest upstream mainline or at least in
> the latest upstream stable version if you can test that additionally.
> 
> Could you have a look?
> 
> Regards,
> Salvatore

I happen to have an f2fs-root Debian trixie amd64 VM lying around
(although I don't use it often) so I tried looking into this a
little.

6.1.190 works for me, but 6.1.191-rc2, 6.1.194, and 6.1.195-rc2 all
oops when booting.

I also tested the following kernels, and they all booted without
oopsing:
-Current mainline (commit 09a36f3815fa2b8b490d085bd52abe1817fe9b25)
-7.3.9-rc1
-7.3.8
-6.18.67 + current stable-queue (similar to 6.18.68-rc2)
-6.18.67
-6.12.121 + current stable-queue (similar to 6.12.122-rc2)
-6.12.121
-6.6.164 + current stable-queue (similar to 6.6.165-rc2)
-6.6.164
-5.10.276

So this appears to be a 6.1.y-specific problem.

One other thing I just noticed: "f2fs: fix to set flush_merge opt and
show noflush_merge" and "f2fs: don't reset unchangable mount option in
f2fs_remount()" were both previously added in 6.1.45 and reverted in
6.1.49.

(I did not get a chance to try any bisecting or reverting, and I
probably won't have time to try anything else for the next few days.)

I hope this helps.
-- 
-Barry K. Nathan  <barryn@pobox.com>
