Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872347;
	b=HiDVEMe602pY242hOZvoOO0CyZfOPnf/GQkBpCVju6pSbJtXmc5w01RwZxsRPtvxZmxW
	 XbjiVnxV9yXvC68oUtKUobrxb7LURK5VZXM5wmeU011Ozew1RhovFISuibaQgLcJTaGQI
	 ngkN0LA387PM59dFNp5lnCiuPxf49Loy7i3UzR+HXinrsMgTqkZqOWDzgo8xnykMrzu3t
	 kTeCjPQEWe4403s+vIUtojpPG9CjqdCP55aU1Ypky792CAPN60FfOYwC45C8VJJWqlOhi
	 t4/kpfdWR+RvvPQJ9KoiEPp0CcRvs9eu3Rv4EGfCcIYztE70zxbqM9ZR1fz16yrzQ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=Z1zKEBL/WzX/gPKS1s0R2V6MTXLKY5PlhWzqAzwHdbo=;
	b=3rnpx3rhTjGcykpWc+E2MfHsnSFwBXJEiCoIekrAOtyNmhXJg8o20S3E2TSwgMDFGAN4
	 3KaN9GDqJDIcAzUAxvX/7mw+RKv+dPFY+gPdvkkPnbVv6cynaTjXN7PJNoawoXW+o0fPC
	 dsNJgzXOimMd9pP8KPmeqRn4//zT1bkfE+vcIPQgp3hVFcqZQy3VyzfurNkZAvgVwsZse
	 kHNU/M0esjxWJyaosmuydsBL9ZEPnYhHhdaAgZzNOILIvJJ5pCCssuKoDkzmQs2x+9/Gq
	 5y/PRBNuNOvnLkay4N1v5hDiUWCj7US/xZ29EorsGZlJg/CCp8AGwnHjgOl5CDk5CEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b="Ub0rVy/9";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6895606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6895606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=Ub0rVy/9
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38abd922fc3so1913166eec.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797872346; x=1798477146; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z1zKEBL/WzX/gPKS1s0R2V6MTXLKY5PlhWzqAzwHdbo=;
        b=Ub0rVy/9IaZ5t/lXgTnknjRNQElAKEgXO0+aKpagi1/ncD1w0NpkLbdsFqy2+UCbFX
         roZ1eV0/C8Mvb+QSpMkoYcINxl+D0REDfsWMBNOO3HwW5FOk080lwfu5jwID7eTF9WMO
         nCtEvQdpslhik3VPnwxhYiTQY+mHn29sr2HjCdLdO28opOx/+R3YFTi9RDfYxAPzqeZ+
         pUTPt4V3qcsuMAZ3oMAG9V8BeGPYec34rCMek3ZKFjs6Bs/fxYVsSilUm4OcqvxSHeF/
         IEPqP8qyVClILfpduRgscTdjLxnbo5x05heZX5SUs7W21lAl3SVHVI3WE5kDfcHFiizz
         1npg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872346; x=1798477146;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1zKEBL/WzX/gPKS1s0R2V6MTXLKY5PlhWzqAzwHdbo=;
        b=wUuvTusdNrlRgE8PbfyCNP0eFqMGWbcpwSKNoXdh3PJ3rwRzop3WHqVVISyrr6wp8W
         qCgwFZ4z1kiXHQfZnO/6H3/rJ3Gk8nLXDhs4oy9Ze4OduxMjOI5WaE6RCctCkIxdBYtv
         diq3W5bzXou2G0NPGmvgK7cc/MaygwQLyTl9N12y7g7xjmq6nHy3076EdzclSDKCFNjW
         U0WDxU1p5bsYPbGDBE1EPINrLG9BFn8SLLPZg14ppyyAPMap+gv2YtG0qbi3kpE84q9H
         M2WbhCTylDomd8paPMm0q085a2smw2OBPB94/iNVfZWr3yeiju3jV3/KKNOOYqXRAlgZ
         VesQ==
X-Gm-Message-State: AB4q+uFsyV+5egyH5Jvr0i/QqB5QusS+oxlSoK6cSc+7P3xpgs6QCZOL
	gKBZ+uo9r6ouoAM96kQ5FIRu+nAA/O1g21pHLOj3YHJYC5dSgIWFMMT+rZnIqR9c5TU=
X-Gm-Gg: AZFdTZeE7gE1jTmbsH3T7qVk+9SUPChDB05lrT0KeigHL9OLTDYNsBZdc+IskJXyNJz
	IdqwkmLv0RQ/wjYaYjs3XGeh5nUpJI3/ZUJpQAgEqanVYTW3L1TGx2pKJHLjIPR0kq5aA+V2g1a
	IwMXO21XROJyUzGggeZtjKF+YibBfR+VDaXM9EhF2i/DFIAQVU1axnCZPQ2Aoip/w8SwJ0SLJXg
	r3PEO6H+2tMC7QKpOef0GLMh0IopxCRJT5+ohlkB38uDA1ySDeAku44FQlD3Ort0wp0q5kWPZEu
	dVIRqS+07S0r50LXRPuoA6P5JrlB6sA4Twj/Fx0rnfvIQbjDBAsyehqpvHZT3WRdKGIIYyZhdow
	pe8dwYK4tEEYFXdH8WHJNoV0i5knOnA6ggaFMcgFXWmZR/DPvI03AgYPjDupt3m1HoOJyx6GZhL
	dIgw039hn8Ejx3IAsGOe1I7FCeyuO8QpSCCP5XCr8C0iru+26SIqAXDm0yHVXZMiw8+Bft4MKoA
	LdFue5NyiXjfC4wd0p1vlNPiKtkJypscYFCutVNmOoXzqcTMtrmVW44FWBqE6zl1rv4D1VFUFAF
	CTVI2l6czm/Zf5bAsGeG20ZR3Wtap/I0z+G9S+G02mU=
X-Received: by 2002:a05:7300:72c3:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a99c8bdbfmr10463634eec.0.1797872345572;
        Mon, 21 Dec 2026 08:59:05 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm27889979eec.6.2026.12.21.08.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:59:05 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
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
Subject: 
 =?utf-8?b?W1JFR1JFU1NJT05dIHN0YWJsZS1yYy9saW51eC02LjYueTogKGJ1aWxkKWltcGxp?=
 =?utf-8?b?Y2l0IGRlY2xhcmF0aW9uIG9mIGZ1bmN0aW9uIOKAmGlzX3NpZ25lZF9pbW0xNA==?=
 =?utf-8?b?4oCZOyBkaWQgeW91IG1lYW4g4oCYaS4uLg==?=
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Mon, 21 Dec 2026 16:59:05 -0000
Message-ID: <179787234430.587261.15330350814110350230@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.6.y:

---
implicit declaration of function ‘is_signed_imm14’; did you mean ‘is_signed_imm12’? [-Wimplicit-function-declaration] in arch/loongarch/net/bpf_jit.o (arch/loongarch/net/bpf_jit.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:915:36: error: implicit declaration of function ‘is_signed_imm14’; did you mean ‘is_signed_imm12’? [-Wimplicit-function-declaration]
  915 |                         } else if (is_signed_imm14(off)) {
      |                                    ^~~~~~~~~~~~~~~
      |                                    is_signed_imm12

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:e004fd0f4cdc91cb05e47c4d1c35dc558a4e8a17
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  a6d57f8f6c3992ee0ae71658f9a5e2311bd40410

# Builds where the incident occurred:

## defconfig on (loongarch):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b29376cc296ef0aaa8855f3

## defconfig on (loongarch):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b293771c296ef0aaa8855f6

#kernelci issue maestro:e004fd0f4cdc91cb05e47c4d1c35dc558a4e8a17

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
