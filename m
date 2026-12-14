Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233559;
	b=5GvyrfL86wNIP3eDUmqhy0xD0srrEiiM7rWXIyq49LzBmfMmaspDNMYJQ0hQvR18+Bn4
	 96c7hjfgsugCcZqYpDZhgl3IwCKyYFPbMidksBJJXjMgZH9VICUVqx6cU+wW+67E9lKbw
	 DPjlujLqi3+dYlC/cqhYbQEDIBOkCqLfqUYMVP7IoRo+Mj1qiPHKa8u8NSh/x6YkXId6B
	 4Y9pA4akOqlDTf40/bU58e0aVG4U+UmYtkSWM8TmFJP3fJOx8NX0OY0uSvArhgsxDEM6E
	 0SGdpXsn1OnRlSbu3kKd45yZEuWtdeYLyAGuewOrhG9QHVqtIcyQuiWGQHMSPVHXg7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233559;
	h=DMARC-Filter:DKIM-Signature:To:User-Agent:From:Message-Id:
	 X-Original-From:Content-Transfer-Encoding:X-Lms-Return-Path:Cc:
	 In-Reply-To:Content-Language:Received:Subject:Date:Mime-Version:
	 References:Content-Type;
	bh=je4VsYmrRgZ+012U79a1kUQ1SOjBGHZ0v+2ZiJI1PG4=;
	b=vgYtALM6gyVMo5PVbShbYz5qoXpGTlNvUL/WttGEipNbeS8ZeLhKdrw3rSCxw3hecexv
	 tlBj3r/ScWED+9IPGaNTsSt+VwTDcjMjdnxW/Ufb8eN6G56p118uZF0+fI72M/rgY7aZ3
	 AdEG1DMJFM8mVES0iFuHgSAHm5OkSKUTzlyt3+qRwti5sw2axi81axbDx/4KOVl3txdyN
	 FNHUQrWwjOzzJETDgg6rFxV4ySR5xn/LBfrWBjYcI9FkQyLCBZjYXWb3YCQPtgchuwPfG
	 T2pzsTEIaaAnBzlT1Vf8CELUp5zrFMbXoMtrZyWnAGiSbAX6CJl5YkvBBe2BaSDY96w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=picoheart.com;
	spf=pass smtp.mailfrom=picoheart.com;
	dkim=pass header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=FEfOE3zx;
	arc=none smtp.remote-ip=209.127.231.40
Received: from va-2-40.ptr.blmpb.com (va-2-40.ptr.blmpb.com [209.127.231.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD520606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD520606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=picoheart.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=picoheart.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=FEfOE3zx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1797233551; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=je4VsYmrRgZ+012U79a1kUQ1SOjBGHZ0v+2ZiJI1PG4=;
 b=FEfOE3zxiqnn1vlR1mQ201uAmOxXg+8/UuSDLFAt887L+EbBiyliS+pimS3xOo6tLqxrFT
 Rc8/lTXWMqdLQYoWNxqmVjuSkPwwc1h6jp4w/jnrYRTGzpwWcQKwDvVrQOjw0YpyRuglfc
 FWompF1DQJc7wRnYNwZwgIO8cjYgaTDoQHEY7uqBCcImTNORsvnvcc/a+E6acwoUo3lx+y
 GYx1+KqAYo/gc4jP51vvmkVkaaXOiEpN8RGBT1smfHDE1Ns1aYO7HLsSNiNxW7SAdTUYL2
 6GHI/bJPnvqVKLkUYu4KLl2Y8EBwuQ2lnRCwLN9xOGhKTxtxG+x2PVwAGzzGMw==
To: "yunhui cui" <cuiyunhui@bytedance.com>, 
	"Atish Patra" <atish.patra@linux.dev>
User-Agent: Mozilla Thunderbird
From: "Yicong Yang" <yang.yicong@picoheart.com>
Message-Id: <39eaf56a-c2ce-4a77-9421-c8a8196f630f@picoheart.com>
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
Content-Transfer-Encoding: quoted-printable
X-Lms-Return-Path: <lba+26b1f9b8d+be8d0a+vger.kernel.org+yang.yicong@picoheart.com>
Cc: <yang.yicong@picoheart.com>, <anup@brainfault.org>, <will@kernel.org>, 
	<mark.rutland@arm.com>, <pjw@kernel.org>, <palmer@dabbelt.com>, 
	<aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <thecharlesjenkins@gmail.com>, 
	<linux-riscv@lists.infradead.org>, 
	<linux-arm-kernel@lists.infradead.org>, 
	<linux-perf-users@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
In-Reply-To: <CAEEQ3wm6+BDXFVJFQ2rP7VNHuZrouwPY5_z17_kLNBQ95mFd8Q@mail.gmail.com>
Content-Language: en-US
Received: from [172.16.155.39] ([120.234.49.250]) by smtp.feishu.cn with ESMTPS; Mon, 14 Dec 2026 15:32:28 +0800
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU driver unbind/rebind
Date: Mon, 14 Dec 2026 15:32:26 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210055041.60488-1-cuiyunhui@bytedance.com> <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com> <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com> <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev> <CAEEQ3wm6+BDXFVJFQ2rP7VNHuZrouwPY5_z17_kLNBQ95mFd8Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8

On 2026/12/11 15:25, yunhui cui wrote:
> Hi Atish,
>=20
> On Fri, Dec 11, 2026 at 3:21=E2=80=AFPM Atish Patra <atish.patra@linux.de=
v> wrote:
>>
>>
>> On 12/10/26 7:46 PM, yunhui cui wrote:
>>> Hi Yicong,
>>>
>>> On Thu, Dec 10, 2026 at 4:44=E2=80=AFPM Yicong Yang <yang.yicong@picohe=
art.com> wrote:
>>>> On 2026/12/10 13:50, Yunhui Cui wrote:
>>>>> After unbinding the riscv-pmu-sbi driver and attempting to bind it ag=
ain
>>>>> through sysfs, a subsequent perf_event_open() dereferences NULL in
>>>>> pmu_sbi_ctr_get_width().
>>>>>
>>>>> The built-in driver initializes a single PMU at boot and has no remov=
e
>>>>> callback. Unbinding therefore leaves the original PMU registered.
>>>>> Rebinding fails with -EEXIST, and the probe failure path frees and cl=
ears
>>>>> the global pmu_ctr_list still used by the original PMU.
>>>>>
>>>>> CPU PMU drivers generally do not need manual binding or unbinding. Se=
t
>>>>> suppress_bind_attrs to disable these sysfs interfaces.
>>>>>
>>>>> Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI P=
MU extension")
>>>>> Cc: stable@vger.kernel.org
>>>>> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
>>>>> ---
>>>>>   drivers/perf/riscv_pmu_sbi.c | 1 +
>>>>>   1 file changed, 1 insertion(+)
>>>>>
>>>>> --- a/drivers/perf/riscv_pmu_sbi.c
>>>>> +++ b/drivers/perf/riscv_pmu_sbi.c
>>>>> @@ -1587,6 +1587,7 @@
>>>>>        .probe          =3D pmu_sbi_device_probe,
>>>>>        .driver         =3D {
>>>>>                .name   =3D RISCV_PMU_SBI_PDEV_NAME,
>>>>> +             .suppress_bind_attrs =3D true,
>>>> reason for not fixing the legacy driver as well? the
>>>> issue also exists there.
>>> In my opinion, the legacy driver may be cleaned up separately later.
>>
>> I think it's time to remove the legacy driver altogether. It was added
>> because there
>> were not many platforms supporting hpmcounter at that time.
>=20
> Agreed, that is what I meant as well.
>=20

fine but it's two different questions. we still need to get the legacy
driver fixed and backport to the stable branches as it's a real issue
that could crash the system, no matter we'll remove the support or not
in next cycle.

so please send a separated fix for the legacy driver.

thanks.
