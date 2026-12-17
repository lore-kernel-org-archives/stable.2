Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530773;
	b=ezYSXyYLb/qA8KOfmcveqHKVooLA/oVyvSCiyPR5zFas697tND8qiGqgHyibJVuAckmk
	 yFPwCXZpCX9jFfcYFFcEu1X/QEt/TZK01KicyElxNwYJJU/1DYFZ9ttzInsTyR6WDaZGl
	 3pVH5lBZ2GMwEXRgxuSCTmDrJuu8HBgYGBUyelDam6zvrqo+ApHMa9FrpLjVvjj4efO5E
	 8f/42yPPB1jykGTyT94yJVTGrUr0SKRkDaUtqXaoRWYILoC9FnkhxPjz7hPEHfr1L/qzY
	 cwQX0TrBjSsD03lBaw7OeF+cmdJX2hgIAGtpAZEWlgtmaszFXbO29qgerRgApGrLF9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
	b=mHtVEQn9eGYE4yK02+SEmowX+9jD69Fi83G6csFUOyHiQsn7uR9NCR9V05E5RVq/jGTj
	 VUtFg+VfHAVSwhww8eGVvl6K5NzM0hCzwulaf4SFMXP9fikKE+/Xim01Zoz1qb9haPviL
	 vrf5WwpTsQxvbyErtZ+4jGVzwjIPCv6TWyi6RQee7PeiVNacW3lWJ5tZRp8JdYONej/GW
	 qkwjYnefH83ffFRrq42WRSY5ZCM89qtwkp8orzs5o5agu/11kCtt5V0FSHUsbE37l0N93
	 2QJHvm6YFJvXA3BPKgYVkOh4wMXXvTd3SLCq6yUbhqsUAb5Sn5dNVpJflX+TeOvNhLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OOMaMBZO;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F5DD606A334
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F5DD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OOMaMBZO
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so1382993a12.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530772; x=1798135572; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
        b=OOMaMBZOPSxngmLPFHumfBSpSli+wfNwBv11AlRygJoCtfQMZyAARWeqK++72VrBwH
         mX5ysuyrHirD/2zOhWGo7UEJFKvd6UuvZClZRLedhZEt2aXANMo2KJOoGtN/q6IKwGpk
         NM7Vy39jHG9QPXwrYUd6S8QvYb2FEIjkNpklw+GqTrLWsRw0km2xxVhEI8meTmoKCcxg
         xTcVCHycAjC7fLLvCtPyfrLoHpxu0h2qXy0n0PTdAgDSJ44mov1H6oalBRqy/GnlYaaW
         CEy2duoYaGOjANejmzZ/sK5qYgZAHKkmIFG6f1klAbtcRkOExGse9YI6QszkI6FJsbDq
         gRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530772; x=1798135572;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
        b=FBsU4IMcfg1rUI64961HM2N6ac284JvakV6VysPe+FjRtriG81ElBOD+czkq+ArYQQ
         oaScgEqsF4mT7G19/+EiMl4/p4ejO3UtRkAHIC88gnDBTcvuLIe9kxiLmIO5r//GxDkL
         5dILoAYpHcuDB5mfHvAqbDs7kNZ863BSN9kP+tGdQyuZUg6E4u2bTGRYoDCUq7iILoVK
         Y0ImiFP9OohBeelGW9IqTtpGvc4pkTn8JrkA/8iVTkIOvAUkm40uI+Ge7CS6/6SlhZXt
         vjiHhhmEVE3PdOedRCEXmnE7jMJp4Z8Ii2B8LT27RtkUkSpZ8sVir/Q0xP7oo1OfuYk5
         N9xw==
X-Forwarded-Encrypted: i=1; AL+hErEbRsBJgM4YIkr8+2/H3DSTF/Z6Q4zWARWg5OxBuc7fE64f58/LLuYs5jKHPiYep9cFX+0lxYY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKfacsOMREV7l4o5aRrYf+rY1CM0Kx7tULdlL8AMaVFJRaKpYd
	IbeNrRy+Cj1VOuNYO0lFjJl4eC33IJaFx/nv5LLG2njV04UP++s3ofS1DcHb4tOb4ubdi9RsFmj
	lVDEFXLPplq4kan1/dpfzleHcvL6JgT98Cw==
X-Received: from pgcle14-n1.prod.google.com ([2002:a05:6a02:8b8e:10b0:ce1:47f7:7b69])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:10d1:b0:42a:1e17:e659 with SMTP id adf61e73a8af0-42a1e17e71amr2814917637.44.1797530772229;
 Thu, 17 Dec 2026 10:06:12 -0800 (PST)
Date: Thu, 17 Dec 2026 18:06:11 +0000
In-Reply-To: <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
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
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217180611.1137866-1-rathodpriyank@google.com>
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

On Thu, 17 Dec 2026 09:01:55 -0600, Ryan Brue wrote:
> Both are valid, thanks. v2 will hold a runtime PM reference until the=20
> work item has run, flush it in pcie_pme_suspend(), and only clear=20
> port->pme_poll if the port=E2=80=99s own PME Status was set.

Instead of scheduling data->work and downgrading the spurious-interrupt
pci_info() globally, clearing PCI_EXP_RTSTA_PME synchronously in
pcie_pme_runtime_resume() under data->lock (with spin_lock_irq) might
be cleaner.

pci_pm_default_resume() has already cleared the port's PMCSR.PME_Status
and pci_pm_bridge_power_up_actions() has already resumed subordinate, so
pcie_pme_handle_request() ends up walking an active bus for nothing and
still shouldn't clear port->pme_poll when no IRQ fired. Clearing
RTSTA_PME directly avoids the pcie_pme_suspend()/D3cold races, keeps
pme_poll intact, and lets hardware raise any PME Pending event via a
normal IRQ.

Thanks,
Priyank
