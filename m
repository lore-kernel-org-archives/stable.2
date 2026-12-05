Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796500863;
	b=POc2YgpB4mLeVmMdjS3FN6t1QLyVMV1cYDpqDtjsb740HMMghly//4nXq99XT7gCtsJB
	 hfykjcmQT66PjaDESYvb/g9RSXSyyg3uVhC5kzLz9IKkCR8/W6Tuelb82rCmdDs3IuN+v
	 S01BzMuXPuINvbxUC9rhxpW/2pd/1j7k0PqJ7FINEbeoGOYpTE4x1JDjtV17aRnivxay/
	 NAT1As6oT6SmNEjBZQTeuwD7xbQccN0CgncLmkCMU0C97fbYP6mJuw+lMugJHtyKp9SsX
	 lmsyPz4zd3ZCxtxsVaV51fWtiNu25BkZOuj9FSPuvN9vgoltdhr4uw4vjKSCdeTMghw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500863;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=xsIGqUDr0iY2YsaNMjG1+a30GvjfOqAq4sdZrprTvzY=;
	b=ZFIGKbtBq+MNlG6tNAtpF3G/Kfxo+QSr0A8VWfoVQOrUYLG852MTO+gPvTaphXRpbGvQ
	 rXacJsHsBqS7TXYJPz0+PINZvKXDrrXwwm9v81pufkoMX38tnWmI4GxY1h4ct7sgN1Ykg
	 6qqXTHNXI4s3wdYPkU0UNmN1QnEtbwhW6lrf/gHWVFWkybzlNqS5httNlJFDCsfQDNIXs
	 btgYkXaN3utpTPuPDETIDoRJ5e16b8LXb6Ce3ImPUobtzFyNoynuAGoEjFQhfpKp9Hdd9
	 sHloBbJ3Rz2vvAhgJj2L3+8y5Qscp6Xk5DNyiWNnl3Y7NVvFoVRlpno2LVHs7yM8/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Ceg9x+Q4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="lHK/TQYz";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198A2606A31F;
	Sat,  5 Dec 2026 20:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 198A2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Ceg9x+Q4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lHK/TQYz
Date: Sat, 05 Dec 2026 20:00:57 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796500860;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xsIGqUDr0iY2YsaNMjG1+a30GvjfOqAq4sdZrprTvzY=;
	b=Ceg9x+Q41ni7sGjDnNRAnP7qApP5MJdXQe0nqf6il2muVVEvDpZ/QA7+IjUz2a4O811kkz
	KQQokOZdeVaBSTPT95sNMinH+qVa6RHCZreusU8J8UA4st3PTPJe0WhyOG4/8mEQmcHtOh
	z50K6VxRD8k3j6BmzW6uqU43B+tjQjUOUNMwzBO7/4uWeqC5iQmQ+lEkKAIYhKd0QwtTaf
	Pe6Oqrtliefg06sB8kyZgulBLJRvU86pNaxF6Ipae1jl4lTTI/9LfTbJY6iA/zCvUsLqUE
	mKPoIRmyyxoo+E+55Cyj/L+Cx2wILx5Atrw0D8W0yKbpStdyhL1vIQIzYqHEEQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796500860;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xsIGqUDr0iY2YsaNMjG1+a30GvjfOqAq4sdZrprTvzY=;
	b=lHK/TQYz+5HORvhkuCLnaMvIZwaq+wDfDUPxbIKZk0MdZoNv62sooqrFEL+lPX8smf1zqw
	ZD3KF3yVYM9l6kDA==
From: "tip-bot2 for Shawn Shao" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: core/rseq] rseq: Clear stale yield state on slice grant
Cc: Shawn Shao <shawnq1@163.com>, Thomas Gleixner <tglx@kernel.org>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261205033944.2871328-1-shawnq1@163.com>
References: <20261205033944.2871328-1-shawnq1@163.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179650085779.2286038.6112818634188473947.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the core/rseq branch of tip:

Commit-ID:     6602eb187c8c083a170b89dab9e7abe509d598bf
Gitweb:        https://git.kernel.org/tip/6602eb187c8c083a170b89dab9e7abe509d=
598bf
Author:        Shawn Shao <shawnq1@163.com>
AuthorDate:    Sat, 05 Dec 2026 03:39:44=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sat, 05 Dec 2026 20:57:41 +01:00

rseq: Clear stale yield state on slice grant

rseq_syscall_enter_work() sets the yield result of a rseq_slice_yield()
syscall before ptrace or seccomp decides whether to dispatch the
syscall. If entry processing aborts the call or changes the syscall number,
the syscall body does not consume the result.

Due to the stale result a subsequent rseq_slice_yield() will return
'yielded =3D=3D true' unconditionally. That's wrong as the subsequent
rseq_slice_yield() invocation is related to a subsequent time slice
request.

There is no point to handle this situation in the entry code after
rseq_syscall_enter_work() because the aborted syscall leaves the critical
section scope.

Fix this by clearing a potentially stale result when the next time slice is
granted.

Also clarify the undocumented validity of the rseq_slice_yield() return
value:

  The return value is only valid when rseq_slice_yield() follows a grant
  observed by user space at the end of the corresponding critical
  section. Any invocation outside of that condition and scope returns a
  undefined value.

[ tglx: Massage change log ]

Fixes: dd0a04606937 ("rseq: Implement syscall entry work for time slice exten=
sions")
Signed-off-by: Shawn Shao <shawnq1@163.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Cc: stable@vger.kernel.org
Link: https://gist.github.com/shaos26/525e502547c0fd673e93067aed7f6d88
Link: https://patch.msgid.link/20261205033944.2871328-1-shawnq1@163.com
---
 Documentation/userspace-api/rseq.rst | 6 ++++++
 include/linux/rseq_entry.h           | 2 ++
 2 files changed, 8 insertions(+)

diff --git a/Documentation/userspace-api/rseq.rst b/Documentation/userspace-a=
pi/rseq.rst
index 8549a6c..42b6e3a 100644
--- a/Documentation/userspace-api/rseq.rst
+++ b/Documentation/userspace-api/rseq.rst
@@ -191,6 +191,12 @@ leaving the critical section to relinquish the CPU. The =
kernel enforces
 this by arming a timer to prevent misbehaving userspace from abusing this
 mechanism.
=20
+The return value from ``rseq_slice_yield(2)`` is only valid when the
+syscall follows userspace observing the granted bit set at the end of the
+corresponding critical section. A call outside this sequence is invalid;
+its return value is undefined and must not be used to determine the result
+of an earlier or unrelated time slice extension request.
+
 If both the request bit and the granted bit are false when leaving the
 critical section, then this indicates that a grant was revoked and no
 further action is required by userspace.
diff --git a/include/linux/rseq_entry.h b/include/linux/rseq_entry.h
index 31ce349..7806fd8 100644
--- a/include/linux/rseq_entry.h
+++ b/include/linux/rseq_entry.h
@@ -174,6 +174,8 @@ static __always_inline bool __rseq_grant_slice_extension(=
bool work_pending)
 	rseq_stat_inc(rseq_stats.s_granted);
=20
 	curr->rseq.slice.state.granted =3D true;
+	/* Clear stale state left by an aborted rseq_slice_yield() syscall. */
+	curr->rseq.slice.yielded =3D false;
 	/* Store expiry time for arming the timer on the way out */
 	curr->rseq.slice.expires =3D data_race(rseq_slice_ext_nsecs) + ktime_get_mo=
no_fast_ns();
 	/*
