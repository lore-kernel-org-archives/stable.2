Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516305;
	b=4ULa3cYvn9p9IuUlucQiG2e7BsvwOZ/TK6ub66NGpk+eyJOHP9M4N94vggJoEfovn8Nk
	 NiGjOKrUNOvwTdf9d092DOdu3ccaSwIBRe+pDDU8Lt7svcqTNcF1nmrDO1iFccgWXtfU8
	 TMJhK2//nZvSyBztYFKcUajwwa08bvG3/ti891IBXSlq7YnuCvMCnjm2tbcKKFLR8+5dP
	 FkfGPjv4LGDeHoSawvFUBm5rlai1pqcmN8VdsULyA3FHH3Z/aeiyyPPfU3kTQaPTyuThh
	 Obna2Pswe7+eOZLcWO9LjI37PS5C4jg+sga/YRnEHqx3+aMPyRePgiGI9aZVP0OE2tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516305;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LEzBgLBYLib7FOMmlT70Vibz8XCXa1QcjKFG8xSzf/c=;
	b=rC3LugToB2xowkrYWicx2YZp9JPtFkRsVh/SpZjCZ84NWc0mwjeaJnCx+3BEpqmJNQtk
	 SQM9gQcfzbR8x3RavdxcfYUtRfkVk60mKBaUHL6VlVdW5k3bdLdVqe1fL0nyCUIeDh7xO
	 2/M9JlCv8Kv2SiCHMaDwayeYCKauO+He3znYYiL2paj0zcMTay9yJOe1D11+ba1fGNawW
	 XKLgFi30Y3uYHaVLJg8WnJw1HpPoIzdSGjVQLCd9BgQUtV0MuphJs0WSG5DlsQNY0s4iE
	 0cDI8/EiHwRo9kJRVG2acBJtN49/Qx5YZYAqwb+Ltkky/xq9malrJ3df2wtdh4kpiYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cky1ERnK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gbUP5LQw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF8F606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cky1ERnK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gbUP5LQw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797516303;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LEzBgLBYLib7FOMmlT70Vibz8XCXa1QcjKFG8xSzf/c=;
	b=cky1ERnK7QVt+I4TYJB/mhS5Fi48d5xWXJZrukh9agqu7XT/eKYqiQAFgCDdWbxnJtIKFk
	QgHmfZK68qKygeq/9/0TFJQL+Q8Z9X1LDD0e2BfSW6QzCfmD+mOiJ+/qSDFOrisy7HMP4k
	F3LeBdCBS/9856VsASBneNfO4YXvj6E=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-648-ux8WieA9P8WtnwhleZZGJA-1; Thu, 17 Dec 2026 14:04:25 +0000
X-MC-Unique: ux8WieA9P8WtnwhleZZGJA-1
X-Mimecast-MFC-AGG-ID: ux8WieA9P8WtnwhleZZGJA_1797516264
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4beee84c431so530621f8f.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797516264; x=1798121064; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LEzBgLBYLib7FOMmlT70Vibz8XCXa1QcjKFG8xSzf/c=;
        b=gbUP5LQw+gfePK7Xt6vZiJ+i4ZQXjht4BKwdX/EZRUmn9gjg6EneC7N5LM9+/IGBxx
         nT8dNtNR8dyF0R+IqIXDd6n0CriOkXQj3XtyoKcqtkHSG3nRguf3r1piMUDEiBNIgyJn
         t66GRTdUkVLoyPC3OUQYBkRQ20XhtjPL9kG0tQfjXoQam20yE+YKd1lDOH+PfPjzOz+i
         NoeVlRtfBwShu/pXHJw9BJt3TxAgp8kJWMH+GSTkE7rbj1WTOZTKx1FUUoag0blZZJz3
         CWzsmnpJ9soYbImQrU8lmPF5psgj+6NKv7Hn8wVQWpBVRE53lRUS0UCeW6wJfMsHq3PA
         MZ/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516264; x=1798121064;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LEzBgLBYLib7FOMmlT70Vibz8XCXa1QcjKFG8xSzf/c=;
        b=iefXD97jy6Bc8SL6T3FhLmmmyFzmkjpUu0TUeecB9zFSxW4/bRdSd55C2ku0wEMcCN
         ObBTypFAzIyW96EuQH8axdnZ9C+KDvfDhfVDIEVo4TdaWwZZoN1NCahKuHhRL5TBDKNw
         jY0lt1n91iRGxeFtRkS4UXQLFd1TdnUwhtwA6u97er33SCLk0oo1M0HEuGBEoVKtImG7
         AYfNAb6ITdD2PQbammjaAD9pVTFAZJMjIT562iA6fERvEa6I7yvlX4VrcFC3DTIZYeqf
         MLzhPTzp+2kozqFQ/bjvLQKn6JbIGy9ARhphr8KpO1RmWzTMk85kaAwbh5jI49TcVisp
         efnA==
X-Forwarded-Encrypted: i=1; AL+hErErGMsQ8jqeGjH7uigN5EEiAsa7ugY+SR19NTtIuYeZ5wEtJH1GAZWVzOEZ6I8OykoTb40AhP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0ZOq6a/hmnZOcdrVjv3Fy8ej5+frOuOwoGOs8vkVs9mumuke1
	9JkZ+TCnUVrcbnV7kp5Bsb43xxcPMji0gw1UkSgnjop4rXeRkiM/Jm0j8uHLlzgqJJX0qpzAk6o
	MvaS10136gRO6OSki6E+pLIs99VfyPxdDRC9o+nYTrgwmyTC0nr7G+i+Uig==
X-Gm-Gg: AZFdTZfaU5ymec3vndt2/zGNm2Kpg1cBcBieuSeu4pCY+yb4XFLMNJmgl2MFBkkMNmx
	wwKUs5NsMkBEc6Qe/ZM+LWDnWd0B1Kf486ti9dUh78sCHXPJwUPMhn/qw+56frQ7qoFKGWwLCuv
	tbeNtBHTJoeUsrUIcby24Qjx1l8Ola2J3SecyakV9119bQowXbMSug+EDLRVx6cDPqOkCJBn4xt
	lR7NnSTcA5lxYUKmNk+4ZEqshw17Brn9N8vDq18WSgNTH8x5KyIaKhKe652VBGfCy/QEclu+fj+
	s8ON1Xz/qbF6kcpV1AMQ6SP1FWnTv5LeoZPYPIK/J1KwWi8JTCLrX0aF8rw9Xi/Y8QuX95Sp98j
	juXr7M03uHCkFHZQC3xG1mivam2W1W2o05AyDN3T6jlv7j9jVDTvCqbMbI5Ce9cTMlYa9n/hJQS
	FRx4KxXCikUTrbZICE+xpL0ktj2hfoHNZVgededDkG6MqNR6uh+ilxkGo=
X-Received: by 2002:a05:6000:e83:b0:4e9:e0df:4262 with SMTP id ffacd0b85a97d-4eb8483b286mr5935776f8f.16.1797516263975;
        Thu, 17 Dec 2026 06:04:23 -0800 (PST)
X-Received: by 2002:a05:6000:e83:b0:4e9:e0df:4262 with SMTP id ffacd0b85a97d-4eb8483b286mr5935720f8f.16.1797516263513;
        Thu, 17 Dec 2026 06:04:23 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec982a2dcbsm2268922f8f.57.2026.12.17.06.04.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:04:23 -0800 (PST)
Message-ID: <ba35ff52-1fb5-472c-99ca-d91f2e029a49@redhat.com>
Date: Thu, 17 Dec 2026 15:04:21 +0100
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
Subject: Re: [PATCH net] net: re-notify tx_queue_len when a qdisc resize is
 rolled back
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 willemb@google.com, horms@kernel.org, tariqt@nvidia.com, eranbe@nvidia.com,
 jiri@resnulli.us, adrianox@gmail.com, stable@vger.kernel.org
References: <CORE-ATNO.v2.r0.20261209023921-1@mojatatu.com>
 <179714931335.3136.17764672995718412632@kernel.org>
 <39644d23-a985-4fbe-8746-51b4380374e5@redhat.com>
 <CAM0EoM=0POQh_NrWF7R4No_NSqR1r3XZqSz73OFYRavirQ59WQ@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CAM0EoM=0POQh_NrWF7R4No_NSqR1r3XZqSz73OFYRavirQ59WQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 14:25, Jamal Hadi Salim wrote:
> On Thu, Dec 17, 2026 at 6:34 AM Paolo Abeni <pabeni@redhat.com> wrote:
>>
>> On 12/13/26 09:08, netdev-bot+sashiko@kernel.org wrote:
>>> Thank you for your contribution! Sashiko AI review found 2 potential
>>> issue(s) to consider.
>>>
>>> Critical: 0 · High: 0 · Medium: 1 · Low: 1
>>>
>>> If you believe none of the issues are legitimate, please reply to each
>>> issue of Medium severity or higher and explain why the AI is wrong.
>>> If any of them are legitimate and you plan to respin, please let patchwork
>>> know by including "pw-bot: cr" as a separate line at the end of your reply
>>> (one such reply per series is enough).
>>>
>>> - [Medium] The rollback notification in `netif_change_tx_queue_len()`
>>>     (net/core/dev.c:10237) ignores its return value.
>>> - [Low] The re-notification is added on the shared `err_rollback` label
>>>     in `netif_change_tx_queue_len()` (net/core/dev.c), so it fires on both…
>>
>> I think both the above should be addressed; the `low` one using separate
>> rollback labels, and the `mid` one adding the mentioned warn.
> 
> Not sure how the scripts missed this sashiko message.
> 
> The low is actually asking for a commit message change (unless i
> missed something)?

It suggests a commit  message change, but I think that avoiding the
notification when reaching the rollback due to failed 1st notification
would be cleaner.

> On the medium:
> I would argue it is a best-effort rollback - even before this patch
> listeners were never told about the rollback at all. Re-notifying and
> reacting to that would be very invasive, for example
> tun/macvtap/ipvtap will have to allocate new rings again when already
> under memory pressure (which triggered this failure in the first
> place).
> 
> Would the following suffice (+ shows the patch changes)?
> 
>      err_rollback:
>                  netdev_err(dev, "refused to change device tx_queue_len\n");
>                  WRITE_ONCE(dev->tx_queue_len, orig_len);
>              +    if
> (notifier_to_errno(call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN,
> dev)))
>              +          netdev_warn(dev, "tx_queue_len rollback
> notification failed\n");
>              +   return res;
To me, yes.

/P
