Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491603;
	b=rk4xWx69NufL8MvR56TiZJZKKYoHCIh4mEWwfUBlfGytX4xDu1ETssITuzQaDKXgRAf4
	 sKsxApH8F0+PBrUH67ffrlTInIYE8bTl8uRdly8YpRcd1kd69Lf9kcnhPeQxRXRJS+16s
	 OZapTLpXQWXoSkkJeerroithiI/eBQaUNKxD2EzdFzi/JjZSHsoxme5xxveG2Hxw3Ckf3
	 H22SVdf/pb2snuCK/7BVG7pYaQmWU3Jp77tB4LvIsKQQrgoGrgin+kn46wWeqws0F2C6A
	 1wcIvhn+kE0Y1BHXabx+U5+mEJ8/FKDzTGkraESeFgk5qKmbXOD1gqo6G5gaPadc3ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OTEusX3QKLfCzHVg3fGrOxf7Ap5vAuxA/SFHe0T6zWk=;
	b=mbejng24TLOhx/EczuQL7LPGg2P3Tp+NgKDwFoXFZSdcYYYyueTM3iCGBCYm3q8bC/BF
	 vBIM+NEAU7orN/mAgwgqNUDDnX2+tD8wuLrTtRN6VOCtkjKwrYmumDGItSL1IHUQwmWUR
	 RXrt26OfzoPdTqChyZuyyLtO0skUq8vCrSTqbZJnbzT6eAEoYAp0al25gNgpp0RdOYSAW
	 AMA1cLa2vlLs3/x0GQb17uqhdASwWrmTmAR5201RHWi9gYSynt/WcTQOSgaqWGuckbx/F
	 r8GA/77E0ncgI6DrfvRZucUEIGwMyeYYBXTR9ROj0INetqVMIYzVLnAck+3Mo9a+GwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQqy7Zgh;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8DC606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 21:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8DC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQqy7Zgh
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f2ca837d99so789043b3a.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491602; x=1799096402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTEusX3QKLfCzHVg3fGrOxf7Ap5vAuxA/SFHe0T6zWk=;
        b=iQqy7ZghuFCDI7s0f5VlEkQVllCcEOMqfDmiGN6Jog4sq7NDk1ZEYoqEDIoTS3TqcK
         E8pAbjf+AZja0jV7CyIBBr5k+zST7yxtQ4S/iTzcF08tbr9HaYxC/WVhHjlTr5roxnAf
         jli/qzqgTPeZrCIprQN6vGxL1nEFlVCf6yZF3znjVQ5zKKPwxPUyBIZuss6cl24Bohpz
         VEx5edC7d6aiOtDiJonhqxpKG1pJ8rSLUDblOUgGxVLQuXwSy/xtHyFdv1n/Z5/p6CCM
         aR2oiSCqlhSzfIMAWVIUSIBYrrMn6Ub0DlWMhYbsz+/LvGfHP9bnl31G82uce4NDxGHA
         M3wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491602; x=1799096402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OTEusX3QKLfCzHVg3fGrOxf7Ap5vAuxA/SFHe0T6zWk=;
        b=Q+WLz4gNEIjSnX61qWWGQQKDwOxfhCVu627lGHB1w+6gWUf7ev9mmREqDOzdW7pPp6
         lz1Lte88w3uKuLCWYQFpsq2L1xQ9vPC9PP7uQk6ozMW0jjFKBSW1zZyJWAan09IKJUnh
         BGmWFETBNi04r2Qj8YkNdamT1gpy23A6obCgb6Ls2N6vuRl70ZaO0GGy8UZE9w1pGgs8
         /PAszbBsdKbTUDqPcFBO+PIvbS87lzmwuDGtnv7HgRFdNG6jPEqudxSUTjSmOkizCi8S
         WwnCYUZJiNdoeY6uI9BYMQVWFNKx6K72C78Fk+ADrlFF9+K3SNGe/2VqeUf0F+oFZf6q
         +XfQ==
X-Forwarded-Encrypted: i=1; AL+hErEqcjUHTInmPWqm7T+eQmWKWINH3DFq31oIWW1CDeYcYIVWOlBrJDPJTqI4D7cvYbk6lkk/Xn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjOa4fDZ51LIP4uo6uVu1OZ7MfLTmqNhucNt6PWVVDgrhDOe0c
	KtGD6bB18hdn+HFsxh4mXpQsecIMvptgiLaJbjn/2EhyHDoAeHVKjWqh
X-Gm-Gg: AZFdTZfx5Z27JM70qFBrHFEEvIiDFRn+5XRlIVWEP1ILo0gw/i0qv/flzjTZaMegyVG
	0lSrBH+0Qx4TlGJLYLU7QrhXYwn9OwsAnz+1VoqK5yTDxGXad/hpHuE2i4v/ZBoGdr7j11do5s5
	J+sakHjCWHZYPmFaiabKQ+SnQ7LZlKRaKUIGGqBDHo9zq4ztBGnimy17FC/HDBx3fx/S6dz/56/
	l4IbmTly9Q7eQE6b5QJeL7A2JySAO8St2WmD25mzpOscthGlXUPNtHudzJqpnj0rDliR44NhUpx
	JbJpxq8RyKsMMAAkDxYg2PkmLKXr+ICukdRk8M+Oklwa/geoLNs4iuJ0CmdDiFbaofOlrLKgaAY
	4Xc1OdjJPyGzgtx7A3RfbKsDEm8CnIGUBBcelhCc0uxC2tDxOD4H6PPn2uLYvr4dSRztw+im3v2
	7lOXOhWKN/tVl7GyxAtriF4/y7XVrFmLM8TZh0RQ2WD1gLe8tiA2TJuVqIoQhCHgYbCagAfSrGg
	x1rsEhdg7RyI8xhkEDf35su6DLw9nxFbaEOj1SIvfXmGMsGa6JyKuvHreq4yvLHgctZcMhUbv82
	ZBYFPuD/yPb2cbLt7zLyCFA9XzfMpcXzAeVxpmIlDDt/O9rJ5xlQ4CM=
X-Received: by 2002:a05:6a00:600b:b0:8c9:4ad:abec with SMTP id d2e1a72fcca58-8f274d79adamr17577031b3a.29.1798491602108;
        Mon, 28 Dec 2026 13:00:02 -0800 (PST)
Received: from fedora ([2409:40e3:4e:ea22:8249:a55f:bfb0:d4cf])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm21346986b3a.35.2026.12.28.12.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:00:01 -0800 (PST)
From: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
To: Mario Limonciello <mario.limonciello@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Perry Yuan <perry.yuan@amd.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] cpufreq/amd-pstate: Ignore MIN_PERF at or above the highest performance
Date: Tue, 29 Dec 2026 02:29:05 +0530
Message-ID: <20261228205905.23305-3-farrukh13hasan31@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228205905.23305-1-farrukh13hasan31@gmail.com>
References: <20261203130758.38506-1-farrukh13hasan31@gmail.com>
 <20261228205905.23305-1-farrukh13hasan31@gmail.com>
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

Since commit 0e850278016e ("cpufreq/amd-pstate: Remove the defensive
check for bios_min_perf"), msr_init_perf() reads MIN_PERF from
MSR_AMD_CPPC_REQ without a condition and stores it as bios_min_perf.

On an ASUS TUF Gaming A17 FA706IC (BIOS FA706IC.302, Ryzen 7 4800H)
the firmware leaves MSR_AMD_CPPC_REQ at 0xffff on a cold boot, so
MIN_PERF is equal to the highest performance.  amd-pstate accepts this
value as a BIOS request for a minimum performance and sets policy->min
to the highest frequency on all CPUs:

  amd_pstate: Found Requested CPU Min Frequency of 4300902KHz on CPU0
  scaling_min_freq: 4300902
  scaling_max_freq: 4300902

The CPU then stays at its highest frequency, also when it is idle.
This BIOS has no "Requested CPU Min frequency" option, thus the value
is not a request from the user.

A MIN_PERF value at or above the highest performance is not a valid
minimum.  Ignore it.  A MIN_PERF value below the highest performance
continues to set bios_min_perf, as before, including a value that the
previous kernel left in the MSR on kexec.

Fixes: 0e850278016e ("cpufreq/amd-pstate: Remove the defensive check for bios_min_perf")
Signed-off-by: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20261203130758.38506-1-farrukh13hasan31@gmail.com

---
Changes in v2:
- Reject MIN_PERF >= highest_perf in msr_init_perf() instead of
  ignoring a populated CPPC_REQ.  v1 broke kexec because
  amd_pstate_suspend() leaves MAX_PERF and DES_PERF non-zero.
- Link to v1: https://lore.kernel.org/r/20261203130758.38506-1-farrukh13hasan31@gmail.com
---
 drivers/cpufreq/amd-pstate.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index d2d7c11..71362c5 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -508,7 +508,7 @@ static inline int amd_pstate_cppc_enable(struct cpufreq_policy *policy)
 static int msr_init_perf(struct amd_cpudata *cpudata)
 {
 	union perf_cached perf = READ_ONCE(cpudata->perf);
-	u64 cap1, numerator, cppc_req;
+	u64 cap1, numerator, cppc_req, min_perf;
 
 	int ret = rdmsrq_safe_on_cpu(cpudata->cpu, MSR_AMD_CPPC_CAP1,
 				     &cap1);
@@ -533,7 +533,8 @@ static int msr_init_perf(struct amd_cpudata *cpudata)
 	perf.nominal_perf = FIELD_GET(AMD_CPPC_NOMINAL_PERF_MASK, cap1);
 	perf.lowest_nonlinear_perf = FIELD_GET(AMD_CPPC_LOWNONLIN_PERF_MASK, cap1);
 	perf.lowest_perf = FIELD_GET(AMD_CPPC_LOWEST_PERF_MASK, cap1);
-	perf.bios_min_perf = FIELD_GET(AMD_CPPC_MIN_PERF_MASK, cppc_req);
+	min_perf = FIELD_GET(AMD_CPPC_MIN_PERF_MASK, cppc_req);
+	perf.bios_min_perf = min_perf < perf.highest_perf ? min_perf : 0;
 	WRITE_ONCE(cpudata->perf, perf);
 	WRITE_ONCE(cpudata->prefcore_ranking, FIELD_GET(AMD_CPPC_HIGHEST_PERF_MASK, cap1));
 	WRITE_ONCE(cpudata->floor_perf_cnt, FIELD_GET(AMD_CPPC_FLOOR_PERF_CNT_MASK, cap1));
-- 
2.98.0

