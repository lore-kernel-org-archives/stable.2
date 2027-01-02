Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798854889;
	b=LRapHSSsWzQFkMhdNWkLXBmCmLIzvQe8TZrJMWkqtonbrmXtCMrVmPKYyu6dB5MiBN3B
	 QDRVfBIe9ievmmKZRSPbNbj5m7D3kImz+SlhHz4CIECkSqqRv+fzyRWjHmOdFcZnFkD/p
	 9oReVQ5JIwJz805Bb++gvDsPe+7n5KIDi9TgyuJf6LWSYLWKFQtyCc4W3eT82TnSz2C1G
	 5xQzg9VMECUF07jx7mORmWwXfi4PunRDHB1N9t4K9Jf7GBTXA/l+vGKRoikRGIBsYOLE/
	 1P/2g3ta+Zo7omWUADnyp0x9tBGMRXihh4v8gHHHA20Ug1NXMF7oYCbnUHy+JX6yecg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798854889;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=LQM4WfvGRrSGPP8gewIaVfNxRpygl0gLm3s6LRNYN9Y=;
	b=dZ5SIdxoxi3SGtS9XvLAQqJ75uG9/FWTnm59VggjwiPJ+mkYHiv4ptCTZWevVLmNUXaZ
	 uvJcFzN5sdDa/QdaFrRVPA/WpdiAy5fKuiU3vKHDz/jYNdqJSM+Iuv/pqsrWjEAPIAN+o
	 XkomDmBUNgXNIdaF4xQrQOCSdagdSInnH3077YuEdsaGg/zC0Mj45FRXgqeiV+2PD0MAt
	 4R+zYx0KhpykvlPs15IcwMTAs1FmpB3Eq+lhu9farv56woQxpkNfVjCxqHYO4VHVnGmdE
	 kOGH6VSrlGw04AKBTS7g0MHCf0o0Kc5UP2BjlvaTm4HkzrLuZD1p7Ymxn38mH/c324w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Apt55nol;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86FE606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 01:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A86FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Apt55nol
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=LQM4WfvGRrSGPP8gewIaVfNxRpygl0gLm3s6LRNYN9Y=;
	b=Apt55noldZji5XuB7RvL4KPydXcpIgRXblAvJ0pjRSunYKAlUnpbLz89KY0y+m
	azcHt5jP9eCqkFhG7B8tBcPPw7zJjAL4ega0EBrj22iUpD1+B8VfLNJNVQBgltkz
	1NeY+zCLdX+gKyJ3/boosOWkW4OWKUOeYIg+Iq4XzhFX8=
Received: from [IPV6:2409:8900:1fd7:d05e:9270:2749:f491:97da] (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAnVBvNWDhrKdGhOQ--.55037S2;
	Sat, 02 Jan 2027 09:54:23 +0800 (CST)
Message-ID: <25c8ebc3-15f1-400f-87a6-7adf3ac7a320@163.com>
Date: Sat, 2 Jan 2027 09:54:21 +0800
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
Subject: Re: [PATCH v9 00/16] ntfs: compressed write fixes
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: ernest.borowski.git@proton.me, Hyunchul Lee <hyc.lee@gmail.com>,
 ntfs@lists.linux.dev, stable@vger.kernel.org,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
 <47edb7f6-5fcf-46d8-a5bc-bfd04073630f@163.com>
 <CAKYAXd-YSrQQOOVyKAypSTR5kXGCXKnwxRxk0OeKH+oh6SA_0w@mail.gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <CAKYAXd-YSrQQOOVyKAypSTR5kXGCXKnwxRxk0OeKH+oh6SA_0w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSgvCgAnVBvNWDhrKdGhOQ--.55037S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWFWUAw4xXw4DAF4xGF45ZFb_yoW5Ww1rpr
	WagasxKw1DJr1kAr9Fvr4xXayF9ws2yryrXr1FgFWrCFZ0kr4IqFZ7Kr4v9F1jkr93Gw4D
	uFWY93s7uFn8AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zR-o7iUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Q8y-Gs4WM9OOQAA3b



在 2027/1/2 09:00, Namjae Jeon 写道:
> On Fri, Jan 1, 2027 at 10:55 PM liubaolin <liubaolin12138@163.com> wrote:
>>
>>
>>
>> 在 2027/1/1 01:11, Ernest Borowski via B4 Relay 写道:
>>> Writing to a compressed file on a volume whose free space is fragmented
>>> overwrites other files, directory index blocks and MFT records.
>>> ntfs_write_cb() asks for one contiguous run, gets a shorter one, and
>>> still writes the whole compression block there. Patch 3 fixes that, and
>>> the other patches fix bugs found while testing it.
>>>
>>> The reproducers are in https://github.com/xerrni/linux-ntfs
>>> (tests/*compressed_*.sh and tests/ntfs_punch_hole_errors.sh). One
>>> of them, ntfs_compressed_reread, needs patch 1 of Baolin Liu's large
>>> folio series [2]. That patch applies on top of this series as it is.
>>> Please take it together with this series, which lets some writes succeed
>>> that fail today and that depend on correct reads. The series applies
>>
>> Hi Ernest,
>>      [2] is v4 of that series; it is at v6 now, and its patch 1 is
>> 20270101103427.3388463-2-baolin.liu@linux.dev, changed since v4 and
>> with no open Sashiko comment.  It also takes the compressed reads off
>> the block device page cache, which is where the Sashiko comment on
>> 12/16 comes from.  On today's ntfs-next, 8f2594c03330, this series and
>> that patch do not conflict in either order; only 01/16 fails to apply,
>> against "lock named streams and base inodes in rename order" in ea.c
>> and file.c, with or without that patch.
>>      Namjae, taking 01/10 of my series before this one is fine with me.
> Thanks for checking both series and pointing out that your patch fixes
> the issue reported by Sashiko on 12/16!
> I have applied your 1/10 and Ernest's 16 patches to #ntfs-next after
> fixing conflicts.

Hi Ernest,
    My 01/10 only takes care of the Critical comment on 12/16.
Namjae has already merged it together with your series, so what Sashiko 
raised on
the other patches is in ntfs-next now and still needs to be dealt
with:
- 04/16: when ntfs_cluster_alloc() fails after the reservation, its
   error path sets vol->dirty_clusters to 0, so the clusters reserved
   for the delayed allocation of other files count as free again.  With
   the runlist allocation in that call made to fail, the 16 clusters
   reserved by a 64 KiB buffered write to another file disappear while
   that write is still dirty.  The check and the reservation are also
   not atomic against those writers, which do not take lcnbmp_lock,
   and Sashiko counted the extra lcnbmp_lock round trip.
- 12/16: the Medium one, the synchronous write of the resident data
   in __ntfs_attr_make_non_resident() under mrec_lock and
   ni->runlist.lock.
- 14/16: ntfs_range_has_clusters() reads ni->runlist.rl without the
   lock, which FIEMAP replaces under it.

    Could you send separate follow-up patches for them?

Thanks,
Baolin

