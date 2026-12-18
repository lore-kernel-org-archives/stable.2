Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602421;
	b=byBqvgtWqy/o2Er19rNo4+0wbYr/yHi+uzG7SW+cX8A2W+uyZ/1LEoqoflSYSnGUH3zu
	 tzL+JZG/yXjpMBdToh9+6LHeytCmkj8ZDaSja8L0x2xngY67vbEj/Bog7CklM0Lvv0ERA
	 UZgQevtflRhlXzDia8+qqu+L47Gbh/Intx9Tw0nM66N/LoD2fb4pAVCdz+39cRasM+hhg
	 LEqP3XNgiKH36QBTKVsqgb06yOlZhFfDtVi4Jt826SvxVo4ewW2Y1UgVUg30Auxez5BWs
	 PioFLpir1xH/6ZxFfXAj/nCbxEfo0KLfiur33YU6UJnNHuEfuU3n9CxkVT3VsYbBegA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HOpjtId/AuxdEiql6ulREaRQV1iyxHsuFmqYZhMOS8s=;
	b=C3iMMlghG+k4+4BQQoHGyihMv4GwoiTuw9zuBu4HM0ELE1RiJ6JTgVa28MOZjsiGW/vf
	 3U0dRll3IbOQZFoBd+rXesbV4W7GMwjvA4aR5cQe12hLLdlak9QcODsd1B6dkoHa9YPoA
	 Y6VrktPElfuifOAbdr8cwiXDw5lWtV3GC0JyhUYhJXZaUXS+MuMbmz4x3gWoE6n/XU0kW
	 hjYCU+sUbAsffU8OLBs3cbb0PjI04UFU5iXlr9fKOohs/kjw0IXVU8LRFibX3JR1AQPs+
	 Ku1svIl8iwpk1zS9wgAZ0SZmNfPEYPD089noMAtOZ5SW99P2gJ1IAwTnJCdwY73Q/0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pI1ozs1+;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40876606A338
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 14:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40876606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pI1ozs1+
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3869f03af6aso821480eec.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797602420; x=1798207220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HOpjtId/AuxdEiql6ulREaRQV1iyxHsuFmqYZhMOS8s=;
        b=pI1ozs1+co7rXw9fh9SciS4Dk7tW1tnzQZ1kycour+yG/Sh/6VbY/LLFNmd7qTjnYK
         8I51Xi7WKa8f2wyM5yjjMKGkwnF0FJ/2HNO65BVkDb8NdR/Vxq+sJ6loLxUqzrYp6prt
         W1WOW8LQkC5FhhHer6XzXPkjPcEOeAyk5mGjXoWzIoSxoEU5FaBGCR58KzBgbzb+YeqR
         Z7KOrBzPi1EmJkIRUC96lkRtNUXEYxHglDk47w76jwyqizy/RINgCgT4gcnF1zje7nfn
         tHTE3gUKQa0y0Z6PCl53vsQ/TmoL4vww6quCIJOxdPO2ohmDiA4erI+yAQBEV/HyX9n+
         K2NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602420; x=1798207220;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOpjtId/AuxdEiql6ulREaRQV1iyxHsuFmqYZhMOS8s=;
        b=I/DkIRlkY/7gcahBywo92qodh2mfnGXehWM07jgLKt1Fug/WGI1zMoaassu6SL+App
         KHRO5Sm+rI12FubfV9x1DFbHd7hddmYnyqVZFzbENXhULrIcbwLopLrjYlFUk2OTKmJc
         Ufi307r/FJlUIauTtVC5Z9D3WL/AOdQTEctzos1OWi4+grN64hCwS4NCzX2Y9plrzsVC
         suruvn+t/cIfFETswMqBO410cTMNze/9RVU8e7Je4/Gw/BADhe323FKNd4F+RI8ZMElC
         dHVSKWd0yiXZtlmlg+wqqCnUfJ8JoDxCchohQCJeYaCqIRsFh1dnJxrnL+zE3nrZqoH9
         /G0g==
X-Forwarded-Encrypted: i=1; AL+hErGZghnNSWrOC51ymbchrSoe0PUE7lll1ZbeNeEa2Cf5+dzUaHbdmMFTjHWsxnPwrcOcCrRi0W8=@vger.kernel.org
X-Gm-Message-State: AB4q+uECyK4XCWQaX5nGkqHdt70cu/m5Arx3apdVt4i81zJyn0BumRAn
	vtjrf/q40fF8DXfna7sHNEpk0M71OCmvuGPUvbX4Xapp1wW7OWb8C463F5gT6JAinHw=
X-Gm-Gg: AZFdTZf0PxDvigDUNwjxu7nk5b0xJ6NJKZ6JKbc2PSAaE1vJSUl16X8UPG494eG9FvI
	PjVrADxVzYJ6ZwE6Dg419ojHmioiWrnWf7XTmpe8ZAZuhkyn96gRiWUY3dp8qB1HPHih2EGOeDO
	7D2hQNOlQqzMI39jzd12Ex/6IsNaAWaDJJdK16xwMMOwyJ1lhytW0y6YM589UcvdcTQRqPjjzeA
	9NxjEZ/RD3+1J3WAzFUxG0To9SZP74l8q2SJBxmtxQkFX6BZqj6b10D6U3HOPAiTquTQfBL8gAz
	JP58F18Jx0kfR+g6WHI9lvFE/p39BXLO3hu1GAZvCXV7MelVOL31MfSKXtlEHbYB5Bf/9j8tram
	0aUg0x3wNXtNUT8jNo3DMel7LsUztWxlIJk5VNZYn6VyumSma2X1B7+eHRLxn9VYfdwLpdtfiek
	uLgLVIS/vEwBHTW+UpXGO45U95ZUqLz2ZYbjPGrBxtP9siypeLc6mPtKeB8Vj5pW3QHk5d9orai
	+ubOYKcLtMft/X0A2hU5Cu7yLbjWHdkSPES0vrc7dD0UizJGY60QYfGx+5sWDgHe+z+GnbnPOHa
	aVwSzYFYr+REp3qvqoWr9si3kRUk6WTtO7zIGgAxvBIcivt/SofDbo43ePoawj3tGqJ6qGPRkTC
	wNpvqqQM70K+NCsZZ4Gecsdo1+SaKfwyr9fZwFhLP4WtWLMTPM1OkRCVrIy2Ojt7jMUSKPhU=
X-Received: by 2002:a05:7300:1485:b0:38a:2582:f241 with SMTP id 5a478bee46e88-38a658dff0emr10036874eec.8.1797602420234;
        Fri, 18 Dec 2026 06:00:20 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm28610306eec.0.2026.12.18.06.00.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:00:19 -0800 (PST)
Message-ID: <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
Date: Fri, 18 Dec 2026 07:00:18 -0700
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
To: frederic.nass@clyso.com
Cc: linux-block@vger.kernel.org, tom.leiming@gmail.com, djwong@kernel.org,
 hch@lst.de, mcgrof@kernel.org, tz2294@columbia.edu, luckilystar08@gmail.com,
 contact@tobast.fr, idryomov@gmail.com, ceph-devel@vger.kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
References: <20261218080359.19123-1-frederic.nass@clyso.com>
Subject: Re: [PATCH] block: don't take i_rwsem in blkdev_llseek()
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218080359.19123-1-frederic.nass@clyso.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

> blkdev_llseek() does not need the lock.  It only passes the device size
> to fixed_size_llseek().  i_size_read() is safe without i_rwsem, and the
> size of a block device is updated under bd_size_lock rather than
> i_rwsem, so the lock never made the size stable in the first place.
> The file position is handled by generic_file_llseek_size(), which takes
> f_lock for SEEK_CUR where needed.

The last sentence doesn't hold for block devices on current kernels.
Since da06e3c51794 ("fs: don't needlessly acquire f_lock", v6.15),
generic_file_llseek_size() only takes f_lock when
file_seek_cur_needs_f_lock() says so:

	bool file_seek_cur_needs_f_lock(struct file *file)
	{
		if (!(file->f_mode & FMODE_ATOMIC_POS) &&
		    !file->f_op->iterate_shared)
			return false;
		...
		return true;
	}

A block device file has neither FMODE_ATOMIC_POS (do_dentry_open() sets
it for regular files and directories only) nor ->iterate_shared, so
SEEK_CUR does

	return vfs_setpos(file, file->f_pos + offset, maxsize);

with no lock at all, and fdget_pos() doesn't take f_pos_lock for it
either.  Until now i_rwsem was the only thing that made concurrent
lseek(fd, n, SEEK_CUR) calls on a shared file description atomic
against each other for a block device.

> -	inode_lock(bd_inode);
> -	retval = fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));
> -	inode_unlock(bd_inode);
> -	return retval;
> +	return fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));

So with this applied, relative seeks from threads sharing one fd can
lose updates.  8 threads each doing 1,000,000 lseek(fd, 1, SEEK_CUR)
on one fd of a null_blk device, starting from offset 0, three runs
each:

	before: final offset 8000000, 8000000, 8000000
	after:  final offset 7981144, 7995894, 7989816

This is the same as what every other non-regular file using
generic_file_llseek_size() gets since v6.15, and read()/write() on a
shared block device fd never updated f_pos under a lock either, so it
may well be acceptable.  But it is a change in behaviour and not what
the commit message says.  Can the commit message say what actually
happens, and that the SEEK_CUR serialization goes away?  Trees without
da06e3c51794 (6.1.y, 6.6.y, 6.12.y) still take f_lock unconditionally
there, so the sentence is right for those and they keep the old
behaviour.

If the serialization should be kept, taking file->f_lock around the
SEEK_CUR update in blkdev_llseek() would do it without waiting for
I/O.

The rest looks right to me: i_size_read() doesn't need i_rwsem, the
bdev size is written under bd_size_lock, and nothing llseek touches is
changed by set_blocksize().  The Fixes: tag is correct.


-- 
Jens Axboe

