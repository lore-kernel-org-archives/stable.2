Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607096;
	b=PHiu/VAG6SpAL+mx+wgVBKs/xz0c2bzceDoKuJYT/ojg6jiF9+8pVbTHLGzzmYyFNOYk
	 BgrWiwIJMZi5CqqEPb6em/GLPHxmAKe89sRfr0Fv2XtR7J3WkeQ/XJ6eprx9UAW2y73M2
	 arLpXFtpxvb+JMq33oeHQZqm7NOXflz0HpVYcWQ/kiVgL8Mt2p7YXlHigOIxrZggqzwlb
	 VhrQ3UNWewekCBjb97o9CdJ2YOFsoDhJXxV7LLs+UNbtUPrBTXd9NksC1q4YEuRIu5e/W
	 pkkzP81KzgXh7ljUaGznGzr7k+Lqc18TXkEueqmxyYJuedGbRqOBfkPHqRxrI27inWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607096;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=8xfIrkoEYHp3ELsx/wRoDRHd8lPmj9soYfe1WIiiDpc=;
	b=M3DO6EzxpVxa4XIm3aexJkax7Ajpgj47p2GtdxIHurXObVosvANJJe2WeJNtVU64eIt/
	 L3DX67agiv0cEQ7wTtsAX/1akZoRSOXc4cTrn+Jy6rxjV5ilytOBv1uLOVvDu1H6DqQs5
	 bn9dC715jBLfEyF7z3kbzdi10lo1lA3WAFiq708J8D7Cjbm91UsA9Fc/q7/avKQ5HWyWc
	 lLRrNvLj376F6DFznxvDPHEXAD4TqAUA0HatPgfW73tCn8Ed5w2sUHm12esO9Zy2laGu2
	 Zm/BIizbBwp/cC0CGsZC4v8DOg1hvUVRdveQ2WQfgKhhMe1u+AA+GnS+5qDMVRpxH1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfJPHM3Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39AA5606A6A4
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfJPHM3Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1F5E1F000DD;
	Fri, 18 Dec 2026 15:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607096;
	bh=8xfIrkoEYHp3ELsx/wRoDRHd8lPmj9soYfe1WIiiDpc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=jfJPHM3Z3NG8aS+Ksh3VLNgUL2QqIx6BYbJ/IC0aOj/t/S303Vw1LzrYk+/IBUZ3T
	 rnqK1ikYteyZAAk9tcWV7AEouaHrPdsEFOhhUcUp2Hn3GQ4pNzVLkP2vWdBp43mcVF
	 xtpj1yTdO0ATTB0AUkZcmppsUu85W+UgA7qBsYKczdp493KW7PbrICH4oTSxt9yy36
	 P6bw613fJUeOpy+9NXt9AtgYdBz8PcfAyIh4aAcK8+UaGQPk5hlrog8u6t6uSTqCI9
	 rZoa+RUjtzm7NcevZhhv8ivB+F4cOXcZ+Ok9W5n4HBt1MsJJu7ZiuEBPB7HGYZBV/2
	 Au4oOGa9VB6IA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id D7B15F40067;
	Fri, 18 Dec 2026 10:18:14 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 18 Dec 2026 10:18:14 -0500
X-ME-Sender: <xms:tk4la-XljeF6hM5jRi0NTze-PPc_WTqwcPBE0uFmJVCzJrFc1gs9Pw>
    <xme:tk4la1Z0oeaxRXovg1v90G2gOpEWkarh56qr-JvoHKQ4smXesVnDC7fjHhzwQbPK0
    WMBo2Jz3GCAIBdYy-59_Wt_TDNZY_6655eLrOiYQBFJyz30nlXWC-ia>
X-ME-Proxy-Cause: dmFkZTExvQ1PVTXocjzKwG7dz+x03RSsc+ZMgfKFBdF3aaiqOW9Ig9bPTwKRyC1kkkGLOn
    3WEz1wH0KJ6MZ3dMI5IS38lTjUUe6+p+DE2Kz3cl95JX26lmTv2QRl5uzJLbX/SloKgOLa
    GBLh+YGj4hyH+ubeAQa8UsgU5JpW9fQvYGKoXT72ldRPi+rc3gTaFqXl3Mp5QNPiJEsaOM
    c1Th0qY9s9ZtUBCWLEqdhCFDa+OZaFegeC3Od40+I9mkVo49z/GTvCGTZoT8jObuFheXRt
    NN0mknpZgzeVWJadEiZ9FIa2LKv5yavIIdW/g4g/rocoV1pngL98ZLadvd/bFTU/H/9uky
    i5ll+4hw6ibs12huG1SI/rWFWqI1ulwt/XvvhbfxbI/DFmtgmtnIrOmnxs5vbBWNBHa3Ye
    w2ZEHsk86V1tk8KXBDBIKNZtKO8hBAdPKYQkfCbAkxHG8ToVudlEEVc0DNWy6yj7o/C2e1
    c0cboixEC46Jl2hDJFSUbLjBhC+kkEu7w1LxlTOthsSsnguxKG/Ur15k6/kbMZ66grQL2W
    MR7ygNbb6ZrXvSGBX+9IRhtkYqfR7bLrgYsWPWougsmJ0AFsHBoqgAvTQyCwoW0GuerY4c
    iTmxs3zs5rEpP1YXMqa48WYGQyFGyxFCJ+g3w+V+4WWSeijeLdBz4597C4cQ
X-ME-Proxy: <xmx:tk4la6kF_zi4wlwqNlYrt-umX2ppm9p4JU0JXn_rPJkVGMIJu-ve9A>
    <xmx:tk4layT1GDuzE33BXFWezPkGaWbb4FbdvCFxW2V2XaEzBJ7tWK5wyA>
    <xmx:tk4la5W0FZTYrTnLueN3WIPCdOre7sch5owcVPUsTbRBL0Bx43-eKg>
    <xmx:tk4la2Koo7R1tTdUHL5lCJ_YHkJB9JNNzkClnEaPwVDzRGAWl5g1Tg>
    <xmx:tk4la5329Jw1QtnMrMywd0KpYCE8Z4NS8HB-W6CGFgEKDgDGX8Vc2qu7>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B66CF780070; Fri, 18 Dec 2026 10:18:14 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A76Lf7sXhiFN
Date: Fri, 18 Dec 2026 10:17:54 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Greg KH" <greg@kroah.com>, "Mike Snitzer" <snitzer@kernel.org>
Cc: stable@vger.kernel.org, linux-nfs@vger.kernel.org,
 "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>
Message-Id: <93c8176f-7d08-4c26-9c87-f814d89e3eb3@app.fastmail.com>
In-Reply-To: <8032ac28-50bd-4fef-831b-b3f63c14c45e@app.fastmail.com>
References: <20261217204309.93718-1-snitzer@kernel.org>
 <2026121807-body-wildcat-dfd2@gregkh>
 <8032ac28-50bd-4fef-831b-b3f63c14c45e@app.fastmail.com>
Subject: Re: [PATCH 6.6.y 6.12.y 6.18.y] NFSD: Fix a dentry reference leak in
 nfsd_unlink()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 18, 2026, at 10:12 AM, Chuck Lever wrote:
> On Fri, Dec 18, 2026, at 2:50 AM, Greg KH wrote:
>> On Thu, Dec 17, 2026 at 03:43:07PM -0500, Mike Snitzer wrote:
>>> nfsd_unlink() looks up the entry to be removed, then collects the
>>> parent directory's pre-operation attributes. When fh_fill_pre_attrs()
>>> fails, the error path unlocks the directory but never drops the
>>> reference that the lookup took on the entry.
>>> 
>>> fh_fill_pre_attrs() fails when getattr on the directory fails, for
>>> instance with -EIO once the underlying filesystem has shut down. Each
>>> REMOVE of an existing name then leaks a reference to that name's
>>> dentry. The leaked reference pins no mount, so the exported
>>> filesystem can still be unmounted, and generic_shutdown_super() then
>>> finds the dentry in use (the last line only with
>>> CONFIG_BUG_ON_DATA_CORRUPTION):
>>> 
>>>   BUG: Dentry ... still in use (1) [unmount of xfs dm-1]
>>>   VFS: Busy inodes after unmount of dm-1 (xfs)
>>>   kernel BUG at fs/super.c:647!
>>> 
>>> Drop the reference before taking the error path.
>>> 
>>> Upstream, commit bd6ede8a06e8 ("VFS/nfsd/cachefiles/ovl: introduce
>>> start_removing() and end_removing()") removed this leak as part of a
>>> larger rework that is not suitable for stable kernels.
>>
>> Why is that rework not ok?
>>
>>> Fixes: a332018a91c4 ("nfsd: handle failure to collect pre/post-op attrs more sanely")
>>> Cc: stable@vger.kernel.org # v6.6+
>>> Signed-off-by: Mike Snitzer <snitzer@kernel.org>
>>> ---
>>> This is a stable-only fix: there is no upstream commit to backport.
>>> Mainline does not have the leak since v6.19, where commit bd6ede8a06e8
>>> ("VFS/nfsd/cachefiles/ovl: introduce start_removing() and
>>> end_removing()") reworked nfsd_unlink() so that its error path ends in
>>> end_removing(), which drops the dentry.  That rework belongs to a VFS
>>> directory-locking series and is not suitable for stable.
>>
>> Again, why not?  How many patches is needed to do that?
>
> This is the start_creating / end_creating series.
>
> For 6.18.y, I'm estimating 8b45b9a88233, 4037d966f034, 7ab96df840e6,
> bd6ede8a06e8, eeec741ee0df, 8c256fba2b46, and 24c975bbdd56.
>
> For 6.12.y and 6.6.y, those plus several groundwork patches, and
> would require significant testing.

Plus I expect these older two kernels would not be clean backports.

-- 
Chuck Lever
