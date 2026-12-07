Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.136.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652782;
	b=bd1MNQmEThQk7vHSlJp7/FJQTet2MkkbI8gq/KReI1U0/qCt7VmtSebTGXeFLViNKT7P
	 xkjesb0m49+kYl3wby/yxiYVNTKmXBpkPLhBOOclAJjDZb+BUFZ2mzpABPshYtmrSSXkr
	 eTIOMO2cTRefZH7AifETthXShPWwOT2NYA697ISQm4P9GtFheJKDQuu89yeqfVNk5LINv
	 nmh38zFRVUZRgjEXejh16w8VJDuAV3Q1nrBaE+VSMTlkjF+GX19Wrn0W0gFv2bU5mWUDy
	 vZYxS8NnFfzzWRv20XcUuOawk5Rgg95GmOCTDopIfAEpO+2lIuXq+pegI2xct+4TVag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652782;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p7HrJDtcEa+NCW+NCCu0cZ43WgT68AHOj9W6M9b7N5s=;
	b=I2Cbb5ICRaAeP0J8urTKw0uHopXnyMrZHlXRoq4oZFBh1j7Nl3FQFYFI5Xj3UGDfHopA
	 8TZ2g3k8rafIpifgL6YEeUDDQKXOJhO0QexYlXj2x3yvhelm9/rf9DOP+HKZTbqBR/62m
	 szKkwACHfJBbxaxt1VNXCmWXtJBkC81ZAtXo4mOErfw0YX6CzIr6Z4uvE9dcdwXaHYdh0
	 BKHHBstbPJLYyg2M+2fsJI+xZUat3KYLDN3RieqJHP6+STfYVcaaFgfO4AYnPv0i5nhG2
	 lXSDmd3euDp/Fj1+5LpLNbHDpSwbWOnAxqcxvZoJjQdmQw8WxNXU4D5iYeH5Vnap3Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unibo.it;
	spf=pass smtp.mailfrom=cs.unibo.it;
	dkim=pass header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=ilsFzJDp;
	arc=none smtp.remote-ip=130.136.161.50
Received: from mail.virtlab.unibo.it (mail.virtlab.unibo.it [130.136.161.50])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8ACE5606A32D;
	Mon,  7 Dec 2026 14:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ACE5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cs.unibo.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unibo.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=ilsFzJDp
Received: from eipi10.home.studiodavoli.it (unknown [94.32.99.206])
	by mail.virtlab.unibo.it (Postfix) with ESMTPA id 941081C025E;
	Mon,  7 Dec 2026 15:12:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=cs.unibo.it;
	s=virtlab; t=1796652775;
	bh=xhpRrtFYgVXlDPprFu5QZ1W/VIkgX7Xev2M+j8H0hmg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ilsFzJDpY7IZaT8Ap6E3QfLAMcHb5lEWG2UEY/HcX1lV4gtZzgDoBYjGjossOROmH
	 MW+ljPXgP0Q84IO9WLqRVHzKEn6wtD98fy2GjYzqSz6eXSOPWNpZrz3ZP8pxw1hyOb
	 +WATkh+TjvnkcN4d02MyrLrcDhgpPyJphlg2sgOM=
From: Renzo Davoli <renzo@cs.unibo.it>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>
Cc: Renzo Davoli <renzo@cs.unibo.it>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	=?UTF-8?q?Michal=20Such=C3=A1nek?= <msuchanek@suse.de>,
	Mukesh Kumar Chaurasiya <mkchauras@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Athira Rajeev <atrajeev@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	"Dmitry V . Levin" <ldv@strace.io>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] powerpc/syscall: Return the preset value of skipped syscalls
Date: Mon,  7 Dec 2026 15:12:37 +0100
Message-ID: <20261207141239.1912048-3-renzo@cs.unibo.it>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207141239.1912048-1-renzo@cs.unibo.it>
References: <20261207141239.1912048-1-renzo@cs.unibo.it>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When ptrace or seccomp skip a system call, r3 (and CR0.SO for "sc")
already hold its return value, set either through
syscall_set_return_value() or directly by a tracer, e.g. with
PTRACE_POKEUSER at a PTRACE_EVENT_SECCOMP stop.

Since commit 05c033db7e9a ("entry, treewide: Make
syscall_enter_from_user_mode[_work]() indicate syscall execution"),
system_call_exception() returns syscall_get_error() for a skipped system
call.  syscall_get_error() is 0 for any non-error value, so a success
value is replaced with 0: the value set by a tracer, or the val of a
SECCOMP_RET_USER_NOTIF response.  Among others, the seccomp_bpf
user_notification_* and TRACE_syscall.seccomp.syscall_faked selftests
fail.

Return the error from syscall_get_error() if there is one, and the value
in r3 otherwise.  The error path is unchanged, and a success value is
returned as it was before the conversion to GENERIC_ENTRY, when
system_call_exception() returned regs->gpr[3] for a skipped system call.

Fixes: 05c033db7e9a ("entry, treewide: Make syscall_enter_from_user_mode[_work]() indicate syscall execution")
Cc: stable@vger.kernel.org # v7.3
Suggested-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
Assisted-by: claude-opus-5-5
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Renzo Davoli <renzo@cs.unibo.it>
---
 arch/powerpc/kernel/syscall.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/kernel/syscall.c b/arch/powerpc/kernel/syscall.c
index f7412556a9e8..7b35b895b70c 100644
--- a/arch/powerpc/kernel/syscall.c
+++ b/arch/powerpc/kernel/syscall.c
@@ -19,7 +19,14 @@ notrace long system_call_exception(struct pt_regs *regs, unsigned long r0)
 	syscall_fn f;
 
 	if (unlikely(!syscall_enter_from_user_mode_randomize_stack(regs, &r0))) {
-		return syscall_get_error(current, regs);
+		/*
+		 * The syscall was skipped by seccomp or ptrace. r3 (and CR0.SO
+		 * for "sc") already hold the return value, set either through
+		 * syscall_set_return_value() or directly by the tracer. Hand
+		 * it back in the form syscall_exit_prepare() expects: -errno
+		 * on failure, else the value in r3.
+		 */
+		return syscall_get_error(current, regs) ?: regs->gpr[3];
 	}
 
 	if (unlikely(r0 >= NR_syscalls)) {
-- 
2.47.3

