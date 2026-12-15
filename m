Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329611;
	b=jfi2Y6GG4kDuYteGqcSwuNJdQ7X9xPE4qYeEgk9yWa0zdXkinOMjFdsnlBozA65yS79l
	 RvVT8E1FdywTHGvXr0a7d/e5Hia1miK9OOebDFPy31uMQd5YUVYOLtZ5K1H9X3BFjDgeD
	 QnAY5egLWkuRiVEmPkztuIrv8bWoTSMFql8kqZdVh4sYTgicAfI0utRTTVMvzBWWiRCVh
	 DVIaHgKBCGo8hLS+oHdU3ojX9KqRuljxUupyIsoTHmIoj+Q22hXBW8jfaBPSkEzQohZ8u
	 xK109A4G/i46SD4R6o3nfZD/iPSs6ptWD9nUoD19Ax5eo90SylwSPpzjmJ7/rv4Z+Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329611;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lqz9PLKVQe0O2WxUv5PIgTFvsAk/7MVHesdY2BLxQiw=;
	b=Jg8UBoxUGGVg03Q5ZTn3osO3758v/PBOeb8IfpCXgJpl0VNsdAbXRjRSKFeyL6d1kokB
	 dGtpZV6HssbY8dcQQHd6jVG8s06a+s3Nal3l4/CHLeg3+p2s3rFKprNx8JChP0yp0Rxu+
	 SZJKE4iL7rtqfzTipbdYM5mPwcrzTCh0qZqeQo9v6nbbIaHqFKcEcb36IVWcFf8DzqBsQ
	 0GlTFhmx55NviN+c41qP8rJlhQGyhJWabCIO+hhUO7An2WtiWhi01r5IPfTx9eooYxwax
	 WzvVuJ7fRP6hOIZ+i5dpFpcd2WA2koRzTKeaGKTm1hojAQC4rI1SDqPcZlv4YMRgVPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BL2NL11e;
	arc=none smtp.remote-ip=91.218.175.76
Received: from mta0.migadu.com (out-76.mta0.migadu.com [91.218.175.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F1F606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F1F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BL2NL11e
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wENTQiIkKVdK4ZlqXI8FS77SRMkxj1soo1qjBFGcLJY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797329607; v=1; x=1797934407;
 b=BL2NL11eG0c6dqkHn+bDSozTdtu5/nXzJvZt2yziYJLjyvErM0edGiTcxTdxXve0+3h7IXsf
 YMuqiba7UgiI4wqXur+s1VYlYvlNkP2TooUvB537Pt/5AVvB83bEWknFGUzFQghN1CGwr3652x8
 eIgDtZRnVrO58JqzHjp35JGQ=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e0839f526d4b00ea;
	Tue, 15 Dec 2026 10:13:27 +0000
X-Mizu-Trace-ID: e0839f526d4b00ea
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 10:13:27 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Mark Rutland <mark.rutland@arm.com>
CC: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Brown <broonie@kernel.org>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_1/2=5D_arm64/fpsimd=3A_signal=3A_Req?=
 =?US-ASCII?Q?uire_ZA_context_when_restoring_ZT_context?=
In-Reply-To: <ayANa90hDjj1yJTa@J2N7QTR9R3.cambridge.arm.com>
References: <20261110221836.3265929-1-bradley.morgan@linux.dev> <20261110221836.3265929-2-bradley.morgan@linux.dev> <ayANa90hDjj1yJTa@J2N7QTR9R3.cambridge.arm.com>
Message-ID: <15641288-8928-459E-B1FC-BFFBA277CFF8@linux.dev>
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

On 14 December 2026 15:38:19 GMT, Mark Rutland <mark.rutland@arm.com>
wrote:
>At a high-level, I don't think we should take this patch. Rationale
>below.
>
>On Tue, Nov 10, 2026 at 10:18:35PM +0000, Bradley Morgan wrote:
>> When restoring the signal frame, restore_zt_context() checks whether ZA
>> is enabled via thread_za_enabled(&current->thread). However, if user.za
>> is omitted from the signal frame, restore_za_context() is skipped
>entirely.
>
>That's a common pattern for signal frames.
>
>Per restore_sigframe(), when resetoring signal frames, we don't mandate
>the presence of:
>
>* The GCS frame (GCS_MAGIC)
>* The TPIDR2 sigframe (TPIDR2_MAGIC)
>* The FPMR frame (FPMR_MAGIC)
>* The ZA frame (ZA_MAGIC)
>* The ZT frame (ZT_MAGIC)
>* The POE frame (POE_MAGIC)
>
>For all of those, if the signal frame doesn't exist, the current state
>(before the sigreturn) will be inherited.
>
>However, per setup_sigframe(), we create the following:
>
>* FPSIMD_MAGIC, if system_supports_fpsimd()
>* ESR_MAGIC, always
>* GCS_MAGIC, if system_supports_gcs()
>* SVE_MAGIC, if (system_supports_sve() || system_supports_sme())
>* TPIDR2_MAGIC, if system_supports_tpidr2()
>* FPMR_MAGIC, if system_supports_fpmr()
>* POE_MAGIC, if system_supports_poe()
>* ZA_MAGIC, if system_supports_sme()
>* ZT_MAGIC, if system_supports_sme2()
>
>In order to have a ZT_MAGIC frame without a ZA_MAGIC frame, userspace
>would have to remove or corrupt the ZA_MAGIC frame, which it can equally
>do for any of the other signal frames above.
>
>Why do we care about that specifically, and not all the other cases
>above?
>
>> If the signal handler touched SME prior to rt_sigreturn(), ZA remains
>> enabled in current->thread.svcr from the handler context, causing
>> thread_za_enabled() to succeed and restore_zt_context() to write
>userspace
>> ZT data without restoring ZA state.
>
>For this to happen, userspace must have corrupted the signal frames. The
>live ZA state will be inherited across the sigreturn, which can equally
>happen *without* a ZT signal frame.
>
>> Require user->za to be present in the signal frame before restoring ZT.
>> 
>> Fixes: ee072cf70804 ("arm64/sme: Implement signal handling for ZT")
>
>What functional bug is this fixing?
>
>AFAICT, the only potential concerns here are:
>
>* When userspace corrupts the ZA signal frame, userspace will inherit
>  its own live ZA state across a sigreturn. This is not a security
>  concern.
>
>* When userspace corrupts the ZA signal frame, the restore of the ZT
>  signal frame might fail non-deterministically depending on whether the
>  signal handler set PSTATE.ZA. Again, this is not a security concern.
>
>Am I missing something?
>
>While I'm not against being stricter on signal return generally, as-is
>this is not a functional fix (and doesn't need to be CC'd to stable),
>and I don't see a reason to do this specifically in isolation.

AHH crap, fair enough :( could you review patch 2??

>
>Mark.
>
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
>> ---
>>  arch/arm64/kernel/signal.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>> 
>> diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
>> index 6a06a4e352b1d..20d5f19921e0d 100644
>> --- a/arch/arm64/kernel/signal.c
>> +++ b/arch/arm64/kernel/signal.c
>> @@ -678,7 +678,7 @@ static int restore_zt_context(struct user_ctxs
>*user)
>>  	u16 nregs;
>>  
>>  	/* ZA must be restored first for this check to be valid */
>> -	if (!thread_za_enabled(&current->thread))
>> +	if (!user->za || !thread_za_enabled(&current->thread))
>>  		return -EINVAL;
>>  
>>  	if (user->zt_size != ZT_SIG_CONTEXT_SIZE(1))
>> -- 
>> 2.53.0
>> 
>

--- Thanks!
