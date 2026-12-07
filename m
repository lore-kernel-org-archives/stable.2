Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677989;
	b=Gm/GFTbKd3Ps9t2R9BsUy/aSkAAkOcCYQpJ3wLhhNZgf3NL/sK9u/T/3ZvsZstDXUlPm
	 if8CFLkY/OAOCig0DmN9ed4ktSk0DgDwNuIpYjEvjKTs7rB9IR4mApIcyCqV4jG11REno
	 WhJ7QCUGCf/5MquWWoJGvu0xaE6ZUviMqY2o7kZ8YjaAepdvqAPSx7KkOOFivgLSMp0vz
	 vY1ga4kKBZIpQ+BfhgBPIYbo1iKUjnWAbxo3TVEVoasihmM2WFxTohbdvcyR6M2Cf3ifG
	 3czC0eo6wlK5WxFoPVJ4eVVHHyS9VPUEv1JEz+Oc1QBDrKJ4gj6kqyhBPmTxK2CAXgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677989;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XVud3irW58y5skojF+Gr9RDdZARoXnI3W9gZ+Ky/+Wc=;
	b=s46JXx+eT/PBFf7XcozOMMR5tYSIsof7OXFKGjC8WDxt2EbgnjblJiKoOvTvdLnKnaPI
	 RgPLpNW4VSIA8BNe7Tozn5V59bg5fEDousjqMrJJ9oxjG4T485dkGUOFaQxZUnBVL7vhg
	 IWCFGBjGe41TAJUmYJW4FTbJkHsNqOpEOOvd7vzaWr4Mxvg2vODEtYZdTV4JOowAZYTyF
	 u3Bd8mrbFlyqz//rigADaZdVRCYIGtQ3ATceLduIamd6Kzi9rfBn0Fhu/Rj86iEKm9vwg
	 Cq+3D+TxtbdRBSv+E/Bw06AOWqWuBndKdk45qUGfrJPXHGBdGwZ+vfk4ndZOvKLcbSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=idkmanager.com;
	spf=pass smtp.mailfrom=idkmanager.com;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF9C606A31C
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 21:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF9C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=idkmanager.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=idkmanager.com
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99b49d6a5caso824333241.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 13:13:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677988; x=1797282788;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XVud3irW58y5skojF+Gr9RDdZARoXnI3W9gZ+Ky/+Wc=;
        b=F4vtU40toyacnN4qtmPKyZX7A/nGw8couwnUII+4hG5YpqLzM3j3AFO+U94BlfQlZU
         Addq+mbmCYAlfLTVVkh/DKCb9awFUrzdUGNJvXzlWXVsWgE7gCS7tgGKMpxM06q373r4
         SYMEtZ3CvWTTg6OV6juFbNGmDk3og9I6STiUFpPmCRD9FE9qKOsNkAWvB7sH6fBTPhPn
         RVhqZEc/9Pfnk6XfKt5g8v679Zqp6CYVcU9d2DQiu8fywjkxwAnVoYQj6Z2YOI/gONUK
         T3OQEzTRFn0rhdvAPiO9jr3zSinpVwp9QfomMdD/IkmcsVzt5oh4VUhiWCoHv8ZywcKV
         m39A==
X-Forwarded-Encrypted: i=1; AL+hErEnOIq3TZ64fE47hPFonN8GEdaHqNx8diGAf14WUMkzPevuETZfKpKr4fLqAMo7qXrHJQhw9Y8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQYJiOEY6j41W0mAsnRuSd6uq7eJ8IxrJ161dwHiRgb5eFHid0
	6AopDM6nwBtwjGl2Y7deZAtKgMnQUpPr8V65up/4RIh6Q9pGl2A4+YcNg8pZlrrp4Xw=
X-Gm-Gg: AZFdTZemPBeKzWrB7Oki7IptiZmLClib8tY1FbrmLEGcrCFPz8cNsz7l9Ihjw/h5tHc
	90z9X9+jgzPJY9kfsKDwAb0NFsT9Mis/AbqR+w47OuDKEGROBA0kUmfpWyJYUuv32wUXBCn0kvT
	A3abIrb3KxDwOdw0ToCQ2GKGzk8q82gmL23k4Xgm0qqS9JSwtHNRzpL6bUxFw5l/H/HfFqmKex5
	h3FRZLfJEj9tFAcfwMhio1TqR1sakbgpvMT8tu43XhdADZiSxuKYu0qWUE1cTqS24HnDU4W3Npn
	54Vfwtq/hQqcnXv8HtDR7jDNxVB4Gh7iDZvtMjF5tJOiBATYgDlShRf0Oy+26+IqYS9FJKW3uBr
	voaEFdmNanPtouptLghGRxuZAUUhiNmqhxgABL11YXbkVcT4R7Li7/YIumEUkdNnyNdvVg5eTp8
	4wcuk1bY469CRqOLZRzPEhtpSyIWTaYeJHmwG2iwbB9FrOCYAYoSepee8JPMsU4IhV+nKCzDUxr
	bBIRPvgO+zSLm4bzdRBEo2fAyzNu62IR2jIa4DCKc4qyq0RQq8sSc8KCfIhcUsjXNAJM4dK7kQj
	eW9OwKUtJVcAV/vLLFNrK57XEMS71o4PdAOp7KHPaeoeAPVkpfKc/KzoEj3PUmmBEuigRxvR6E/
	OgPVTfv+7
X-Received: by 2002:a67:f744:0:b0:7db:e27:8a72 with SMTP id ada2fe7eead31-7db0e278e3cmr3836499137.1.1796677987686;
        Mon, 07 Dec 2026 13:13:07 -0800 (PST)
Received: from [190.160.10.70] (ip-59-153-47-212.alfanet.net.ec. [59.153.47.212])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a0ca311063sm4804862241.1.2026.12.07.13.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:13:07 -0800 (PST)
From: Ing. Alfonso Kuen Arroyo <gerencia@idkmanager.com>
To: Kenta Akagi <kenta.akagi@linecorp.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Ibrahim Hashimov <security@auditcode.ai>,
 Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org, mlombard@arkamax.eu,
 Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject:
 Re: [PATCH v2 1/2] nvmet-tcp: fix stale comment on NVMET_TCP_MAXH2CDATA
Date: Mon, 07 Dec 2026 16:13:03 -0500
Message-ID: <179667798311.11076.9677961671772748297@idkmanager.com>
In-Reply-To: <20261207102116.70518-1-kenta.akagi@linecorp.com>
References: <20261207102116.70518-1-kenta.akagi@linecorp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026, Kenta Akagi wrote:
> The constant is 0x400000, 4 MiB, but the comment next to it said 16M.
> Use SZ_4M instead of a value and a comment that can drift out of sync
> with each other.

Thanks for carrying this. SZ_4M == 0x400000, so the limit and its users
are unchanged, and including <linux/sizes.h> directly keeps the backport
self-contained.

Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
