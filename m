Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796116569;
	b=WD3/FlgnYIKmOMu4UwDyaTFiq9B61SFtxxmQ6dLXxokZnzj+twUHsU37ZABofE/X8u+3
	 lfutQYJ5684GiQW8SRSBbd431GNJxd2Tb6ftO24yEcPiU+7ZZUKj3u4AyDNLN8h6QYxZx
	 JnbE2KvP317vd1eQp6Q9PkaUd0YnPBZ/kj97que0+dcWwcdH/IijByIOqFYLL+cfT69RL
	 65YVfom0sGnU2pu9FFQQApkPbH4z0KJ1I8GGb707EhoDYk8faGDRVC/dTlFq0OKZWJMhY
	 EIygYAZC9rxz+Q1kbpYs3IepUU9i14TOfKcE29yDmdX84I8B+smqu4c0u4JyMgeYE0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116569;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=x4pI1YWzfD3A250xPKIOx18WDk9dImfQbKIU/JcrV+A=;
	b=J9fJn2V6BGhILTuKP+LSrOZv6cOEO/+jcXiAI/6K7PoabjSd3zENhxJ2IeXNPleDWUsC
	 A/xqvLmJSDciO11pBfNd3CB1gDdvl+yqxe6r5iIG+T/DbxZYDiTXW1Oio7SWzH2R5ZCoP
	 /PG/w+xsQnWhsYe14vvijqe7t9aMgjZtbh3d18aPau6Ey1ZZ8bu02aEAI1SpiB24nEZ7b
	 U42y3Kspvy+SC7bnTYSrn2n6at3N0HjQTYF/FcxV3IvGnzBwDxU0gl1d+rgentIAf4O12
	 14nMc12sQxXngRjo0HhimGJ2PM9UFBMzE2EFCUK/nILEo3ruSOLuvFR3vobTgHPCFPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="GLKh/Ivr";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HKiExp26;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52352606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 09:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52352606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GLKh/Ivr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HKiExp26
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796116567;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x4pI1YWzfD3A250xPKIOx18WDk9dImfQbKIU/JcrV+A=;
	b=GLKh/IvrCJYqwxN/RrlbSCukoMgDTH0O/uc+4aPr3oDAx1ariaKSZnyJwMMxWQYb0qajeM
	T3e2Of+3pKU8j6Pu9iFpGB8TaQQ589o621lZQlB3tlOtEfs7t0hWI/6IdZsjGs4r37asdm
	u1RqkMONjct30LE/oZpU/14i+Tp9fzE=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-319-lWn5u1U7PQCDN3pA_8S5rQ-1; Tue, 1 Dec 2026 09:16:05 +0000
X-MC-Unique: lWn5u1U7PQCDN3pA_8S5rQ-1
X-Mimecast-MFC-AGG-ID: lWn5u1U7PQCDN3pA_8S5rQ_1796116564
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3ae5f62350bso8661211fa.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 01:16:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796116564; cv=none;
        d=google.com; s=arc-20260327;
        b=km5dZ8lB8XyyXcCn9bRrZywZ04FkWmOQpHslBy5VN0tMD6eFvxrA3nxfMmWymzDZcq
         tVq1xtg7TBoqCVWF8X7kU/KIga3OVZIC+KOqO16YQlqyCgxRZPF63dOIQUWfQyq/KNKP
         HV3OYzXKV3mpyKOZo7M6qjwKYIr1vjUH+pY0dyHdTiVKkaUAG8ce6dnMxFGDxxs8U8Ln
         xO9/QzJpDqpwV4idp5+7U8Hg0VNE65w/E0lLaHhoFAZzh4LpGL97ITbvTkxNk3KC/sOP
         IPrnJvQQiLeRX2z5SgyxK0GKd6xy9/suXJAU5CmexA+dEi8ubjUSVzsV+eVPlquNrH+u
         N8pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x4pI1YWzfD3A250xPKIOx18WDk9dImfQbKIU/JcrV+A=;
        fh=uk224shWEfWTNzG5UC3haKk49xEvgEtrrZ/MHbZsENI=;
        b=mbVSonTd4CwiJQRa9W+f9yRmX7zGcrDTWFAispjl1AIzNs6RGsuhdKqOMAGRfbbjvl
         /x6k5gH8HlWg394aH3ftOYdRXZzsdz01DYihTFxnfc9ioab18mwy80NZIrJqn5PNH8dQ
         GODYI8wdDxOlcE/M2WF4e0vr6RrmrwsitdlMOyBa2lHJwyowBrLaYKe1PX9/3mW6bNfN
         bA53RFyq1ihAw7PufVSPHgWNH++CTf8I/+oG36SjAl1jodLsEAaXjIHwQSObXDSY133P
         46kCl9459Oct+XIIhzY8GGUHZ3M8gHxEGMM8G1sUSGBcDTPb4jLEBupeQWV8pAwOYm41
         l1SQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796116564; x=1796721364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x4pI1YWzfD3A250xPKIOx18WDk9dImfQbKIU/JcrV+A=;
        b=HKiExp26Kl5JqWrM0KCzJyY7kveBd4s+OFb1em6BG6YUAAXu+BFHlTA4/AWgsU19pT
         FR8AhpbkOfqeU6rjqVr0xbMS1Yrw+Ekj6+gCqk1aq19TgrDbi3OsiXhotCiLhf4HQFFa
         qUkoAFh7zs8J7Yp8kov/VwpvfxeHvtcXrrZhA7Fu9FgGhUPLS+iW+BAzOhX4gIh5uMaV
         Z/RHb/cGrbDYRYHfthfSwqo2o7JdDmcf+aaVZmUt9b9fP7E37I3K+FPPvEUwFDGHuQ9H
         8zwYMf2fe4gJd0KoGTvWK2bSiLl3LIr9AlGzOO45YhmC14LoZj2LctgQWyAgXnds8bQ7
         SX8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116564; x=1796721364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4pI1YWzfD3A250xPKIOx18WDk9dImfQbKIU/JcrV+A=;
        b=xNP8QK5v+quRtpp23e+si/8r4ZrLuo2HIN4J3PuvIJLIKA+OjS74kxrgQ4c2gxbIG/
         nyWTeQ2FKr8x+N7QDV4IkgouyF5cLviO/KwukF8zUL/gW4WIh+AX0eZ2hUWc1kNNx2Mw
         iGyVCx7sKnRHcorRV2EwZsnJXavNJb0sdY61RyQNyfH0yP3e+o0ehPRkrk5onpdG2FiC
         bCISDC70xSMNqbvoXRQctV1lOozlYs+p4rFEaezpfaprPt86QcG3bQ/uJrS04bL2BOMe
         WiVYk41X26eojiKD4KSg4FZXNbiv9u1atQPNNp1eqsR6pYGm02n7Sca8iheCb2kIuEes
         nfQg==
X-Forwarded-Encrypted: i=1; AL+hErGHMs1PgsGeaFLivCVjisDNSBYIB6cD5SIgmNFeJSNYIBhiwAWCp9Cv2Yz4o2z2osUAE/b2HZs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TRn4KCTzAa1r5SISWUvhTyTf/wKUSQUrrDzvp7kc3nLBiU9BT
	HXohWjdWiTUrZNvP1lPIWydHyq3QxOkwNQiqFzebgXu4gX6JLEhkg76rM0rOhzZbHsWTjdS0Tf6
	qa+qVoc6pVFfPrBCcJe0ciiVwFnvp8jRXcyG1CDIewIamRSxlDHXeSUOWUGCKuyhHWQnopibYT4
	NNG/DDTOg//Nif3kEIkydvSZo/kI6rszvu
X-Gm-Gg: AZFdTZf+EoWVSzn+IozgiUjGkSHJ2sP6o1PhCxnZXbeRi7lJlaZfaGyBAFtC/BZPwow
	WGdwdeS2HbboW6HO86pvgVk/15HMODvVs+UMWd6oaQzKfsOU2Mar29PNoOsuPmq2Lwu/+kYgCJo
	w232Fxm474rGhQewIIAhhznDoaOYXe+jlTLrVYWqiU1uR+Y4BKWFP6mdkj
X-Received: by 2002:a05:6512:31c3:b0:5bf:e6a1:3115 with SMTP id 2adb3069b0e04-5c1bc76a33fmr13941444e87.2.1796116563966;
        Tue, 01 Dec 2026 01:16:03 -0800 (PST)
X-Received: by 2002:a05:6512:31c3:b0:5bf:e6a1:3115 with SMTP id
 2adb3069b0e04-5c1bc76a33fmr13941429e87.2.1796116563420; Tue, 01 Dec 2026
 01:16:03 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-nxp-stm-fixes-v3-0-8129b912e74b@redhat.com> <c160d4a6-9b47-4591-bfc1-98509e792f80@oss.nxp.com>
In-Reply-To: <c160d4a6-9b47-4591-bfc1-98509e792f80@oss.nxp.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Tue, 1 Dec 2026 10:15:52 +0100
X-Gm-Features: Aa3M54qKOwyIcc2Nk8yFsn77twYlFRSmzG-nyNdcchNBpQ6JGqYQO8s1tVmniJE
Message-ID: <CALE0LRvTpAQ2kT1KK-Qjq4yMzwQSuR72AMDwr4Wdgi2em4Jfcg@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] Fix NXP STM clockevent bugs causing lockups
To: Khristine Andreea Barbulescu <khristineandreea.barbulescu@oss.nxp.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rt-devel@lists.linux.dev, 
	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>, NXP S32 Linux Team <s32@nxp.com>, stable@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

Just a gentle ping on this series. Khristine has successfully tested
v3 on S32G hardware with heavy stress loads [1], and looks stable.

Please let me know if these patches look good or if any further
adjustments are needed for-rc / fixes.

Thanks,
   Enric

On Fri, Nov 6, 2026 at 9:43=E2=80=AFAM Khristine Andreea Barbulescu
<khristineandreea.barbulescu@oss.nxp.com> wrote:
>
> On 11/5/2026 10:18 AM, Enric Balletbo i Serra wrote:
> > This series fixes three bugs in the NXP STM clocksource driver that can
> > cause soft lockups and missed timer events, particularly visible on
> > PREEMPT_RT kernels running on S32G platforms.
> >
> > The NXP STM generates an interrupt only on an exact match between the
> > counter and the comparator registers. If the counter passes the
> > programmed value before the comparator takes it into account, the match
> > is missed and the hardware must count through all 2^32 ticks (~32.2s at
> > 133 MHz) before firing again, causing soft lockups.
> >
> > Two independent bugs made that possible:
> >
> >   - The overshoot check in set_next_event() only detected a counter
> >     wraparound, not the counter advancing past the programmed value
> >     during the read/write sequence.
> >
> >   - The channel-enable write at the end of set_next_event() lands after
> >     the overshoot check. If the counter passes the programmed value
> >     before the enable write takes effect, the check has already passed
> >     and the match is missed. No min_delta can close that window.
> >
> > Patch 1 fixes max_delta: on 64-bit platforms, ULONG_MAX exceeds the
> > hardware's 32-bit compare register width, making it possible to program
> > an unreachable compare value.
> >
> > Patch 2 replaces the broken overshoot check with a margin based
> > comparison following the pattern of hpet_clkevt_set_next_event(), and
> > derives the minimum programming delta from that margin.
> >
> > Patch 3 keeps the compare channel armed for the whole ONESHOT operation
> > and manages it from the state callbacks, like the HPET driver does, so
> > that the comparator write is the last hardware access of the programmin=
g
> > path and is covered by the overshoot check.
> >
> > With this in place, any delay of the programming sequence - however
> > long the accesses to the timer module are stalled - degrades to a
> > -ETIME retry by the clockevents core instead of a 32-bit wraparound
> > stall.
> >
> > Measurement procedure for the overshoot constants
> > --------------------------------------------------
> >
> > Both constants (STM_MIN_CYCLES and STM_MIN_PROG_DELTA) are sized from
> > measurements on S32G, collected with temporary instrumentation on
> > compare channel 1 (which the driver never touches):
> >
> >   - A write-to-match sweep programs the comparator at CNT + n for
> >     increasing n and measures how far the counter advances between the
> >     ordering read and the comparator write taking effect. Targets
> >     within ~32 ticks are never reachable (the write needs at least
> >     that long to land) and the window grows beyond ~256 ticks under
> >     bus stress. No misses were seen at larger targets, so the landing
> >     window is bounded on this platform. STM_MIN_CYCLES =3D 512 keeps a
> >     factor of two on the observed tail.
> >
> >   - Tracking the read/write/read round trip of set_next_event() under
> >     the lockup reproducer (stress-ng matrix/memthrash plus 1ns
> >     clock_nanosleep hammers) shows a worst case of 574 counter ticks
> >     (~4.3us at 133 MHz), against ~146 ticks (~1.1us) without load.
> >
> > The minimum programming delta must absorb the worst case round trip and
> > still leave STM_MIN_CYCLES to the event when it reaches the check,
> > otherwise a minimum delta program fails deterministically and spins in
> > -ETIME retries (CONFIG_GENERIC_CLOCKEVENTS_MIN_ADJUST is not selected
> > on arm64). 574 + 512 exceeds the HPET-derived 1.5 * STM_MIN_CYCLES =3D
> > 768, so that factor does not cover this platform; use
> > STM_MIN_PROG_DELTA =3D 3 * STM_MIN_CYCLES =3D 1536 ticks (~11.5us), whi=
ch
> > covers the measured worst case with headroom.
> >
> > Reproducer
> > ----------
> >
> > The lockup can be reproduced on an unpatched S32G board with:
> >
> >   # ./trigger_lockup &
> >   # stress-ng --matrix 0 --memthrash 0 & dmesg -w | grep -i "soft locku=
p"
> >
> > Where trigger_lockup.c is:
> >
> >   #define _GNU_SOURCE
> >   #include <stdio.h>
> >   #include <stdlib.h>
> >   #include <time.h>
> >   #include <pthread.h>
> >   #include <sched.h>
> >   #include <unistd.h>
> >
> >   void *timer_hammer(void *arg) {
> >       long cpu =3D (long)arg;
> >       cpu_set_t cpuset;
> >       CPU_ZERO(&cpuset);
> >       CPU_SET(cpu, &cpuset);
> >       pthread_setaffinity_np(pthread_self(), sizeof(cpu_set_t), &cpuset=
);
> >
> >       /* Request 1 ns to force the kernel to clamp to min_delta (2 us) =
*/
> >       struct timespec req =3D { .tv_sec =3D 0, .tv_nsec =3D 1 };
> >
> >       while (1) {
> >           clock_nanosleep(CLOCK_MONOTONIC, 0, &req, NULL);
> >       }
> >       return NULL;
> >   }
> >
> >   int main(void) {
> >       long ncpus =3D sysconf(_SC_NPROCESSORS_ONLN);
> >       pthread_t threads[ncpus];
> >
> >       printf("[+] Hammering hrtimers with minimal deltas across %ld cor=
es...\n", ncpus);
> >       printf("[+] Check dmesg for: 'BUG: soft lockup - CPU#... stuck fo=
r 32s!'\n");
> >
> >       for (long i =3D 0; i < ncpus; i++) {
> >           pthread_create(&threads[i], NULL, timer_hammer, (void *)i);
> >       }
> >
> >       for (long i =3D 0; i < ncpus; i++) {
> >           pthread_join(threads[i], NULL);
> >       }
> >       return 0;
> >   }
> >
> > The soft lockup trace looks like:
> >
> >   watchdog: BUG: soft lockup - CPU#1 stuck for 32s! [swapper/1:0]
> >   Modules linked in: nft_ct nft_fib_inet nft_fib_ipv4 nft_fib_ipv6 nft
> >    nft_masq nft_chain_nat nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_=
ipv4
> >    nf_tables veth bridge stp llc rfkill binfmt_misc nls_ascii nls_cp437=
 vfat
> >    fat ina2xx rtc_pcf85063 regmap_spi micrel phy_package aquantia crc_i=
tu_t
> >    ci_hdrc_imx dwmac_s32 crct10dif_ce ci_hdrc ghash_ce sha2_ce sha256_a=
rm64
> >    sha1_arm64_ce udc_core stmmac ulpi phy_generic pcs_xpcs usbmisc_imx
> >    phylink ptp pps_core i2c_imx fsl_edma virt_dma flexcan can_dev s32g_=
wdt
> >    watchdog sch_fq_codel drm fuse drm_panel_orientation_quirks nfnetlin=
k
> >    dmi_sysfs ipv6
> >   CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Tainted: G               X   ---=
---  ---   6.12.0-274.el10iv.aarch64 #1 PREEMPT_RT
> >   Tainted: [X]=3DAUX
> >   Hardware name: Unknown Unknown Product/Unknown Product, BIOS 2022.04-=
15.el10_4 04/01/2022
> >   pstate: 60000005 (nZCv daif -PAN -UAO -TCO -DIT -SSBS BTYPE=3D--)
> >   pc : default_idle_call+0x3c/0x170
> >   lr : default_idle_call+0x30/0x170
> >   sp : ffff80008011bdd0
> >   x29: ffff80008011bdd0 x28: 0000000000000000 x27: 0000000000000000
> >   x26: 0000000000000000 x25: 0000000000000000 x24: 0000000000000000
> >   x23: 00000000000000c0 x22: ffff0008803ac840 x21: ffff0008803ac840
> >   x20: 0000000000000000 x19: 0000000000000000 x18: 0000000000000000
> >   x17: 0000000000000000 x16: 0000000000000000 x15: 0000000000000000
> >   x14: 003369266b813144 x13: 0000000000000000 x12: 00000000000002eb
> >   x11: 00000000000000c0 x10: 00000000000010a0 x9 : ffff800080350ff4
> >   x8 : ffff0008803ad940 x7 : 0000000000000000 x6 : 0000000000000000
> >   x5 : 0000000000000004 x4 : 000000000c1c684 x3 : 0000000000000001
> >   x2 : ffff0008803ac840 x1 : ffff800081712628 x0 : 0000000000000001
> >   Call trace:
> >    default_idle_call+0x3c/0x170 (P)
> >    cpuidle_idle_call+0x1a8/0x248
> >    do_idle+0xa4/0x118
> >    cpu_startup_entry+0x3c/0x50
> >    secondary_start_kernel+0x124/0x168
> >    __secondary_switched+0xc0/0xc8
> >   hrtimer: interrupt took 7246 ns
> >
> > Signed-off-by: Enric Balletbo i Serra <eballetb@redhat.com>
> > ---
> > Changes in v3:
> > - Code review and commit message editing assisted by Claude:claude-opus=
-4-6.
> > - Rework the overshoot check following review feedback on v2: replace
> >   the signed <=3D 0 comparison with a margin based check in the style o=
f
> >   hpet_clkevt_set_next_event(), and derive min_delta from the margin
> >   (3 * STM_MIN_CYCLES) instead of increasing it to a fixed 20us.
> > - Add a new patch which keeps the compare channel armed during the
> >   whole ONESHOT operation instead of enabling it on every event: the
> >   trailing channel-enable write was a posted write landing after the
> >   overshoot check, which no min_delta could compensate for.
> > - Size the margin constants from measurements on S32G instead of the
> >   estimated timings.
> >
> > Changes in v2:
> > - Update the code comment in nxp_stm_clockevent_starting_cpu() and the
> >   commit message: clarify that 20us prevents repeated -ETIME retry
> >   latency, removing the misleading reference to 32s wraparounds.
> > - Link to v1: https://lore.kernel.org/r/20261026-nxp-stm-fixes-v1-0-20a=
64a4ea454@redhat.com
> >
> > ---
> > Enric Balletbo i Serra (3):
> >       clocksource/drivers/nxp-stm: Fix max_delta overflow on 64-bit pla=
tforms
> >       clocksource/drivers/nxp-stm: Fix overshoot detection in set_next_=
event
> >       clocksource/drivers/nxp-stm: Arm the compare channel from the sta=
te callbacks
> >
> >  drivers/clocksource/timer-nxp-stm.c | 101 +++++++++++++++++++++++-----=
--------
> >  1 file changed, 65 insertions(+), 36 deletions(-)
> > ---
> > base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> > change-id: 20261023-nxp-stm-fixes-ab0163517e6f
> >
> > Best regards,
>
> Hi Enric,
>
> Tested v3 on S32G399A-RDB3:
> - trigger_lockup reproducer from the cover letter with stress-ng
>   (matrix/memcpy/vm) for 30 min: no soft lockup or RCU stall
> - stress-ng timer/timerfd stress: all stressors passed
> - all 8 per-CPU STM clockevents register with the expected
>   min_delta/max_delta, each IRQ fires only on its own CPU
>
> Looks good to me.
>
> Tested-by: Khristine Andreea Barbulescu <khristineandreea.barbulescu@oss.=
nxp.com>
>
> Regards,
> Khristine
>
