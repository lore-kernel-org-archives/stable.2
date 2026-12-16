Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411051;
	b=TqJA2vklW4V9+1xX684zcLKf6/m+cw+MJH/xGnUar0G3/dTKZklo3DXDL4tfm2HRSlEa
	 FWM4NtWmKURizdlsNxuan/bRvwPt4u/Mcpc9mddC6sX7JadTN8G+beFSrfhnTjZoeVKEh
	 I1w7FZlCa+54J1zXlGip3F9isqf91Lhh9bWyAW84rVi+2PPKMx97QLQr9Kf7WTI/tV7ob
	 v4ySqhAS71IUYBcokmDz/WUznaH6wzhk7wTodUIOQnBQOEkJouH8SQ/0kSUlHXpkf4+ek
	 +KLAr4SBNfufQ0FTEgciRaF6Gd34JqJXQbggXyD5SxxzeFTVgrFLHfoChpDqZYDiVDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411051;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=ctswlP/AytVORv+dLKm/sHnjqnnHwZCihkEMYLir5FI=;
	b=MABHPbCFZRGgm751Gtju6NUWq9Jw98eRjs3UqxrexULSsFa/ezwKV6TCxmFrl+7Lv2Rg
	 ucGNbPFrwq9SGpnBTszihf3rkKaQWZ+eM7znsUufFmOC3x9hjMspttE2PeXSw5PsGITvv
	 CoWNfjYi7wKjky0hiTcJ8GSwr6LHrF1Ka+5HufYcrGh9d5WZbYqWz9ZlIYBzjdbzr6qPf
	 mskUmVNA3ZnyVul62lSghnFjo58932Rp9YCqThW/qWfHO6oTobzQOYFElp6Zg3uF+fnl4
	 lIjHnhlJP7kbNryldGhG089gY+7XJdOH8QOJZA4jLgh6mImjNchhOHfzrW6qXezvpQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HhhRrke3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=jptPX10E;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1516606A31F;
	Wed, 16 Dec 2026 08:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1516606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HhhRrke3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=jptPX10E
Date: Wed, 16 Dec 2026 08:50:47 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797411048;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ctswlP/AytVORv+dLKm/sHnjqnnHwZCihkEMYLir5FI=;
	b=HhhRrke3oUrsibNtkWahjGOTIYw2Zzts7blUrCE12pyvSryiOgAB42N4FJ/zYUhYnLXNEM
	Z81R0vlZeHpHerFuOlXEGOzydxCXYUA91XDI7IBrmoHQX7fwHBsmXFMSPeLMNcAGgZrI92
	nu9QPdewV+feOQuHicVPxVg0PVHFsx3dpUAYO8uOQOdH8oNKHyRGAifFkbN9U2ImxNoVcL
	jP7reEVAbZM26zVpuPKNqZ50HF6L+D0Hk8zIYWSmIpFZPOQgffJF/Bf7BHU7bitWg21Ksw
	47tyn4tPiIMTZe9iFEgGzPEEhV5oxtYvogKaZlBxAQSsbqKffSI4xlayLyzNCA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797411048;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ctswlP/AytVORv+dLKm/sHnjqnnHwZCihkEMYLir5FI=;
	b=jptPX10Ei3hdDFvvieKjmHmwOAcBq3nWZp8yz3NuRvVGh6ln+j6AhzAsagIqdLo0PE8n/H
	C98gEm2YMBpviWCw==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] time: Gate the compat gettimeofday() definition
 behind CONFIG_COMPAT
Cc: kernel test robot <lkp@intel.com>, thomas.weissschuh@linutronix.de,
 Thomas Gleixner <tglx@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261216-time-compat-ifdef-v2-1-4482fa42617e@linutronix.de>
References: <20261216-time-compat-ifdef-v2-1-4482fa42617e@linutronix.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741104791.3929465.15390109276623245575.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     6e788a7c1af4849c7d7761cbb97950a531706cd6
Gitweb:        https://git.kernel.org/tip/6e788a7c1af4849c7d7761cbb97950a5317=
06cd6
Author:        Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
AuthorDate:    Wed, 16 Dec 2026 08:27:26 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Wed, 16 Dec 2026 09:46:44 +01:00

time: Gate the compat gettimeofday() definition behind CONFIG_COMPAT

Compat system calls do not make sense without CONFIG_COMPAT. While the
related CONFIG_COMPAT_32BIT_TIME has a similar name, it does not depend
on CONFIG_COMPAT but can also be used on regular 32-bit systems.
On a system with CONFIG_COMPAT=3Dn and CONFIG_COMPAT_32BIT_TIME=3Dy both the
ENOSYS stub and the actual system call are defined.

Clang with CONFIG_LTO_CLANG_FULL detects this:
  ld.lld: error: <unknown>:0: compat_sys_gettimeofday changed binding to STB_=
GLOBAL

Gate the compat system call behind CONFIG_COMPAT again.

Fixes: dce21fb3d570 ("time: Respect COMPAT_32BIT_TIME for old time type funct=
ions")
Reported-by: kernel test robot <lkp@intel.com>
Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Arnd Bergmann <arnd@arndb.de>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261216-time-compat-ifdef-v2-1-4482fa42617e@l=
inutronix.de
Closes: https://lore.kernel.org/oe-kbuild-all/20261212222403.fiNPujte-lkp@int=
el.com/
---
 kernel/time/time.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/time/time.c b/kernel/time/time.c
index 079ab34..9d179ba 100644
--- a/kernel/time/time.c
+++ b/kernel/time/time.c
@@ -232,6 +232,7 @@ SYSCALL_DEFINE2(settimeofday, struct __kernel_old_timeval=
 __user *, tv,
 	return do_sys_settimeofday64(tv ? &new_ts : NULL, tz ? &new_tz : NULL);
 }
=20
+#ifdef CONFIG_COMPAT
 #ifdef CONFIG_COMPAT_32BIT_TIME
 COMPAT_SYSCALL_DEFINE2(gettimeofday, struct old_timeval32 __user *, tv,
 		       struct timezone __user *, tz)
@@ -253,7 +254,6 @@ COMPAT_SYSCALL_DEFINE2(gettimeofday, struct old_timeval32=
 __user *, tv,
 }
 #endif /* CONFIG_COMPAT_32BIT_TIME */
=20
-#ifdef CONFIG_COMPAT
 COMPAT_SYSCALL_DEFINE2(settimeofday, struct old_timeval32 __user *, tv,
 		       struct timezone __user *, tz)
 {
