Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044152;
	b=KhJTOpqGxNAjFdnrotFOspm+WRCbdm5cdP+jtSAtVE8JY24+mt5ueDgfgdnGM3I6uKEB
	 Aiv/WRSn2Bw0BopPAAR2w84q3jVjEbl9uIwxtB6NxYHwtb/YBIa/ajvrG/lZfQklyZMUI
	 xuZVJVtV8d7GrxkuXe/zGE1t09szFTlel9Se2YLOYvqspGrl3oG+wvXq+2Gqjvk81Q19C
	 +0Z5CeuMsnu8CJQku547eMU9mDXAqjlB1xrub/mAbQQEPJK9ns8ZO+sR6hDQmepT4vuaO
	 CS4RrWPBImvM+dimtwE9ZUi7qEdZPUja3++i+8PIgL1DSEsRugqMz9Uxs5rsIodbqAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044152;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=M/5LUS63JZCBqBICN+LOh/xYTLz/6LdFYrwhRqhMkv4=;
	b=ZvlJtsvss8NDG46bdXp2vT8ENzXkgB13S4n3hbnXTl+uiVOMNZTpRnwhG1SBG8eHO/ww
	 Cu6OWy2NZXKzuorJcPVYPXx5iAg1npsZ2X3A7Ao7n1Opx5deDXTZd3Eoh5qRoqkSTYnFn
	 VzNohpeUzpq4gYN6C2ljfcySfdwDttTazBkI5oFsCoAQEG8beGu3lyz6FaZ2Ws0x2cw0E
	 z+4qJOX7I4RJruY9ctYcdVTgMVjPjwGjayx74mGlZVpL6iooKkEnh4dJmwHWq/FIi4aqN
	 d0cmOe0PRs0sI3d4aRxurM8w4lnx7Uln2EQ40jcNc8TBMZQKKByiBTGDtfwfPaG0cFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTDmm1Zr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED0E606A31A;
	Wed, 23 Dec 2026 16:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTDmm1Zr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F2EB1F000D9;
	Wed, 23 Dec 2026 16:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044152;
	bh=M/5LUS63JZCBqBICN+LOh/xYTLz/6LdFYrwhRqhMkv4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XTDmm1ZrIscPnbO3p12Ft81q+XafmZbGrgKvsIkERyrsRON6eHUBoLjn8AM+iNlZc
	 leZjkU9gyqSM1tNC32xR3ltzuLalUuJ72vEFrjf2/BX934hCnXTu/EI/nbAN0SAo5D
	 75cfThvmZ6kDuOUCpm3bui+n66PDJtNnWBnFRSdLozL3OQcVEZlvH7rsTRa/jdgd9F
	 rPe/qBb415vUjr84VjSCZ4/f1Oa9EHrN00noRmsmym04wjcrXMuWhxhgX3yMlQ2V+6
	 XPYxAxURNiuHdasFYuJZzA/AlEDXmQr2QTTA4DjbSbnzfLlJHA0J5hfCmWFpbHx2Sa
	 6/37hOANsrpRg==
Subject: Re: [PATCH net v3] net: atlantic: drop redundant PCI state restore in
 atl_resume_common
From: netdev-bot+sashiko@kernel.org
To: joshua.s.warren@gmail.com
Cc: sukhdeeps@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Date: Wed, 23 Dec 2026 16:42:30 +0000
Message-ID: <179804415099.179043.7963477263996002883@kernel.org>
In-Reply-To: <20261219-b4-atlantic-net-v3-v3-1-554ff351e8e4@gmail.com>
References: <20261219-b4-atlantic-net-v3-v3-1-554ff351e8e4@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The Fixes tag names the wrong commit, and the message leaves
  out the PCI core change that made this bug reachable.
- [Low] The commit message describes the failure mechanism wrongly for
  the current tree.

--

net: atlantic: drop redundant PCI state restore in atl_resume_common

This patch removes the pci_set_power_state(pdev, PCI_D0) and
pci_restore_state(pdev) calls from atl_resume_common(). The PCI PM core
then handles restoring power state and config space. It fixes a resume
failure seen when system suspend aborts before the noirq phase, where the
driver's restore left PCI_COMMAND with memory decoding disabled.

> If system suspend aborts after dpm_suspend_start() and before
> dpm_suspend_noirq() (for example on an early wakeup event, another device
> failing suspend, or pm_test=devices), pci_pm_suspend_noirq() never runs
> and pci_save_state() has never populated pdev->saved_config_space. Because
> pci_restore_state() does not check dev->state_saved, atl_resume_common()
> overwrites PCI_COMMAND (clearing PCI_COMMAND_MEMORY and
> PCI_COMMAND_MASTER) and the BARs with zeroes before pci_restore_msi_state()
> sets DisINTx+, leaving PCI_COMMAND at 0x0400.

[Severity: Low]
Does this describe the mechanism correctly for the current tree?

pci_bus_add_device() saves config space before the driver probes:

drivers/pci/bus.c:pci_bus_add_device() {
    ...
	/* Save config space for error recoverability */
	pci_save_state(dev);
    ...
}

That means saved_config_space is filled at enumeration time, before
aq_pci_probe() enables the device. On the aborted-suspend path,
pci_restore_state() writes that probe-time snapshot back. PCI_COMMAND
then reverts to its value from before pci_enable_device() and
pci_set_master(), which fits the reported 0x0400.

The BARs don't look like they get zeroed. pci_restore_config_space()
restores them with force set to false:

	pci_restore_config_space_range(pdev, 4, 9, false);
	pci_restore_config_space_range(pdev, 0, 3, false);

That only writes a dword when it differs from the live value, and the
BARs saved at enumeration normally match the live ones.

Also, if an earlier suspend cycle did reach pci_pm_suspend_noirq(), the
snapshot comes from that cycle instead. So the outcome depends on suspend
history.

Could the message describe a stale probe-time snapshot being restored,
instead of state that was "never populated" and BARs written "with
zeroes"?

> Fixes: 8aaa112a57c1 ("net: atlantic: refactoring pm logic")

[Severity: Medium]
Is 8aaa112a57c1 the right commit for this tag?

The pci_set_power_state() and pci_restore_state() calls were added by
8aaa112a57c1. They appear to have been harmless until commit a2f1e22390ac
("PCI/ERR: Ensure error recoverability at all times"). That commit
reverted c82f63e411f1 and removed this early exit from
pci_restore_state():

	if (!dev->state_saved)
		return;

The same commit also added the pci_save_state() call in
pci_bus_add_device().

Before a2f1e22390ac, the aborted-suspend path looked like this:

pci_pm_suspend()
    pci_dev->state_saved = false;
    aq_suspend_common()          /* no pci_save_state() */
<suspend aborts before suspend_noirq>
pci_pm_resume()
    if (pci_dev->state_saved)    /* false, core restore skipped */
    atl_resume_common()
        pci_restore_state()      /* returned early, state_saved false */

On a normal resume, pci_pm_resume_noirq() had already restored the state
and cleared state_saved, so the driver's call did nothing there either.

The commit message says "pci_restore_state() does not check
dev->state_saved" as if that had always been true. It has only been true
since a2f1e22390ac, and the message doesn't mention that commit.

With Fixes: 8aaa112a57c1, this would go to every stable branch since
v5.5, including ones where the removed calls had no effect on this path.
Should the tag point at a2f1e22390ac, or should the message at least
mention it?

Other drivers that call pci_restore_state() from a dev_pm_ops resume
callback without their own pci_save_state() in suspend look exposed in
the same way. Would it make sense to copy linux-pci so they can judge
whether the PCI core side needs a change too?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-b4-atlantic-net-v3-v3-1-554ff351e8e4%40gmail.com
