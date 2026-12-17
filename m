Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471975;
	b=mK7m/xfWNoWPvezVTuHj2vStXGx6x7ocwjJmQkmqsJ8AScCxdrvN1yWaQVdJyEO9iWyf
	 t2zWgCVNlA46gYDtPnXWaC0Zyu4vjfy4lW4QdS4ir7MtqhhDViNRgBs3Rsc9/Jlf1LAiL
	 aLsaAEoZYgIE/9vM7M+aiwrk0c1vmNJzadd0nQGBrV17bKY8kqJseF/6ndrgRGDokkLmd
	 +KOsFG9dof6T+OPR7bdMSjr6tKzIvBndPp0Vqru+RBei8GMkqL02ywvRd9UJ3h2t6mEwr
	 Py/yFxg5avRX6OFuR/Ey3GxTZfXjib+B/wBiGZDoFysfA2Hn7w24djPzU02wMm0xMvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MRcB8w8AqFvMEskf3ow28kKDVP7U7v+OHEc3AOoN3aE=;
	b=nMuOtR49OlfcC+BU1w1YfmAYDUQN+jFKCv8+riukpEoHW/uS46pkENp7olQLs1EDt2DZ
	 wWsyBLd27dRDkNHLJ/ycUZLuMWFx855AoA0vOsd/zzkeq2eckBUHs+D1pNmIdIp+OnsZh
	 aapY8ALl/1qlgND/gd4ezrKNWcbssxXHc6XO1G9hYTZy2lsZV8R6qoaaDXPsKKtJBFm5v
	 ogpciYL35wDZ9sM6V21pH2NXnMaXH4Eu2v6PSBRtDMgFdSZhRbI6vSVzzTjpZ1cb8B6UW
	 Vb5zqSYUJena51YGSGPBQhYk6NlwYyRVSDqJROd5qUtjIZaOnsRVksdwPaTrp0TdGRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HJAifh8Y;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B22606A336
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B22606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HJAifh8Y
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so63575085a.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797471974; x=1798076774; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MRcB8w8AqFvMEskf3ow28kKDVP7U7v+OHEc3AOoN3aE=;
        b=HJAifh8YD3WMIMJl2uhh5qnOQUnhzHRF5WVUKhR0QuzyssXp4mcnrZLBMgKEPmFiMF
         G9mo5puNSRYIzVgh5lCd0rp6mtSOWBLs0Vcx4dcvJijZg4t3pfODLy4Xi9xtFKYUo3rP
         GDpO8t9mqfnS+5PweBB0f38F9fpIqLtQAw8vUqiEjbwctzZRB5g9DqUX78fd75EMeoGk
         qvnzHnHGRYoBYmjnwcE0qbVoZbz6wbD0p7F0vdBVYn8V5oWdL+WblF50m7Srt75pRMB/
         UZ92AwAWJg6qqMk8W5wpVa/D6AgWeKeyOD6RwiMufjp8oguD1Gd26/tymvIZ+it02Ej1
         vAnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471974; x=1798076774;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MRcB8w8AqFvMEskf3ow28kKDVP7U7v+OHEc3AOoN3aE=;
        b=cp9EnyTfOzcXlD9TREyvLZ86cBZTGo65vUZBmLyeOp3LdSID5RjglixZwYtycPjQB2
         oeDgk2ygyn84Qaoh1M8dQx54Cpd3Ur3Io/1pZBtwtbkPk2mT+cqFK3BFMY5nqr92/6k5
         xdL+xhXXMS6etgse7I2Bu/dFmnuqOV7DKkestyT3Y6QvltMW34RcKndutcok7qSpc3Lv
         M8yo315g5V/FMDv4OMU+ApGBjIje6PZrp0mpIlRXIk/amLZBkAnab05Ln1vXCmKMH6V9
         +b2cjLESVAhsK05ZmZ9anql6WhyXG/Z3TndP3ZD3rXyBwgKCb5lGvOzfrRtLxaoGcmMa
         PH8Q==
X-Forwarded-Encrypted: i=1; AL+hErEIZ+j/viYQg4wuosAiYpKSfc6poCAIfBwMpbde2pE9QLMoTmxBvzkNT5JbM4/tEcZXqptZxCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2vwfUeoaD+WgiJ53jducUc7bJs2w1Kxo+dUuDr02bTsD3B5bQ
	yHmjM+NNEOxkGR9dmoFSF5dYdYmmATJS0VhnobwBgh7CFe9XGoHZM2JA6WLbTVHp9dkOM1VX19d
	YexQXx73Wng==
X-Received: from qkjw25.prod.google.com ([2002:a05:620a:1499:b0:94d:e799:a060])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:6d5b:b0:94c:9791:fdf6
 with SMTP id af79cd13be357-94f0e979194mr37725285a.12.1797471973555; Wed, 16
 Dec 2026 17:46:13 -0800 (PST)
Date: Wed, 16 Dec 2026 20:46:12 -0500
In-Reply-To: <CADjP6_DcFfzn3MvzurrSkXAoA=ybCQeGkV-_7JqCYXHj1fPjrQ@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CADjP6_DcFfzn3MvzurrSkXAoA=ybCQeGkV-_7JqCYXHj1fPjrQ@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217014613.634672-1-willemb@google.com>
Subject: Re: [PATCH net] net: atlantic: drop redundant PCI state restore in atl_resume_common
From: Willem de Bruijn <willemb@google.com>
To: Joshua Warren <joshua.s.warren@gmail.com>
Cc: sukhdeeps@marvell.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 12:45:50 -0500, Joshua Warren wrote:
> aq_pm_ops uses generic dev_pm_ops callbacks and relies on the PCI PM core
> to save and restore PCI configuration space and power state across sleep.
> aq_suspend_common() never calls pci_save_state(), yet atl_resume_common()
> unconditionally calls pci_set_power_state(pdev, PCI_D0) and
> pci_restore_state(pdev).
>
> If system suspend aborts after dpm_suspend_start() and before
> dpm_suspend_noirq() (for example on an early wakeup event, another device
> failing suspend, or pm_test=devices), pci_pm_suspend_noirq() never runs
> and pci_save_state() has never populated pdev->saved_config_space. Because
> pci_restore_state() does not check dev->state_saved, atl_resume_common()
> overwrites PCI_COMMAND (clearing PCI_COMMAND_MEMORY and
> PCI_COMMAND_MASTER) and the BARs with zeroes before pci_restore_msi_state()
> sets DisINTx+, leaving PCI_COMMAND at 0x0400.
>
> The immediately following aq_nic_init() -> hw_atl2_utils_soft_reset() then
> writes HW_ATL2_MCP_HOST_REQ_INT_CLR_ADR (BAR0 + 0x0f08) to a
> memory-disabled endpoint, triggering an AER Unsupported Request, 0xffffffff
> MMIO reads, "atlantic: Boot code hanged", a WARN in aq_a2_fw_deinit(), and
> a -ETIMEDOUT (-110) resume failure that leaves the NIC unusable until
> driver reload and PCI reset.
>
> On normal resume, thaw, and restore, the PCI PM core already restores D0
> and saved config space in pci_pm_resume_noirq(), pci_pm_thaw_noirq(), and
> pci_pm_restore_noirq() (and guards the error path in pci_pm_resume() and
> pci_pm_restore() with pci_dev->state_saved). Drop the redundant calls from
> atl_resume_common().
>
> Fixes: 8aaa112a57c1 ("net: atlantic: refactoring pm logic")
> Signed-off-by: Joshua Warren <joshua.s.warren@gmail.com>

This patch does not apply cleanly to the current net tree. As a result,
the NIPA checks could not run. Please rebase onto the latest net and
resend as v2.

-- 
pw-bot: cr
