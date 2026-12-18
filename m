Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618482;
	b=1/F6gIr3p55lW4NtsDAqnnt836zpPV1hINi4oQGYU75azX4n/Q/oYLsWdORV1+9XezTy
	 MljrvNSdquj9J4e49XqdGSI3D8Vj6yFpiHxm1lryYqiJDYJQFbdM2A7Wu/8nzrTh+AguC
	 fikRhYjvjB5Wo45/Ae8qMBloVUc+wNx4IsuBfZMi/+pHoxOUhZO17Y78XzFtT13XGH6Pe
	 xBZV0DtCu4f4raVZSNMLdtxDQJ0G/CM9KuP3ICUvweH87AloGKF5VKpopFQEckLI/ExR7
	 KaQyfHsqukbmMunW/84q0MG2mtI7IIbWDMFxFwbvvu4hRhGC69mn/jRr7rlvlmSABKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RAdKyxV8oLeuoC1l99q5DNUhTYF1Te71LInyPr4qgy0=;
	b=x+NNBzucVIwytvy1j+5FVWQuFb5YXPKR4VRuOzrJ6hdEX8SeXsqD6mZrM044nQ4Q16dy
	 xmBvm4CiSItCVakcbOnrBSHwN9C8sQwPndItATXyIa6416wsFyPV9QLgHDgp/E/Q6atEO
	 gfDldIH2NY4yHC51lpZCDNFaET7iH72B/a5Nj8xueT/1D/cISWgV2U7nt8p1ZLhZ+HeOf
	 9miAeYYu7w+8QYB6JrU4wdoNglGWH4THL/syOSVvei1zQwqQugSTR1bajpNDBvv8G7xqp
	 RPsFzN1C+sdrLeoraCpVLPcN5ABlUVptZlhmUi+YK3SrV7KJMABOsyyJ1FK4q3bAKDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PJDvLBLW;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EF7606A683
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51EF7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PJDvLBLW
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5804fb82ddeso2943591b6e.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618481; x=1798223281; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RAdKyxV8oLeuoC1l99q5DNUhTYF1Te71LInyPr4qgy0=;
        b=PJDvLBLWxOyZkHHqqR2Dyq5H7ZSJtg0W0WjLVSgU9sgYe5VxhzOjY5UC3lk7P8vuKT
         ju3yXoKrHnM1N4+YaAfwEclG/RekaOZ/1HIoPOuuBGxjelkI7ZloD24MkxhJa90He0MF
         djnxY5rsAmMU2vXBDfJ8paqtgFasK2E3iTpVOeBbD6A7ND7HvItTr9Oiofio51/BdSVV
         ZOzfcjXCEo3f4e9kja5J7B4Vur1XMPmC2jCFcB1fJxY1w5i3VGad/y9ZF/5XfqV+yV0k
         q01kU3qD4A9oSxJkfnQWTU42RhEk0FI2I70Cz03ZHgl7MkWI2e+x53CVCRG1RZOhstN5
         w25g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618481; x=1798223281;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RAdKyxV8oLeuoC1l99q5DNUhTYF1Te71LInyPr4qgy0=;
        b=QjlUy/wc9kj85pcIbcyYWzUgRZQg97NOzlf+11MInyc7rdvp5jNuA2aO0KG/4DqQhV
         JbeNUno13ZLm6FgkFWxd9YpBDZsp05zG6UQQi1KMsVUe6nCX1cel2qJnMnS1Htz5r1CP
         vKRBNEEEVmXPA2z9skFTai4/rEyO/YcyhdqVUvSuxE2Q9eWDtuCQQaa47GUtL73U99eH
         HL9NZj0hRLcCm4+WQwDK2NSdzE9HhfNzQvJvN/gjfXjtcIo8R/OVut0Ck1dRoiwIAEod
         zWXFpv6t+VFILWeVBb5pLinN3/533ee2s74CI23MjHWwo+5wcMudkTnHlGxT2ztOZtn0
         itjw==
X-Forwarded-Encrypted: i=1; AL+hErHGS50F67Xg03GE33zOXh1TYsSx3vB3h/8A9C5RrG0roSL5CcHhM2acaLdAR7yuekLL0aJshMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQJUo9gl4x+hBuCsrW+dcR/TEx0xctR0PVnQmGp7QVH63ChEo8
	+2OwaAouJlOyehqb8jvp8aBu0iRcZiZ+5waS57v6Tujud+G+rX9dgPTBa4LcOSwlTxbDQIqthIK
	CNXS8jl5wQA8j+A177MIIA5EoRnYZaNbaDQ==
X-Received: from ilec1-n2.prod.google.com ([2002:a05:6e02:6141:20b0:54e:aa51:59c4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4fd2:b0:571:846e:6f08 with SMTP id 5614622812f47-5826efaa8demr5335740b6e.5.1797618480921;
 Fri, 18 Dec 2026 10:28:00 -0800 (PST)
Date: Fri, 18 Dec 2026 18:27:59 +0000
In-Reply-To: <20261218031834.2719139-2-yyh94306@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218031834.2719139-1-yyh94306@gmail.com> <20261218031834.2719139-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182759.2254562-1-rathodpriyank@google.com>
Subject: Re: [PATCH 1/2] PCI: mediatek-gen3: Use controller max link speed for
 link training delay
From: Priyank Rathod <rathodpriyank@google.com>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, linux-pci@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, Hans Zhang <18255117159@163.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Bjorn Helgaas <helgaas@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Yanghan,

A couple of edge cases I spotted in patch 1/2:

- mtk_pcie_get_controller_max_link_speed() returns -EINVAL if
  PCIE_BASE_CFG_SPEED reads 0. Passing that straight into
  pci_host_common_link_train_delay() will evaluate `-EINVAL > 2` as
  false and silently skip the delay. Handling `< 0` explicitly (or
  failing/warning) would make that clear.

- On <= 5.0 GT/s controllers without SKIP_PCIE_RSTB,
  mtk_pcie_devices_power_up() runs msleep(PCIE_T_PVPERL_MS) *before*
  deasserting PCIE_PE_RSTB, and pci_host_common_link_train_delay(<= 2)
  sleeps 0 ms. If the link comes up quickly in readl_poll_timeout(),
  enumeration can start less than 100 ms after PERST# deassertion
  (PCIe r6.0 sec 6.6.1).

Thanks,
Priyank
