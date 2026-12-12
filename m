Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095408;
	b=rwhrLh0+JKNskIEFF7NULFaJXzSwXCcFyMnd6Gc8mQcCObc8hUvRcyAaj1IlCOBgGgNB
	 q/giibcKoIMFf3Ttk9esi8kSkIiQou/y66klj60hy6Qoka5W5ZPuKqh15592lzqFTf9L1
	 TEgZWlzAafxysJ6ZtbbR2+vSw2/AZA66k9Cr2VqJ5UP6untFB3jJuYhHZPYBUTspu/G2e
	 OHhBs7OmCFjvUOvWy8CmcLvDWKu+tzVSb7ynjQqB3Xx4qInrnwDmUt83UCI+losIYJ+wN
	 roX9IfjMLdxf2zpdWkb7eRAxFXupUpmY0TQFWmazZUMfUpKirSbTnK38vjTFKTgdNCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095408;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=G+Nx0/ToOlWej3hMwQPadhRU+6jB281jJnWaI/+3I+k=;
	b=XlQco+lqEJEueSNEwIRWQBf2+vmf9vE6Ic6UBIU/tb3L/Fb+xekgpEp/pMoNn80//1et
	 KU239hgC8037hzqh7yPMqZR5xLhwawS0oY6GV/HV90+nZTrSiJRNuo+4VNxuJotEGzfYW
	 syCu/kwJh7SrdOZXsDjQlzOjp186PHWIrybwVzdNknIPfeowiHSejPz7gjA7cj/XtDa5Z
	 OUu3MbXabuN/71Gdccyzh+826/44o9bs1+gImHjW2+CUVRx1j8Qu3HQOUepfQcb1+LIAx
	 vVTYowX6bhu5IuBiqqstFwujTHQHDx6sd0bP6pao0a0A+chrFPe5FCHWTSImpRZH9ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cknow-tech.com;
	spf=pass smtp.mailfrom=cknow-tech.com;
	dkim=pass header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=fVdbLICr;
	arc=none smtp.remote-ip=95.215.58.209
Received: from mta1.migadu.com (out-209.mta1.migadu.com [95.215.58.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C0F606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 17:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=fVdbLICr
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PTrBDJOREVyckmMgCNGSlYnASB8PseW1/h0Ko/bkOEs=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797095404; v=1; x=1797700204;
 b=fVdbLICrO7G8gdpiyUXgb3v43fAli72JkRzmup54637OyYOsGNSvwhBsA4RUU6nuoXdFXsGi
 q5PuwXp8PFfEebz4WfGYPFK0zfce6o/ABCBXF18nme+6t2d228WUYVKKavbb6i13sfA2h2zRcJ5
 QMHDY/rLCSYwcxnK9zWb/U9W3RTcZlHiWB8PG5qeiQPAIB0ctIKnqZKylDpvz5NG9TFz299f3Sr
 77QpsGdGA18M9Rkuxmdiz8ELUIPz59ivvChSesJm6WByJFk6FbxYSF31HZAwhKhdR2n33kG5XKx
 TS4DS7dOHl6urwylQ74P8ushaiLkSle9PXZn0PcdMZFBw==
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f2a3966cb28dfbe2;
	Sat, 12 Dec 2026 17:10:04 +0000
X-Mizu-Trace-ID: f2a3966cb28dfbe2
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 18:10:03 +0100
Message-Id: <DNIX5J7TLMLW.26H2DY7MLVKW7@cknow-tech.com>
Cc: "Sasha Levin" <sashal@kernel.org>, <linux-rockchip@lists.infradead.org>,
 <stable@vger.kernel.org>, <regressions@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to
 power off completely since v7.3.6
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Diederik de Haas" <diederik@cknow-tech.com>, "Sally A.haj"
 <sallysocial-int@yahoo.com>, "Eric Anderson" <ejona86@gmail.com>, "Lee
 Jones" <lee@kernel.org>, "Heiko Stuebner" <heiko@sntech.de>
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
 <DNITPDG39IUP.197T1I5NR2I4Z@cknow-tech.com>
In-Reply-To: <DNITPDG39IUP.197T1I5NR2I4Z@cknow-tech.com>

On Sat Dec 12, 2026 at 3:27 PM CET, Diederik de Haas wrote:
> On Fri Dec 11, 2026 at 7:21 AM CET, Sally A.haj wrote:
>> After upgrading from Linux 7.3.5 to 7.3.6 on a Pine64 Pinebook Pro
>> (RK3399 + RK808 PMIC), `poweroff` no longer powers the hardware off
>> completely.
>>
>> Symptoms:
>> - Userspace shutdown (systemd) completes cleanly in ~4 seconds and the
>>   display turns off.
>> - However, the board remains partially powered: faint electrical/coil
>>   noise is audible from the underside of the laptop, and leaving the
>>   laptop powered off for 2-3 days drains the battery to 0% (observed
>>   twice: 33% -> 0% over 72h, and 22% -> 0% over 64h).
>> - Booting back into 7.3.5 and running `poweroff` powers the laptop off
>>   completely (completely silent).
>>
>> Hardware & environment:
>> - Device: Pine64 Pinebook Pro (rk3399-pinebook-pro.dtb)
>> - PMIC: Rockchip RK808 on i2c0 (i2c@ff3c0000/pmic@1b, system-power-
>> controller)
>> - Storage: NVMe SSD (BIWIN CE430T5D100-512G on RK3399 PCIe)
>> - Boot: UEFI + GRUB (Debian forky/sid arm64)
>> - Last known good: 7.3.5 (Debian linux-image-7.3.5+deb14-arm64 7.3.5-1)
>> - First known bad: 7.3.6 (Debian linux-image-7.3.6+deb14-arm64 7.3.6-1)
>>
>> Suspected commit:
>> Between 7.3.5 and 7.3.6, the only rk8xx / rk3399 poweroff change is:
>>   128115b520c6 ("mfd: rk8xx: Register poweroff handler in atomic
>> phase")
>>   (backported to 7.3.6 as 725b4ba6e592)
>>
>> In 7.3.5, rk808_power_off() was registered in
>> SYS_OFF_MODE_POWER_OFF_PREPARE (before syscore_shutdown() and
>> local_irq_disable()), and cut power cleanly on this RK3399/RK808 board.
>> In 7.3.6, registering it in SYS_OFF_MODE_POWER_OFF (atomic phase, using
>> i2c-rk3x polling after syscore_shutdown() / local_irq_disable()) fails
>> to power off the RK808 rails on Pinebook Pro.
>>
>> #regzbot introduced: 128115b520c6b61afbffd01809cfc3e8cbb78516
>>
>> Happy to test patches or collect additional debug output (e.g. console
>> logs with `quiet` removed) if helpful.
>
> On my NanoPi-R5S (RK3568), poweroff does not actually power off my board
> with 7.4-rc1 (it actually uses more power then idle :-O)
> On a 7.4-rc1 kernel with 128115b520c6 reverted, poweroff does power off
> my board again. So that seems to confirm 128115b520c6 as the 'offending'
> commit.

Just did another test with 128115b520c6 restored and with this patch applie=
d:
https://lore.kernel.org/linux-i2c/20261127-rk3x-atomic-transfer-fix-v1-1-07=
6c94c07241@collabora.com/

That made poweroff succeed too.

Cheers,
  Diederik

> In case it matters: I'm NOT using (U)EFI on this board.
