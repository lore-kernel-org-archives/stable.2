Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348685;
	b=ywuCdS1UxjS5WLLugTEOunLDO8mCOkdA4Ae8597k92Ec0QAWTfzt0uuiK/bRPe54936K
	 qlfxLLLUBOVEU1NxYZIuYnbFUzryU4hdeaCihJHgB957Ao856ctxaUepD4Xw5PaGtCRk+
	 wZSWaZa2cxJi8Y6zD5K8zYSsEa1mYqAfZQdQEXISUJvvgqiARMWuJQrqrVfXE3ysCk4P/
	 cZPW+FS9gycmPRvqeNrPoO+YFeS8FiHX2FIeGgVfl12GOrGmsit3rngHKSlBdYXBux93E
	 FQKSiKr5PAM6JGNznJ0q3G2s9AoEEXVT+wqOiOIqj5zKpTNFZVcbZ1nKAWYWe0v5GGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348685;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:Content-Language:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=ATrwpzaSFVxk7aRFryY3zpOCf+KWR7TTt0s0TZIT4xc=;
	b=GWKMe+JoLPQVgBpobO3eo0ajzB4TghUrwlAba9s5AuLuV1jbW6rvZHxpNKPM8f8iT1jy
	 bH3qglDg9+2C0a7drtPugzDUaYRHLjlF/9oAW1LvjfnzzkVXdvn5u69GaPEfzHBjye9dI
	 xALU2N4nfXBnA/rMmfwOyVgAk8LkhTYUhGdULJY8/shrpjLrZbNNHsJcGg8qVfIiVHATV
	 /FDXU3fSJ2FiPihI55Pf6pMEg3ZMWzV581b3Q2cq7XPTFT0lMmXdljc3zW2xU01LUjCXC
	 gLuWgViVZmR74U+acG2BmBNsd5cpUTD0hq+XGPLFF5Mb30xAgNPX+fE70EVGpUn6B+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07F9D606A334;
	Fri,  4 Dec 2026 01:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F9D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.36])
	by gateway (Coremail) with SMTP id _____8AxX9MJGxJrupclAA--.39513S3;
	Fri, 04 Dec 2026 09:44:41 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJAx2c0EGxJr40U5AA--.47058S2;
	Fri, 04 Dec 2026 09:44:36 +0800 (CST)
Subject: Re: [PATCH] LoongArch: Detect WriteCombine (WUC) instead of config
To: Huacai Chen <chenhuacai@kernel.org>, Xi Ruoyao <xry111@xry111.site>
Cc: Huacai Chen <chenhuacai@loongson.cn>, loongarch@lists.linux.dev,
 Xuefeng Li <lixuefeng@loongson.cn>, Guo Ren <guoren@kernel.org>,
 Xuerui Wang <kernel@xen0n.name>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203025641.2002830-1-chenhuacai@loongson.cn>
 <77279163261f17aff1ced93152c4ca5d68102c85.camel@xry111.site>
 <CAAhV-H6=h-7bi=t9AqOyVK0xbuOY66qXYazWiPqWLpnc-S_6Eg@mail.gmail.com>
From: zhangtianyang <zhangtianyang@loongson.cn>
Message-ID: <cd076e4f-5bdf-98ee-3074-3c0f51d1dd64@loongson.cn>
Date: Fri, 4 Dec 2026 09:42:32 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAAhV-H6=h-7bi=t9AqOyVK0xbuOY66qXYazWiPqWLpnc-S_6Eg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
Content-Language: en-US
X-CM-TRANSID:qMiowJAx2c0EGxJr40U5AA--.47058S2
X-CM-SenderInfo: x2kd0wxwld05hdqjqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxWrWDZryrWr1rCr1kXF43urX_yoWrGrykpF
	ZxKrsxAF4kuF4093Z7uw1S9F1Svrsag3yUGwn5Gry7uFs8Kr1F93y2vrWUuFsrXws5Gr1F
	qF1fu3s2kF1DtacCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AK
	xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzV
	AYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
	4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8zwZ7UU
	UUU==

HI, Ruoyao

在 2026/12/3 上午11:09, Huacai Chen 写道:
> On Thu, Dec 3, 2026 at 11:08 AM Xi Ruoyao <xry111@xry111.site> wrote:
>> On Thu, 2026-12-03 at 10:56 +0800, Huacai Chen wrote:
>>> PCIe host controller from Loongson-3B6000/3C6000 and newer revisions
>>> of LS7A2000 supports WriteCombine (WUC) now.
>> We've accidentally enabled WriteCombine in AOSC OS kernel configuration
>> and we still observed display artifacts with AMD GPUs and crashes with
>> Intel GPUs on 3B6000/3C6000.  I don't think this is real.
Thanks for the report. The symptoms you observed with WriteCombine enabled
are real — but they are not evidence that WC is broken on LoongArch. We have
root-caused this class of issues on 3C/D6000.

x86 write-combining (PAT WC type) comes with architecturally documented
drain events (Intel SDM vol.3A §11.3.1): LOCK-prefixed instructions, reads/
writes to uncached memory, interrupts, SFENCE/MFENCE — all flush the core's
WC buffers. Note that every atomic RMW on x86 is LOCK-prefixed (lock xadd/
cmpxchg, or implicitly-locked xchg) — there is no un-locked atomic RMW on
x86 at all. So every mutex/atomic handoff in userspace incidentally drains
WC buffers, and the kernel doorbell MMIO write (a UC access) drains the
submitting core before ringing. Mesa therefore never needed explicit fences
except in tight same-function windows (e.g. the mfence in the amdgpu
user-queue submit path).

LoongArch expresses WC via the page-table MAT field as WUC (weakly-ordered
uncached). Now, the hardware implements the fine-grained dbar
hints, so ordering-class barriers do what they say — and nothing more:

   - C11 release/acquire compile to ordering-class "dbar 0x12/0x14";
   - atomic RMW lowers to amadd_db / LL·SC with "dbar 0x700" (LL/SC
     same-address barrier);
   - none of these drain the WUC write-merge buffers;
   - completion-class barriers (like dbar 0, i.e. kernel mb(); or wmb() =
     dbar 0x0a) guarantee the buffered writes are pushed out.

For the issue you observed, the cause is that CPU writes to WC-mapped
VRAM/GTT (command buffers, shader code, batch buffers) may still be sitting
in the core's WUC merge buffer when the GPU is signalled — either by a
doorbell/userq ring, or by another CPU whose release/acquire handoff does
not drain the writer's buffer. The GPU then reads stale data: exactly the
display corruption you saw on AMD, and the same structural failure applies
to the Intel driver stack. (Kernel-side LoongArch is mostly fine because
device-facing wmb()/mb() are completion-class on LoongArch; the risk
concentrates in userspace UMDs.)

We prepared Mesa patches that add a completion barrier ("dbar 0", guarded
by DETECT_ARCH_LOONGARCH64) at every CPU→GPU-visibility boundary.

This kernel change is a forerunner and does not force WC on. The platform
will carry one firmware bit indicating whether WC is supported/validated on
that machine; actual enablement is deferred until the ecosystem 
(userspace fixes
like the above, validation on 3B6000/3C6000) is mature; and it remains 
user-tunable
— LoongArch already supports the "writecombine=" kernel command-line option
and CONFIG_ARCH_WRITECOMBINE, so distros and end users keep final say.

So there is no forced behaviour change: default stays conservative, the
firmware bit only opens the door when the platform is ready, and anyone can
override it locally.

We believe WC is worth having on LoongArch — the GPU performance gap
between cached-UC and WC mappings is significant — and the right path is
to fix userspace, not to keep WC off forever. Other feedback and testing
is very welcome.

Thanks

> Cc + Tianyang.
>
> Huacai
>
>> --
>> Xi Ruoyao <xry111@xry111.site>
>>

