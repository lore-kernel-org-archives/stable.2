Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613238;
	b=omXSS/e2vMXNfMDbTKR/YngU+m1tnMIn3ZV+23bi2Gg5T4Smk/vy0VbBsABbOIlzyT8g
	 Or/z+uvdOXvfcu8k9v2tzpHaq7JzC88oB5zpaV4gqHF7e+X5+C1PckrmaqjPgsSx4kbUD
	 qdjMuxbhvyWVI2XdD/Tu+upiWY6HgKl8B0MkUVZV9OrWrGWBjHvXN8yu4HsII0ZEII0G9
	 mMm5+rIgKOKCBgEN0lma3g9J9dxqGGKis3KDA9J2UvgIKvYW/YdJIsY8q0R7WPdhphbHU
	 vRcoMlOjHGVbCG6VecSTjdobzO57njouxZCZVcXcBAn4ATCTgwB1fbk8A2hiXKTxMBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cvOUrzggAj8hHsfEf5xy2ISK7UQmc6G05R5FlI6vNjg=;
	b=nElfLrgcqlRoQ8tyaHSaueoaMtaxHHn0BTLx09nzWSOw9xF9msxV3Uuu2oYrci/Q//rW
	 v/0xum2+TjeAY3H8XfNt9QVBnJgqoKZoaRYBKwizEnxhMJrnS2DfphJXvvXtODA5B6RLR
	 slrufko/6cVu5jnE7McIEbk+Ydjt4FSDgeLFl6CB0c5Wtn+iuIcYf9XGSnR++nLAz2FI2
	 lf1P04J8nWqtFLJj2G+bpfkz+Awnywpz6dpQsyMUStgo3zpFfJLLJpon9dZ/yWAYhroeq
	 XFNfhsB8pkGcE5QYVSDi1gFNRNEMhk3KnCRonukkiPTmTcX/rVkGkUJuQ+62TpPu1eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="L/6FVZBi";
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF48606A69D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 17:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF48606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L/6FVZBi
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f540ba08b3so19411625ad.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797613237; x=1798218037; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvOUrzggAj8hHsfEf5xy2ISK7UQmc6G05R5FlI6vNjg=;
        b=L/6FVZBisbe68MGfBaJ1HKWB5ZYE299EqI9pM9DQHr/nYG6NqIcXXalkOi20B1fiRx
         wq3idRzRt4A7zCf+GDUGUR3FkkCit99VLLCRxYhy54RcWLKsK3ND3ISqZimwG0SbO+V6
         mZX+u1bmPR1lL8cFZeg5LDNAtwDMgZ+2zdGVoNNqgyAg8aiiU8feuKCokUnJz11eI+hk
         24fH9HIKNy7WX+1OFjt34VHsrkEPKB+vtGZcTjc5i/L09OWlK/ZDkbKuiIWuqGBXb25l
         JuZ7Db66QZzSaQESNceIt28wKah4BwyIXSyxUhwtpK9qS6so//uCbz8IpuyWDkvh6Jet
         NUGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613237; x=1798218037;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvOUrzggAj8hHsfEf5xy2ISK7UQmc6G05R5FlI6vNjg=;
        b=K+ta77NvZZnf3AaaQaOJTM2bu9IopRbsW0sqnHlA66l9t3pA0tRvqGRtV7UWoVIGVW
         dzWxS78qNIap/6hTIFgy5KDOwk6H6UvUiGAYpTTmUaILrTYpz8aCNCcV9+ELWyeyKe4z
         3T4BFU4XPzVdIi1VC5eKikgFhIZ2p3ZsisCrOLJtjFv4lgBOlrfBjBKy9EFqfqb37tXB
         ZsSJQw7NLXTYKhzZFW7kApieT+4pbFlSeTatxDz9RZ6keKjcaT6EknNudELhJzUHIYpE
         4RUvtAQ11rVcgV+qnykVFOZhWIEwtUDUdJ4StAX+4HSOEyIDgJft6HwfPF+imoWEaJfr
         QQRQ==
X-Forwarded-Encrypted: i=1; AL+hErH0gt1lh2AHTmB79yQtC3CjMhwHElSXxuYdQ9LE9eY0itUi1RGZehcL6bdveXAbz2xpGK85y5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwS6FT6apdmM34CrOW6znGZ5bpWt/ZbsVLwCpkrm8Gfl6rL8bM
	sQuX4F8whKdXUjhN6F20LAuJAYtCUY8iIG8iWN+Q0jGK5nQhY4+MEwxnfjKzRHsTo55EoZOvgUw
	KlupA8+9/0n0yGIxCse0uPBSR6P4NC132tQ==
X-Received: from plrx20.prod.google.com ([2002:a17:902:b414:b0:2f4:1500:9ada])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e88b:b0:2f5:6ea3:162b with SMTP id d9443c01a7336-2f56ea316dcmr25980745ad.10.1797613236749;
 Fri, 18 Dec 2026 09:00:36 -0800 (PST)
Date: Fri, 18 Dec 2026 17:00:36 +0000
In-Reply-To: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218170036.1261217-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>, 
	Lyude Paul <lyude.paul@maintainer.cc>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>, 
	John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Ryan,

Thanks for v2. I'm holding off on a Reviewed-by for now since Sashiko
flagged a few real issues in `pcie_pme_runtime_resume()` that need fixing:

- Taking `down_read(&pci_bus_sem)` inside `runtime_resume` can deadlock
  with `pcie_do_recovery()`, which already holds `pci_bus_sem` across
  `pci_walk_bridge(..., pci_pm_runtime_get_sync, ...)` (and unlike
  `pci_pm_bridge_power_up_actions()`, this runs on D3hot resumes too).
- During D3cold resume, downstream bridges haven't restored config space
  yet (and failed link-ups mark children disconnected), so
  `pcie_pme_walk_bus()` -> `pci_check_pme_status()` can read 0xffff and
  treat it as an active PME since `pci_check_pme_status()` doesn't check
  `PCI_POSSIBLE_ERROR()`.
- If clearing the stale PME promotes a queued downstream PCIe PME
  (non-port Requester ID), or if `PCI_EXP_RTSTA_PME` stays set after 10
  passes, the loop breaks out and leaves `PCI_EXP_RTSTA_PME` asserted.
  Checking `PCI_EXP_RTSTA_PENDING` instead of unconditionally doing
  `udelay(1)` under `spin_lock_irq()`, and queuing `data->work` (with
  PMEIE disabled) when a non-port PME / pending bit remains or a bus
  walk is needed, would cover both the spec timing and the `pci_bus_sem`
  / downstream PME gaps.

On Krishna's points: `pme_poll` only polls `PCI_PM_CTRL_PME_STATUS` on
suspended devices not in D3cold so it wouldn't clear `PCI_EXP_RTSTA_PME`
on the Root Port, and a `DECLARE_PCI_FIXUP_RESUME` quirk would affect all
systems using that Root Port VID/DID (or bring back a DMI list) without
synchronizing against `data->lock`.

Note also a small pre-existing edge case now exposed in
`pcie_pme_probe()`: if `request_irq()` fails, `data` is freed without
calling `set_service_data(srv, NULL)`.

Thanks,
Priyank
