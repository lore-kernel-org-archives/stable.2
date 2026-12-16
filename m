Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406058;
	b=e8t9JJKbyAcrLKyX2nI+gxyqSGpUpgvYE2uPkpO5/S7vwDX1KuvvVfbE+Pjz2jzLUq+3
	 e+a7MZs1lwR4HzB+rb+ZxhX0Jh5OzNBQS3t245HR1K6Qziexssv9G3XgDqh77djcGYGoV
	 7gfk0UVgZalas3F0SZxAaBr1W3EV2UPGFIDxrS6H+S9AevmT6aGGdIwO32NIcyOAEHor0
	 p/4qalvVspGHO3SnTuzxfebegNy3RgAbHS8iiObFA4FYn0qKXLEYYozdTQKkdQuRLmw50
	 j9R3fGbVAegQ5/IBLNY3wGCm9j/DmxWjQnaC7ZrYB0vhaFs/c+N6rGKwuW318DkfRQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406058;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=7SyyssDxU6/8NTkkEWgfIRGJ97ECtyA3/N6arWR/jVU=;
	b=2N7qNRvku+NJKt3a6fxxkdZkJtjLMpLFTbdy7WjlF4RQRxklAkMl+NZ3xr3yEzW/+rzy
	 d2hTQwbZ453TrTrrU1mPnqOX69D7qDadjdpL9/pWGbNXKXIcV9q/1rKgGuXVs/MWEN+9T
	 vULPlhSQvfio3mcioIWhakR7O7eUigDCtSrH5ddB1tfzI5th6Be+9VIiEl6PRTXbCElLb
	 +G3jrEhn/cpHNWo5cGpH7x9M3oirFGG663bRh82q4KT3bmHYLyzChfWLJnZus3pCJIERt
	 vIMsiF7E4e7zFHQNjuE9W0jM0lFx0POjJ2N2nWf/hswbRupgo+UWNUkFzxDwzDJ184w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZRfyBDP4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Wt9g3sEl;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BCE606A31D;
	Wed, 16 Dec 2026 07:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2BCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZRfyBDP4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Wt9g3sEl
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797406056;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=7SyyssDxU6/8NTkkEWgfIRGJ97ECtyA3/N6arWR/jVU=;
	b=ZRfyBDP41b7DKFNukBlVpIxO9n7tryRfxGrX+e23oPcLrRh51HkGAI3rEIZ4l+dT3Ud/qz
	P+X6spITHPpcTY6+iNPxVs41bUWVX7cE3xqTzNU97gykZsk9oG9xIwnG+NWlXCEw0Jsapn
	HfmgEpZpA7o/kVf3Sl0/Mx9YTa84fp6IQgGefcMn2HPhMcsyvs86VBFRrnLnNeuZJ3Oc6y
	OsthLs6IJEuYY6OyaB+iVLQ4g7/uRm0qNRmYn8ManEv0SALKoVzEoA8cJkdFmSB/gSI/tu
	q+JO6535Qn8BaxkvYG5x8qx06xIJA1WQl85/CdMvVaCU6PrFG8/t/Lrw6V8ZPA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797406056;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=7SyyssDxU6/8NTkkEWgfIRGJ97ECtyA3/N6arWR/jVU=;
	b=Wt9g3sEliBoPRTdoUVjPFOpyFnkoWZZXIY9fmiyeKk3nMTwSsu6KPNYM4lwW+5fBPygVUr
	kv3sHHlVXi6OsbDg==
Date: Wed, 16 Dec 2026 08:27:26 +0100
Subject: [PATCH v2] time: Gate the compat gettimeofday() definition behind
 CONFIG_COMPAT
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-time-compat-ifdef-v2-1-4482fa42617e@linutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4XM2jFMqwiu/A/DgsdUxmhL2kIwh
 H8XcO/yJOeeO0NgLxzgmszgeZQgzq6gDgk0XWUfjNKuDCpVGSk6YZQ3Y+PefRVRTMsGz6xzdcl
 NXegM1l3v2ci0N+/lj8NQP7mJW2gzOgnR+c9+OtLm/euPhIS6IlY6pSI3dHuJHaJ3VqZjy1Auy
 /IFl5S8HcgAAAA=
X-Change-ID: 20261214-time-compat-ifdef-5e38278fb936
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Arnd Bergmann <arnd@arndb.de>
Cc: linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
 kernel test robot <lkp@intel.com>, stable@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797406055; l=2139;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=vYmajXrY0CMp4n6ZjdylWdjIGHLTfwbHl18eNFIC64s=;
 b=FynXTtRy8CGQrmmT3rufGK0CTyZlXY20ogk5QJvJX8Sb1eUpZzSVyyAmDLy4RV3DZTv5MPrCV
 YwE7NYFFpfvAj9/YYLUH7JYhDTwrvzsrq92R9lnDGirqOqtrqj6N+wM
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Compat system calls do not make sense without CONFIG_COMPAT. While the
related CONFIG_COMPAT_32BIT_TIME has a similar name, it does not depend
on CONFIG_COMPAT but can also be used on regular 32-bit systems.
On a system with CONFIG_COMPAT=n and CONFIG_COMPAT_32BIT_TIME=y both the
ENOSYS stub and the actual system call are defined.

Clang with CONFIG_LTO_CLANG_FULL detects this:
  ld.lld: error: <unknown>:0: compat_sys_gettimeofday changed binding to STB_GLOBAL

Gate the compat system call behind CONFIG_COMPAT again.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261212222403.fiNPujte-lkp@intel.com/
Fixes: dce21fb3d570 ("time: Respect COMPAT_32BIT_TIME for old time type functions")
Cc: stable@vger.kernel.org
Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
Reviewed-by: Arnd Bergmann <arnd@arndb.de>
---
Changes in v2:
- Pick up Reviewed-by from Arnd.
- Fix reference to CONFIG_LTO_CLANG_FULL.
- Link to v1: https://patch.msgid.link/20261214-time-compat-ifdef-v1-1-3a1e230198f1@linutronix.de
---
 kernel/time/time.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/time/time.c b/kernel/time/time.c
index 079ab34f61db..9d179ba93111 100644
--- a/kernel/time/time.c
+++ b/kernel/time/time.c
@@ -232,6 +232,7 @@ SYSCALL_DEFINE2(settimeofday, struct __kernel_old_timeval __user *, tv,
 	return do_sys_settimeofday64(tv ? &new_ts : NULL, tz ? &new_tz : NULL);
 }
 
+#ifdef CONFIG_COMPAT
 #ifdef CONFIG_COMPAT_32BIT_TIME
 COMPAT_SYSCALL_DEFINE2(gettimeofday, struct old_timeval32 __user *, tv,
 		       struct timezone __user *, tz)
@@ -253,7 +254,6 @@ COMPAT_SYSCALL_DEFINE2(gettimeofday, struct old_timeval32 __user *, tv,
 }
 #endif /* CONFIG_COMPAT_32BIT_TIME */
 
-#ifdef CONFIG_COMPAT
 COMPAT_SYSCALL_DEFINE2(settimeofday, struct old_timeval32 __user *, tv,
 		       struct timezone __user *, tz)
 {

---
base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
change-id: 20261214-time-compat-ifdef-5e38278fb936

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>

