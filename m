Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130717;
	b=tlXvBLasndLgvzD2vA56mgHFmnlJd18MfdYS0TN0EzP+SAMAD+UmaLKjs351hsg3EGaK
	 XDsRqpB+8cdCNs+/yySCA+4qvyPn49CsPSF/7Ft+JDqU04MqxWa/gyZRDYYl3NANreTvv
	 4NtzjBMrjQ7ziYhLgTn4DfT9nsuqsmqMfS9U1jw04NwyTk9tyLbh/2YRWubohnJ1aRqfj
	 5fEGk5vfrojhk3HToBo/lLeQkR/OJHVOMy9Woiqi6AyCWisgJoKlQoatojmUBgW/qx/LK
	 4ZemUBFD7ZKG6tARGEETQMlj6e3AwLBAy4SyFxzeeSZq0nzmV3lj8tEaRUhu0fLjD7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130717;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ISeL42UgplovR34hUYYX0TpIWx1bSkDLLkU2tV4R9WA=;
	b=ytebp+CB7MyM8IdC5liqJDoON6UtEhUEHwtal8m96zvjQ8RXsvCb3rFEnF1xBqmr311H
	 ZwLHfUIERubAVmaK8Vr8Pg90LYAkvk1iJfZriryx+1CJzwzPbPxeUo6VNEnIJCVN9vIHK
	 wlreh1FWuahHR7KQcPlqbWh/tNQGpTmdOEflBgMhd9BQ5J8X7bsr/i2LN2tFo5Vjo8tTW
	 5gNd4kYyYLaZ1AVCPuqQpVvgjNU9aPDqbipoVyqLKzgonpayrtmiK2xEWDBgFo1edu9wT
	 eqyEbW2Jo0Kkz28mlyPo5xb3aK6S/UxvTA00pWPnG7UyDb+HC5xB5LyA8unucJHpcVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BIliw105;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDF6606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 16:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CDF6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BIliw105
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:From:To:
	Content-Type; bh=ISeL42UgplovR34hUYYX0TpIWx1bSkDLLkU2tV4R9WA=;
	b=BIliw105KK3MfrieUYcjWdBzvdbQmULdNXoyph7mTLgSkiccFaK97icfXNeeiD
	C3wd4JsHNwtT6IvsX5SzfvmlZhwSczLOpOBaySrtWyMaKQYcXGIRIcbqVHKk77fx
	KkwJdNdSm8PqjrSL5Q4kDiDxKOr4gXfw2+fuvlMFW1FdY=
Message-ID: <c5c2cb55-5e55-4f0a-8ee1-27544e58c4a4@163.com>
Date: Fri, 25 Dec 2026 00:44:46 +0800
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
Subject: Re: [REGRESSION][NTFS] Linux 7.3.9 rejects $BadClus:$Bad covering the
 last partial cluster, forcing read-only mount
From: liubaolin <liubaolin12138@163.com>
To: =?UTF-8?B?0JzQuNGF0LDQudC70L7QstC40Ycg0JTQtdC90LjRgQ==?=
 <d3nchk@outlook.com>, "ntfs@lists.linux.dev" <ntfs@lists.linux.dev>
Cc: "linkinjeon@kernel.org" <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>,
 "zenghongling@kylinos.cn" <zenghongling@kylinos.cn>,
 "liubaolin@kylinos.cn" <liubaolin@kylinos.cn>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <DBAP190MB08704041C4667B4CE5B9D4038526A@DBAP190MB0870.EURP190.PROD.OUTLOOK.COM>
 <246f6161-eb73-4ac8-9884-cd4fad06b998@163.com>
Content-Language: en-US
In-Reply-To: <246f6161-eb73-4ac8-9884-cd4fad06b998@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDHzJX+Sy1rWv+FQA--.60228S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3KFW8WFWrAw17tw13GrWruFg_yoWDtrWxpr
	9Iy3W3trWDJr1DAws7ta1Sga4Yv34rtF1UGrn8Jr1xCrn8uF18tF1UKr1rua4Dury5Ww1q
	vr1qg3srurn8AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UV7K3UUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gA5BGstTAAxBgAA3q



在 2026/12/25 00:19, liubaolin 写道:
> 
> 
> 在 2026/12/24 21:59, Михайлович Денис 写道:
>> Hello,
>>
>> I would like to report another NTFS mount regression affecting
>> the in-kernel fs/ntfs driver.
>>
>> I previously reported a regression involving $MFTMirr mismatches
>> on an NTFS volume with 64 KiB clusters.
>>
>> Previous discussion:
>> https://lore.kernel.org/ntfs/ee94181c-784f-4f9b-8697- 
>> cca5abec6b07@163.com/T/
>>
>> Thank you for investigating and fixing that issue.
>>
>> I have now tested Linux 7.3.9, which includes the following fix:
>>
>> 98b1c5b674e3 ("ntfs: limit MFT mirror comparisons to system records")
>>
>> The previous $MFTMirr error is no longer reported. However, the
>> same volume still cannot be mounted read-write because of a new
>> $BadClus validation failure.
>>
>> I have collected additional diagnostic information, including
>> the NTFS boot sector geometry, the complete $Bad stream mapping
>> and NVMe SMART information.
>>
>> 1. Suspected regression
>> -----------------------
>>
>> Upstream commit:
>>
>> 8506a8031ebfa0e60aaffe7cf4170826399b1f24
>> ("ntfs: validate and reserve bad clusters at mount")
>>
>> Linux 7.3.9 stable backport:
>>
>> 5111cf12a0508acae751a99f791efe154be0f947
>>
>> This commit appears to introduce a strict size and runlist
>> validation that may reject NTFS volumes where the $Bad stream
>> covers a final partial cluster.
>>
>> 2. Environment
>> --------------
>>
>> Distribution: Debian 13 Trixie
>> Architecture: x86_64
>> Kernel: 7.3.9+deb14-amd64
>> Kernel package: Official Debian binary package (7.3.9-1)
>> Previously working kernel: 7.2.12+deb13-amd64
>> NTFS driver: fs/ntfs (not ntfs3 or ntfs-3g)
>> CPU: AMD Ryzen 9 7950X
>> Storage: Samsung SSD 990 PRO 4TB
>> Firmware: 8B2QJXD7
>> Partition table: GPT
>> Logical sector size: 512 bytes
>> Physical sector size: 512 bytes
>> Windows environment: Windows Server 2025
>> Filesystem: NTFS 3.1
>> Cluster size: 65536 bytes
>> MFT record size: 1024 bytes
>>
>> Driver module:
>>
>> /lib/modules/7.3.9+deb14-amd64/kernel/fs/ntfs/ntfs.ko.xz
>>
>> 3. Observed behaviour
>> ---------------------
>>
>> Linux 7.2.12:
>> The volume could be mounted read-write and used normally,
>> although $MFTMirr mismatch warnings were present.
>>
>> Linux 7.3.4:
>> The volume was forced into read-only mode due to the previously
>> reported $MFTMirr mismatch.
>>
>> Linux 7.3.9:
>> The $MFTMirr mismatch is no longer reported, but the volume
>> is now forced into read-only mode due to $BadClus initialization
>> failure.
>>
>> The relevant fstab entry uses:
>>
>> UUID=<redacted> /mnt/Other ntfs defaults 0 0
>>
>> No explicit read-only mount option is configured.
>>
>> The block device itself is writable (RO=0 according to lsblk).
>>
>> Kernel log during normal boot:
>>
>> ntfs: volume version 3.1, dev nvme0n1p1, cluster size 65536
>> ntfs: (device nvme0n1p1): load_system_files(): Failed to initialize 
>> $BadClus (-5). Mounting read-only. Run fsck.ntfs or chkdsk.
>>
>> The resulting filesystem mount is read-only, with
>> errors=continue.
>>
>> No NVMe I/O errors were observed in the kernel log.
>>
>> 4. NTFS volume information
>> --------------------------
>>
>> I unmounted the volume and inspected it using ntfsinfo from
>> ntfs-3g 2022.10.3, independently of the kernel NTFS driver.
>>
>> ntfsinfo -m /dev/nvme0n1p1
>>
>> Volume Flags:              0x0000
>> Volume Version:            3.1
>> Sector Size:               512
>> Cluster Size:              65536
>> Index Block Size:          4096
>> Volume Size in Clusters:   61047135
>> MFT Record Size:           1024
>> FILE_MFTMirr Size:         64
>> Free Clusters:             26369092
>>
>> The NTFS dirty flag is clear.
>>
>> Physical partition size reported by blockdev --getsize64:
>>
>> 4000785104896 bytes
>>
>> 5. $BadClus metadata
>> --------------------
>>
>> ntfsinfo -i 8 -v /dev/nvme0n1p1
>>
>> MFT Record Number:         8
>> Filename:                  $BadClus
>> File attributes:           HIDDEN SYSTEM
>> MFT Record Flags:          IN_USE
>>
>> The unnamed $DATA attribute is resident and empty.
>>
>> The named $DATA attribute has the following properties:
>>
>> Attribute name:            $Bad
>> Attribute type:            $DATA (0x80)
>> Attribute length:          80
>> Resident:                  No
>> Attribute flags:           0x0000
>> Attribute instance:        1
>> Lowest VCN:                0
>> Highest VCN:               61047135 (0x3a3815f)
>> Mapping pairs offset:      72
>> Compression unit:          0
>> Data size:                 4000785104384 (0x3a3815ffe00)
>> Allocated size:            4000785104896 (0x3a381600000)
>> Initialized size:          0
>>
>> Runlist:
>>
>> VCN    LCN       Length
>> 0x0    <HOLE>    0x3a38160
>>
>> Total runs: 1
>>
>> The entire $Bad stream consists of a single hole covering
>> 61047136 clusters. There are no allocated bad cluster runs.
>>
>> 6. Independent verification of NTFS boot sector geometry
>> ---------------------------------------------------------
>>
>> To verify these values independently of ntfsinfo, I read the
>> first 512 bytes of the partition directly in read-only mode
>> and decoded the NTFS boot sector fields.
>>
>> Bytes per sector:          512
>> Sectors per cluster:       128
>> Cluster size:              65536 bytes
>> Total sectors:             7814033407
>> NTFS volume size:          4000785104384 bytes
>> Complete clusters:         61047135
>> Remaining sectors:         127
>> Remaining bytes:           65024
>> Rounded down size:         4000785039360
>> Rounded up size:           4000785104896
>> Boot sector signature:     55aa
>>
>> The results exactly match the $Bad stream metadata:
>>
>> $Bad data size =
>>      NTFS boot sector total sectors * bytes per sector
>>
>>      7814033407 * 512 = 4000785104384
>>
>> $Bad allocated size =
>>      NTFS volume size rounded up to the cluster boundary
>>
>>      61047136 * 65536 = 4000785104896
>>
>> $Bad runlist length =
>>      ceil(7814033407 / 128) = 61047136 clusters
>>
>> The NTFS volume size is exactly one sector smaller than the
>> partition size.
>>
>> 7. Suspected root cause
>> -----------------------
>>
>> In fs/ntfs/super.c, the number of volume clusters is calculated
>> by rounding down the sector count to complete clusters.
>>
>> For this volume:
>>
>> floor(7814033407 / 128) = 61047135 clusters
>>
>> The expected size in load_and_check_badclus() is therefore:
>>
>> 61047135 * 65536 = 4000785039360 bytes
>>
>> However, the actual values are:
>>
>> Expected size:             4000785039360
>> Actual data size:          4000785104384 (+65024 bytes)
>> Actual allocated size:     4000785104896 (+65536 bytes)
>>
>> The following validation appears to reject this layout:
>>
>>      ni->data_size != size || ni->allocated_size != size
>>
>> Both comparisons fail for this volume, even though the data
>> size matches the NTFS boot sector geometry exactly and the
>> allocated size is correctly rounded up to a cluster boundary.
>>
>> Additionally, ntfs_validate_badclus() appears to require the
>> runlist to cover exactly vol->nr_clusters.
>>
>> In this case:
>>
>> vol->nr_clusters:          61047135
>> $Bad runlist length:       61047136
>>
>> Therefore, relaxing the stream size validation alone may not
>> be sufficient. The runlist validation may also need to account
>> for the final partial cluster.
>>
>> The final additional cluster is part of a hole, not an allocated
>> bad cluster run.
>>
>> This appears to be a compatibility issue with partially filled
>> final clusters rather than evidence of actual bad sectors.
>>
>> I have not performed a kernel bisect or instrumented the driver,
>> so the exact failing branch remains to be confirmed.
>>
>> 8. NVMe SMART information
>> -------------------------
>>
>> The following information was obtained through UDisks2 from
>> the affected NVMe controller:
>>
>> Model:                     Samsung SSD 990 PRO 4TB
>> Firmware:                  8B2QJXD7
>> Available Spare:           100%
>> Available Spare Threshold: 10%
>> Percentage Used:           2%
>> Media and Data Integrity
>> Errors:                    0
>> Error Information Log
>> Entries:                   0
>> Warning Temperature Time:  0
>> Critical Temperature Time: 0
>>
>> The controller reports no media or data integrity errors and
>> no NVMe error log entries.
>>
>> 9. Related issue in the separate ntfs3 driver
>> ----------------------------------------------
>>
>> I also found a similar report concerning the handling of the
>> last partial cluster in the separate fs/ntfs3 implementation:
>>
>> [PATCH] fs/ntfs3: accept $Bad covering the last partial cluster
>>
>> https://lists.openwall.net/linux-kernel/2026/11/19/647
>>
>> My report concerns fs/ntfs, not fs/ntfs3, but the underlying
>> filesystem geometry may be relevant to both implementations.
>>
>> 10. Questions
>> -------------
>>
>> Could you please investigate the following?
>>
>> - Is this $BadClus:$Bad layout valid for an NTFS volume whose
>>    sector count is not an exact multiple of the cluster size?
>>
>> - Should the driver accept a $Bad data size matching the exact
>>    NTFS volume size, with an allocated size rounded up to the
>>    next cluster boundary?
>>
>> - Should the runlist validation accept an additional trailing
>>    hole covering the final partial cluster, while preserving
>>    the existing safety checks for actual bad cluster mappings?
>>
>> - Could this also affect volumes using other cluster sizes?
>>
>> The volume is currently unusable for read-write access with
>> the in-kernel fs/ntfs driver, despite the previous $MFTMirr
>> issue having been addressed.
>>
>> If this is confirmed as a regression, please consider backporting
>> the fix to all affected stable kernel series.
>>
>> I would be happy to provide additional diagnostic information
>> and test a fixed kernel.
>>
>> Thank you for your time and for your continued work on the
>> NTFS driver.
>>
>> Best regards
> 
> Hi,
>     Thanks for the detailed report, and for checking the boot sector
> geometry against $Bad; that made it easy to reproduce.
>     The cause is as you describe. 8506a8031ebf requires $Bad to be
> exactly nr_clusters * cluster_size bytes, while Windows sizes it to the
> volume in bytes so that it also covers the last partial cluster.  I can
> reproduce it on ntfs-next, with 64 KiB and with 4 KiB clusters.
> 
> I have posted a fix:
> https://lore.kernel.org/all/20261224160834.3280951-1- 
> liubaolin12138@163.com/
> 
>     It accepts $Bad when its data size is the exact volume size and its
> allocation is rounded up to the cluster, and it still requires every
> mapped bad cluster to lie inside the volume.
>     Could you test it on the volume from the report?
>     I would also like to add a Reported-by tag for you.
>     How would you like your name to read?
> 
> Thanks,
> Baolin.

Hi,
    A small update: v2 of the fix is here, please use this one for testing.

https://lore.kernel.org/all/20261224163013.3317969-1-liubaolin12138@163.com/

    It only drops an unused function parameter; the behaviour is the same.

Thanks,
Baolin.

