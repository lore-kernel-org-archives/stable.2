Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840508;
	b=0tdgFTzqrucotQELAo6czIWIkLObhdrHWOlD8v6AXhU+4dCO0MXeme4wmkx2tjgTk+8h
	 ZHn4iLT/zdNsCFQ2g8uu2pKIJydbI+z+FQDCEmknsD6uPpdLMYiRAvf4SJgx3niAOI9Jt
	 PFqVVtphqR1eysOSG4mZQjFcc0sjEAfaXgDy9BlN06oe3Y16i00dkkLG7RCcCiMzV2ceN
	 EkjGwAXg8RRALqPBhOfVn5MebsCMBM57w67qug7MvGdlLOuNG1CehLgogxrytoKkX6bHc
	 D/8e6pfN9gounewg/sSYx/wvTaDEJmspVOQfmBLK24czSPf3S3a8OpiV6jvZj5f+F/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ymJF43kUdV6rBF1gnN6/ftY36CTzTGO+7M6rSO9Sp0w=;
	b=zUDf2OSm9Fm5s3Cnud+EaMgEk0kBAVH1fyMuSNMoqxlIlRDaxV7BHvwk28DSc0Y9/cyY
	 iD3gY/GaP1ng1KY8AkC4WJxt31TM3+TuGwcBcSOboSfrNBbBlCkCSgxXz0MG+BaJO3Qpb
	 R4mE4E0RpwBlmSjM3IV8Tl0IvtSjSCsxFiX+2V5ypFl6jcKhY7kIys5pMLpd/zLIR34vr
	 Dijm4YW+BXVL5a7VMZdChsViuEvzBkIUqh1nz9Lm8AFgacLenG0BxTQTHWf8RVn01fRRU
	 sR3989q+OiO9NoPhDbAgxtECsirSgMJr/8yBbnneAgwrLVknylpQu9g3tIrm5NqaFzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MBxJ0rra;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A59F606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A59F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MBxJ0rra
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5235be7be9so554391066b.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 00:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797840502; x=1798445302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ymJF43kUdV6rBF1gnN6/ftY36CTzTGO+7M6rSO9Sp0w=;
        b=MBxJ0rrag3nPJF3FNJ1AVICdAc40aBidBPCPiTYCjW9RfNUU1bWV+VlB10+VxZnxLF
         bIjD7FvWZiwrPiFYlp+wvJ9OIc7qdJp/YAXhId5zjbclPVFa6HS7k+RRcRxOGDQKew/l
         A8rLGEheaFZzsVsphd4mpTc5jq29kTZESOPZH+Ckhh564+/H0MmJuypBg9f1nr2rqLWT
         f8rEIiMPA6xFfm+e4f3i0ZBz1x6oHZLDHbr7DVaAjd2RTHTWyScI6rzpJirgolQkFALg
         E6RVU4lmY6HwfRLis1hjRyL/jDYVg9rTIbPtfjrm/u//Y6DWdfekZ9H3NNPWrrb7mOS3
         +LPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840502; x=1798445302;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ymJF43kUdV6rBF1gnN6/ftY36CTzTGO+7M6rSO9Sp0w=;
        b=ryNrXqNWfwHwg2rq8/KvqcY/LFpGC5SosMmAloGW9lNDGaUY+O0JxkoBhoHiYD50Q0
         KYyrc6fcF/dHxFLnwWXJND8xjFs/w/RqfNWp6LDHXDYaz5YuSFbTf0E3Qv1yhaKE75Vo
         BoTHVvNCVoYtyGTBCyqnXWqVoEqnBTRi+Bkn2QzYuGHTRCdVfPF9PJ1U5wHBJo3D6tEC
         KwPQocoIjBsDpFcdP5SHvNIora3MYtviZuUU+Hw05khpnZxIr1IhNK109TVt7llRjfMw
         q7HsxcquQdifY/n/kS1PDRtbAZrsPPj7BJyKccC53rSs8XdTYirpORjQRVdHMXf+A/zY
         duSA==
X-Forwarded-Encrypted: i=1; AL+hErE8VrJYLSIseQM5+h4Banp/0LbFY9bUZWCMwRiXg9O7jlVZdEOtXAwpl4jr6zgLZRX2F3q+n0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv9Z7f+YYkhRWNr7WZqKozCAVzdLaFwxR0LU8a3H+Zei7uHtxf
	E9OluE6p2HaIaqw3RxhheaRteyDhzPSgNaWe4EBV4RRUqcR0vj4VjYSdAM15JyzHy2o=
X-Gm-Gg: AZFdTZfCGhJQULkcYi0yVJ1SKmUayAv17EfUH4glEj8ROmMkkomU4Qivj3tZelZHipo
	Qp4uieHXgwvb3siFc0RDFroRdTc337UUs+k4n0V4GUAfZYjfvBCPIkyxdjXOuj7GkQl8xZ2aP/5
	bMu5s2SZywNaP1r3xbBTTsQAHV8lf9kCmcZ3kLbDyFlCjMZXtTNMVyKy1VxJx3Wva0OewAqApeT
	z6od0YUOTmjgRyShtSLYw/uxE/ed3rwXSuu4JYV3aEnJ8LzAhT+oQ1RmQDYVaS5Hzhd3a/GXKTW
	OqkXzdGZo9bxxwBJp5zFUSOzr7SkImKfvbRr4CB6tUc60tRSpyLNsec09UiiBtGcMjjTswusUbn
	spidVPde4wxXXej8yPJtjcwlU9UnCVtsqi1tMIQAr8InEKkZH15BJzrlZFFt4dIP/u2KBPb79O2
	XNNuIfYYQC2zdyJE/3rsBu2VIFtNTdJdkso6ZhqBPGTn8mnLYWf22LDNn055j1BVAC15YS0JAbS
	e1pR2SxJyvabM0OqAtLMtU6UYlju3A6+Zr0/uFMITGelnRWsuhoUcv1xZHp7jM77nVnkatLQmsk
	9DRzVdQr3XasnrStQCJaT1Le36DzhsFb+kUMDw9vj1asMi70CyksaFL8aH97Jt33X5HOjnoJuDV
	o7pLFclYu/NuQL3XiK2yto5ocqAWqWZVkJLe8BV2JB9ihmd0rNRu7hpainlTw9xPrN1jgO+1aWy
	oO99M9pMz8
X-Received: by 2002:a17:907:72c7:b0:c52:5165:9f15 with SMTP id a640c23a62f3a-c599c71f82dmr334263366b.33.1797840501664;
        Mon, 21 Dec 2026 00:08:21 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm9300467a91.1.2026.12.21.00.08.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:08:20 -0800 (PST)
Message-ID: <ec05d994-83d7-4cd2-8d9f-16d1aef76882@clyso.com>
Date: Mon, 21 Dec 2026 09:08:16 +0100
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
Subject: Re: [PATCH v3 0/4] ceph: don't block the monitor dispatch on s_mutex
 in check_new_map()
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
 <20261218194641.4056932-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218194641.4056932-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Fri, Dec 18, 2026 at 07:46:41PM +0000, Alex Markuze wrote:
 > The -ENOSPC change also disables the next map-driven retry.
 > send_mds_reconnect() clears NEED_RECONNECT before encoding, and
 > fail_restore sets was_needed to false on -ENOSPC. That leaves the
 > session in RESTARTING, but check_new_map() now tests NEED_RECONNECT
 > instead. If the rank goes active at the same address, we won't retry
 > even if the payload now fits. Requests can stay on s_waiting.
 >
 > Please keep NEED_RECONNECT set after that failure and suppress the
 > periodic retry separately, so a rank state change can still trigger
 > the reconnect.

Hi Alex,

You are right, thanks.  I reproduced it on a vstart cluster (one
active MDS, two standbys, mds_reconnect_timeout 20) with a test-only
hook that fails the reconnect build once with -ENOSPC after a failover
of rank 0.  With v3 the client did not retry on the up:rejoin map; it
only came back because the MDS evicted it and the reset of the
connection reconnected (denied).  The tree before the series retries
on that map.

v4 keeps NEED_RECONNECT set after a failed build and suppresses the
same-state retries with a separate bit, as you suggest.  With the same
hook it retries on the up:rejoin map, like the tree before the series.

Testing that turned up more, which v4 also changes:

- The periodic retry from delayed_work() wasn't limited to -ENOMEM.
   Every attempt resends the unsafe requests and cap flushes before it
   fails, and the MDS extends up:reconnect while it hears from a client
   (Server::reconnect_tick()).  With an unacked cap flush and a build
   that always fails with -EIO, v3 retried every 5 s (17 attempts in
   75 s) and the MDS stayed in up:reconnect until the hook was turned
   off.  In v4 only -ENOMEM is retried in the same state, and in
   up:reconnect at most three times; any other failure waits for the
   rank to move on, as before.  With -ENOMEM on every build v4 makes 3
   attempts in up:reconnect and the MDS leaves it after 27 s; once the
   rank is past it, the attempts go on until the build works.

- A build that fails the same way again once the rank is past
   up:reconnect (-EIO, -ENOSPC on every build) left the session
   RESTARTING for good, before the series as well: nothing goes out,
   so the CLOSE that ends a denied reconnect never comes, and requests
   for the rank and a umount wait until the rank restarts.  A new patch
   closes the session there, as that CLOSE would.  The -EIO run now
   makes 2 attempts (the tree before the series made 4), the MDS leaves
   up:reconnect after 23.5 s (27 s before the series), and a mkdir after
   it opens a new session and returns at once, where it hung before.
   (It returns ESTALE when the creates just before the failover were
   still unsafe: no reconnect replays them, and the new daemon hands
   their inode numbers out again.  A reconnect the MDS denies does the
   same, also before the series.)

- A reconnect that fails once the rank is already past up:reconnect
   (the client learned of the restart late) was never retried, before
   the series as well.  I made the client drop the mdsmaps until the new
   daemon was up:active and failed that reconnect once with -ENOMEM: the
   session stayed RESTARTING and a mkdir hung.  A new patch lets
   delayed_work() retry it there; the MDS then answers with a CLOSE and
   the mkdir completes.

- A REQUEST_OPEN that can't be built (-ENOMEM) left the session in
   OPENING with nothing on its way, and every later request for the
   rank waited on it (also before the series).  A new patch builds the
   message before it changes the state.

- Two more ways a session waited for good, before the series as well.
   A forced close (recover_session=clean) while a reconnect was owed and
   the new daemon still in up:replay left the session CLOSING, then
   OPENING, on the connection the move had closed; a new patch drops the
   session there.  A reconnect after a peer reset that couldn't be built
   was never retried; a new patch handles it like one after a move.  In
   both a mkdir hung before and returns now.

- Patch 3 of v3 sent a kicked async create again on a new session once
   its session was closed.  The MDS purges and then frees the inode
   numbers a closed session was delegated; when another client got that
   number meanwhile, a tentacle MDS asserted in
   InoTable::project_alloc_id(), and so did the daemon that took over
   the rank; main since df466e8568d creates the inode under another
   number.  v4 fails such a create with -EIO.

A single -ENOMEM in up:reconnect is still retried before the timeout
(the client reconnects; before the series it was evicted), and after
the -ENOSPC a second failover during up:reconnect reconnects to the
new daemon.  All runs are on a KASAN + lockdep kernel, with no KASAN
or lockdep reports.

I will send v4 with these changes.

Thanks,
Xiubo
