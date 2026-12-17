Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499722;
	b=1e9bgq9sGUraNdhCo6lc6z2qoPrJ/Q0DEp4HHwfvQXS5YmIEf9SJlwTEnO1mV7Zs73/t
	 uKDasRwnoyj+23oALbXbddnXiWljs6dyQa+Y1hjRUmzQABFbPxKyRoT3k4J/BAFau3T//
	 8nNa1hnJ1qZl0pjCG3kEYUSS5V7tuhhmGymqQOLjxP3n01Ou8ulCpwH+nhvZ1uMBxZdx2
	 RG6AQRB9WiVcn3zj2F4naGXyM/msqX84Z0WpZbMNjIugqNzWzte/87KBgIt232JnNKSaD
	 BrrIq5/JF8DrDXUEKNyWhVZgfne2XYS14uTwBesQoO65A2i8oP0XPIiApS9MbFhUQdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499722;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aU5jaTb9/Y1iFSzMIEJJxgf/l1jHRI9vantIc/4qihs=;
	b=v9xdAmEx82ZEVcRw0qrbp+0w6zwuyqV7dOqxXaRGyVgJ/vBq8DbQ5TbGE0+3d088+6o3
	 PZoyNOX34EyqWzHNvJEhum+uT3ZbUE8E0Yh863Ca+03gfeHU6MzSriZtLvHtoPxmZGXfR
	 BtFcE0vCO7NsT9LLgbtpdnai5DgasIdMAkuR9H/noKnCcz+9ToO0peI0cxGIgu9EpbLnw
	 QmGgbpOAQ5VfXpNAuZNs2PvNu36bRuEOye64Ro5T/xzHdWgm+ZXACMIDURSzQMu4toZng
	 24tFgXBxyeE8o6HEXqpTLKDRaWw1alSWvH9MjyFT9s21hoWL7t3FK369sBXXuY6/Muw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NslEQ6vU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B73E606A69E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NslEQ6vU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1852F1F0156A
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:28:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499722;
	bh=aU5jaTb9/Y1iFSzMIEJJxgf/l1jHRI9vantIc/4qihs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NslEQ6vUOrtLpTlmcAaEtdxEe8UxRC+IBYxN8V028MHU+y/JrP37dusv82B+FZNtQ
	 Wle12nu7BqtnGd5DR2jcTXBwp7eAmkg3yUhcugtrVZtcBzchnBb01cuuwb5ZjD7n6M
	 SMcJgGBH6fi/jlmWKRrKJv71Y3kYTM++ZMn/cpx3KVfxnsCmIwr5pHws/3Jh+6uSGE
	 XIuMkoeppJrFwttgl34cLVkCAFtQiN/d7I0NclpGpEuiDgeIppD3tKaqr1vNTJr2nH
	 7YzlnnGqvdoz1EYj+SVPxTMVo6pqyNgR5PmYFCYlTd2baCKRvThCETx9KUIuTzc0f3
	 ebZ0HzpH8iDOg==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c525b413cceso101900766b.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:28:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHfraGFoY0S1XeSQJ6AVjIYNCYocUlrN6uCTjaaJ+lGeqMFkuY6vmTvnNpfuMz7cxB22naVSME=@vger.kernel.org
X-Gm-Message-State: AB4q+uHU4qbpRyYF31FV4XEdGh+RsRlRkM39Rb9/UNEQQBiH8DXI/wuw
	tpczUT4I9C/MV3ZYZ85Xhn4gIUdQrgbJQi7gqyF0OppjljlFw2hodeYJjwMBIua9iO8P2+DIbQ2
	hfQ7cPlPX3jhRe1qET5DIOyuwztNJNfs=
X-Received: by 2002:a17:906:794d:b0:c51:f967:649c with SMTP id
 a640c23a62f3a-c56a35a353bmr83743566b.8.1797499720643; Thu, 17 Dec 2026
 01:28:40 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206110441.7802-1-shyliuli@aosc.io>
In-Reply-To: <20261206110441.7802-1-shyliuli@aosc.io>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 17 Dec 2026 17:28:27 +0800
X-Gmail-Original-Message-ID: <CAAhV-H6YHrLQne-VRge_Y+rtMpE7muaBg-3zizZC7a2fZV2j9Q@mail.gmail.com>
X-Gm-Features: Aa3M54rUL9DSOKpWuNWgX2AJVaxT5H966zmDmkrBaoNKZf4Y9iV-tPi3amwaDvk
Message-ID: <CAAhV-H6YHrLQne-VRge_Y+rtMpE7muaBg-3zizZC7a2fZV2j9Q@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: Avoid livelock when saving sctx_info in signal frame
To: Haoyu Sun <shyliuli@aosc.io>
Cc: WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.

Huacai

On Sun, Dec 6, 2026 at 7:05=E2=80=AFPM Haoyu Sun <shyliuli@aosc.io> wrote:
>
> In a LoongArch signal frame, each optional extended context (FPU, LSX,
> LASX, and LBT) is laid out with a 16-byte sctx_info header immediately
> preceding the context body:
>
> struct extended_context {
>   // unwritable page!
>   struct sctx_info info;
>   // --- page boundary ---
>   struct {fpu,lsx,lasx,lbt}_context ctx;
> }
>
> Currently, protected_save_{fpu,lsx,lasx,lbt}_context() write info->magic
> and info->size inside the while (1) retry loop, after unlocking FPU/LBT
> ownership. When a page boundary falls between info and ctx, with info
> on an unwritable page and ctx on a writable page, saving ctx succeeds,
> __put_user() to info->magic fails with -EFAULT, and then the retry path
> only probes ctx on the writable page. That probe succeeds and resets
> err to 0, causing an infinite livelock in kernel mode.
>
> While one could also touch info in the retry path, the retry loop only
> exists because saving the hardware context runs inside
> lock_{fpu,lbt}_owner() with page faults disabled, so resolvable faults
> such as COW cannot be handled inline. Writing sctx_info, however, runs
> with page faults enabled: resolvable faults are handled transparently
> by do_page_fault(), so an -EFAULT here is already unrecoverable and
> should never be retried. Move the __put_user() calls for info->magic
> and info->size before the while (1) loop and return immediately
> on error.
>
> Found with a signal frame page-boundary scanner while investigating
> related LBT signal frame fault-handling issues:
> https://lore.kernel.org/loongarch/20261129122728.48472-1-shyliuli@aosc.io=
/
>
> I tested this patch on Loongson-3B6000 (bare metal and KVM).
>
> Antigravity assisted with writing the reproducer and translating this
> commit message.
>
> Fixes: b74baf4ad05b ("LoongArch: Add signal handling support")
> Fixes: 616500232e63 ("LoongArch: Add vector extensions support")
> Fixes: bd3c5798484a ("LoongArch: Add Loongson Binary Translation (LBT) ex=
tension support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haoyu Sun <shyliuli@aosc.io>
> ---
> Based on top of the LBT signal frame fault handling series [1] (already
> applied). The scanner below sweeps signal-frame page boundaries across
> all save and restore paths.
>
> Tested together with [1] on mainline on Loongson-3B6000 (bare metal and
> KVM): all four modes complete cleanly with other=3D0 and hang=3D0. Note t=
hat
> if you run this scanner with only this patch applied (without [1]),
> save_lo passes cleanly, while save_hi will still hit the kernel oops in
> _save_ftop_context() fixed by [1], which is expected.
>
> [1] https://lore.kernel.org/loongarch/20261129122728.48472-1-shyliuli@aos=
c.io/
>
> Reproducer (scan_sigreturn.c):
>
>   #define _GNU_SOURCE
>   #include <errno.h>
>   #include <signal.h>
>   #include <stdint.h>
>   #include <stdio.h>
>   #include <stdlib.h>
>   #include <string.h>
>   #include <sys/mman.h>
>   #include <sys/prctl.h>
>   #include <sys/syscall.h>
>   #include <sys/wait.h>
>   #include <unistd.h>
>
>   void *g_prot_addr;
>   size_t g_pgsz;
>
>   /*
>    * if (g_prot_addr !=3D NULL)
>    *     mprotect(g_prot_addr, g_pgsz, PROT_NONE);  // syscall 226
>    * rt_sigreturn();                                // syscall 139
>    */
>   extern void raw_handler(int sig);
>   __asm__(".text\n"
>           ".globl raw_handler\n"
>           "raw_handler:\n"
>           "  la.local $t0, g_prot_addr\n"
>           "  ld.d     $a0, $t0, 0\n"
>           "  beqz     $a0, 1f\n"
>           "  la.local $t0, g_pgsz\n"
>           "  ld.d     $a1, $t0, 0\n"
>           "  ori      $a2, $zero, 0\n"
>           "  ori      $a7, $zero, 226\n"
>           "  syscall  0\n"
>           "1:\n"
>           "  ori      $a7, $zero, 139\n"
>           "  syscall  0\n");
>
>   static void run_one(int mode, size_t off)
>   {
>       /*
>        * Disable coredumps for expected SIGSEGV children so systemd-cored=
ump
>        * does not slow them down and cause false-positive hang timeouts.
>        */
>       prctl(PR_SET_DUMPABLE, 0);
>       g_pgsz =3D (size_t)sysconf(_SC_PAGESIZE);
>       char *base =3D mmap(NULL, 2 * g_pgsz, PROT_READ | PROT_WRITE,
>                         MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
>       if (base =3D=3D MAP_FAILED)
>           _exit(99);
>       memset(base, 0x41, 2 * g_pgsz);
>
>       if (mode =3D=3D 2) {
>           if (mprotect(base + g_pgsz, g_pgsz, PROT_NONE) !=3D 0)
>               _exit(98);
>           g_prot_addr =3D NULL;
>       } else if (mode =3D=3D 3) {
>           if (mprotect(base, g_pgsz, PROT_NONE) !=3D 0)
>               _exit(98);
>           g_prot_addr =3D NULL;
>       } else if (mode =3D=3D 0) {
>           g_prot_addr =3D base;
>       } else {
>           g_prot_addr =3D base + g_pgsz;
>       }
>
>       stack_t ss =3D { .ss_sp =3D base, .ss_size =3D g_pgsz + off, .ss_fl=
ags =3D 0 };
>       if (sigaltstack(&ss, NULL) !=3D 0)
>           _exit(97);
>
>       struct sigaction sa =3D { 0 };
>       sa.sa_handler =3D raw_handler;
>       sa.sa_flags =3D SA_ONSTACK | SA_SIGINFO;
>       if (sigaction(SIGUSR1, &sa, NULL) !=3D 0)
>           _exit(96);
>
>       /* Activate FPU, LASX, and LBT state */
>       __asm__ volatile("movgr2fr.d $f0, $zero\n"
>                        "xvldi      $xr0, 0\n"
>                        "movgr2scr  $scr0, $zero\n");
>
>       raise(SIGUSR1);
>       _exit(0);
>   }
>
>   int main(void)
>   {
>       setvbuf(stdout, NULL, _IONBF, 0);
>       size_t pgsz =3D (size_t)sysconf(_SC_PAGESIZE);
>       const char *names[4] =3D { "restore_lo", "restore_hi", "save_hi", "=
save_lo" };
>       printf("Page size: %zu bytes\n", pgsz);
>
>       for (int mode =3D 0; mode < 4; mode++) {
>           int n_ok =3D 0, n_segv =3D 0, n_other =3D 0, n_hang =3D 0;
>           printf("=3D=3D=3D mode: %s =3D=3D=3D\n", names[mode]);
>           for (size_t off =3D 16; off <=3D 2048; off +=3D 16) {
>               pid_t pid =3D fork();
>               if (pid =3D=3D 0)
>                   run_one(mode, off);
>               int status =3D 0, waited =3D 0;
>               for (int i =3D 0; i < 50; i++) {
>                   if (waitpid(pid, &status, WNOHANG) =3D=3D pid) {
>                       waited =3D 1;
>                       break;
>                   }
>                   usleep(10000);
>               }
>               if (!waited) {
>                   n_hang++;
>                   printf("[%s] off=3D%4zu: HANG/LIVELOCK!\n", names[mode]=
, off);
>                   kill(pid, SIGKILL);
>                   usleep(50000);
>                   waitpid(pid, &status, WNOHANG);
>               } else if (WIFSIGNALED(status)) {
>                   int s =3D WTERMSIG(status);
>                   if (s =3D=3D SIGSEGV)
>                       n_segv++;
>                   else {
>                       n_other++;
>                       printf("[%s] off=3D%4zu: sig=3D%d\n", names[mode], =
off, s);
>                   }
>               } else if (WIFEXITED(status) && WEXITSTATUS(status) !=3D 0)=
 {
>                   n_other++;
>                   printf("[%s] off=3D%4zu: exit=3D%d\n", names[mode], off=
,
>                          WEXITSTATUS(status));
>               } else {
>                   n_ok++;
>               }
>           }
>           printf("[%s] summary: ok=3D%d segv=3D%d other=3D%d hang=3D%d\n"=
,
>                  names[mode], n_ok, n_segv, n_other, n_hang);
>       }
>       printf("DONE\n");
>       return 0;
>   }
>
>  arch/loongarch/kernel/signal.c | 36 +++++++++++++++++++---------------
>  1 file changed, 20 insertions(+), 16 deletions(-)
>
> diff --git a/arch/loongarch/kernel/signal.c b/arch/loongarch/kernel/signa=
l.c
> index 57231a4d580d..843607173935 100644
> --- a/arch/loongarch/kernel/signal.c
> +++ b/arch/loongarch/kernel/signal.c
> @@ -373,6 +373,11 @@ static int protected_save_fpu_context(struct extctx_=
layout *extctx)
>         uint64_t __user *fcc    =3D &fpu_ctx->fcc;
>         uint32_t __user *fcsr   =3D &fpu_ctx->fcsr;
>
> +       err |=3D __put_user(FPU_CTX_MAGIC, &info->magic);
> +       err |=3D __put_user(extctx->fpu.size, &info->size);
> +       if (err)
> +               return err;
> +
>         while (1) {
>                 lock_fpu_owner();
>                 if (is_fpu_owner())
> @@ -380,10 +385,6 @@ static int protected_save_fpu_context(struct extctx_=
layout *extctx)
>                 else
>                         err =3D copy_fpu_to_sigcontext(fpu_ctx);
>                 unlock_fpu_owner();
> -
> -               err |=3D __put_user(FPU_CTX_MAGIC, &info->magic);
> -               err |=3D __put_user(extctx->fpu.size, &info->size);
> -
>                 if (likely(!err))
>                         break;
>                 /* Touch the FPU context and try again */
> @@ -442,6 +443,11 @@ static int protected_save_lsx_context(struct extctx_=
layout *extctx)
>         uint64_t __user *fcc    =3D &lsx_ctx->fcc;
>         uint32_t __user *fcsr   =3D &lsx_ctx->fcsr;
>
> +       err |=3D __put_user(LSX_CTX_MAGIC, &info->magic);
> +       err |=3D __put_user(extctx->lsx.size, &info->size);
> +       if (err)
> +               return err;
> +
>         while (1) {
>                 lock_fpu_owner();
>                 if (is_lsx_enabled())
> @@ -452,10 +458,6 @@ static int protected_save_lsx_context(struct extctx_=
layout *extctx)
>                         err =3D copy_lsx_to_sigcontext(lsx_ctx);
>                 }
>                 unlock_fpu_owner();
> -
> -               err |=3D __put_user(LSX_CTX_MAGIC, &info->magic);
> -               err |=3D __put_user(extctx->lsx.size, &info->size);
> -
>                 if (likely(!err))
>                         break;
>                 /* Touch the LSX context and try again */
> @@ -518,6 +520,11 @@ static int protected_save_lasx_context(struct extctx=
_layout *extctx)
>         uint64_t __user *fcc    =3D &lasx_ctx->fcc;
>         uint32_t __user *fcsr   =3D &lasx_ctx->fcsr;
>
> +       err |=3D __put_user(LASX_CTX_MAGIC, &info->magic);
> +       err |=3D __put_user(extctx->lasx.size, &info->size);
> +       if (err)
> +               return err;
> +
>         while (1) {
>                 lock_fpu_owner();
>                 if (is_lasx_enabled())
> @@ -530,10 +537,6 @@ static int protected_save_lasx_context(struct extctx=
_layout *extctx)
>                         err =3D copy_lasx_to_sigcontext(lasx_ctx);
>                 }
>                 unlock_fpu_owner();
> -
> -               err |=3D __put_user(LASX_CTX_MAGIC, &info->magic);
> -               err |=3D __put_user(extctx->lasx.size, &info->size);
> -
>                 if (likely(!err))
>                         break;
>                 /* Touch the LASX context and try again */
> @@ -599,6 +602,11 @@ static int protected_save_lbt_context(struct extctx_=
layout *extctx)
>         uint64_t __user *regs   =3D (uint64_t *)&lbt_ctx->regs;
>         uint32_t __user *ftop   =3D &lbt_ctx->ftop;
>
> +       err |=3D __put_user(LBT_CTX_MAGIC, &info->magic);
> +       err |=3D __put_user(extctx->lbt.size, &info->size);
> +       if (err)
> +               return err;
> +
>         while (1) {
>                 lock_lbt_owner();
>                 if (is_lbt_owner())
> @@ -610,10 +618,6 @@ static int protected_save_lbt_context(struct extctx_=
layout *extctx)
>                 else
>                         err |=3D copy_ftop_to_sigcontext(lbt_ctx);
>                 unlock_lbt_owner();
> -
> -               err |=3D __put_user(LBT_CTX_MAGIC, &info->magic);
> -               err |=3D __put_user(extctx->lbt.size, &info->size);
> -
>                 if (likely(!err))
>                         break;
>                 /* Touch the LBT context and try again */
> --
> 2.56.0
>
>
