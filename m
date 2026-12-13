Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141722;
	b=m2SCV0AjDIBaDcXhP9Jx4yEnkBWMWOfju9Q9ndfyVxrd2oKAHyAAfbV5MHogu1PnxmVv
	 CVGXbFfBaq/6FmekyYI3SwjoZbbXfMyexZqnzZzXgfI/aTccIi8M2YqE/kX30p2/cxSv+
	 D3NgWZ5+C0+UVq3JbeLfLCahoAA3dRA0RYKDgpBCt0oeCeLGLXlQV6nN4wKJ04jhFJG94
	 C9nmXst9elAX+LUE4uLSJGSok8t2n53Rlz0G4q7/Mk8ryVDxHEu6FZCCqzJ8Pqw8/yor5
	 sgug2+T4IPfY5DczrP1hEgyvFjny1UjEfQJ7AFcai9xOMyn2c07wK/fa6GgwFIeotrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141722;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=LE76LYhGuqUJvsNGLr8fAirOGlyguJSIHailOgZHUcg=;
	b=l1uBMvcYX/vXgm4RCMnQoCY8HzAwoVOGN3ulANkmXdINgJXAoMJqVN2hbbbprEWQqtzS
	 oalOgc6Flkcli7T2qzBLGV+BHukF8dV8RDH54qGej8Ikw+tnmPWTLKMmhT9iFoVSgjYjL
	 jGCIJR0T4XWAai6jRnH3bqY8zFVobxn/xA5LHUkOpj5xNgzetljRnqBbDf6/5u7Q4R6TO
	 yCR9BQ8u/w1PRD6xs+t+JyyTDhERMGy1aeluSNo3P9MbTsvQ4081KJ4uJvzEly4Ra8nly
	 DsItE7Pv/57nNPJUGeVnW2TlotSvL8YAbYDdWgQ/PP+d9e6mex8UItf0/G9wY1PFL8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Ltb1v/5W";
	arc=none smtp.remote-ip=95.215.58.108
Received: from mta1.migadu.com (out-108.mta1.migadu.com [95.215.58.108])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AA8606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 06:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7AA8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ltb1v/5W
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gF86oVF+g8YAAAuYQPSHkj8rfhBYCGL/1nuHJVuXwrc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797141719; v=1; x=1797746519;
 b=Ltb1v/5WflnznXKpI3a2jXHsDU7lNyJPd1IyVMhbROOP5d2FUWRlSlCqajI6mOOU+zL+DkwQ
 1lrIcg8YlFs70hOfCgGwNeZ9lZ5y8npglv4tJxNBvdAtsCrEYaCivbbmUGsOi/o2RNxX6r3HdAE
 yPhZjlUXZQrrqzj0ey+TuYDI=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 06060f1c7f1c96a2;
	Sun, 13 Dec 2026 06:01:59 +0000
X-Mizu-Trace-ID: 06060f1c7f1c96a2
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
Subject: Re: [PATCH] powerpc/mm/radix: map only the requested vmemmap range
 with base pages
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
Date: Sun, 13 Dec 2026 14:01:39 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 linuxppc-dev@lists.ozlabs.org,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Donet Tom <donettom@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <EAB865A0-D5F0-409F-AA73-8A7E620FE8DE@linux.dev>
References: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 13, 2026, at 13:56, Andrew Morton <akpm@linux-foundation.org> =
wrote:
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
> The rounding came with f5164797284d, before "mm: Generalize HVO =
vmemmap
> population", which makes the left-over entries fatal.
>=20
> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start =
alignment")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

