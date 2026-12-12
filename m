Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.26.158.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087378;
	b=RdCSThcyvo56pCyrr7OaYB88AR5eufoREKTyjUCZdjqX6V3jQHubRJnyWKdF++IuJ+xe
	 voRjWojMGPDs2z1SOH/EiQ3Ouxznvh3RAiFIrVvRvRnm5ARkuYSgfxDT+e17bNscLPzVa
	 6007HipDO7zY2YOVSFH+vQn5usqL0239iEofu+bJFDSvr41NUaRqQYoeakOzgoRz43mxi
	 LPN2pbprdIjs6Er9tp+FFpo6YQ9qFZPQmnjLdQge/eXjvBB0dAUmuBHZbvz4nYnm1XlgP
	 SZqDfbq7xDgm7AVzuECR3+LSBAHcOnj8cP4nv9qAai3xXUrK9qFQx4k3Fd7kjc99hoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087378;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=aL017cEIWbfQPCIQh7gCSyxgkUvvYWmk7h/j7Myh03U=;
	b=2lXBYSiTunJvwX7R4gcfbHeSlOndJFBVAG/XTT3CKoaJlXv8WZKv4OsaAaVvQIvKVWas
	 eutlVdg+XWBAgt+oE1mZtSgJl8gPd5kiqZwcwGg3OwZvfI3I554g6GPrM6/+3LYegtbff
	 liHYQ76gfRtHDAx45qIJKoyT1eaSvG+2YkjWtotNRYYw8LbGmtfE0qIcXPlEhvFjZyPXw
	 535widPBhpkKu7HAXhczpZY7lbMYz5jvmZDvsqxFPWqFRSp/b4sFbf0N0DITls+KhkYGT
	 EbUQwwBds9w2XifalSBPogr5z+UBF0F3fVa8/YNnOlE0ZVjNELRnq69jfMjOSAcrqAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=delta4.net;
	spf=pass smtp.mailfrom=delta4.net;
	dkim=pass header.d=delta4.net header.i=@delta4.net header.a=rsa-sha256 header.s=dkim header.b=nDFbKUPU;
	arc=none smtp.remote-ip=193.26.158.167
Received: from mail.delta4.net (mail.delta4.net [193.26.158.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5298606A31A;
	Sat, 12 Dec 2026 14:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5298606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=delta4.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=delta4.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=delta4.net header.i=@delta4.net header.a=rsa-sha256 header.s=dkim header.b=nDFbKUPU
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 78C7061C32;
	Sat, 12 Dec 2026 15:56:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=delta4.net; s=dkim;
	t=1797087375; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references:autocrypt;
	bh=aL017cEIWbfQPCIQh7gCSyxgkUvvYWmk7h/j7Myh03U=;
	b=nDFbKUPUbs8VCB0Vf/BbqgiHtbOFjVlcqDLzd2/lVWy7JjkOrFkvjlXcUuqIs/HzxmUuG5
	roAOXo25yG83JrQxRv2vDS4+X+L9e8/CjVdIjPSuYdkgnzV7N1QdEoGY+8A9JLIEXEm9KQ
	YL7AnjWce4RfWgDvWnQd16FSJvvivIInpPBs+a+9nZFHO4f7U7f3a2oNBYAMq2I+MxOCEG
	SR05uz1f4Sy6CrOrM3CKRikU1EUSjQtW0/SF+mj+2zdF8hVDTyB33WuhXMVx6NzrQG40QL
	c37EztoCsjSIftjhVuX3LNYf+jbZOwkk6qBgNXHHKtCjG18f49HE6MbYjQqZPg==
Message-ID: <815d1767-a111-4813-b01d-d0e662b3ca37@delta4.net>
Date: Sat, 12 Dec 2026 15:56:14 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
To: Michal Pecio <michal.pecio@gmail.com>
Cc: Mario Limonciello <superm1@kernel.org>, mathias.nyman@intel.com,
 gregkh@linuxfoundation.org, linux-usb@vger.kernel.org,
 rishabh.jain1198@gmail.com, regressions@lists.linux.dev,
 stable@vger.kernel.org
References: <323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net>
 <20261210204623.0092a2a2.michal.pecio@gmail.com>
 <291bb21a-3a96-4587-a04d-56051da98343@kernel.org>
 <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
 <20261211213114.749d5c95.michal.pecio@gmail.com>
Content-Language: en-US
From: Philipp Plocke <philipp.plocke@delta4.net>
Autocrypt: addr=philipp.plocke@delta4.net; keydata=
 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
 u3N7n07B
In-Reply-To: <20261211213114.749d5c95.michal.pecio@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Michal,

 > Does it make a difference if you boot with xhci_hcd.quirks=0x40000 ?

No. Plain v7.4-rc6 with xhci_hcd.quirks=0x40000 on the command line
(confirmed in /proc/cmdline and /sys/module/xhci_hcd/parameters/quirks
= 262144): two poweroff runs, both reset and boot again, reset reason
0x00200800 as before.

Mario's SMI-masking patch did not help either, see my reply to his
patch.

All netconsole logs end at "systemd-shutdown[1]: Powering off.", which
fits your explanation that the NIC is shut down before 01:00.0. If it
helps to see what happens on 01:00.0 at shutdown, I can run a debug
patch from you, or a kernel with the NIC's shutdown callback disabled
so that netconsole stays alive longer.

Thanks,
Philipp
