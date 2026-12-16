Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405825;
	b=2IdodSVtszPbEa79eLmX6/mri9wBRMqH/T/ygcL4FKiifn3fVARXFo6snwbwHsr2ROsV
	 Y5BXpO+PTEDq+kmLUbiUwu7wHVnubp6z32I5FuM7kkt9EeHXG7lXAZsQA7EUJKR8q1RKC
	 J1XQygX2mXwf3u5MCndHRS7azZEGNGtLEOG8/hTXxR5Cx+7NTvJB2g1cdtDlGAYlR/kpn
	 zNP4p7GMn1Xqygm7mNGAY95rAftkccZK4dYOrXKoCXTrWaRUE3fWcV8N3Gs7rPDV0oaVQ
	 v63bHaebGtLWfDhI+Oz/sme55eieuTQ0zh9HcjQnkVBd2L9/ITDZtl0wPlZlSZrDDZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405825;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=5YwoN0ip2b/NLvqjwfsV11OKDPHDSY04KusgxRy/Qj4=;
	b=Cgytmt6yDFBEvDfgEzGVXAsKZ+saoUw2iia76V9K0JlM9QqdMQcUDscjpb2sLSlvRclW
	 VxPP+MJUCGhgqvANFLKz/6Ge+mdJxf3HoJa/486ADCWoedhIIWb4lFnWSXrWW3g5gqjRS
	 r5a+t7wOZoQRFk2e8Wet3KUhpBAt+eYPtCvMfoKeZ1fOYd+lOLNxAY+pHpX3UKitFoYlZ
	 /XlvndKg2rILj05TaIOh8cYceXSXsZkVqOebZ32ktdvLmPiYeGOoQv3F080sHTvp7ZLde
	 EOIZVA+/oWP7djmFeOg4GR8RluGlwdRQTT+Nk3tXdpv8sHk+dFLsLPt5GYSoyMrWC0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZbPUxcLQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Ch1TwDMZ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33892606A31D;
	Wed, 16 Dec 2026 07:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33892606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZbPUxcLQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Ch1TwDMZ
Date: Wed, 16 Dec 2026 08:23:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797405823;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5YwoN0ip2b/NLvqjwfsV11OKDPHDSY04KusgxRy/Qj4=;
	b=ZbPUxcLQRKnHvF7sPUCW8zgBG3iNjfM+blNiK/LMf8pF2Rz2mb6wuEyp8Q3fvMoIG1bu5w
	1XgwvPUxR26YgHQM8g5itMEe9eejHTkGFSqaHJny8tIg/mkupPjFiOuy1s7qh34zNHD3Me
	i8aK2R8hIrk2IQJMACyVrIIECGjuXS1f9NQBOOSps5HPeBNyw7pXMhmokQrdyWnM9UDNv1
	PNKzm8IjHKxqEvieMQpnHMXjwbfYq84NSe37U6I5ZiNGitO29qGnqHwiSlZCr7IG6DqyGp
	s4mi2jCD6LRoKYmIiJGijgVFSHHYr+R9MaevCsJbYk8yheXPZvnom0EYsGYBgg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797405823;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5YwoN0ip2b/NLvqjwfsV11OKDPHDSY04KusgxRy/Qj4=;
	b=Ch1TwDMZu3h5cu1imDv/9JBHJZ/Vl9HaKDdvtDYlivzjZEuP6q8SlFrIm0Mfm16inTzeFP
	l9of5vOnZjFOdiBQ==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: Arnd Bergmann <arnd@arndb.de>
Cc: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, kernel test robot <lkp@intel.com>, 
	stable@vger.kernel.org
Subject: Re: [PATCH] time: Gate the compat gettimeofday() definition behind
 CONFIG_COMPAT
Message-ID: <20261216081925-370502e1-c2eb-4c85-97d4-816f1334f436@linutronix.de>
References: <20261214-time-compat-ifdef-v1-1-3a1e230198f1@linutronix.de>
 <2937a51c-5d42-477b-9898-1deddeb5b374@app.fastmail.com>
 <20261214102929-85185aea-d873-48bb-abde-27c9ec2b41fc@linutronix.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214102929-85185aea-d873-48bb-abde-27c9ec2b41fc@linutronix.de>

On Mon, Dec 14, 2026 at 10:32:16AM +0100, Thomas Weißschuh wrote:
> On Mon, Dec 14, 2026 at 10:05:04AM +0100, Arnd Bergmann wrote:
> > On Mon, Dec 14, 2026, at 09:12, Thomas Weißschuh wrote:
> > > Compat system calls do not make sense without CONFIG_COMPAT. While the
> > > related CONFIG_COMPAT_32BIT_TIME has a similar name, it does not depend
> > > on CONFIG_COMPAT but can also be used on 32-bit systems.
> > > On a system with CONFIG_COMPAT=n and CONFIG_COMPAT_32BIT_TIME=y both the
> > > ENOSYS stub and the actual system call are defined.
> > >
> > > Clang with CONFIG_LTO_FULL detects this:
> 
> Of course I messed up the config name, this should be CONFIG_LTO_CLANG_FULL.
> 
> > >   ld.lld: error: <unknown>:0: compat_sys_gettimeofday changed binding 
> > > to STB_GLOBAL
> > 
> > I haven't been able to reproduce this on i386_defconfig with
> > CONFIG_LTO_CLANG_FULL and using clang-22, but the patch makes sense.
> 
> I was able to reproduce this on v7.4-rc7, with clang 23.1.7 and
> allnoconfig + CONFIG_LTO_CLANG_FULL=y + CONFIG_COMPAT_32BIT_TIME.
> 
> > Is that the only such error you get with LTO?
> 
> With the config above, yes. I did not try others. 
> I intend to send a patch to make this case more obvious, too.

So I put a patch to fail the build when COMPAT_SYSCALL_DEFINE() is used
without CONFIG_COMPAT set through 0day. It looks good except for the
intentional cases in kernel/time/itimer.c on alpha: getitimer and setitimer.


Thomas
