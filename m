Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.98.248.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772055;
	b=qc8ADbu0fywXPOXDhhElLrdxqmTHf9A5vDi3nJ0m1FxADfZUX1O5LXQiCz7wvW3J2u+W
	 alJn4em/57uHHJ2IyPziGVO2dSXfcBPBhsjOKeirFTg9SOmv8AzKvvU3RHtJm0C6+UOUm
	 buWNbERMP9djk+kTo1SiVwlMFu2bFodItACXRATAlknoTvoQLLpwFnjFOivH7rnXfKpyW
	 ukpeeRsz6SXqZRWw4Rt2cwSdC6HXe4hKjH6aRPbM6q3FcyKiiSrhXt2j/OcBYMBdAdtzj
	 bsPn57sXp93QLd7dHv4zg1FC3fOohphhYjpvhaKFpxS4xUe6C5wxbJkbnCbdS83XPfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772055;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-gpg-fingerprint:X-gpg-key;
	bh=fBkk2Ioltu2nmZjT7PLc25T1/esqBk6APIZGjGxaX3I=;
	b=HMIhJhJVPyCyOx4A8F6CprF+uFWLM9xsEy34pA47ZuNgT4jLZuc2miaxpBP23mkUoA4G
	 aAzq5r1MzZcHVMcXQIL9cYOOLxgYPOVnPlEgZFrkkEPtLvsfQP21DD4o1mhxdrJeF+0F9
	 SsKzFa0VMWjwN3K3d3Uq+0G28MkUTbLa9iXFIF5ftTBrkGmjIzDns5io4F1I+4SWrdksM
	 kRAzIo00dyFokW51wVFQ/mWhKOkGGSrIG/XJGZ71q0STa4N4wsCX2IERcVpE5nyuIQlX5
	 1Gfp2er19sNWkmeo12ZUmzYZJaL3fGKX1ha2Q8Qf/GX8dI0E5AGSETj0nZK2uoQ6BhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=miggy.org;
	spf=pass smtp.mailfrom=miggy.org;
	dkim=pass header.d=miggy.org header.i=@miggy.org header.a=rsa-sha256 header.s=20170316 header.b=jgLHVIdU;
	arc=none smtp.remote-ip=87.98.248.19
Received: from river.fysh.org (river.fysh.org [87.98.248.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD80606A31A;
	Sun, 20 Dec 2026 13:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD80606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=miggy.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=miggy.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=miggy.org header.i=@miggy.org header.a=rsa-sha256 header.s=20170316 header.b=jgLHVIdU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=miggy.org;
	s=20170316; h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=fBkk2Ioltu2nmZjT7PLc25T1/esqBk6APIZGjGxaX3I=; b=jgLHVIdUUrGQLQrNuXUuXIx76r
	625/+FPnGBEnvReBWO6AWsuwtqRvI0z63+YGgQEeEar7QLiiX7IjPMoQKgazKjPFyKu1k5J/dTQvk
	tpcFcmkH2ZWfdzG4JSSnfqibsiY0EC+KZK6fPnrJiJ9LpQDpnv3SefJ9qsLjWXCRgAEA=;
Received: from athan by river.fysh.org with local (Exim 4.98.2 #2 (Debian))
	(envelope-from <link@miggy.org>)
	id 1xfGdR-00000000OGe-0kuV;
	Sun, 20 Dec 2026 13:07:33 +0000
Date: Sun, 20 Dec 2026 13:07:33 +0000
From: Athanasius <link@miggy.org>
To: linux-kernel <linux-kernel@vger.kernel.org>
Cc: stable@vger.kernel.org
Subject: Re: 6.18.69 - ICMP ping often not working
Message-ID: <ayfTFa3GoLvawX9Q@fysh.org>
References: <ayfMlkuF8_AEwBTu@fysh.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayfMlkuF8_AEwBTu@fysh.org>
X-gpg-fingerprint: E218CE1D
X-gpg-key: http://www.fysh.org/~athan/gpg-key

On Sun, Dec 20, 2026 at 12:39:50PM +0000, Athanasius wrote:
>   I'm not currently subscribed to either list, so please CC.
> 
>   I rebooted a KVM host and its guests to 6.18.69 this morning.
> 
>   icinga2, running in one of the guests started complaining it couldn't
> ping various hosts, both remote and local.   Initially this appeared to
> only affect ICMPv6, but then IPv4 as also affected.

  Initial testing with 6.18.68 shows the problem is not present.

-- 
- Athanasius (he/him) = Athanasius(at)miggy.org / https://miggy.org/
                  GPG/PGP Key: https://miggy.org/gpg-key
	   "And it's me who is my enemy. Me who beats me up.
Me who makes the monsters. Me who strips my confidence." Paula Cole - ME
