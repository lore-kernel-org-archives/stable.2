Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796973957;
	b=ig+ybzn9jlPF3FoI0Lphc9cX/jl/swp7F7hCFjQGwHirKQb/0mnJ3AmWxsJYv0BAcarF
	 VGH3WLtXnzisgAV4Pz7C65LdXGKgZxCy+mrE66S7PnkTnAHeKsiTyi0ynjgS+rUJ3wvmb
	 fCfTwysSUw3CDxaIZveJsav+YGt8VgStPDSGMzsqXKe92iK+G/AyqPf5qbXdXTSYjOzgh
	 SYp9VFZL60RpB0CRxk5u0032ZEGvNTKXH+1WbrAjJd0PY8SDCwdMmGHEOQINuh1qhZJyE
	 CFfRXopEWzOMNoNcSUXTHIcSyWH6XA3wRPc5wWl9Zi4vlpUiF8VDRjIXepSyY58ob2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
	b=c9MDPrnc1N0Mz9W8Syv+wT41IOr/xKsSszMhWtoT2PxwmNrjl9ikuXG17o2ZCm3Tr6t3
	 gQrNlsa4G1Hzii0AT5zlHlfOh7mRP32XC29yzx3a9LFqI5T7a6JlN3nsTd3W60e1kInIH
	 PEr+QtvaRWHDxQHEd37ijUSkne1eNjiZ/7T/ws3x2cf6b8qOU47+lTO3jwjlFw9yZEo46
	 EN2QvQIuGcgKbWxU0pjMPfXqkDAFdioCm9Ydz7fPUKnMasLjFIoN2pttnomuxVQ7pPSpo
	 6UXm/qQodtkyJO+T/x1kxeMCDnxULHB7SelIYQ2CmmZMQ5RfHlRhduqbSMzOwHch5zQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aYkFrtjE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A028C606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A028C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aYkFrtjE
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso553710a12.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:25:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796973955; cv=none;
        d=google.com; s=arc-20260327;
        b=LyjwFJKIRHKAXp2hT/Mk+lilSBBSgVJdYxPMCQdHZiiToX/bqwtF0guGUWtP2IuT60
         RNS4zDbhmAREddkMELANIO/say7FkkA4tra8egi6FmbUeNNf7MnRSZ5egUcBOBdK9XB9
         MSdfWRr5yzZUWPwr73P30FKOMIEHQnp30NOPiQ7yfR1d3IVrFUb+mIE83ua4p3yLEgj+
         QlXeg8+oZim3JbaTqJQSB6sZS8A5bATmlCTuMKAQfvnQByMFmypluPfy5tIJopxDJYsw
         lwzpebkl+e/QzaWL7ajFC5tbHrF4bkVa+AcRBqkeexclkUdgLMjzrE5/gOTMYPINbVRA
         HuuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
        fh=SuY5aGYRhVnkBQDRi4vxaV7UbsZNXrdpY7L0Te93KEU=;
        b=f6YLNaNAkWS4cSdzs19sc1eLMJ5Q8hUdQwHqqEHpPmUa7dKa1oohYT9jCl1si6L1mF
         eae2LK4u6ArKwq5TdGr7N7eMCrirstfEf4DxNTqTWOMxZiWHd2FDLK/XbgQygLz1NyMM
         DOy98g2fQxWlGuT3XBzwHCtTi/paFW5rSSlCP7Wsdi/yDALlzWlxQp+3cvBHIwxLn6p3
         0sZDwnUsevFo0LlNi78LIKm8UhNmHm/QOfSHShwLetOalt6E0GcA43kJNP3rW1n4m3x/
         2FpUbtDKLpQ/IweDscyB6A0skUCdQ9fu2u3mqHfCiboJ4x/wHUusXW4o6H6hfoQ64CXd
         eFVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796973955; x=1797578755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
        b=aYkFrtjEfijIT+CR7BxyhN8r4tpdopiTKEsFAhWeHMYEbZFU5d44hPq+wks6PFuSll
         aWb3lBYw0ajWdK6X9ziggRwh8+5PRuiVe9ULlIyR9BAc5fNa0A28mQyDlONVQQlO9Ww/
         kef659XU/+n1zaXZcSNhWBFsmBTrQbZycGPocKZC30qawN9XsF7meBJM+LUtBSJQvY+V
         Y9ps+HrSgJD29ZtWy+ZqfAoAgozIwvSw9Il8kWqYSH/wIFSf+SvmbWcx2rQLCCAMjQWR
         ty+onVBnz+I6PqKBz0o1kO3sKrDioJp8BPy71gtOPknfBzQhxE7wUmnGm8fh+XR/cBHk
         OZww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973955; x=1797578755;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
        b=u1g+FjvypCQ3TiqiS8eGQXtVdznTO+gJ1g2kHsEeCHFa4kALbGCnXrTcr83wv1zk3y
         q3Gu06pR1jNu7EBGcHtjaBlGIN6Pxnvm7r/Rl7VlEx/EKQlxyvdoICZbFpXSH/qjiSN9
         N5615hiZudGC/gB4VPKQYuNbfcFabMRk9vYretBcrmmjl8Dd0kJ+Fhe3+eIST4SL37lt
         6OPWig1LAjPljT0mWv/5nVPGGa4xKlcobvFsSRhRfabOrAU73y7N7UcaVmq1s2Lj7izr
         9LsaYgTkrbncx2tNE5jqsBbOyE7OFhmlAl86xLhnsb7nBMaePodSNEoVGtvrv14DDzj0
         fSTQ==
X-Forwarded-Encrypted: i=1; AL+hErH9NhnOhes0923ay97plo20phOXhA+jUtDBdnNXmKCHZQwjjqGcmA+jW9rrWI6gcVZYNk/1dOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiZI1hyAxhPQwbZSLI/278R04zRhAnsgrijnYP53qt3k2CHmGz
	9itaveCABykrXqdtvlmrU+SYM3SiwsDodB9s2lRj0B/9/B8cS360hpdo8MPUo9gtZgTp0nZe4Vr
	cN0/BWma6Nj0iMTxOjhLdBsBo2ZbL6Jfg/Mug/c89sONZ7MyNcMUv3NPMZA==
X-Gm-Gg: AZFdTZeAb81JC98r7FMa8GdV2cfcwp4gany1E5CoYCFzOp+C4y7TC0Y4p5alZX9f4uX
	kHkf8gPYz3XykfvMTUvR2jTrXF4O5NcC2Wq0Pxz8rBUkH1t+qVqpOrn9JNbYy7WiQ3lRJxzujvT
	ei/62mYs8T9ippBsxqfD5nQZt1/ZcoVxzcziOnRPh13xnNXkmi1J1fwS9LFQp+goX0lraQKMBuZ
	sl5ipQvZNpqKGj4s42Rr5Ed9eq3l3bH3PRYCHuf3zl8+IS1b+qdLaGjj8FUQW977LNXaglx+Pxc
	X+nTHJ2mOPINGdRr5cyZenbyanuqTo+7xpqbGNwYLq18IhD1kA99GOrb5qf4mEEvyyfBF3zch/g
	L6CZzxfEkFtg2wAnY+JEteNR16J2+FWCnlNes60g=
X-Received: by 2002:a05:6402:1941:b0:6b6:fec8:d0a8 with SMTP id
 4fb4d7f45d1cf-6c16d654af5mr1075620a12.43.1796973955053; Thu, 10 Dec 2026
 23:25:55 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
 <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com> <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
 <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev>
In-Reply-To: <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Fri, 11 Dec 2026 15:25:08 +0800
X-Gm-Features: Aa3M54oNcCi3wW9RAKUVKYfwzLuEkjBbDViMI6P9b0kEKlHsyEKavZq8jyxtSnY
Message-ID: <CAEEQ3wm6+BDXFVJFQ2rP7VNHuZrouwPY5_z17_kLNBQ95mFd8Q@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU
 driver unbind/rebind
To: Atish Patra <atish.patra@linux.dev>
Cc: Yicong Yang <yang.yicong@picoheart.com>, anup@brainfault.org, will@kernel.org, 
	mark.rutland@arm.com, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, thecharlesjenkins@gmail.com, 
	linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Atish,

On Fri, Dec 11, 2026 at 3:21=E2=80=AFPM Atish Patra <atish.patra@linux.dev>=
 wrote:
>
>
> On 12/10/26 7:46 PM, yunhui cui wrote:
> > Hi Yicong,
> >
> > On Thu, Dec 10, 2026 at 4:44=E2=80=AFPM Yicong Yang <yang.yicong@picohe=
art.com> wrote:
> >> On 2026/12/10 13:50, Yunhui Cui wrote:
> >>> After unbinding the riscv-pmu-sbi driver and attempting to bind it ag=
ain
> >>> through sysfs, a subsequent perf_event_open() dereferences NULL in
> >>> pmu_sbi_ctr_get_width().
> >>>
> >>> The built-in driver initializes a single PMU at boot and has no remov=
e
> >>> callback. Unbinding therefore leaves the original PMU registered.
> >>> Rebinding fails with -EEXIST, and the probe failure path frees and cl=
ears
> >>> the global pmu_ctr_list still used by the original PMU.
> >>>
> >>> CPU PMU drivers generally do not need manual binding or unbinding. Se=
t
> >>> suppress_bind_attrs to disable these sysfs interfaces.
> >>>
> >>> Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI P=
MU extension")
> >>> Cc: stable@vger.kernel.org
> >>> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> >>> ---
> >>>   drivers/perf/riscv_pmu_sbi.c | 1 +
> >>>   1 file changed, 1 insertion(+)
> >>>
> >>> --- a/drivers/perf/riscv_pmu_sbi.c
> >>> +++ b/drivers/perf/riscv_pmu_sbi.c
> >>> @@ -1587,6 +1587,7 @@
> >>>        .probe          =3D pmu_sbi_device_probe,
> >>>        .driver         =3D {
> >>>                .name   =3D RISCV_PMU_SBI_PDEV_NAME,
> >>> +             .suppress_bind_attrs =3D true,
> >> reason for not fixing the legacy driver as well? the
> >> issue also exists there.
> > In my opinion, the legacy driver may be cleaned up separately later.
>
> I think it's time to remove the legacy driver altogether. It was added
> because there
> were not many platforms supporting hpmcounter at that time.

Agreed, that is what I meant as well.

Thanks=EF=BC=8C
Yunhui

>
> I think there are enough boards available now-a-days in RISC-V that I
> doubt if legacy
> driver gets used at all. I am all for deleting it completely.
>
> I will take a stab at it once the counter delegation series is merged in
> 7.5 unless someone
> objects to it.
>
> > Thanks,
> > Yunhui
> >
> >> thanks.
>
