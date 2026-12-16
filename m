Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429449;
	b=nEjfg+Ec7muYtZUAYnLdLfEJfd6yi4EmNT/zAOiOyv7QoXBfy2Mxzu1NoBhWYQ1wSyj0
	 TGYX3JLfRqMtE6tK9wQQhcBFKD6JEIb7R/8ycpCEeyVu40VuAufbtm2RB4XyxTjMA7nOu
	 YW32iaT+vOcdbKWUNY1K35AecmhYtb+2PDt5uxchGgj9mGhdiGTa4tVZHDx53McurlglD
	 /LH9aLCoq3o6IgVbZmOqzKLFodxaQeBJYd6MQi4CWe4E5NSihSi83vq0GOfoeY64j4dhH
	 l1+OEF4pxITWhfqOYkog/YYSR5ihz+EB/6hdA2z0Sow+MMg6fD/K2ngm/RvLosKLBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429449;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=nTVe53SDeUoSv8XWEZIZJcQQflttUQr6si4ailzrqFQ=;
	b=H1UdzJBxWNLZYIfVI5WbT66NGM7RZQLea6JapOVJfBczslY8h4uMTLkYd23Mg+CtkyP6
	 j8/RhdSvVIVtUb6NdJWMje2keCDM2IxcjqqynrWOI+0+V8M4lJcmdCqd0fBIcaErKrygC
	 H43aAmsKOxF0oSZx8T5XMKJQ76W57kYjsE2REfaodZpW5hNc5PRT9nK2uzGaUwlnG7rhG
	 1wI/wAGVIKswuMUvby0+KsuLZFi2fEVcCzhqNiWJ1c+pjfY7G6xVebK5mXCk9L3w5c18V
	 VOQsFjnsiefZdtDMdAovCYkW1lcAV3Iso/ta6siQDZIhaX9ypPCxza0NLxTnvdJlM+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MBJeHaYp;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899FE606A326
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 899FE606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MBJeHaYp
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9B14AC0728F;
	Wed, 16 Dec 2026 13:57:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 56A0860887;
	Wed, 16 Dec 2026 13:57:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B7218103C1D3A;
	Wed, 16 Dec 2026 14:57:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429444; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nTVe53SDeUoSv8XWEZIZJcQQflttUQr6si4ailzrqFQ=;
	b=MBJeHaYpzc+YUY3vVNqVsqFLaAQm8WUNSABwHNdVaNGOYysIJBbiRyTKNk5nxUUeqrLoiX
	vCpW9uBzxrQ0QFa/GsfykCuHb2tfcwCIgZF3TF2U6KYxQ5109VrXAZjBkFmdESamU/+9yF
	b4iNc6K+6geNOD4xhpDltD9ncI3OBPlqA0Rl/uhAP/iMgPXtlVsrnJ74kwkfOdhCZ6IWDr
	f/nuaE0wBt2GJ3CY3prnoOGUwyX7TOrzvtRaGXMWYWX+BwXfDEw4VYNbalKitiRBIuMOwe
	W8Glq/eKgqPuPr5UC/4Q3Sf4I4ssyOjwpnX/cBD6KjqaYkoSCnQqFQMgDId3ug==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>,  Abel Vesa
 <abelvesa@kernel.org>,  Peng Fan <peng.fan@nxp.com>,  Stephen Boyd
 <sboyd@kernel.org>,  Brian Masney <bmasney+clk@redhat.com>,  Jerome Brunet
 <jbrunet+clk@baylibre.com>,  Frank Li <Frank.Li@nxp.com>,  Sascha Hauer
 <s.hauer@pengutronix.de>,  Pengutronix Kernel Team
 <kernel@pengutronix.de>,  Fabio Estevam <festevam@gmail.com>,
  stable@vger.kernel.org,  linux-clk@vger.kernel.org,  imx@lists.linux.dev,
  linux-arm-kernel@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] clk: imx95-blk-ctl: Don't take prepare_lock in
 runtime PM callbacks
In-Reply-To: <ayAGFOTM5NX84IrY@SMW015318> (Frank Li's message of "Mon, 14 Dec
	2026 09:07:00 -0600")
References: <20261214-imx95-blk-ctl-fixes-v1-0-7470d3fd7879@oss.nxp.com>
	<20261214-imx95-blk-ctl-fixes-v1-2-7470d3fd7879@oss.nxp.com>
	<ayAGFOTM5NX84IrY@SMW015318>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 14:57:20 +0100
Message-ID: <87ik0tba67.fsf@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Hi Frank,

On 14/12/2026 at 09:07:00 -06, Frank Li <Frank.li@oss.nxp.com> wrote:

> On Mon, Dec 14, 2026 at 02:49:27PM +0000, Laurentiu Palcu wrote:
>> The clk core runtime resumes clock provider devices with the global
>> prepare_lock held (clk_core_prepare(), clk_core_set_rate_nolock(),
>> clk_change_rate(), ...), and rpm_resume() waits for a transition of the
>
> Add Miquel Raynal (who try to solve clock global lock problem)

Thanks for adding me in the loop :-)

Since I had two main "issues" with the CCF I was waiting for the "first"
one to be fixed before continuing further, which should hopefully happen
soon since there are now two acceptable solutions brought by the
maintainers themselves.

Link: https://lore.kernel.org/all/atjBBPgt72Pug6IY@redhat.com/
Link: https://lore.kernel.org/all/87h5icnzs9.fsf@bootlin.com/

>> device that is already in progress. The runtime PM callbacks of this
>> driver call clk_prepare_enable() and clk_disable_unprepare() on the APB
>> clock, so they need prepare_lock too. When such a transition runs in
>> another task than the one holding prepare_lock, the two tasks deadlock.
>> Any path that changes the runtime PM state of the CSR without holding
>> prepare_lock can be that other task: clk_disable_unused() and the
>> clk_summary and clk_dump debugfs files (clk_pm_runtime_get_all() and
>> clk_pm_runtime_put_all()), or the power/control sysfs file.
>>
>> On i.MX94 the LDB is a child of the LVDS CSR, so no device link resumes
>> the CSR before fsl_ldb_atomic_enable() prepares the LDB clock. Unblanking
>> fbcon while reading clk_summary hangs on i.MX943 EVK:
>>
>>   cat clk_summary                       echo 0 > fb0/blank
>>   clk_summary_show()                    drm_fb_helper_blank()
>>     clk_pm_runtime_get_all()              ...
>>       rpm_resume(LVDS CSR)                fsl_ldb_atomic_enable()
>>         imx95_bc_runtime_resume()           clk_prepare(ldb)
>>           clk_prepare(clk_apb)                clk_core_prepare()
>>             clk_prepare_lock()                  clk_pm_runtime_get()
>>                                                   rpm_resume(LVDS CSR)
>>                                                     waits for RPM_RESUMI=
NG
>>
>> clk_disable_unused() takes the same path at boot. Toggling power/control
>> of the LVDS CSR instead hangs the suspend side, with pm_wq blocked on
>> prepare_lock in imx95_bc_runtime_suspend().
>>
>> The clk core can't avoid calling into runtime PM with prepare_lock held =
as
>> long as the lock is global, see [1]. Prepare the APB clock once at probe
>> and only enable/disable it in the runtime PM callbacks, as done in
>> commit 048bbbdbf85e ("i2c: stm32f7: Do not prepare/unprepare clock
>> during runtime suspend/resume").
>>
>> With the SCMI mailbox transport, clk-scmi implements gating in
>> .prepare/.unprepare only. To still release the clock during system sleep,
>> instances using runtime PM now unprepare it in .suspend_late and prepare=
 it
>> again in .resume_early, around pm_runtime_force_suspend() and
>> pm_runtime_force_resume(). Runtime PM is disabled in these phases, so the
>> runtime PM callbacks can't run on an unprepared clock. If the clock can't
>> be prepared in .resume_early, still call pm_runtime_force_resume() to
>> enable runtime PM again, and fail runtime resume until a later system
>> resume prepares the clock. Instances without runtime PM keep the existing
>> .suspend/.resume handling. The sleep callbacks tell the two apart by
>> pdata->rpm_enabled, which relies on probe failing if runtime PM can't be
>> enabled, as done by "clk: imx95-blk-ctl: Fix runtime PM and APB clock
>> handling on probe errors".
>>
>> At runtime the APB clock now stays prepared while the CSR is runtime
>> suspended; its power domain is still turned off. With the current System
>> Manager firmware this changes nothing on i.MX94 and i.MX95: the agent is
>> not granted state control of the APB bus clocks (DISPAPB, VPUAPB, ...), =
so
>> clk-scmi has no .prepare/.unprepare for them and the firmware keeps them
>> on. With a firmware that grants control, the clock is still released
>> during system sleep.

I fully understand the reason why you would like this merged, but this
is still papering over the problem, locally. The choices made are driven
by the whish to find a workaround and should at least be flagged as
such.

>> [1] https://lore.kernel.org/all/20240325184204.745706-1-sboyd@kernel.org/

Same for Marek's commit pointed above. The switch from the
disable_unprepare() to just disable() is not motivated by the need to
avoid sleeping as it is supposed to be, but just to avoid the lock to be
taken. This is a workaround, not a proper fix.

I have the feeling that all those situations where the choice to call
into enable/disable instead of the full prepare/unprepare logic should
be flagged as "to be reverted" the day the rootfs of these problems are
properly solved.

Thanks,
Miqu=C3=A8l
