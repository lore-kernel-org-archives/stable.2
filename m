Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798460729;
	b=yHROY98NWijVSjF3PY0ORY5cUA2Im9BR2YluaUyUev8Y8T7HuThfknEucFi8p3gbujtG
	 gvuQx7UXOBdFWzcVsfcX2UKx/iqkk/weWr+b36bMi3LyR59/lrmNQNsw/u2sq6FNQT5qB
	 94T9fOxOLcES2Phcph7r/WKWpH2z61ol5YESNU+lh0OB+gh5QhPA4hvWSW06BebIAgcqw
	 5s5EbpFMHJhYOeAJbP5zY2+zwYkfXPJzeRXB0NY/bd9Zva8h8Mf/QTYNR0787adPYlSgT
	 F0+ZRKNLbfmrLXe7WIGGmEE7OwJVwxMYSl4mJqT0I7M9h7HTtK0k/bRWAMzM0jxPsfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oZ5EJ1uoZgGPS/Vzzup9XP5fJBnyALlohw5LFUz07AA=;
	b=PQPfB4sb8AEDTfgsuPtfiwL6ImqxHvwKb6jCvjDnIg2RlnEEKNzr9VSaTq0OVN9lw56O
	 2aCYojQUgxAvWIqIb0qJtLzN+T34kRfp6GG6/7UjdG91Fwg4KUstERfKbGqOKnQvry6sM
	 zBXX12xW2O0ZZ1VMTsEz9wXFHtsqcx2m2dhGFc1UYVv0SEN8pS2VX9oC2MekNsVOAePtU
	 d4mC3bMQjjQBFbUHUuqQjC0T31dR95K9tjg9jki5uLDKjB8jqXab19eWKGZtziqccGXXI
	 lvZxN0fqol26WB+Zrps8dGnQkCkFmVj2SQRkyV8bCJaElgMcrNgcb05Gn95IV0xAhQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6lY0OTj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870B1606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870B1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6lY0OTj
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c566eb60272so817156366b.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:25:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798460727; cv=none;
        d=google.com; s=arc-20260327;
        b=erESHb0SLE2Owli/LW8guBP7pIC8scCqV1MGLzBUVcVAsYQkFimwZPq77KKYsRtK60
         xz6EM/Sr2enCOjL9u/eUaJKe278XEIV4hDrQwrlBY/4BXvrJyAb5O31PltDR8vLm/sFs
         E9A5mAWgF/XX5P6BdbLO+HwT5HimD/c+mRNS1mJTdPTHhepLg4Tms+KwyvG6JTnn/MNj
         uLKA+C+/pbjW2Fx2/77a9KciHkuYnKZsB2PpcVvhw2HCkrM/LeCzeQm879fNeR3xu3X/
         j6RqPreCe81UaiJpMclWEa1v5ZjFTpnfYII9p0b0neEH1K7bUh22tNbyus4io2XYbUwx
         2ufA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oZ5EJ1uoZgGPS/Vzzup9XP5fJBnyALlohw5LFUz07AA=;
        fh=pffADfXuomFsTNsncZG8wxWjpvBfAomfnATqg+e+08g=;
        b=QtapRW0ywNznk078hVK4wq0DDc9Rk3Lez1ltTVlb57NdnSQ7fCdBqzJafNVrlvaSHG
         NcTcTf57yol04s4Mb1AvgwzXvpNrkJ+K9JRUGUq2wIn7SSxPOY1+H1KoHilgZWAID0Th
         Hbf+GUqFIz6PJxtLPyZF5vdPiGdvXvS5qz1b4EScJOa8roc28dkkqMyr+BuQvb0OaZnb
         VHsK4G8xG+u1YFTAq3R4ZyrshyzBz7A4/Gg2C7eSiWcFqzyyLG4g+KYQlzmdRn3eXEMc
         mqYJeEfqkXrnv5m5xGv0N36Z2vNAld7+hvFGrgQ5IYdxd74/ctPikqIw/UfJAE/LHrrr
         cqaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460727; x=1799065527; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oZ5EJ1uoZgGPS/Vzzup9XP5fJBnyALlohw5LFUz07AA=;
        b=Q6lY0OTjkfgYBgBvMet3OfTjgKz2Gi32tnTlYHDQ9OOGip8PAAOqrd6guA/nysAZWb
         6pajaUZGtcfZHb27YzbP0D0d+v8V0rfBIbpbZ6s2rGPeissrJNr/wq7uAW8sLfazQnF6
         XLz8vKZohBP/hW40MKf/JYoUl9iKs5CjxG7LshPi3I+CBge4NAgqZ8wvRwB60eoyOZ3D
         oKBowezefgnihH8ny+W4WpXVvcVJkun6fp5bxyIWQMwpVur/vwA9FFy6Qz2si3wvtgQM
         sm+JiVI/afFtrHIx/Bi9W2owklW7eif+jZrn18obeU/66ecjcZ5P/5daHQYvjJwYmrrA
         Fdyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460727; x=1799065527;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oZ5EJ1uoZgGPS/Vzzup9XP5fJBnyALlohw5LFUz07AA=;
        b=wWaarZDJVQ8MbxKwAwIF3SSBLZ3tUaUM96dDIyVR1jM+rGxTSDRNVpch5GKDBFeduU
         IITXWHBxPoP9XPb77UZblFefjFk90nrKif5fV6ZFVG+I6uUFKxaVXWIkHL2XcoqGqYxB
         gV86c2Kbu1uq7N+MskK7fh88QrDGgj8Ek6BzNU5ICVojVhzlvPoFIEyrWc6YKuH883k7
         DPeDwDxsgMRq6LH74zoxzFYLCNq0COy/O1RlSSCkMxfXAGNN8Uhuhvakh+AWZhas0cMX
         7lFqEmBJQcE56/jHjMd8Y17NBADQFYtvjs9RiJpr0xLA2KsEUY8Fso5sCwr2Blt0035B
         WWXw==
X-Forwarded-Encrypted: i=1; AL+hErE8H+JH6UJkL9thVsDBQtBhhUT7wCns8wZrDNsCg7m3GNREe8w6rDQgARn3SK/69YayLp8QpJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUrqha8XzSIZ5gsX0RMNqZGB0KAJj45zj1/Sdsc1D2vkNOOnF8
	LTWmK7LWv/VglmSvlg2K5TTn5/9hPUDI9h5Qq5A8OCD/iz21mdJKuPKkICNnJZjx4YW4HToBYpy
	reDjbcxBl+wxDFMQhZE7ci75lxeDtvDU=
X-Gm-Gg: AZFdTZdH2cHb60YsT0jMj9kTbykwsn+38T+2E5lHsapb455wnhc6SFm5sIvfL9nVu1V
	USED2BiK8azdts9Xaoxm0Omayg4ApV9sqkPCTVBHisqB18xEBrkYF/LMJRyc9lAMnqidxylIpqr
	y5W+i+mno4Ap6EV5daapx/ENyP6itT8PE9WkPOy9ynim1awAQGUi3PkN27J/sDnUsdTmmmZK9Ka
	G6YtsYJTZ14tBSfnim5sL/bLmbc14NtcC/FMJUN/K912pVhYrgZrelIkrv2s33LL1xQ/Z8SSjQ/
	sUx0xGVUiXNTtGtEATUtvSHZI+MRLLun8NpKHwbOBHHweqaxOMFzoyD9D3+4QLcGHd67ZNfMjX0
	FeRc+rWNT5OajQAtsVY6iS2dKY+qIAXV7sUGwMlo7M7FdlGqewgu2IEGZ9l49BBGf0szUT0h4sA
	dkpza0EyCf1+1M9cT+JXoPpdFbMu/l0TGG5xvhFQE2aljq
X-Received: by 2002:a17:907:3f8d:b0:c4c:eb16:4014 with SMTP id
 a640c23a62f3a-c59ea5e3064mr1088621666b.1.1798460726691; Mon, 28 Dec 2026
 04:25:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222165040.276740-1-punnaysharma805@gmail.com>
In-Reply-To: <20261222165040.276740-1-punnaysharma805@gmail.com>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Mon, 28 Dec 2026 17:25:14 +0500
X-Gm-Features: Aa3M54qRfBoOU6QPMq-aBZAspHg0czD4io86vynTp-UNKmuWmct3Ez9a_KlkhKo
Message-ID: <CADqcGBntLeruJHDwDOSoZ02VTeSQgW9Z0ToqCuopkVmU=Zd7_g@mail.gmail.com>
Subject: Re: [PATCH 0/4] platform/x86: hp-bioscfg: Fix memory bugs and a hang
 on unload
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, endrigo.pinheiro@hp.com, 
	filipe.rodrigues@hp.com, zhenwenliang@google.com, linux@weissschuh.net, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 10:20:36PM +0530, Punnay Sharma wrote:
> It was not tested on HP hardware.

Tested on HP Laptop 15-fd0xxx with the driver built for 7.3.11. The
auth_token leak is gone, and unloading during writes does not hang.
Password, sk and kek writes were not tested.

For the series:

Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Tested-by: Muhammad Bilal <meatuni001@gmail.com>

Adding Jorge to Cc, please include him next time.

Muhammad

On Tue, Dec 22, 2026 at 9:51=E2=80=AFPM Punnay Sharma <punnaysharma805@gmai=
l.com> wrote:
>
> There are three memory bugs in the Secure Platform Management and passwor=
d
> attributes of hp-bioscfg. The auth token can leak or be used after it is
> freed, the password can overflow a buffer, and the sk and kek keys can be
> used after they are freed. Most of this happens when two writes run at th=
e
> same time. Module unload can also hang if a current_value file is being
> written. Only root can write these files.
>
> Patch 1 fixes the hang. It has to come first, because patch 2 takes the
> same mutex in more places.
>
> Patch 2 fixes the races on the auth token and the password.
>
> Patch 3 fixes the auth token leak.
>
> Patch 4 fixes sk and kek, which Zhenwen Liang reported.
>
> All of this was tested in QEMU with a fake ACPI device, KASAN, kmemleak
> and lockdep. Without the patches, the tests show every bug that they fix.
> With the patches, those bugs are gone. It was not tested on HP hardware.
>
> Report: https://lore.kernel.org/20261126023542.4161884-1-zhenwenliang@goo=
gle.com
>
> Punnay Sharma (4):
>   platform/x86: hp-bioscfg: Fix deadlock on module unload
>   platform/x86: hp-bioscfg: Fix races on auth token and password
>   platform/x86: hp-bioscfg: Fix auth token leak
>   platform/x86: hp-bioscfg: Fix use-after-free in sk_store() and
>     kek_store()
>
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |  3 -
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  2 -
>  .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  6 ++
>  .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 61 +++++++------------
>  4 files changed, 28 insertions(+), 44 deletions(-)
>
>
> base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
> --
> 2.56.1
>
