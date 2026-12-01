Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115737;
	b=seEnGwiD8PoUSTx275HaFtovyc7VZXzYNwVsqitK5UJoH6ZjxbYY3uYvgf7xqtB/60OU
	 IPGptRW3wzl2yIPFRWXfaSQepqrE0MDXTpLy+kKvG30RnDeH5S1HtdeHZJc/KHEv3JtAm
	 eJ0mCS+xvHk/jksiQaoDAclkJcFgpcwnmBqk9Fp9GKaZ/Z9XhDupGa2oRFx/KpODeDQ/l
	 WEVbLweHWi2r36Kafttr+NTo9Qm17aWoW9VI1JzWbSD7HFv5fr2f9uUm9qaIMN+59jjXG
	 suFH3Q8idwhMPXywg70M+kDpaSfmimpD4NhwLc97jypFja+BYPH8/0F4MubGQ2HdBgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4pbVA/hK3NhfNS9use2Ika9av4s0r0A/OeHu1uiUIO4=;
	b=31lWGj/V7xpAlgekY2MFAEE6KotwB0T6I7XCIm4D9wRwuH8C2qj5riqlg/Xd/cdMWMWm
	 yEoQItqbU5/63SLlY37YSv5cp0LSXB/lpZqIA4xcz2S9glBGGjTjgNYw2rfNLZThyYyiG
	 bT7j8xrepX+yh1XkYItAJ0oo10vcSWlb6/aRtT/6lo9u0eOWasenhZBzWdIAGjfA+N28q
	 wNwmg6Hgf+rHFwAyLuJNTRkCSfrcpPAHURdvRIuC2z0lsAy4epVRmscJfATzhEzW2EDf2
	 SWhW7GdN6D5lHVqJithTO4R/JkLkRl6aypvhOSGTVurzK2mpNHvpScaDkcOsFhVMimQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAmNBPmp;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F34E606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 09:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F34E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAmNBPmp
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b2382bf051so6018646b3a.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 01:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796115736; x=1796720536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4pbVA/hK3NhfNS9use2Ika9av4s0r0A/OeHu1uiUIO4=;
        b=lAmNBPmp3xxnEmzb7STjnZFa/hif/Q4m/9EGhT5nTACwvDvD8jGOwbr82GQTMm17FO
         v+mmuWFuCE3oY0NXYHuDlm1uqst1Iugx7wIUHrKbg8nlayKvzaq1p1hIH64su5JbszQp
         TUrBMYpgISkdD0wWEL95MXDk3vSGoCQ/XpOjaheIidSNqYVylR7t7Y5z2UW3K+omix42
         l5nKIzqBftEw/ZCtuJtz/ELbQLFgW0jp96JURKF/y7AZvAoe5oE8sFUkLIkW99B2zoSO
         PQ6OSMlt14jdayXgZ8s3mDuZ0OR5LxdgC1Vg9Cdu8pJBdK0Ivpjv28af6KaleIsallYM
         BxuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115736; x=1796720536;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4pbVA/hK3NhfNS9use2Ika9av4s0r0A/OeHu1uiUIO4=;
        b=vxvS4uv/qzOX4FMJ3l7IJ3/AI/nQf6GuosZoMtTMwhguKBQZJ+NtmXdIQKNNbjZcqA
         qcSn1LTjw6Tsbzy29VTWyzRSf8XtxxbMGln15t5FEsoSYhcyoTyDNxSDSl90HwicWjLH
         5T+6rm/bBE+U44+UMWxHGBKdcOzkhAo3Rimtkd6jyNvWTwIrl8zTroRoYHNEI4wUOvGG
         vIrkNV7bOrAlqcBXpGsjwO7/ZxZAbPkxhMlWYnqzaCgCfC1h6f50Jza+xEh9f0ZYRPKz
         WdB6QsRceGhCprO1qUzhIV8P09iEN7cIuYCl7GGHdB7R5/OF8NCkAYLEgDB2qyqC3b5l
         S+/A==
X-Forwarded-Encrypted: i=1; AL+hErFaOU8zNjo2UXc6oH8RqnYjc39Zj1TUeRY+B2Ij7nWZeTNeSvSF6ok9xRde7I8sfQqNVt45Yps=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KtG5KnJsHo2rliwtbeS7Es39o/oqtLNVi2+YEAo5WfvwvDrX/
	tECQ9qyx7dcn68XWGOIkXPn1Xt39g7iM0CXY9CDlrCaapCag32QEWnUx
X-Gm-Gg: AZFdTZdn8TKdU5P3NIyeNxJKKkNpdOHAAIV62Eypli4WWT2yO7mMHVrO+85LqSLE4k+
	CBqbIBr6R1AhJFIVCFZU3tKi+8a2/I6X71voFxxD2adTGqUDHZ/GD8MU/jzzlmIb4FenIfKlCzU
	fLS1SCQy1FDQQnAbxFbJ+/ltdqihK0jIlbzUxcEd8EEP5qFc0ZT1WCpz7GpuaVgHa6xnv/AHwy+
	eNV8TFO3hcQThH/sOa/CsZhgkJ3Lcicn9hoLOXlfThmqiIsPBOU3qIxDvaYmWK2VTKQQkJu3GYc
	qSkB82jFTu+9BXp6vVsb03+2/cWn9dYiW7dwT3bT/SYEOBBU59Z/DKTcsUp3mLR5ZAddarYgSu+
	/b5P2q41ycjLbUBqYk+hhWclFBBPODVjpyQCzNVqRiQ5KGQWSw5r3CqvAK2IqehKxpNB3Sm3s9T
	N+l+PX1rdnVOkiWN0qogIJ5Nrwof59y7EPU5ULEHtRNHPIYi/h3enrhVFm+s5byBT7yjJF63WQt
	b7meEtwl7q8dwQkIbdR3nMywES+6wWIqh1cE+m03ZtYQSEUL+yTVefbxa2+74HypxtZIQFVNttU
	w8OmFHwnVfxvDWNNADeQqRcs9Z/BX1tILoLfnj+EIssXk4+LoXW+3M1JTWpnfvcu6URPG+NW
X-Received: by 2002:a05:6a00:2196:b0:878:3538:8f77 with SMTP id d2e1a72fcca58-8c87c6701c8mr35881739b3a.37.1796115736048;
        Tue, 01 Dec 2026 01:02:16 -0800 (PST)
Received: from lenovo.localdomain (211-23-53-87.hinet-ip.hinet.net. [211.23.53.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873442863sm19690892b3a.43.2026.12.01.01.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:02:15 -0800 (PST)
From: Yu-Hsiang Tseng <asas1asas200@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Caden Chien <chih-wei.chien@amd.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Lin Cao <lincao12@amd.com>,
	Alan Liu <haoping.liu@amd.com>,
	Shahyan Soltani <shahyan.soltani@amd.com>,
	Lang Yu <lang.yu@amd.com>,
	Peyton Lee <peytolee@amd.com>,
	dri-devel@lists.freedesktop.org,
	Frank Min <Frank.Min@amd.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm/amdgpu/vpe: don't let the idle work gate VPE during suspend
Date: Tue,  1 Dec 2026 17:01:46 +0800
Message-ID: <20261201090146.24296-1-asas1asas200@gmail.com>
X-Mailer: git-send-email 2.56.0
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

amdgpu_device_ip_suspend_phase1() ungates the IP blocks so that their
suspend callbacks can access them in phase 2, but the VPE idle work is
only cancelled in vpe_hw_fini(). If the idle work runs in between, it
gates VPE through the SMU, and the queue reset in vpe_ring_stop() then
times out on the gated block:

  amdgpu 0000:04:00.0: Register(0) [regVPEC_QUEUE_RESET_REQ] failed to reach value 0x00000000 != 0x00000001n
  amdgpu 0000:04:00.0: VPE queue reset failed

The idle work runs VPE_IDLE_TIMEOUT (1 s) after the last VPE job, and
phase 1 goes on to suspend the displays after the ungate, so this is hit
when VPE was in use about a second before the suspend, for example for
VA-API color conversion. A kprobe trace of such an s2idle suspend on a
Ryzen AI 7 H 350 (VPE 6.1.0) with 7.2.15 shows the order (time in
seconds):

  907.649 amdgpu_device_ip_suspend_phase1()
            vpe_set_powergating_state(UNGATE): already ungated, no SMU msg
  907.783 vpe_idle_work_handler()
            vpe_set_powergating_state(GATE): PowerDownVpe
  908.150 amdgpu_device_ip_suspend_phase2() -> vpe_suspend()
            vpe_v_6_1_ring_stop() = -ETIMEDOUT
            vpe_set_powergating_state(GATE): already gated, no SMU msg

This is the failure that commit 3925683515e9 ("Revert "drm/amd: Skip
power ungate during suspend for VPE"") describes, reached through the
idle work instead.

On this machine, one suspend on 7.0.12 that logged the queue reset
failure did not reach the deepest state, and after resume the SMU no
longer responded ("SMU: No response", "Failed to power gate VPE!"), so
the system had to be power cycled.

Keep VPE powered up from phase 1 until vpe_hw_fini() has stopped the
ring:

- Cancel the idle work when VPE is ungated. In phase 1 this drops the
  pending work and waits for one that is already running; if that one
  gated VPE, it is powered up again right after.
- Do not gate VPE from the idle work while the device is suspending, in
  case a job finishes after phase 1 and queues the work again. The work
  is rescheduled rather than dropped because in_suspend is still set
  during resume, where the ring tests queue it.

The idle work only ever gates VPE, and vpe_ring_begin_use() already
cancels it before ungating, so the additional cancel cannot deadlock.

The race was found and analyzed with an AI coding assistant, which also
drafted the fix and this changelog.

Fixes: 5f82a0c90cca ("drm/amdgpu/vpe: enable vpe dpm")
Cc: stable@vger.kernel.org
Signed-off-by: Yu-Hsiang Tseng <asas1asas200@gmail.com>
---
Notes (not for the changelog):

Reproducer, on a Ryzen AI 7 H 350 laptop (Krackan, VPE 6.1.0, SMU 14.0.0,
PMFW 101.17.0, mesa 26.2.6): run a short VA-API job that radeonsi
offloads to VPE (NV12 -> BGRA), then suspend up to about 0.25 s after it
finishes, so that the idle work expires while the displays are suspended:

  ffmpeg -vaapi_device /dev/dri/renderD128 -re -f lavfi \
    -i testsrc2=size=1920x1080:rate=30 -t 2 \
    -vf 'format=nv12,hwupload,scale_vaapi=format=bgra' -f null -
  sleep 0.2; rtcwake -m no -s 12; systemctl suspend

The timing below is from kprobes on the VPE, SMU and suspend functions.
Phase 1 to vpe_suspend() takes 0.5-0.6 s on this machine.

Without the fix, on linux-zen 7.2.15, the idle work powered VPE down in
that window in all three cycles that were run with the job ending just
before the suspend, 0.13 s, 0.25 s and 0.34 s after phase 1. The first is
the trace in the changelog. The other two ran with the earlier attempt
described below, which does not change that part.

With the fix, on v7.4-rc5 with CONFIG_PROVE_LOCKING and
CONFIG_DEBUG_ATOMIC_SLEEP: 27 cycles without a queue reset failure, an
SMU error or a lockdep report. 15 used /sys/power/pm_test = devices and
12 s2idle with a 12 s RTC alarm, which all reached S0i3. Each set has one
idle cycle, one with the job still running and the rest with the job
ending 0-0.45 s before the suspend. In the 11 cycles where the idle work
was still pending at phase 1, it was cancelled there, VPE stayed powered
up, the ring stop returned 0 and vpe_hw_fini() sent the only
PowerDownVpe. With a longer delay the idle work had already gated VPE
before phase 1, and phase 1 powered it up again, as it does without the
fix. The same 27 cycles on linux-zen 7.2.15 with only amdgpu rebuilt gave
the same result, and that module has since been through two suspends in
normal use, of 17 minutes and 18 hours.

Two cases needed debug code on top of the patch to be hit:

- The idle work already running when phase 1 ungates VPE. With a sleep
  added to the idle work right before it gates, on v7.4-rc5 in 6 cycles
  with pm_test and 4 with s2idle, the cancel waited 0.34-0.58 s for the
  work, the work then sent PowerDownVpe, phase 1 sent PowerUpVpe 0.5-2.3
  ms later, and the ring stop 0.54-0.59 s after that returned 0.
  cancel_delayed_work_sync() tells lockdep about the wait only when it
  happens, so this build also acquired the lockdep map of the idle work
  on every ungate (in suspend, resume and job submission): no report.

- The in_suspend check, which needs a job that finishes after phase 1,
  for example one flushed by the pending "drm/amdgpu: drain queued
  scheduler jobs before suspend". With a hook that queued the idle work
  100 ms after the phase 1 ungate, on 7.2.15 in 5 cycles with pm_test and
  2 with s2idle, the work ran 0.10-0.14 s after phase 1, did not gate VPE
  and rescheduled itself, and the ring stop returned 0.

amdgpu_vpe.c builds without warnings with W=1 on v7.4-rc5 and is the same
in drm-amdgpu-next and drm-amdgpu-fixes as of 2026-12-01.

An earlier, unposted attempt left the idle work alone and powered VPE up
again in vpe_hw_fini() before the ring stop. The error went away, but the
third suspend with it hung the machine with nothing in the log. In the
two that worked, PowerUpVpe, the queue reset and PowerDownVpe were all
sent within 0.25 ms. I did not find out whether that is what hung it.

Not tested:
- v7.4 without the fix. The one time a v7.4-rc2 build was booted on this
  machine to run the reproducer (with the earlier attempt compiled in but
  switched off), it hung in the first cycle before anything was saved. I
  did not look into that.
- Other VPE versions, S3 and hibernation.
- GPU reset, vpe_ring_reset() and driver unload, which also ungate VPE
  and so run the new cancel.

On this machine the failure never showed up in about 360 suspends on
6.19.11 and appeared with 7.0, although the VPE code and the amdgpu
suspend sequence look the same in both. I did not look into what changed.

The same message shows up in
https://gitlab.freedesktop.org/drm/amd/-/issues/5556 (s2idle on Strix
Halo). I have not checked whether that is this race.

The AI coding assistant mentioned in the changelog is Claude Code (Claude
Opus 5.5 and Claude Fable 5.2). It also wrote the test scripts and drafted
these notes. I ran the tests.

 drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c
index f6adbc1906..235ceb62d5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c
@@ -362,6 +362,10 @@ static void vpe_idle_work_handler(struct work_struct *work)
 	if (fences)
 		goto reschedule;
 
+	/* Suspend needs VPE to stay ungated until vpe_hw_fini() */
+	if (adev->in_suspend)
+		goto reschedule;
+
 	if (vpe_need_dpm0_at_power_down(adev) && vpe_get_dpm_level(adev) != 0)
 		goto reschedule;
 
@@ -710,6 +714,7 @@ static int vpe_set_powergating_state(struct amdgpu_ip_block *ip_block,
 		amdgpu_dpm_enable_vpe(adev, false);
 		vpe->context_started = false;
 	} else {
+		cancel_delayed_work_sync(&adev->vpe.idle_work);
 		amdgpu_dpm_enable_vpe(adev, true);
 	}
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.0

