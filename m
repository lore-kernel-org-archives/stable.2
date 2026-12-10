Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891785;
	b=Fy2tIpXN3AbZ/qbxZyjlSoMbq/cGOIFOlvwjbKGFz3hX2rdUs2DmnT/w0N0+usd2Ot42
	 fap96VEQrBLrv2wBTqfLEvjCeJFbcxyka4v38t0z7YQd7FfU7CBqYROWStDLeCwVluJBC
	 fh/lGv5GNcF8qUDQERBEQzN+4Q8GeTQ3LFZHLO/H91Up56O0eJTUmwfFE6GLGikKrTUVG
	 oFhN7NSf0lxZILqE7s3dsPZlbFZBdErCRciuQ/Trw6l1UVEbkjhQpiHV2CIvR90CroTe1
	 uAEVpavilv0Wz37WPLegoZijzThtAsCZ25mpQijcpLvXQfz3Fb8TClan3ySr7amMs6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891785;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lSWf9j6uJKquQvSoUTDSG6OJt2Mkdx5re85WzVAQ8JM=;
	b=XYsznAdQYrYh/G2bPJlqyiHTqbLhDd3y9cIAgCGnKswXiufoibSc8TqKBZHJy69IpyL+
	 GgHEKsLr+7siCDIb7pmCVMtdMM1Ynm6xnqH5MP4yQ0r3b4jS+qpt7FzE9cSFHOU38VqVE
	 tcfjQrP8wcMLKeTd3JIsMHGlK8fSdz0rGk5MKTrlPyn38Fg0zZX7xw50xgO5DmJ1P2pWX
	 ZocKyIWNjYiLyDUU2y1z9P3Gg+wkd1PySqayGpB57Y17W7s4Vluw3JHnZPE8x8sVjFOog
	 FO9tkkeY2npaosrzrxQIhvhqITxbB7cX52Yy0oqJhg7+z3drYgVmvkDpoZ+Vc/Ipkhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="hty4qz/p";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IAyA6UNw;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7352B606A682
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7352B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hty4qz/p;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IAyA6UNw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796891783;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lSWf9j6uJKquQvSoUTDSG6OJt2Mkdx5re85WzVAQ8JM=;
	b=hty4qz/peaM4sdpgzZc1M8FGw/ifI3YdmYv+GVSLYnqpz1LkevMSpx6rJIN1bmcR7BEqwL
	PvCZ3/R+g+GyB1GVi6aF5wYnoNHM9RcN4ZnBlLWZ30QHvnFwNNdrS19HwtAzkRO0HFDPSk
	DY+EBUso9SM53sl88qLDgRyHlkkhEtk=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-437-4NLCuDpJNN6BCpd-aC2EIg-1; Thu, 10 Dec 2026 08:36:18 +0000
X-MC-Unique: 4NLCuDpJNN6BCpd-aC2EIg-1
X-Mimecast-MFC-AGG-ID: 4NLCuDpJNN6BCpd-aC2EIg_1796891777
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a82fb7e71eso1156029f8f.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796891777; x=1797496577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSWf9j6uJKquQvSoUTDSG6OJt2Mkdx5re85WzVAQ8JM=;
        b=IAyA6UNw/ZAKxcOsfWBMlHCbSas862jSBg8F4NzJexkGrRDqnn15BksuyUAhMii81B
         rLeQdVhL5pvbbtPvQAEguEnwrgXzn2EqYzwBTyDCmSBdr4fcYRPEz1Zwcccx+TWlnuXH
         s1tMoQEiFzoKStOGiaRc8CzlxyHw/CiIxvaEW5ZD1CgpAZnxuQTNYBsqSpCLwh5puqL1
         3ym89Mkbm02IDvF1WZtET6jVK5jYvig9zGI+FiCrI8qfX4y5y4NbUQiXIZ2ny5mFCQ4o
         J5XtlFZA0358QkW9FlQQsEo/dgTPPtn9NtelgPxBKWOF4QRObvUW5U20dkDKSIQRwK8H
         na3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891777; x=1797496577;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSWf9j6uJKquQvSoUTDSG6OJt2Mkdx5re85WzVAQ8JM=;
        b=gvNTQwRVDssXU1KluOZMJNaFoo/bAVvk8Y0QVddMTOv4hPAN3PDj03OgtqOAbbbkus
         Wg71AAFbjHlhstX7RMWa/NN/fzrICr4WOzTZSpGuWIBHuIc1F6I5PEkPplCY5PkTgaZ+
         orTJ5nEr6khl2+CrfacmHjGusKoKIXDNUEAVHdrAT5dKr5bpGIMjYMP5tTMhWy11kMnv
         vHyMbbPj9QYl95vLxSExPl+zRH4QAhnrgQ6YXC/lMzRz1g3q1womPARh4y/yaNH/gULG
         qrip2Vgvd23F9n9dK170w11Ig9yHBTZ6r/g9NGnIDyUvmzFwqjDREAuJoWy3KiaOsTLK
         Z6dQ==
X-Forwarded-Encrypted: i=1; AL+hErFmeeVKoR+QCQb8gjX8cxTTElXZ9qPE1kxnTw0e6N+n6RR2VsbQmB2JmpCvLTHNFNGM15bxAOg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSVPxrkfVCXZ95m5IlIi1skKz/s1SVv5/VjD/Xouy2ZGAD4Jg0
	8XcxzOcWXfYScaoD1m5/vtT3GBEoP1M/WzFnmoXeyVGPguuqXj/cprUnFKncs/ZNL78Iv/7/Xv3
	nW2yOfAgnGh6OnyqLTWosv6QYJY/BlzpDFhC5M8qX5QB4e1bV4WFT0UONqg==
X-Gm-Gg: AZFdTZcs7Z1RpR/qkEwA1BLdnC/UAZsiSx+CkcOgzeQHQY64SQDPCH+tTm6PqpIFUt6
	wPsOWKt2d+hUOx1SnjnXZQUk+bN3BFy0rzYZigJla7C4DZOGG6fxGDVGEMGd6SwllA0pFO1UXLZ
	1/rRiN07TfXNTVsRfm7AH79fTZKNAPdd/gXLJEcg8m0+HOehegfSen8V6ArI6P3LaetyRWobGXj
	WeqFpJVFlLisjRJJwlFhHAP2qcJPydk0l+5hJ+Cq902vznBGqSdyhcGE07y7gRlzR84Vy7JJnO1
	4Gs/aQK/xYKNW9lGoZXReP+dN7qOBnBepFK4kYtlJlJw+FGp+WIKSxetr/aDgedOcaJKBiEc90l
	ECz+CJnbq6o6dyQxAZqatBOCk5IDeN7iHVj89pPfbfRsZtJRWomRB/TScdcVRx7sAED2Be99ODZ
	i8dyoJ5qs2gKK9cX3hsAvnz67vxCB6lwAex4WcoHRC3HNy
X-Received: by 2002:a05:6000:420c:b0:494:6f49:246d with SMTP id ffacd0b85a97d-4e04c0205c6mr8715970f8f.24.1796891777136;
        Thu, 10 Dec 2026 00:36:17 -0800 (PST)
X-Received: by 2002:a05:6000:420c:b0:494:6f49:246d with SMTP id ffacd0b85a97d-4e04c0205c6mr8715915f8f.24.1796891776594;
        Thu, 10 Dec 2026 00:36:16 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm11661766f8f.44.2026.12.10.00.36.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:36:15 -0800 (PST)
Message-ID: <147621eb-ac7b-4e70-9063-5858b6df3516@redhat.com>
Date: Thu, 10 Dec 2026 09:36:14 +0100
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
Subject: Re: [PATCH net v5] ice: fix Tx hang dump using stale tx_buf[0].skb
To: Vincent Choiniere <choiniere.vincent@hydroquebec.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Simon Horman <horms@kernel.org>, Matt Fleming <mfleming@cloudflare.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>, stable@vger.kernel.org
References: <20261203-ice-tx-hang-dump-v5-v5-1-4a8c5e9257fa@hydroquebec.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261203-ice-tx-hang-dump-v5-v5-1-4a8c5e9257fa@hydroquebec.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 22:54, Vincent Choiniere wrote:
> ice_tx_hang_reporter_dump() always reads tx_ring->tx_buf[0].skb,
> regardless of next_to_clean. The Tx cleanup path frees the skb and
> marks the buffer empty without clearing the skb pointer, so slot 0 can
> hold a stale pointer. A NULL check alone does not cover this, and
> devlink_fmsg_dump_skb() can fault on the freed skb.
> 
> Using tx_buf[next_to_clean] alone does not fix the lifetime issues.
> The dump runs from the service task without synchronization with Tx
> cleanup or ring replacement:
> 
> - ice_clean_tx_irq() can free the skb at next_to_clean while the
>    report is being prepared. It calls napi_consume_skb() before
>    marking the buffer empty.
> - The ring saved by ice_tx_timeout() can be replaced or freed before
>    the service task runs. ethtool -G replaces the ring contents and
>    frees tx_buf and desc, while ethtool -L can free whole rings.
> 
> Record the queue index, next_to_clean and next_to_use at timeout time.
> Before reporting, take RTNL and check that the timeout was on the PF
> VSI, that the VSI is up and that the timed-out queue still maps to the
> saved ring. A freed ring can be reused for another queue, so a pointer
> match alone is not enough. Copy the descriptors and IRQ name while the
> ring storage is protected against replacement. If the check fails or
> the copy cannot be made, report only the values recorded at timeout
> time.
> 
> As before this patch, a successful snapshot shows the ring when the
> report is generated. A reset of the same queue after the timeout, for
> example by ethtool -G or an MTU change, is not detected.
> 
> Tx cleanup can still run while the ring state is copied, so do not
> dereference the skb. Retain only its pointer value in the dump and
> remove the skb contents.
> 
> Release RTNL before calling devlink_health_report(), which takes the
> devlink instance lock. Build the dump from the copied data and free
> the descriptor copy after reporting.
> 
> This leaves devlink_fmsg_dump_skb() without users; its removal is left
> to a net-next follow-up.
> 
> Observed on an E810 PF passed through to a KVM guest with Ubuntu
> kernel 7.0.0-14 (PREEMPT_RT and a local scheduler patch): a delayed
> queue IRQ led to a Tx timeout and a page fault in
> devlink_fmsg_dump_skb():

Do I read correctly that you need OoT kernel changes to actually
trigger the bug? If so this is net-next material without the stable
tag.

/P
