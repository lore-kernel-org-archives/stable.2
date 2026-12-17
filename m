Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543953;
	b=CkRBA8U43HJIMd6Sf/iTXKXDqsp4gLGJHr6Ywz7EiJw+BphPE1UGGoxzzJbFACVNgMUu
	 Glgu49SITSlR6uPl4FB/f3ECMp//yzlxzlfPH8sey1YjcNWd4EY9LErmRMyHY8R/T1iSF
	 CSp99J+3MqGCk5sJELBb2/UY5Vn3xvz3hYRsHdPQw/IHRnHcNztnyqiShYYerMQBQfWmU
	 /wMyDL6nFczs3CgxiRm22brFBIr4ebOTUBuZntT4RTKzlyVYuDb9bKdsnqaj+Oj8SL9Zc
	 9rIi/u5Ngwc4lPgO3hUQ+lfQWQh8OVXFYlA3zJ0kXll3ArOitDsfzfJwaKQrjLo5qCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
	b=GRGA2yljRFMRTfJO0TdeEw/wYcxOBPyeSehcavwwHaM2OD1sSCGsDKAnfJ/fV0NXV1tp
	 NrHyy4up0vzar8gro0XbSqNRoL+wL8CKqmGuh9y+Lv+C7SWBZQRbyaRB4D1QlVYkj2wrm
	 Bmh5OXJ9Zf7BA7OZleYmYL6hagQP6JLGa8drOi7b0zSKrC6OitRFq1AjqJTrwUAdDmftk
	 Dd1oH1YKSETni+inJtT8//f77+hBv9AillMTkNE9/7qLz3Ihu8ANrZotDQw6oJ+3Ht2tg
	 haZvV/f1mnVtjTMjSklB/rsV+XQZdL0EBs+Fue9znLrD5l3VzQMhrdVHUKodbHAYXdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOC6pjMN;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F105606A33C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F105606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOC6pjMN
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5804a635d4eso1440571b6e.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797543952; x=1798148752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
        b=NOC6pjMNbdxSk7ZU/N+gjgvWJ9BT0sSZBjpzY0rfIggUjTGW4L22vhz4OAZ2mzvC0Q
         EzaxGcAkpIREHieWerN9aU4qA1frIKrJ3hbetZasL0+djqZqKmuYi6mrBBiplkeVdlhz
         +b9ysdLfZrL658+PE4r1TGw4YmRN6d1iKliG/M26GmizGug1bj8w0QYgXIbRNzOIYgc2
         h73DyHPe3lU/ku55asJ2t+86oap9ndbnmhENPakTp2kktXqjQv9jT0VgVJyGNUdg3ni3
         ridsIoo810b8NOdQWvYbZnNUDMdRFYM/OVI9QxeDzeFurnMgT+f1sztAZYFkA97jOSTn
         rOGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543952; x=1798148752;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
        b=oPHh54sHQYaIAaHkvqjV861hzofGckZ5mazf0eeVLZJaUj2CZdki9Wjo78VVcLpIM/
         vCbhv0IG8+JNpi6IjZ7E0Zfix/EYRAhM2YR/Tjj+WoCw3XhJuYZpmg9Jt76J0hxbgIoQ
         YZb+r7n/0Oj0ZF8pZ8zKJi4Ja7VwgPT1v+jjXYbhVnaqyVprWqoEcaTuYMy0TPVG6PN8
         siPw9i5cd1tolm2zZhQgDfy9BKoBeF/cp0oxL7w9Oz8Q7Lnka+5RNL+KzIL1EJ610q0O
         exWbZYFIxoYZ163aOaaf+3tGPYO2jT29KBqvbdBpNGpmkkqzY9TAxw53h/LHBgyA27BM
         DpIQ==
X-Forwarded-Encrypted: i=1; AL+hErE4y3Inx+NQ/wrpN9Qtz9Z7L5MhPrrCWmlq2dqzv7BqBTotFguCbeZELtlm2ND3QFCJY+8HprE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfImIQM1M+x7iE0haW6ty652wk19MPt4TM6rtq/SlGILBNYOiI
	LQZ8QBgBSXGhIsr7KWZWl59VJa0ZgAmzk0tpM86V3fae3XcDKXst9SwQliV48fkGpgxUxzsX1D3
	DRMgow2YbACKVUl7pk1FbS/TzalMzjMZyDQ==
X-Received: from ilb21-n1.prod.google.com ([2002:a05:6e02:5315:10b0:555:2fa0:8426])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c1fa:b0:582:4f94:d9ce with SMTP id 5614622812f47-583c00d34a8mr105556b6e.35.1797543952146;
 Thu, 17 Dec 2026 13:45:52 -0800 (PST)
Date: Thu, 17 Dec 2026 21:45:51 +0000
In-Reply-To: <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org> <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
 <20261217180611.1137866-1-rathodpriyank@google.com> <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217214551.2086490-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime resume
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
Content-Transfer-Encoding: quoted-printable

Hey Ryan,

On Thu, 17 Dec 2026 13:57:49 -0600, Ryan Brue wrote:
> I did have to clear it in a small bounded loop, because the pending PME=
=20
> doesn't raise an interrupt here. If Root Status is 00030009 on resume,=20
> clearing it once gives 00010009, the port's interrupt count doesn't=20
> change, and the port keeps waking up. Clearing it again fixes that.
>
> One question though: pci_pm_bridge_power_up_actions() only runs when=20
> resuming from D3cold. From D3hot, could this lose a PME that the port=20
> reports on behalf of a conventional PCI device? If that matters, would=20
> you limit this to D3cold if it were you?

On 0x00030009: bit 17 is PME Pending (PCIe r7.0 7.5.3.14), so clearing
PME Status once lets hardware promote the queued PME into bit 16
immediately. Doing a small bounded loop under data->lock makes sense =E2=80=
=94
just re-check PCI_POSSIBLE_ERROR(rtsta) and
FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) =3D=3D pci_dev_id(port) on each
pass so a queued downstream PME isn't swallowed.

For D3hot vs D3cold: pci_pm_default_resume_early() already sets
port->current_state to PCI_D0 before pm->runtime_resume runs, so
pcie_pme_runtime_resume() can't see prev_state directly anyway. If you
want to preserve conventional PCI PMEs from D3hot too, you could call
pcie_pme_walk_bus(port->subordinate) under down_read(&pci_bus_sem) right
after dropping data->lock (guarded by `if (port->subordinate)` since
RCECs also bind pcie_pme). It only touches non-PCIe children with
PMCSR.PME_Status set, doesn't clear port->pme_poll, and avoids any
async workqueue races.

Thanks,
Priyank
