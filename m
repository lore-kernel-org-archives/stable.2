Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796398737;
	b=rY5nsOAEj56EefJmFx1Kld8HEQSEestk9GvqY2EAcF9vDixBKqkZaWogSmChsHQ8ELdD
	 YAkAwu6/9AszknAkJYYM1PbyFMJjw9G8CIQoaSHartgjXj3dAsGLYXwe9K27Mbc0yZ4nK
	 +3nNBpz3k76xYiHpqbjOZKAgYTx3XitoCXMCDzMQNWGBHascFNxdsbXduysr4vs/QvTn7
	 41tW0RvurYSd/V/gT0JNLBAHlxcV7s2qLzBBqjjDelxgsFABfkjpoFYR2vPs3ie97OqIM
	 iO6iuVw2K8sd3xI8Mb1neXqSELWvkNU3RTBOk6IpNsQqHbuZXxj6S4sQx8pXtBYgijw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AVpQDumOqOaK6y4MffU8dEJVKcdeLHBiHvl9HllHEZM=;
	b=GdwE8hL7VkoYW/unYbnMk9H5Az8Z5o8oIiKBGfGGMgnW6u8dCjHuEkliKTVY/yGwh6Pa
	 usNngkT9INd7DGJud/wM9nqAKC+G0YP60dY6NFNDNXH0DSZi4ExA7iAanRP9LJY6zOStd
	 WgA1dX814hOipW51cDVm/8ngSKlyZZgBMBw2zDcZgmCrsDpWzzE5ivC+f5o92zZjdtKy7
	 Lg0OXCNKkz/ePolNmINu62OROInDlmBDaf4CGPkZ1YMRpL5q8MMt0AvYkKoj7+HCvR9f2
	 fx/b5DYFgd7/p1iIC5ZPUf5SjSdS1CmWpztDb691k3e0A0Hu2UcXxsQyvK6E/TyX2Qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jttHHATV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98D9606A33E
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 15:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C98D9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jttHHATV
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so1445767a12.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 07:38:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796398735; cv=none;
        d=google.com; s=arc-20260327;
        b=CKNSuJtIz2fUH906VYrTXqUjJNYqvqs0KXJLvnUZS0QW79dUUJQz9rKySTqBt91VVy
         LhFsa0l2XHDIaefdQiRSyeMV9+emBAKN3lja/d/f0ZbM5akewGaBHt+EF+mlf70qwDd1
         ocozoxXR/sI6Id7DHJbjm52unciujpMFr9UEH72aGRNTRdzoE21jk9aoYzlPdV2ofHeu
         sGbMHDEwYONzPRvlZ8PLbYAuWNecOfw3R0Wj2JC/8MsrYevp4UkmIzUQ10zBdrTGXJO4
         WDqizCzabGAVjn0P+eDF99mw1h7Ohj8tU2udojGauewqrI86/7sMFAa7vGvjcOVtPNpg
         5Oiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AVpQDumOqOaK6y4MffU8dEJVKcdeLHBiHvl9HllHEZM=;
        fh=M/0INx/JvWPZSLueR66S60gUef56Y8Zl3WFtWTLhHac=;
        b=YrlEBDBXw1K16PzpOYEResuiY9jAnMk1mZtN++IWkqfM0K1Ehfx2emlm7KFoOlsoKW
         czhTTJZRzM+cl0sDaacabv/y1zT2wbuYyPuidZOSsjvGTHf9l0sMGEKhaLB7qUUPWDvH
         mKMB2UuZD/Ifn499T9KuCxYi7i2nzfbdByGLwaUxQ/K6hG7dy2ytUrIy+Eexggmie1iC
         FYRlATGfn6KUiD+/gTJaoC7t59LnxoAqM093OHldsPR3oVObUwSDafYc7vplmdmbYKbD
         dhPR/0qLzrGah2qOkEiuxsA3TmqL0Jy417ULNf/eeCgNpav+xTJQ9r4JnKwX8GpgmAck
         lpiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398735; x=1797003535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AVpQDumOqOaK6y4MffU8dEJVKcdeLHBiHvl9HllHEZM=;
        b=jttHHATVhAy2YkPLVVa/zANKDn8QRISKcacVgnrtcnQ24/v3zbo0dbwSva1c5a6POx
         H+N4qgEDdyEYmFW9kO55B7mHC+BddwCzWl3eAF4avlYS4CmSdX/+9RegBfsbV4MJaYhs
         AAGoz6Za+7agvvtN5yXtfG2rrFTVtvB3cn9Ga0vc9A/XD3jCihx/Bzs2jk9qep9MWiAZ
         w0HPe8D6bT9H4sCZySFb6eNxuPSGFsdGgxsucYKcjIV+kFxaY6ZKw4+ycn8wMDasuBPh
         hrU3sflqlPboFF3wLW6wYKlX3JYr3EPb+ttXggOyDo7HGl8/hrJrt7EUxp4QkEAozt/N
         iqVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398735; x=1797003535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AVpQDumOqOaK6y4MffU8dEJVKcdeLHBiHvl9HllHEZM=;
        b=OXiji5mYn8PkXogvkBtSq6SdGeO2YV6uQBNprMjhGM/0dW9Lu+rKSLUiv9mpXg5JlS
         qyA4Bcc4P7EkeW2PMzDEI2ZTZpLK155RfEKaFKyNOz0863ezKADTCgnG21BX0senUQ4k
         di8p6c9/p72nUIRqv10EWCCNruL35FPaPgQM2L6PvZJ1qB3K0fDUfd8dyTKVHY5yKOp9
         olzlEOqiNNAtkwI6nvg5dFgJt6x7UiK4DLXYw80OzJEgbVab5iXQ7TBPs2l2CYZ7VLu+
         4pCE/M9qv2ggtoNXexukq98iOYFFLhatHUdBv+8PPG5f0pKnFqj1MANw8lKcZudBR6Fh
         sDQQ==
X-Forwarded-Encrypted: i=1; AL+hErH9oZpLRiOtPakq4BPNltQF2vGBat5IgBxHRfQU32KtJy3xWdRnlw54gufHxUU/g+PswaWQWF4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sNUYKFninUb5WjMkMQ5oPQ7vKynPiry0pkUpoyry7t4mbihV+
	8rVruM7F12ETgdnCz1yjQ44x+ab3SEvijEa4hb5yn+2QWxjGh8gpt8Zh48t9MUACi9V6JxlG4hv
	WefgfRsXEv8+grk0J9Ucs2XnBM9WCBh0=
X-Gm-Gg: AZFdTZe0Wd6C6A7sBdA0cnr5QYeTtyg8FjXRhr8eDXR0XdBGOYwWhJbqtJduvXfMtd/
	s/qS3Oht0PjtATDTeAr1gdGsHVHCS0AqWt/TuCoy856nBtSSGwhjowsVclz90cJ7KXvQ3OSOzzg
	uf7QuxBHYqi90lKitDLlSANGhCVtN4gBrNC6qTZk5w0pgMwmtQXSgTK9BGP1dMZpoZwYr0Zm/gq
	WPgLlmVL0NowwI87lOBhb90ek78AkfNYrBipoduDPG59lApxZjUqFPlPnNaps3sf6tFEC+XMOjm
	mDJ8173j7BJ6mHeudvU6zC672ogtNMC7Jz0N0fXkrq0ztaH57ADXZ6IYIqmEuRNITjHNe+praP0
	NvC9LyY7ARSnxL1YMZpbGxpPZFyEM8LjOYyTFNchKznLKHjeF+4jI2U4J10pY9rq4mI3O+pEMFs
	PVMrpof/VXBIpZCuB9qscHq1KPKkPaGa1Mfv6DSFP7AdgknNfPzEnjzHw5UJNfwGXo9eZq8QI=
X-Received: by 2002:a05:6402:13d3:b0:6ba:a614:2fa6 with SMTP id
 4fb4d7f45d1cf-6bcc2260f48mr1557724a12.43.1796398734908; Fri, 04 Dec 2026
 07:38:54 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204111754.1452982-1-mic@digikod.net>
In-Reply-To: <20261204111754.1452982-1-mic@digikod.net>
From: =?UTF-8?B?7J207ISx7ZiE?= <ihopenre@gmail.com>
Date: Fri, 4 Dec 2026 22:38:36 +0700
X-Gm-Features: Aa3M54pHkgxfbTXraGkGihv6pZc0v8IiW9gTrlVlVqQqfl990ax99n-ooa_FFcA
Message-ID: <CANTrAmxySK2JfaB9uBLQxg7r8NgnJjCV-5G+ZFhNQq8y2mYt6w@mail.gmail.com>
Subject: Re: [PATCH v3] landlock: Do not hold exec_update_lock across the
 TSYNC wait
To: mic@digikod.net
Cc: brauner@kernel.org, gnoack@google.com, torvalds@linux-foundation.org, 
	oleg@redhat.com, tj@kernel.org, bvanassche@acm.org, blbllhy@gmail.com, 
	gnoack3000@gmail.com, jmorris@namei.org, jannh@google.com, lkp@intel.com, 
	elver@google.com, neil@brown.name, nickolai@csail.mit.edu, 
	paul@paul-moore.com, peterz@infradead.org, serge@hallyn.com, 
	dingyihan@uniontech.com, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(Resending as plain text, the lists rejected my earlier reply for its
HTML part. Sorry for the duplicate.)

Hi Micka=C3=ABl,

I applied v3 on top of mainline 20eef29b7c84 and ran my original
reproducer again (x86_64, KASAN, 2 CPUs under QEMU/KVM). The uid 1000
process calls landlock_restrict_self(TSYNC) while a sibling is stuck on
the parent side of vfork(), and root reads its /proc files during the
wait.

Unpatched, /proc/<pid>/stat, io and syscall block in
down_read_killable() until the vfork child exits. With v3 all of them
return right away while TSYNC is still waiting, landlock_restrict_self()
returns 0 once the vfork child exits, and there are no KASAN or WARN
splats:

[poc] while TSYNC waits:
[poc] read /proc/149/stat: returned (exit 0)
[poc] read /proc/149/io: returned (exit 0)
[poc] read /proc/149/syscall: returned (exit 0)
[poc] read /proc/149/status: returned (exit 0)
[poc] read /proc/149/cmdline: returned (exit 0)
[poc] landlock_restrict_self returned 0 (ok)

The new landlock_tsync KUnit suite passes too (3/3: marker_free,
marker_held, cred_sync_irqsave), along with the other Landlock KUnit
suites.

Tested-by: Lee Seong Hyeon <ihopenre@gmail.com>

Thanks,
Lee Seong Hyeon

On Fri, Dec 04, 2026 06:18 PM, Micka=C3=ABl Sala=C3=BCn <mic@digikod.net> w=
rote:
>
> landlock_restrict_sibling_threads() write-locks
> current->signal->exec_update_lock to serialize TSYNC callers and holds
> it until every sibling has run its task work. That wait is unbounded.
> Readers of the lock, including procfs and process inspection tools, can
> therefore stall on an unrelated task's Landlock operation.
>
> Reserve the thread group for a cross-thread credential update instead.
> A bit in signal_struct.flags has the right sharing and lifetime without
> growing the structure or allocating memory. A separate table would need
> per-operation storage and synchronization. The signal code takes
> sighand->siglock only to check or update the reservation, preserves IRQ
> state, and rejects acquisition during group exit or exec teardown.
>
> Unlike seccomp, which updates sibling filter state directly, Landlock
> waits for siblings to update their own credentials. A competing caller
> must restart rather than block so it can run the winner's task work.
> Landlock keeps that restart protocol and the guard releases only a
> successful reservation. No other credential path changes.
>
> Exercise the guard in KUnit, including release on success, preserving a
> held reservation when Landlock restarts, and IRQ-state preservation.
>
> Cc: Christian Brauner <brauner@kernel.org>
> Cc: G=C3=BCnther Noack <gnoack@google.com>
> Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>
> Cc: Oleg Nesterov <oleg@redhat.com>
> Cc: Tejun Heo <tj@kernel.org>
> Cc: Yihan Ding <dingyihan@uniontech.com>
> Cc: stable@vger.kernel.org
> Reported-by: Lee Seong Hyeon <ihopenre@gmail.com>
> Fixes: ff88df67dbf7 ("landlock: Serialize TSYNC thread restriction")
> Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> ---
>
> Changes since v2:
> https://patch.msgid.link/20261130143603.512171-1-mic@digikod.net
> - Move ownership of the reservation to the signal core after the pull
>   request discussion. Use a scoped SIGNAL_CRED_SYNC guard and keep the
>   Landlock restart protocol unchanged:
>   https://patch.msgid.link/CAHk-%3Dwg23T4sgfm0EjH%3DTKBmfjJfJ-pLp6-fySwFR=
xNmPzZNhA%40mail.gmail.com
> - Use spinlock_irqsave to preserve the caller's IRQ state on acquisition
>   and release. Test preservation with IRQs initially disabled and use
>   the guard rather than reading the bit directly.
> - Convert the v2 Acked-by and Reviewed-by tags to Cc for fresh review of
>   the core interface.
>
> Changes since v1:
> https://patch.msgid.link/20261120151554.2651743-1-mic@digikod.net
> - Resolve current->sighand in current_siglock() before passing the lock
>   to the guards, including the KUnit guard. This fixes the Sparse
>   address-space warnings reported by the kernel test robot:
>   https://lore.kernel.org/oe-kbuild-all/20261123155122.GQ2URc4f-lkp@intel=
.com/
> - Carry forward the Acked-by and Reviewed-by tags from v1.
>
> Changes since the initial report from Lee Seong Hyeon:
> - Rewrite the fix, storing the marker in an unused signal_struct.flags
>   bit protected by sighand->siglock instead of adding a signal_struct
>   field.
> - Treat group exit and ongoing exec as a held marker, because group exit
>   may overwrite the flags.
> - Release the marker with a cleanup class.
> - Clarify that not all readers wait in D state: perf_event_open() waits
>   interruptibly.
> - Add KUnit tests.
> - Credit Lee Seong Hyeon with Reported-by instead of authorship, because
>   the implementation was rewritten.
> ---
>  include/linux/sched/signal.h |  11 ++++
>  kernel/signal.c              |  47 ++++++++++++++
>  security/landlock/tsync.c    | 120 +++++++++++++++++++++++++++++++----
>  3 files changed, 165 insertions(+), 13 deletions(-)
>
> diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
> index 0adb51ab1542..28d1ae73dcf6 100644
> --- a/include/linux/sched/signal.h
> +++ b/include/linux/sched/signal.h
> @@ -262,6 +262,7 @@ struct signal_struct {
>  #define SIGNAL_STOP_STOPPED    0x00000001 /* job control stop in effect =
*/
>  #define SIGNAL_STOP_CONTINUED  0x00000002 /* SIGCONT since WCONTINUED re=
ap */
>  #define SIGNAL_GROUP_EXIT      0x00000004 /* group exit in progress */
> +#define SIGNAL_CRED_SYNC       0x00000008 /* group credential sync in pr=
ogress */
>  /*
>   * Pending notifications to parent.
>   */
> @@ -281,6 +282,16 @@ static inline void signal_set_stop_flags(struct sign=
al_struct *sig,
>         sig->flags =3D (sig->flags & ~SIGNAL_STOP_MASK) | flags;
>  }
>
> +/*
> + * Use ACQUIRE(task_cred_sync, ...) and check ACQUIRE_ERR() before proce=
eding.
> + * Do not copy or transfer the guard: acquire and release in the same ta=
sk's
> + * scope, and do not hold it across a non-returning path such as do_exit=
().
> + */
> +typedef bool class_task_cred_sync_t;
> +__must_check class_task_cred_sync_t class_task_cred_sync_constructor(voi=
d);
> +void class_task_cred_sync_destructor(class_task_cred_sync_t *acquired);
> +DEFINE_CLASS_IS_COND_GUARD(task_cred_sync);
> +
>  extern void flush_signals(struct task_struct *);
>  extern void ignore_signals(struct task_struct *);
>  extern void flush_signal_handlers(struct task_struct *, int force_defaul=
t);
> diff --git a/kernel/signal.c b/kernel/signal.c
> index dd770e68faee..ae93766a74cb 100644
> --- a/kernel/signal.c
> +++ b/kernel/signal.c
> @@ -3196,6 +3196,53 @@ static void retarget_shared_pending(struct task_st=
ruct *tsk, sigset_t *which)
>         }
>  }
>
> +static spinlock_t *current_siglock(void)
> +{
> +       /* Only the current task can replace its own sighand. */
> +       return &rcu_dereference_protected(current->sighand, true)->sigloc=
k;
> +}
> +
> +/**
> + * class_task_cred_sync_constructor - Reserve the current thread group
> + *
> + * The reservation serializes only users of this guard. The caller must
> + * allow siblings to make progress if acquisition fails. No lock is held
> + * on return, and the caller's IRQ state is preserved.
> + *
> + * Context: Task context, subject to the usual spinlock_t rules.
> + * Return: true on success, false if a reservation, group exit, or exec
> + * teardown is in progress.
> + */
> +class_task_cred_sync_t class_task_cred_sync_constructor(void)
> +{
> +       struct signal_struct *sig =3D current->signal;
> +
> +       guard(spinlock_irqsave)(current_siglock());
> +
> +       /*
> +        * Group exit may replace the whole flags word. Both group exit a=
nd
> +        * exec teardown kill siblings under siglock; do not start a new
> +        * credential sync in either case.
> +        */
> +       if ((sig->flags & (SIGNAL_GROUP_EXIT | SIGNAL_CRED_SYNC)) ||
> +           sig->group_exec_task)
> +               return false;
> +
> +       sig->flags |=3D SIGNAL_CRED_SYNC;
> +       return true;
> +}
> +
> +void class_task_cred_sync_destructor(class_task_cred_sync_t *acquired)
> +{
> +       if (!*acquired)
> +               return;
> +       *acquired =3D false;
> +
> +       guard(spinlock_irqsave)(current_siglock());
> +
> +       current->signal->flags &=3D ~SIGNAL_CRED_SYNC;
> +}
> +
>  void exit_signals(struct task_struct *tsk)
>  {
>         LIST_HEAD(sigq_list);
> diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
> index cfa73a2a67ca..75b0fda81c8a 100644
> --- a/security/landlock/tsync.c
> +++ b/security/landlock/tsync.c
> @@ -5,6 +5,7 @@
>   * Copyright =C2=A9 2025 Google LLC
>   */
>
> +#include <kunit/test.h>
>  #include <linux/atomic.h>
>  #include <linux/cleanup.h>
>  #include <linux/completion.h>
> @@ -492,6 +493,19 @@ int landlock_restrict_sibling_threads(const struct c=
red *old_cred,
>         size_t newly_discovered_threads;
>         bool found_more_threads;
>
> +       /*
> +        * Serialize concurrent TSYNC operations to prevent deadlocks whe=
n
> +        * multiple threads call landlock_restrict_self() simultaneously.=
  If
> +        * another operation got there first, gracefully yield by restart=
ing the
> +        * syscall.  This allows the current thread to process pending
> +        * task_works before retrying.
> +        *
> +        * The core reservation does not hold a lock across the wait belo=
w.
> +        */
> +       ACQUIRE(task_cred_sync, reservation)();
> +       if (ACQUIRE_ERR(task_cred_sync, &reservation))
> +               return restart_syscall();
> +
>         atomic_set(&shared_ctx.preparation_error, 0);
>         init_completion(&shared_ctx.all_prepared);
>         init_completion(&shared_ctx.ready_to_commit);
> @@ -503,16 +517,6 @@ int landlock_restrict_sibling_threads(const struct c=
red *old_cred,
>                 (restrict_flags & LANDLOCK_RESTRICT_SELF_NO_NEW_PRIVS) ||
>                 task_no_new_privs(current);
>
> -       /*
> -        * Serialize concurrent TSYNC operations to prevent deadlocks whe=
n
> -        * multiple threads call landlock_restrict_self() simultaneously.
> -        * If the lock is already held, we gracefully yield by restarting=
 the
> -        * syscall. This allows the current thread to process pending
> -        * task_works before retrying.
> -        */
> -       if (!down_write_trylock(&current->signal->exec_update_lock))
> -               return restart_syscall();
> -
>         /*
>          * We schedule a pseudo-signal task_work for each of the calling =
task's
>          * sibling threads.  In the task work, each thread:
> @@ -536,8 +540,9 @@ int landlock_restrict_sibling_threads(const struct cr=
ed *old_cred,
>          * 5) signals that it's done altogether (barrier synchronization
>          *    "all_finished")
>          *
> -        * Unlike seccomp, which modifies sibling tasks directly, we do n=
ot
> -        * need to acquire the cred_guard_mutex and sighand->siglock:
> +        * Unlike seccomp, which modifies sibling tasks directly, we do n=
ot need
> +        * to hold the cred_guard_mutex or sighand->siglock around the th=
read
> +        * walk:
>          *
>          * - As in our case, all threads are themselves exchanging their =
own
>          *   struct cred through the credentials API, no locks are needed=
 for
> @@ -634,6 +639,95 @@ int landlock_restrict_sibling_threads(const struct c=
red *old_cred,
>                 wait_for_completion(&shared_ctx.all_finished);
>
>         tsync_works_release(&works);
> -       up_write(&current->signal->exec_update_lock);
>         return atomic_read(&shared_ctx.preparation_error);
>  }
> +
> +#ifdef CONFIG_SECURITY_LANDLOCK_KUNIT_TEST
> +
> +static int try_test_cred_sync(void)
> +{
> +       ACQUIRE(task_cred_sync, reservation)();
> +       return ACQUIRE_ERR(task_cred_sync, &reservation);
> +}
> +
> +static void test_tsync_marker_free(struct kunit *const test)
> +{
> +       const struct cred *const cred =3D current_cred();
> +
> +       KUNIT_ASSERT_TRUE(test, thread_group_empty(current));
> +       KUNIT_ASSERT_EQ(test, 0, try_test_cred_sync());
> +
> +       /* Takes and releases the reservation. */
> +       KUNIT_EXPECT_EQ(test, 0,
> +                       landlock_restrict_sibling_threads(cred, cred, 0))=
;
> +       KUNIT_EXPECT_EQ(test, 0, try_test_cred_sync());
> +}
> +
> +static void test_tsync_marker_held(struct kunit *const test)
> +{
> +       const struct cred *const cred =3D current_cred();
> +       /* Only current can replace its own sighand. */
> +       struct sighand_struct *const sighand =3D
> +               rcu_dereference_protected(current->sighand, true);
> +
> +       KUNIT_ASSERT_TRUE(test, thread_group_empty(current));
> +       ACQUIRE(task_cred_sync, reservation)();
> +       KUNIT_ASSERT_EQ(test, 0, ACQUIRE_ERR(task_cred_sync, &reservation=
));
> +       KUNIT_EXPECT_EQ(test, -EBUSY, try_test_cred_sync());
> +
> +       /* Restarts without releasing the reservation held by another cal=
ler. */
> +       KUNIT_EXPECT_EQ(test, -ERESTARTNOINTR,
> +                       landlock_restrict_sibling_threads(cred, cred, 0))=
;
> +       KUNIT_EXPECT_EQ(test, -EBUSY, try_test_cred_sync());
> +
> +       /* Clears TIF_SIGPENDING set by restart_syscall(). */
> +       scoped_guard(spinlock_irq, &sighand->siglock)
> +               recalc_sigpending();
> +}
> +
> +static void test_cred_sync_irqsave(struct kunit *const test)
> +{
> +       bool irq_off_acquire, irq_off_busy, irq_off_release;
> +       int acquired, busy;
> +
> +       if (IS_ENABLED(CONFIG_PREEMPT_RT))
> +               kunit_skip(test, "RT spinlocks require IRQs enabled");
> +       KUNIT_ASSERT_TRUE(test, thread_group_empty(current));
> +       KUNIT_ASSERT_FALSE(test, irqs_disabled());
> +
> +       scoped_guard(irqsave) {
> +               {
> +                       ACQUIRE(task_cred_sync, reservation)();
> +                       acquired =3D ACQUIRE_ERR(task_cred_sync, &reserva=
tion);
> +                       irq_off_acquire =3D irqs_disabled();
> +                       busy =3D try_test_cred_sync();
> +                       irq_off_busy =3D irqs_disabled();
> +               }
> +               irq_off_release =3D irqs_disabled();
> +       }
> +
> +       KUNIT_EXPECT_EQ(test, 0, acquired);
> +       KUNIT_EXPECT_EQ(test, -EBUSY, busy);
> +       KUNIT_EXPECT_TRUE(test, irq_off_acquire);
> +       KUNIT_EXPECT_TRUE(test, irq_off_busy);
> +       KUNIT_EXPECT_TRUE(test, irq_off_release);
> +       KUNIT_EXPECT_FALSE(test, irqs_disabled());
> +}
> +
> +static struct kunit_case test_cases[] =3D {
> +       /* clang-format off */
> +       KUNIT_CASE(test_tsync_marker_free),
> +       KUNIT_CASE(test_tsync_marker_held),
> +       KUNIT_CASE(test_cred_sync_irqsave),
> +       {}
> +       /* clang-format on */
> +};
> +
> +static struct kunit_suite test_suite =3D {
> +       .name =3D "landlock_tsync",
> +       .test_cases =3D test_cases,
> +};
> +
> +kunit_test_suite(test_suite);
> +
> +#endif /* CONFIG_SECURITY_LANDLOCK_KUNIT_TEST */
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.56.1
>
