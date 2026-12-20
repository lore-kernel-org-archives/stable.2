Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.40.151.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785771;
	b=LqG1eHw+cq3mlC+/zhsS2H55um9uBk+2ykJ6FrSIok1lDmqhsybfP2U6L/yDYgL+eXQ9
	 kaVgVWbMKzP7PFmIloB33HfF2U4OhcEV6pRU+gEgPwFJdpvbaDXy0SmauoVjm+mmMCa76
	 AWKyXzszo34+h9Cg18DeaerdX3pQLtYRyHSvs/QomOwmMBLvIYk1mFmA30PuJLwtM3kvI
	 BP+aAWidC0KlY6m3Cad+X2aflt+PfS1qpYhyxmznJKohaW7VagxF5YBgkcGMiBlU4L/xo
	 36MWcKZYKdGqhSb8QTzXckoplhUOHRhiVzjHI1Aa+DDILHI9qg3fYxcaOPmtX9leeaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785771;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=UjKbSa/QpEQtpoz7JvB9vGp0gvB5hbgkv7zytbCK66I=;
	b=J3m/MpjkeGcX13M8c9+IA+g8/800CLTwK7/b1vpDJIMmHJ66mDWUet3JTNdAAB0VMKHX
	 Y/dNp9GppklkMPXvg5rkau81f/6W7l2by+8R12myeYDykKaIXzec9jXCqNxQHYNK70QsE
	 Of08VtPi3nsOSwXtxTiS4PlxDH3FgcevmpjBUtF8mmFyrc1XkGJCxjwiT+n1MoYkpJtOy
	 q9s3GVmVyC43ZJEk4BIAbGoqLe2N/277JR3k37+RsTwoK37BTlppFgerGyaF+AlUFGpHx
	 nzNiOx2SraHqgabavDjPON/PbSUuGFvBcG0/lFnszg8K0qMV9Rr9EhQfbOROyU0c27A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ehuk.net;
	spf=pass smtp.mailfrom=ehuk.net;
	dkim=pass header.d=ehuk.net header.i=@ehuk.net header.a=rsa-sha256 header.s=default header.b=I87ViUst;
	arc=none smtp.remote-ip=78.40.151.100
Received: from james.steelbluetech.co.uk (james.steelbluetech.co.uk [78.40.151.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FBC606A31A;
	Sun, 20 Dec 2026 16:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6FBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ehuk.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ehuk.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ehuk.net header.i=@ehuk.net header.a=rsa-sha256 header.s=default header.b=I87ViUst
Received: from [10.0.5.25] (tv.ehuk.net [10.0.5.25])
	by james.steelbluetech.co.uk (Postfix) with ESMTP id E0FCBBFC1C;
	Sun, 20 Dec 2026 16:56:02 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.10.3 james.steelbluetech.co.uk E0FCBBFC1C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ehuk.net; s=default;
	t=1797785762; bh=UjKbSa/QpEQtpoz7JvB9vGp0gvB5hbgkv7zytbCK66I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=I87ViUstczfGCAcvvYzCEIVwob6EQevCC89XdE+Xyu+Bqm2U6aV8cdJUoZIkPUdDj
	 B8ZPtZprwAfrB2Er21LQv7p+3AEHgcX6dgN5EE+xuvr09YufGR0NZLmvbxN8ugfLKz
	 /u6woGm7xLUPYYuf745IdrzkXiep5AgxwemeBtCrWskQ7r1lxyYtAJjeYcKyNz94rI
	 IFOm8FjaT2yZigdmMb2vm6hp7XVDf3vQNvM2N314EhoMkmUqJhL4G3z9deMtGXjtK5
	 jbcc59sTf9IosEIXv7uZJhbzAEi5LsA6EiBOzCPfkH/nzpt0/yM6hMbCih8L9y1J0u
	 qIreV4Crbtc1g==
Message-ID: <6b76ddcf-e1b2-48c2-8c57-c14df2089b69@ehuk.net>
Date: Sun, 20 Dec 2026 16:56:02 +0000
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
Subject: Re: 6.18.69 - ICMP ping often not working
To: Greg KH <gregkh@linuxfoundation.org>, Athanasius <link@miggy.org>
Cc: linux-kernel <linux-kernel@vger.kernel.org>, stable@vger.kernel.org,
 Eric Dumazet <edumazet@google.com>
References: <ayfMlkuF8_AEwBTu@fysh.org> <ayfTFa3GoLvawX9Q@fysh.org>
 <ayfmTFw25UJr8kmh@fysh.org> <2026122023-backward-repent-c736@gregkh>
 <ayf0z1B098KjhKep@fysh.org> <2026122049-raven-hurling-c660@gregkh>
 <2026122017-jackal-earwig-87f1@gregkh>
Content-Language: en-GB, es-ES
From: Eddie Chapman <eddie@ehuk.net>
In-Reply-To: <2026122017-jackal-earwig-87f1@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang

On 20/12/2026 16:32, Greg KH wrote:
> On Sun, Dec 20, 2026 at 04:47:16PM +0100, Greg KH wrote:
>> On Sun, Dec 20, 2026 at 03:31:27PM +0000, Athanasius wrote:
>>> On Sun, Dec 20, 2026 at 04:25:58PM +0100, Greg KH wrote:
>>>> On Sun, Dec 20, 2026 at 02:29:32PM +0000, Athanasius wrote:
>>>>> On Sun, Dec 20, 2026 at 01:07:33PM +0000, Athanasius wrote:
>>>>>> On Sun, Dec 20, 2026 at 12:39:50PM +0000, Athanasius wrote:
>>>>>>>    I'm not currently subscribed to either list, so please CC.
>>>>>>>
>>>>>>>    I rebooted a KVM host and its guests to 6.18.69 this morning.
>>>>>>>
>>>>>>>    icinga2, running in one of the guests started complaining it couldn't
>>>>>>> ping various hosts, both remote and local.   Initially this appeared to
>>>>>>> only affect ICMPv6, but then IPv4 as also affected.
>>>>>>
>>>>>>    Initial testing with 6.18.68 shows the problem is not present.
>>>>>
>>>>>    Git bisect points the finger at aef506d0978dba68206e2b167757ac44ad4ffd2a
>>>>>
>>>>>    NB: Sometimes I got a *single* icmpv6 reply come through at the start
>>>>> of a ping then nothing more.  Also, the VM I used to quickly smoke test
>>>>> each bisection (because it's none user facing) occasionally couldn't
>>>>> ping an RFC 1918 IPv4 address *on itself*.
>>>>>
>>>>>    I'm going to run up a modified 6.18.69 without the above patch now to
>>>>> double-check.
>>>>
>>>> If you could verify that a revert of this fixes the issue, please let us
>>>> know.
>>>>
>>>> I swore I saw another report of this, but can't find it anywhere...
>>>
>>>    Yes, reverting:
>>>
>>> 	613a9d413557bbd88e6d0e8895c9a33a2f256e25 (dependency of)
>>> 	71b18200f1937d4f69c3a4b17466fe5fb5b12f58
>>>
>>> has resulted in a working kernel.
>>
>>
>> Odd git ids, don't know where they came from, but I can get the right
>> ones...
>>
>>>    Presumably something about this change affects virtio network devices,
>>> not just tun.  One of the VMs has some tun devices, but it's not the one
>>> I originally saw the issue on.
>>
>> ok, let me do some reverts and push out an update, thanks for the
>> report.
> 
> Now released 6.18.70 with these reverted, thanks for the testing and
> letting us know.
> 
> greg k-h

Greg, I think the other report you saw somewhere but couldn't locate 
might be this regression report sent to the stable list yesterday:

From: Daniel Suchy <danny@danysek.cz>
Subject: [REGRESSION] Linux 6.18.69: ICMP/ICMPv6 RAW socket receive broken
Date: Sat, 19 Dec 2026 19:47:23 +0100
Message-ID: <a8c58e67-97be-4a33-b145-cf3925eebe10@danysek.cz>

The regression can be fixed by applying prerequisite upstream commit 
734ea7e324ad1cee2a21f909f756b5e2d903a224. I tested this yesterday myself 
by applying that on top of 6.18.69 and updated two physical kvm host 
servers with it very early this morning. No problems observed so far.

I see Eric replied on that thread with a backport a short time ago.

Of course reverting as you've done in 6.18.70 also resolves it.

Eddie
