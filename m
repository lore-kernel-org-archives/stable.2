Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590613;
	b=jU0GAUojm68eDB1KrHY7ybfd7Yk5tRqFfWIFhIOm0sWZPvDdjn1OswWHAD+J+pAYosF0
	 7jCuyScuDwhH11sOc1sNw93LZebLkMrnd4Uo09fLlfqwzuPFz2GdXyFrS2D2B9w2too95
	 D7PZeF2Z7U+QJE5VgMx3MyQwpk5uJTCP4LGyWn1EBA06QxbEsDxG2nnabmqzBf3BX6pym
	 i8mp/mWZuLjYKGTLpzNNu0+qarbHHj9IhZBiBGZ5tL+q4azeEm0sgmsEf9bZ9aapo6sj1
	 xCZgE/3/ByjxqQ7s1BgW/zDMHuRUsHFaJ1/eBqzgOQQ2eoS+kcx9QRiXqAyc7oZQPWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MPDaI3sOksjTCPe2AOMsG1Ic7JcT5H7tbP35urQIQqc=;
	b=VbOJ9+Q37EISwPu9ulgF6SuP49JFo8d66YO2hKP2tNMdj6o9GlTa21rl5py0oAkeCqNj
	 NdiC5DCFXqwvfQywy1jUZze4DqDwv/te1v00P6p9jnLkrYT3eVwD6B7HSaPr+fQVOl6Db
	 zketjqOcXxFvqNH4vCpWz+/ZcnuhYs8Q8BAdru+HQ6V/0F5t4JyjEttGBwvi6E0uuOZI2
	 zOtsyF8e/hhZTqP+HVcD8gSTj/MwQ9p3JWs2lxUF0sZ6Z0y3dFSyYF3xYmVH3xb8h98B2
	 ePTaZwt8rmJI3H2pTkNjPhRe7eMe1Fiw1pmM39/neOcNTO5UdePufOQfritS+rARe6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=QnpoJwRB;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E179606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 00:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E179606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=QnpoJwRB
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so2379644a91.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 16:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798590611; x=1799195411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MPDaI3sOksjTCPe2AOMsG1Ic7JcT5H7tbP35urQIQqc=;
        b=QnpoJwRBW9ic21/KcNXpCsb959i0AzPqBCI424dwu7lK9jzhz+2hOS98wlO9uMMMqR
         as4zFOeKJK6YYxF/rElifrZ16Mv08prgOhORxCCgU7gg6PGH4B94NQsLi6P9wnmB2McE
         Niy5qOKNX+UANbwR0Epsu2cPqq1b1AjtpjpwFOEPVFfHc+cjpUDT2IITZtVEiHaJpcuE
         1Kr867cajOT9j8BS5u8pij2pw/n6NnVdmcrBhZPgVuZqJuH9fvpp5U878iDlYuKqIPs8
         K//49My4l8g65x1CfvM4V0rHEGTASrRvyum4XNgFH5e6tvFaWu8j1vecP1T2I0uInQaA
         X5oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798590612; x=1799195412;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MPDaI3sOksjTCPe2AOMsG1Ic7JcT5H7tbP35urQIQqc=;
        b=ghLX1sFn2HWpZogz7krWv41f0xuExLHzCnMS2UxFaUU98NYnQt1Lbbs9qPR8OnslkU
         lf7e/t6s2dq0zQARylrBXgJ2J5Wa0ASq81u1zn4nn5F63UTyCHsX15jT4zGcMbzh6BRM
         o9kyQKiL9O8i7/bgteeBWav4Ur23UYc7v++X2DceHlhXYupgPWFIqzMIHHn9sxTuOzHr
         gNx+1vW6xHWe1cKliUiIRVtJ0t0w/25qVYDFYJwt1P0QVT9KI4fP7oJCdj0GUKZdlG3v
         eFhGKjzV72hG+JElQCb3VfisgEM0uyuRFPZfIiYmlcQv8weo2NX2H+4m6kEHtVOps5SU
         GddA==
X-Forwarded-Encrypted: i=1; AL+hErE1CUJve3I7dmHWxarJGXqpUX/IPzFJPmhMVI9qC1NBI7eOU2Gnq+PxzW/B0o/SXlXDKtCWXak=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtWu/H81JtTIuxDKOIdijeLjRjvAzu+OPDKH1xwhQIVm0loawI
	Yl1RsnuoqKB/73MJ/s6KiQqohxwLZxYKC2KA48mZmtG3uTzmPoMVwk7+dCp0cIaaLoQ=
X-Gm-Gg: AZFdTZccKWQtOz342M21BXweN3Rfyky168FFGsi8nZaonoXwFKwB5dnezu2pAdfrTCw
	MQDNEV2gzjtXNBPzzcSf6Gygp1He91Lyu/uKi/uf37SEKoWNbxq0gq3YeOlPNmc+4osDdncxSe9
	rOWRqDWtzqFOT/5M4zDTebjMiCtHR/2oBSiQdiktfBI96Oom7ZQYsDoJyzqgPCJaip9P31gS7uX
	M1ShuSILih8ZEJstYzHzxiEUF9rF9MYNlDsfNyCDuqp5qRzV9CPMfHRGfvJU/0PIhUPDw72IOTX
	lI2A8nWoTLol/9OtoFecv/FtnZCCNwFBywM4wChx2+NdMrkt+mGolHT71n1sjJNccQbFGPpSpGE
	gy4Tel1zoLqu8qwzBxnyUmyf/3kBcY4d3664dvdkKoDmqe0As1Ly1BA4s5T9ywgYJEjsN1NlLYj
	cdkcpg5Ap66Ud+dN7LqHeQt8HWN66m1RkMKJF33JPK7Y2s05aF09tLAAwpATKd17BwwHT5pSXcF
	FOCNTJc2OT3II2cVODdDprIPCt7FRL7MNC/WRm0mbSN3M2p8WulqPMqduWl9PcDnVCpjvMDS+Mr
	gFNd/PloLD0arQsxw2sUV7Djv79zaf1omAZ25/Og89MRdXzS34LEHo+yFE0DBu0ICo0dOU932F+
	ueQu+UZ7+yAuEFkJDm85KOTTH5IzgDU6IU2KK+c7IyGOoKKF9A6KqXJr5SZoGV0JJDVyJvemFkd
	BMkvDLmLmZZvZ0BvKknzNdCiZe9QI1W+uy0Q==
X-Received: by 2002:a17:90b:4c10:b0:3bb:a235:2ca7 with SMTP id 98e67ed59e1d1-3bbbb2255a9mr17543514a91.22.1798590611353;
        Tue, 29 Dec 2026 16:30:11 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-18e5-e23-e751-bf5a.sta.dodo.net.au. [2403:4800:34cf:9200:18e5:e23:e751:bf5a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm56370273a91.10.2026.12.29.16.30.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 16:30:10 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Aboorva Devarajan <aboorvad@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	stable@vger.kernel.org
Subject: [PATCH] powerpc/kexec: Have current be init_task while the segments are copied
Date: Wed, 30 Dec 2026 11:30:02 +1100
Message-ID: <20261230003002.61960-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

default_machine_kexec() sets the preempt count of the current task to
HARDIRQ_OFFSET before the segments are copied to where they go. The
copy is done with copy_page(), which uses VMX on CPUs that have
CPU_FTR_VMX_COPY, and the count is what stops that: enter_vmx_ops()
returns early when in_interrupt(). That is from commit 79c66ce8f644
("powerpc/kexec: Fix kexec when using VMX optimised memcpy").

Since commit ed1cd6deb013 ("powerpc: Activate
CONFIG_THREAD_INFO_IN_TASK") the count is in the task struct of the
task that asked for the reboot, where before it was in the thread info
of the static kexec_stack. That task struct is memory like any other
outside the kernel image, and a segment may go on top of it. The
comment above the two lines already warns of it:

	XXX: the task struct will likely be invalid once we do the copy!

When the copy has replaced the count with something that has no
interrupt bits, enter_vmx_ops() goes on: where preemption is counted
it changes the count, which is now a word of the segment, and then it
calls enable_kernel_altivec(). That
reads current->thread.regs, also from what the segment has put there,
and if it is not NULL loads regs->msr through it. If the word there
has MSR_VEC set, the vector registers are saved into the task struct,
which is part of the segment, and the bit is cleared through the
pointer.

On PowerNV the copy runs in real mode, and a load from an address that
is not memory is a machine check. This was seen on a Raptor Blackbird
(POWER9, 160 GB), where Petitboot's kernel loads the operating
system's kernel with kexec. Two boots in a row ended in a checkstop,

	pu.core ... (COREFIR[14]) Machine check and ME = 0

and the third went through. QEMU's powernv9 machine with that memory
size and 32 threads, the Petitboot kernel of that firmware (7.4) and
two kernels with their initramfs from the machine, does it on 4 of 32
boots. QEMU's log of one, from an earlier round of 16 boots with the
same result at the same address:

	Raise exception at c0000000000148c4 => MCHECK (1) error=200000
	Raise exception at 0000000000000e40 => MCHECK (1) error=200000
	Entering checkstop state: machine check with MSR[ME]=0

The first address is the load of regs->msr in enable_kernel_altivec().
A second machine check follows, at 0xe40 or 0xe44, and is what stops
the machine; why that one happens has not been looked into.

To see the overwrite, the 6.12.123 of op-build, with its patches and
its skiroot configuration, was made to print the address of current
and of the segments before the copy. In each of 40 boots the task
struct is inside the segment of the kernel that is loaded, for
example, with one of the two kernels,

	current c000000003a6c100
	segment 1 24d0000-59a0000

and 3 of the 40 stop at the same load. Which do follows from what the
loaded kernel has at that place. Taking from the file of the loaded
kernel the word that lands on the count and the one that lands on
thread.regs, a boot should stop when the first has no interrupt bits
and the second is neither NULL nor an address in memory. That holds
for 3 boots of the 40, and they are the 3 that stopped; in each the
word on the count is 60000000, a nop. The address above has it for
that kernel, came up twice and stopped both times. The 40 boots have
31 different pairs of kernel and address, and the 3 that stopped have
2 of them. One boot had a count without interrupt bits and came up:
the word on thread.regs was 60000000484641c9, which in real mode is
an address in memory. No boot had such a count with NULL. So the task
struct is overwritten on every boot here, and the machine stops when
the wrong piece of the loaded kernel lands on it, which is why it
depends on the kernel that is loaded and on where the task struct
happens to be, and was about one boot in ten here.

Have current be init_task for the copy, and set the count there. That
gives the count a place the copy leaves alone, as it had before the
commit above: init_task is part of the kernel image, and
machine_kexec_prepare() refuses a segment that starts below _end.
current comes from the PACA, and the CPU is moved to the static
kexec_paca at this point, so it is that PACA's pointer that is set.
Keeping copy_page() off VMX some other way would leave current
pointing into the segment for whatever else looks at it.

None of it is done for a crash kernel, by the test that already decides
kexec_prepare_cpus() above. No segment is copied then, and the dump
keeps the task that crashed as current of its CPU, with its flags and
count as they were, which the two lines that go also overwrote.

With this, in the same QEMU set-up:

	Petitboot kernel	without this	with this
	7.4			4 of 32		0 of 64
	6.12.123		3 of 40		0 of 40

In all 40 boots of 6.12.123 with this the task struct of the caller
is inside the segment as before, and 2 of them are ones that the rule
above says would have stopped. The Blackbird has gone through
Petitboot 6 times with the 7.4 kernel with this, which says little
given how often it fails.

The other ways in were tried in QEMU with the kernel this is based on:
ppc64le_defconfig with kexec_file and crash dump added, ftrace,
KEXEC_SIG and debug information off, and the print. It ran on powernv9
and in a pseries guest under TCG, each with radix and with hash, 16 GB
and 8 threads, and loaded the distribution's kernel of the machine
with kexec_load and with kexec_file; on PowerNV also the machine's
other kernel, and in a few boots the build of itself with this.
Without this, 136 boots:

				boots	inside	failed
	PowerNV, kexec_load	38	20	1
	PowerNV, kexec_file	38	21	4
	guest, kexec_file	40	33	3
	guest, kexec_load	20	0	0

where inside counts the boots with the task struct inside a segment.
Five of the failures are the machine check at the same load, at
c000000000018e24 in this kernel: four on PowerNV, with radix and with
hash, and one in the guest with radix, which takes five more in printk
and is then silent. Two are in the guest with hash, where the copy
runs with the MMU on: nothing comes after the switchover message.
Those two got to the switchover at the usual speed and were silent for
the rest of a limit of 200 seconds, some 165. The rule above picks six
of these seven and no boot that went through. The seventh, one of the
two with hash, has 0x16 for the pointer, which is memory in real mode
and is not with the MMU on.

The eighth is the half of the rule the Petitboot boots did not test.
On PowerNV with hash the task struct was on the relocation entries of
the loaded kernel, and both words were 0x16, R_PPC64_RELATIVE. What the
running kernel has at 0x16 + 264 has MSR_VEC and a transaction state
bit set, so check_if_tm_restore_required() stored it in
thread.ckpt_regs.msr, which was the addend of a relocation. Nothing
stopped; the loaded kernel started and took an Oops in
event_create_dir() on the pointer made from it, 012040e217e05465.

With this, 72 boots, 6 of each of the 12 kinds, have the task struct
inside a segment in 32, and 68 get to the loaded kernel. The 4 that do
not are in the guest with hash and were cut off by the same limit of
200 seconds, on a machine that was then busy with other work: they
got to the switchover in about twice the usual time, and 2 of them
have the task struct outside every segment. 24 more boots of those
two kinds with a limit of 15 minutes all got there, the whole run
taking 144 to 223 seconds. Before the test for kdump was added, which
changes nothing when it is not one, 136 boots of these kinds had the
task struct inside a segment in 72, and none failed; the rule says 8
of them would have stopped. In the guest the distribution's kernel,
loaded with kexec_file, starts and then does not find its initramfs,
with this and without, which is something else.

For kdump, with this the capture kernel came up and read from
/proc/vmcore in 37 of 40 boots, 5 of each machine and MMU with
kexec_load and with kexec_file. The other 3 are in the guest and did
not get to the capture kernel in 7 minutes. That happens without this
too: with a limit of 15 minutes, 2 of 24 guest boots without it and 4
of 24 with the earlier version. Two boots that stopped like that, one
without this and one with the earlier version, have the CPU that
panicked in pseries_cause_nmi_ipi(), before this function is called;
none of the 3 was looked at. crash reads dumps taken with this from
the guest, with radix and with hash, and they have the task that
panicked as current of its CPU.

The Petitboot numbers above for 7.4, and the Blackbird's boots, are
also from before the test for kdump was added; those for 6.12.123
have it. Not tested: a guest under KVM or PowerVM, and other than
the Petitboot boots nothing on hardware, so no kdump there.

The 7.4 kernels are those of a firmware build of my own for that
machine. The 6.12.123 kernels differ from what op-build makes: they
were built with the distribution's compiler, have the NVMe and ext4
drivers built in where the configuration has modules, have the root
file system of the 7.4 build inside, and both carry the print.

Fixes: ed1cd6deb013 ("powerpc: Activate CONFIG_THREAD_INFO_IN_TASK")
Cc: stable@vger.kernel.org # v5.1+
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kexec/core_64.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
index 58c13a59b93b..2e423bcaeccb 100644
--- a/arch/powerpc/kexec/core_64.c
+++ b/arch/powerpc/kexec/core_64.c
@@ -12,6 +12,7 @@
 #include <linux/smp.h>
 #include <linux/thread_info.h>
 #include <linux/init_task.h>
+#include <linux/sched/task.h>
 #include <linux/errno.h>
 #include <linux/kernel.h>
 #include <linux/cpu.h>
@@ -347,13 +348,6 @@ void default_machine_kexec(struct kimage *image)
 
 	printk("kexec: Starting switchover sequence.\n");
 
-	/* switch to a staticly allocated stack.  Based on irq stack code.
-	 * We setup preempt_count to avoid using VMX in memcpy.
-	 * XXX: the task struct will likely be invalid once we do the copy!
-	 */
-	current_thread_info()->flags = 0;
-	current_thread_info()->preempt_count = HARDIRQ_OFFSET;
-
 	/* We need a static PACA, too; copy this CPU's PACA over and switch to
 	 * it. Also poison per_cpu_offset and NULL lppaca to catch anyone using
 	 * non-static data.
@@ -370,6 +364,19 @@ void default_machine_kexec(struct kimage *image)
 		printk("kexec: Unshared all shared pages.\n");
 	}
 
+	/*
+	 * The copy may overwrite the task struct of the task that got us
+	 * here, and the preempt count that keeps copy_page() from using VMX
+	 * with it. Have current be init_task, which is in the kernel image:
+	 * no segment may go there, see machine_kexec_prepare(). Nothing is
+	 * copied for a crash kernel, and the dump should show what ran here.
+	 */
+	if (!kdump_in_progress()) {
+		init_task.thread_info.flags = 0;
+		init_task.thread_info.preempt_count = HARDIRQ_OFFSET;
+		kexec_paca.__current = &init_task;
+	}
+
 	paca_ptrs[kexec_paca.paca_index] = &kexec_paca;
 
 	setup_paca(&kexec_paca);
-- 
2.98.0

