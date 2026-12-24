Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076171;
	b=u+43EJkkWdqErdccHjRii65wjhyH8KJ7Jwk6Yr9rDV6mC1rkBcNAoqgW4/VhjxRGSuFw
	 oKd1eU8IZ7QGHyGpdV2/T//mVPTaFG5xIs80DVFoL9KpYj3qEsLXmyi9BUbaTZrpSkcv3
	 582nxopqLRaCh5HQwZHRwnZ4v0+bWUgT25Rcjx6Cd5Uo5rxME3IkqUqsGW1DqqZJQfmwZ
	 qP9MKxI/P41rsSwYMPRR8y8/oqKA7vKlL98HDKCeU9MaqZSwkbeUSMfla62s+2wHgMwkK
	 7yfagC2aY81xq2pVZwFR59BgGEGFhQkCTvuesxUvabqrEZix4SCu8fKfbkodPi5Ecaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qs2RJHkTVkokcjRO50OhFNAhaYcjvOWbKhrZQaP9R/Q=;
	b=mFMBCkWtiyDNOuQMbRPp8PpdTjGAiW8u3wyx7vVrWm5v8kSl1M/0tHBc9KPbBgH20vTW
	 qFcf6IUViwFg5Ul2MrXk8Cm3Hibe+XIj4rNPaoYwtp6vwSCkIeAYQt6R+KV/TTK0KEzQL
	 e+r4LuA9TXhQ30PJKy87BbEgMWT6jbG7wojpDx35FtIal7OZRBhuoewGu9wEf6wUnTmit
	 uQUMUboq0sA5TTncW2dV38m9++GKg2I/ml9r1Y349rVan6HSvI7wBDC6qI1S3SruoV6HI
	 hsFnrhlD0oiTFYhVxGwYhCRYkVh1pSgbIsqjq0Fvctm+wxUMviSey1YAZ93xLkFCicQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="JAE7p/Rq";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3E7606A686
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 01:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3E7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JAE7p/Rq
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so22434505e9.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 17:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798076169; x=1798680969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qs2RJHkTVkokcjRO50OhFNAhaYcjvOWbKhrZQaP9R/Q=;
        b=JAE7p/RqHnE4LBigJcpBbQIEsPuAGQ3Ciwqm8DU/gN3vAABRjTA14RdHCi0HqIoHrQ
         4cz8WGqWo6M8hn0asJ7lc0glJnVM+pco3oFKVyiTR5nTRVS76F9tWCBKpwEtrormSn4q
         ibdqfw3FfoPmQyqtx+ZyUxERtpbDeVOtH7X5hSNz/hwoLX5dI4/59e1oDK1iL5arcLo7
         jFk/1ehpXLv3PSlwVBO1dauE/qIfgbRPdZBDkcBI6xsMqvMffh+WNcuwChWdS4e2lCQ8
         Z0+KRy7MCtMDHCVht2kzCyfj5FQFkJIaQkufAS8lUhk/pk/XvIJ2mB6MuksFrzQ/7UmL
         AQLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076169; x=1798680969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qs2RJHkTVkokcjRO50OhFNAhaYcjvOWbKhrZQaP9R/Q=;
        b=l2f6ADFXQTZzLxuHsf7W0nVG2mvrSLKOseI3nr3qTca//hnhuiDJqOWZanfLmNXJq3
         gkqjk65uUwVA2+aXHc3GAcdl7LnriUGKy28olmCc8HdEULYq4NWXPehmwJhFSPEDumzI
         xJJJQPGqY1F1YcyC+0zhirqR6ABcAa8L06qHXHb7x+laAVEXJJkvykxEZ44Y5HUV0jaB
         ECTTPUVeHM4HR/2tkYvQs0xfrteX5SLaWLoad69ggz2VIXuYgDfy4LaL5WqkGBiej4ze
         WNB+f6n9Z0Lf5ah0M+LHu4hjD9GkQprx4nZXXp5NRp+yVR7fWkSFdB3ASxA9am5Q58n0
         9dvw==
X-Forwarded-Encrypted: i=1; AL+hErGGj/HmtD3MO5metBW2PQ/3XItqyXjWlsXFI/k0AoeS72FuFLxLCoDJGzvO569+JvsuL2Yy9Ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGFwOdoBkiRKPSyrhRhIK1co8j5YecpZQkrPGm3XTxkdLP84o9
	AYGeiPkMG561AAfnk5rdRGp+3NqQCRkm7MUkNfQgV3/X9h+A0rco9y5OVr4CBlgedGo=
X-Gm-Gg: AZFdTZfC7nWGVYYTjc16wPKIQ5pwgAn/J+96LkeNTMPUlYtmBD3VdC1pNLdbznaqoPl
	uE4OAWUIr5eHNP6spkeV7t4JoUR70wSHkUwgIEs3jEHdZB6VgcnomRV388evdy3ay+BeqtewInY
	MQkKxC5sZnzbEUXCEDKA1Hze7TrTZKIIo0RimEMyZGeE8APzuHaw9rHy/zLmP8qB6TW/1KewisS
	vy06MkG4xPjdg/f2uHHrOIF2MrjODk1uqrDWQjIGuSZg4MZt9pCUHcXJzqf1gOmEt7nfiSgbdu6
	0ECo3XdpBWQIpjk2i8coqRAhak4MnzURzJptHoEWYagqnf2Hei/CJ/YRaLULU4EekVHfU1f5Lcu
	37ubMnrGD6bJGOJc01L2Z4pf0wJGtbfwQP/x/ld1BfqsaCk2LkO8+j4cgmHRTybu7NJHGA2Vd/R
	dkTScJu0yT/sDPvNnxu1HtIm16kyGkTLJeE46v6miYUvH2DBqgWSBwqaLroyRMQ1gn2wjZL17/z
	BUihPOfYRY7DzcT1JTTI0wep4H0UsAY2wYa0/vtE7qvewvrNxeODCmAXh7LjSi6bxeGSGNn3Ylh
	RM7AgcI5yYQevLJ/raMyzjSUqErFXsmkP9+qxUYZKOGytq+fqdeNlmkyfZFgh4Kuqua9juO455b
	wBSt/Lh/5iuRkE7g5N7wUdkT0uu5VpbjvhOgVpBM0q5pQa1PTlq1sg0PpP2FBVFYbFl2GoqKFWW
	wTtZ+8nzMJH85HJKMdgzDGldf8l4gV
X-Received: by 2002:a05:600c:4e54:b0:4bd:c354:387f with SMTP id 5b1f17b1804b1-4bdcf8be555mr122003945e9.27.1798076168840;
        Wed, 23 Dec 2026 17:36:08 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm25655019a91.16.2026.12.23.17.36.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 17:36:07 -0800 (PST)
Message-ID: <553611cd-21a4-4d6c-a2cc-1b0d4a870543@clyso.com>
Date: Thu, 24 Dec 2026 02:36:02 +0100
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
Subject: Re: [PATCH] libceph: don't send a paused request when a backoff is
 lifted
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261221-libceph-backoff-unblock-pause-v1-1-60f6ea7ca0c7@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221-libceph-backoff-unblock-pause-v1-1-60f6ea7ca0c7@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Alex，

On 12/21/26 4:58 PM, Alex Ainscow via B4 Relay wrote:
> From: Alex Ainscow <aainscow@uk.ibm.com>
> 
> handle_backoff_unblock() sends every request in the range of the
> backoff that was lifted, including paused ones: requests held because
> the osdmap has PAUSEWR or PAUSERD, because the cluster or their pool is
> full, or because the client's osdmap is older than the epoch barrier.
> send_request() then clears the pause and the request goes out.  OSDs
> don't check the pause flags, so a write held by "ceph osd set pause" is
> applied while the pause is still on, as soon as an OSD lifts a backoff
> on its PG (for example once the PG is active again after falling below
> min_size).
> 
> Skip paused requests there, as kick_requests() and kick_osd_requests()
> already do: they are sent when the osdmap that unpauses them arrives.
> 
> Written with the help of Claude Code, an AI coding assistant.
> 
> Reported-by: Alex Markuze <amarkuze@redhat.com>
> Link: https://lore.kernel.org/r/20261218161255.4032691-1-amarkuze@redhat.com
> Fixes: a02a946dfe96 ("libceph: respect RADOS_BACKOFF backoffs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
> ---
> Alex Markuze found this in review of the EC direct reads and pool
> migration series: handle_backoff_unblock() sends the requests in the
> lifted backoff's range even when they are paused.
> 
> Tested on the ceph-client testing branch (52117d176e39) in a QEMU guest
> against a Ceph main cluster: an RBD image whose data pool has one PG,
> two of the PG's three OSDs stopped so that the PG is peered but not
> active and a read of it is backed off, then "ceph osd set pause" and a
> write to the PG, held by the pause, then the OSDs started again.
> Without the patch the write completes while the client's osdmap still
> has the pause flags, as soon as the OSD lifts the backoff, and the
> object holds the new data.  With it the write completes only after
> "ceph osd unset pause".
> ---
>   net/ceph/osd_client.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
> index 683695e38ffb..3de4da9f2aef 100644
> --- a/net/ceph/osd_client.c
> +++ b/net/ceph/osd_client.c
> @@ -4672,10 +4672,12 @@ static void handle_backoff_unblock(struct ceph_osd *osd,
>   			 * Match against @m, not @backoff -- the PG may
>   			 * have split on the OSD.
>   			 */
> -			if (target_contained_by(&req->r_t, m->begin, m->end)) {
> +			if (target_contained_by(&req->r_t, m->begin, m->end) &&

Thanks, the fix works for reads and writes. There is one side effect:
it also skips linger requests, so an existing bug with watches on a full
pool, which your patch does not introduce, now shows up after a backoff
too.

I tested on testing (52117d176e39) with a krbd image and a real PG
backoff (osd_backoff_on_peering, the replica stopped under nodown,
"ceph pg repeer").

Reads and writes: with "ceph osd pause" set before the write, with it
set after the write was already held by the backoff, and with the pool
over its quota, the parent sends the paused write at the unblock and it
completes. With the patch it stays queued and completes after the
unpause, or once the quota is removed.

Watch: with the pool over its quota, the new interval makes
send_linger() queue a watch RECONNECT, which is paused because the
watch is a write. The parent sends it at the unblock:

   unblock osd0 id 2 tid 170 linger paused 1 contained 1
   send_request tid 170 osd0 linger paused 1

With the patch it is skipped, but send_linger_ping() only looks at
PAUSERD, so the next ping still goes out. The OSD answers -ETIMEDOUT
because the watch has not reconnected:

   unblock osd1 id 2 tid 138 linger paused 1 contained 1
   send_request tid 140 osd1 ping paused 1
   rbd: rbd0: encountered watch error: -110

rbd then registers a new watch only after the pool is no longer full.

The bug itself is not from this patch. Without a backoff, a new interval
while the pool is full gives the same -110 on the parent, because the
RECONNECT is held there too. What changes is the case with a backoff:

                                    parent         with this patch
   full pool, no backoff            -110 (1 run)   -110 (1 run)
   full pool, backoff + unblock     ok (3 runs)    -110 (3 runs)

The parent only gets away with it in the second case because the unblock
path ignores the pause and happens to send the RECONNECT as well.

The cause is that the RECONNECT is held on a full pool, in both
__submit_request() and target_should_be_paused(), while the pings are
not. The OSD does accept a RECONNECT on a full pool: in the three parent
runs with a backoff it went out while the pool was full and the watch
stayed fine.

Could you fix that here as well, so that a watch survives a new interval
on a full pool both with and without a backoff? As this is marked for
stable, I'd rather not have the backoff case regress in between.

Note that only exempting linger requests at the unblock is not enough:

			if (target_contained_by(&req->r_t, m->begin, m->end) &&
			    (!req->r_t.paused || req->r_linger)) {

I tried this. The error is gone in three runs with a backoff, but
without one I still get the -110.

Thanks,
Xiubo


> +			    !req->r_t.paused) {
>   				/*
>   				 * If no other installed backoff applies,
> -				 * resend.
> +				 * resend.  A paused request is sent when the
> +				 * osdmap that unpauses it arrives.
>   				 */
>   				send_request(req);
>   			}
> 
> ---
> base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
> change-id: 20261219-libceph-backoff-unblock-pause-f495336b4e39
> 
> Best regards,
> --
> Alex Ainscow <aainscow@uk.ibm.com>
> 
> 

