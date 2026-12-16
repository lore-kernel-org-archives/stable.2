Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401640;
	b=XfeXjePexytKSknfN68miWTqRMoj6fr6Exz1ZbrcLWItYD4HJjTpYascpBFQpmPabPD0
	 5aUh72SEkF+uO5iGUeibTJmcHcitfFlG4Bkm1SWYwpxKiYM2l6DARCloAAoXgFoRWErcx
	 TgxnFT1fzkjY7Mjr9k9JeK6AjXdoK+/icpBzVrQpdAhGp4UdVdqNMuglFRXZQud2KWWQk
	 8DTULowoGvIsqkF0F9DTdJ7wy6wkKhy7qEtkp3GRYz+k7aSJ2TEv/NHp7LUzhVvCpP4uO
	 y4MnxfePCCfoNV/S9FOwxRIJevDR1m1WrjwGn632uPsqvQKfnJzTNlzNDK0BqYxydhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401640;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=KA5Nqa+v8MP1qwnMkyCW6Ui6WIq/k25BGBULA/jMSec=;
	b=E9LsXshg1kjgYJjkEKOyZjfUoehhghVujIu2uBr44W6mvCyVsC8yK34/yjmlTibsp4us
	 11v2oc5GM1rl5i3IT6gBH25XY6K1rwC03kCLQeB7s1x+OIstvhXcP3cF4DnIKjoGFsZIs
	 y9M0i7SihXdgPFgTvgQHfGdDBYBvXNA5rHYFVTtwt0UXDK3IF4/1Ou+Cx7zv8lMKDB/ko
	 GYJz7YnJAh0MPPSTsalXCCff3DP16wwzZGW10Q1hWIoTWXSEUPdLCkNIu4I7YeOlFQ3dB
	 uoeY0jvmlPmftymBhmwe86aA/IuN+DwYo88KDby4vdSC6HcxhurfZ+GHPaVMIrmTPEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BjAU3zjH;
	arc=none smtp.remote-ip=91.218.175.110
Received: from mta0.migadu.com (out-110.mta0.migadu.com [91.218.175.110])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB185606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB185606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BjAU3zjH
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=izs7dh6hA/1Qs87oO33m3eHFhcA1Hu7Nmcos0iWUSxc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797401637; v=1; x=1798006437;
 b=BjAU3zjHY2qHWdE8jschK0tIYlPPkEAjH8qr3OBjqYlU8O4EyYdJvL1mEBZhv8+ZPRdPHF0C
 zEqAtghWOXDdxeGo9jy1IGr/+FXUmEaY71vTsUs2b4nQtRQm4NR3Cs7MfJc1oDHev8T+sCMWVoB
 9pvnQy3zI6HCqGws+T4QEGi4=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ad5b82d2621ed8db;
	Wed, 16 Dec 2026 06:13:57 +0000
X-Mizu-Trace-ID: ad5b82d2621ed8db
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] powerpc/mm/radix: map only the requested vmemmap range
 with base pages
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <5d534d2b735518722e336f2129ba6b0b5412cb6c.1797398758.git.ritesh.list@gmail.com>
Date: Wed, 16 Dec 2026 14:13:39 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 linuxppc-dev@lists.ozlabs.org,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Christophe Leroy <chleroy@kernel.org>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Donet Tom <donettom@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <CADB6739-49A5-4074-A3CD-3FCF0BE7B605@linux.dev>
References: <5d534d2b735518722e336f2129ba6b0b5412cb6c.1797398758.git.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 16, 2026, at 13:37, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> From: Andrew Morton <akpm@linux-foundation.org>
>=20
> On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
> failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
> vmemmap allocation fail, and kept failing after the fsdax namespace =
was
> destroyed:
>=20
>  WARNING: mm/sparse-vmemmap.c:268 at =
vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470
>=20
> If the PMD_SIZE allocation for a vmemmap block fails,
> radix__vmemmap_populate() falls back to base pages, starting from the
> PMD-aligned address rather than start.  That maps vmemmap pages =
outside
> the requested range.  A later hotplug overlapping that PMD finds PTEs
> already present and hits the WARN.  The device DAX namespace then =
fails to
> probe.  Skip addresses below start in the base page loop.
>=20
> This can also be reproduced with the following sequences
> (with -m 2^N + 1G):
>  ndctl create-namespace -r region0 -m raw              -s 1280M
>  ndctl create-namespace -r region0 -m devdax -M dev -a 2M -s 256M
>  ndctl create-namespace -r region0 -m devdax -M mem -a 2M -s 256M
>  ndctl destroy-namespace -f namespace0.2
>  ndctl destroy-namespace -f namespace0.1
>  ndctl destroy-namespace -f namespace0.0
>  ndctl create-namespace -r region0 -m devdax -M mem -a 1G # this =
causes the warn
>=20
> The rounding came with f5164797284d, before "mm: Generalize HVO =
vmemmap
> population", which makes the left-over entries fatal.
>=20
> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start =
alignment")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Co-developed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Cc: Donet Tom <donettom@linux.ibm.com>
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
> Cc: <stable@vger.kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

