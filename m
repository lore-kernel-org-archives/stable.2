Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120125;
	b=e4FEvJVZ2Wr+ONdX8Ct87o/3+1WDVxQxFZotcsZD7iFHwxDGwB8hBU1ydP7rNeygYq8L
	 2fBo3WtR4KeGMN7QUiEmLrqsne8re75/AR3RUUy9mi4UHqMnoQXgtJfMN5Y+/VJfnvp+u
	 1/NG8sPZVhUhPQc0HyHnvPm2p6xQ/1RRENbtQ34GjJufinDzu2nCFTMDxrIUzUuONKDub
	 IRYybPHbUPGI/Ze5lTllRO/f/Wd5eV6dynsT1CgqYRkFm9Up8PUSLWL1dPSjy+IC1dxi1
	 +C6YYqQOEa4jTnsiHKrnMFQa87nXcZIsWApbM/pUzdPzSuTHZ+idcXuOoZ5Qr05eQsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120125;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=emT+23mXpmXXztgAMXfFDyqwGu3S1vaykcZhLFnI/Fw=;
	b=QRuXiLeNtRR0BZre/ngP6Y3sCWgdH0e+pITSUAi8kw5gKNztpw1fsRvo3eV7sESo3SL1
	 lUmSb9P3EGRd+E9TY6kNGbc6iYtuTuQDnLeLqVlTq4Tf6IqmCoiyzhca/Wvf4bEeo5983
	 +7GNWIgmYD+oLnPNCWlFBT3lIj0G48hSt/5ZNf7VcLnDpYo3113YpJ4Fs8RhoBLXZHwDd
	 xs0eydirpIn4vwvM4+X5I/QkGIxzNgFhNJPFDgiQIhXwVyfr9wyDnBcP0KzR9y4kYIHdM
	 Nx4xVfAi/YfSkaRply0uEOZX8vaPDvbGMQ2cA7ZfUHBSWgI2j1/QeSJXDGI5BsJFeyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=TCAwLpYt;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55752606A31A;
	Thu, 24 Dec 2026 13:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55752606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=TCAwLpYt
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id D73511D06;
	Thu, 24 Dec 2026 13:49:18 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=TCAwLpYt;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 85A692182;
	Thu, 24 Dec 2026 13:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798120122;
	bh=emT+23mXpmXXztgAMXfFDyqwGu3S1vaykcZhLFnI/Fw=;
	h=Date:Subject:To:CC:References:From:In-Reply-To;
	b=TCAwLpYtrkCAnuglHlwyqm74Qx0+fJIY8WntAtqUElo2Z75wuurO1gqCOHZS62elS
	 Op9BcF5mOTaIUe1jqJQFPV9PbB7D53gZXZBmliIOzuEMy9fqC3doX6/Iq3sc5qoN70
	 krTQAmumIFhjPYnu00u4tJMpv90BFtpmBRgCvWoo=
Received: from [192.168.80.128] (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:48:41 +0300
Message-ID: <11360131-d129-42e4-a532-497a9c920009@paragon-software.com>
Date: Thu, 24 Dec 2026 14:48:39 +0100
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
Subject: Re: [PATCH 2/2] fs/ntfs3: check the next index entry header in
 check_index_header()
To: Andrey Misiurov <amisiurov@cloudlinux.com>
CC: <ntfs3@lists.linux.dev>, ZhengYuan Huang <gality369@gmail.com>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
References: <20261207032624.2697939-1-amisiurov@cloudlinux.com>
 <20261207032624.2697939-3-amisiurov@cloudlinux.com>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <20261207032624.2697939-3-amisiurov@cloudlinux.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 12/7/26 04:26, Andrey Misiurov wrote:

> check_index_header() walks the index entries and checks that the
> current entry ends inside hdr->used. After moving to the next entry it
> reads that header without checking that it fits. If a non-last entry
> ends exactly at hdr->used and hdr->used equals bytes, the next
> iteration reads past the end of the buffer.
>
> Check that the next entry header fits inside hdr->used before reading
> it.
>
> Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
> ---
> Found by code inspection next to patch 1. Not reproduced: this path
> runs only during journal replay. Build-tested only.
>
>   fs/ntfs3/fslog.c | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
> index bb8d40b..80af6e3 100644
> --- a/fs/ntfs3/fslog.c
> +++ b/fs/ntfs3/fslog.c
> @@ -2692,6 +2692,8 @@ bool check_index_header(const struct INDEX_HDR *hdr, size_t bytes)
>                          return false;
>
>                  de_off += esize;
> +               if (size_add(de_off, min_de) > used)
> +                       return false;
>          }
>
>          return true;
> --
> 2.43.7

Hello,

This patch (2/2) is applied, thanks.

Regards,
Konstantin

