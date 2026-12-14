Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240738;
	b=rZ0JqakJ5k6JZ5AVQMqTLqQqN+uOEzaDfsocbjf+kEeliQPH9225kPr3N0InAmss2Ty+
	 nwHo9C7ymtPARVDwazMveu1HTO7epDF5Mng6sMxf7uh6cC/rpxeRiNBYYyNSd6xmpE8o7
	 sKIb99R1AMOIksYSVFmfEm/MSzRoeMijMs+df531FG0LTu57s8NZMfES53+RQgUVQHajm
	 nmdcxtFchPqiIhaKwqrOEFaBA5Jc0lP0iXRIdTi9QJjh7Uk72COf5RlDQ+J9uZEo4UHSd
	 tktTEahpLFlMnbGdPjEGKMb0vAobhAGupBChLpHcMOag+apPzdFmM6u7obCPlRZnj8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240738;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=20E+Ah0z400cII2M8A90NAx4P9/HbAxH8c9EAY1wcrE=;
	b=wLDIKYUxi4ejmR4KcDNJhnIBGL8lTuolNx418hdDit995FmEWRXzbLg1Yc1j6E6bB2XA
	 eDRcD0tX8FUzzxBjoZT9EbbDTBoltQ/RISO+ux+hR6Ay5XVv1jWEGCGs651lMvb4NwluP
	 b7kJNtk7Gh8EaarhqGqYRXpwOEwniUf+b6Fsyg8mkwtPQuDO/pdNWVlRIrHPLZfbpOJRO
	 tNYmnWun3oNumPY3e396LT7jfcZnomTtu6hs15sWJ9LJcLMtq5N7z53bLnqkYBUqHTblY
	 ppVMcWDzna/S2kjBHMSR1IvQX4oz5bCm5DsXBYt0E8NB+2zyVyGtDUY6ngoXM2IfD7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Es1sccOj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NEMONmf+;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2497606A31D;
	Mon, 14 Dec 2026 09:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2497606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Es1sccOj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NEMONmf+
Date: Mon, 14 Dec 2026 10:32:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797240736;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=20E+Ah0z400cII2M8A90NAx4P9/HbAxH8c9EAY1wcrE=;
	b=Es1sccOjyksM0dpT9ooitGHrSKq9q2FpIMth4NkJI92G3M8IrNY1Gu3RWy2UB9rmwssYnt
	2xcDCFMpUJKv1Q143g+wPs5IX71Q6jBFVL/Zo+r9cwO3UzLX/+j9+Ir4J6oZh8lIrgkPoN
	v80vpSCM8NABW27/LFf99WHs3fxBxISydcTbf+/FNKS5SlpGbTyRqixD+tRRC1Ls2IZmM/
	TO/csjo87vpV2a3Ne0zFgLQp5lNcecepIYluLFqULES+2rD1jn5Ac6DOm2Bec/iuA+AMoE
	r9lPsdFJJ3NF5Tspmz3A3918JNHCxwwhhD97gLAvvBkXCCUKNPpSFcgPlubeUw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797240736;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=20E+Ah0z400cII2M8A90NAx4P9/HbAxH8c9EAY1wcrE=;
	b=NEMONmf+q7nVqWqQmZpP2e1xmvhgCuVgnrBqT/Hc+Ztwis7Li040krrdyU9SPejFHJEHuC
	+dCqLLiZ+SWXeCCw==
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
Message-ID: <20261214102929-85185aea-d873-48bb-abde-27c9ec2b41fc@linutronix.de>
References: <20261214-time-compat-ifdef-v1-1-3a1e230198f1@linutronix.de>
 <2937a51c-5d42-477b-9898-1deddeb5b374@app.fastmail.com>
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
In-Reply-To: <2937a51c-5d42-477b-9898-1deddeb5b374@app.fastmail.com>

On Mon, Dec 14, 2026 at 10:05:04AM +0100, Arnd Bergmann wrote:
> On Mon, Dec 14, 2026, at 09:12, Thomas Weiﬂschuh wrote:
> > Compat system calls do not make sense without CONFIG_COMPAT. While the
> > related CONFIG_COMPAT_32BIT_TIME has a similar name, it does not depend
> > on CONFIG_COMPAT but can also be used on 32-bit systems.
> > On a system with CONFIG_COMPAT=n and CONFIG_COMPAT_32BIT_TIME=y both the
> > ENOSYS stub and the actual system call are defined.
> >
> > Clang with CONFIG_LTO_FULL detects this:

Of course I messed up the config name, this should be CONFIG_LTO_CLANG_FULL.

> >   ld.lld: error: <unknown>:0: compat_sys_gettimeofday changed binding 
> > to STB_GLOBAL
> 
> I haven't been able to reproduce this on i386_defconfig with
> CONFIG_LTO_CLANG_FULL and using clang-22, but the patch makes sense.

I was able to reproduce this on v7.4-rc7, with clang 23.1.7 and
allnoconfig + CONFIG_LTO_CLANG_FULL=y + CONFIG_COMPAT_32BIT_TIME.

> Is that the only such error you get with LTO?

With the config above, yes. I did not try others. 
I intend to send a patch to make this case more obvious, too.

> > Gate the compat system call behind CONFIG_COMPAT again.
> >
> > Reported-by: kernel test robot <lkp@intel.com>
> > Closes: 
> > https://lore.kernel.org/oe-kbuild-all/20261212222403.fiNPujte-lkp@intel.com/
> > Fixes: dce21fb3d570 ("time: Respect COMPAT_32BIT_TIME for old time type 
> > functions")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Thomas Weiﬂschuh <thomas.weissschuh@linutronix.de>
> 
> Reviewed-by: Arnd Bergmann <arnd@arndb.de>

Thanks!
