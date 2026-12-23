Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054139;
	b=w+Sj7yWECDQoQ/FOnAMWiedF257XzSvS8iqPliat0KCHJYERDwDHhSz1Efig4oIs2rvN
	 IW+ZEqaJ7P/xryHk895tOCw8ZGTo9YImbp58K/m7YXfdEveZ/iElC/7/vCkd4REhIcxf/
	 7eLWUdNpS1zko+i6guK6OBqHtmnLgbUT1sNXYGGBOyDEI6/5Xpvt87+WU8LYb4rYc8omj
	 +epbv2HP3mc17U2EkZs0OWnR/hcnpDPy+BgyaPejCiSPPnnZUavkWYFSHXD0jNXcnEEXF
	 31L3oFOe2VABmPuTWwBCuPkMU+EVqgsQthl/OETOeVA9AFcX8SDsMd010AuwOwRo4ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054139;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BhZ/T4FVSc2dTjTR8PgOsOvEjDJOcTwicbX4s1IhNFk=;
	b=wDOKM32CxjGTyLToQ+cTmYzZt70eW7ODQaZijFvmiZftrLobkfhYebGs8Xx6ePQ0db2n
	 FEqbJMOrArf9pyK9tT4rjoSerwa454QQ/6DHov2wq03HMtmzyNEbsXCl7blAmQfRnIUOb
	 X6ahSARzfbyrpdKAlPY6hgIH/8dDvopbMe+QZPFB/xx2EvDZbjXI+dLUJpmnZL+SCaRby
	 AqAvgs/UsQic9R6OhpnLKmrQd4KD+Qr2mjtGvpaL9nxJ1KDxtYGwoLy2qU8fOFejIDUkz
	 6ou0ZVfX1k9mnVyeu0nPxS7Wt4Sq/l8BwOlr/tzNjSgQdykZF0X8usrjlWs2b7jqsMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SMdYeR9x;
	arc=none smtp.remote-ip=91.218.175.1
Received: from out-1.mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B63606A31F
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SMdYeR9x
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=r2s5voARZ1sMLsyuNJARCA7dP+ARZD0Y9pw4n9XEpXQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798054137; v=1; x=1798658937;
 b=SMdYeR9xsBGN9od0Wq9weK3XqPWcqmaN62Ssey+CQxQJEpX1FyQKYK7k2VL5dHvqpnZ6LQj1
 A1zY10hslqXBa9iAo1Slza214HnlS/Nf0XlxsnIprXHh8GDdjpoldltJUG8mMgtgvW5Ncr4+rDA
 G9lPL388BL+nWvemisK71op8=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 17afbedab8484dcf;
	Wed, 23 Dec 2026 19:28:56 +0000
X-Mizu-Trace-ID: 17afbedab8484dcf
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 19:28:52 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: bradley.morgan@linux.dev
CC: chleroy@kernel.org, linux-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
 stable@vger.kernel.org
Subject: Re: [PATCH 0/2] powerpc/64: Fix some snafus in head_64.S
In-Reply-To: <20261120172949.3494131-1-bradley.morgan@linux.dev>
Message-ID: <E542A928-7B75-4DAF-800F-92DDCF25D82B@linux.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 20 November 2026 17:29:47 GMT, Bradley Morgan <bradley.morgan@linux.dev>
wrote:
>While reading through head_64.S, I noticed two bugs in early
>secondary processor startup.
>
>The first patch fixes a register mismatch on Book3E where the
>secondary thread entry point was loaded into r5 instead of r4
>when thread switching is required, which jumps to data and
>traps immediately.
>
>The second patch fixes non SMP kernels where secondary processors
>jump to kexec_wait without copying their physical CPU ID into r3,
>leaving the next kernel with garbage during kexec.
>
>Tested on ppc64.
>
>Bradley Morgan (2):
>  powerpc/64e: Pass entry point in r4 to book3e_start_thread()
>  powerpc/64: Set r3 to physical CPU ID before kexec_wait on !SMP

ping on this.

>
> arch/powerpc/kernel/head_64.S | 3 ++-
> 1 file changed, 2 insertions(+), 1 deletion(-)
>
>

--- Thanks!
