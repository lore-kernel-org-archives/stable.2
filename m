Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411207;
	b=4hCehpnSB4pZtVxKeN7M8nlyfyl+nLoP1VQvJiTiHXtfbLtUcQGQCclG2qOJRijYRp/p
	 IYJbfcTgEbuXAZ1Mf7/lPCEmChVL2ewMME7qErZa6XMvoeb5hvkXo5P02CkBxtoPPbace
	 vdzqxX+035urVnqz2frv2TwtHOjQoibdpzKgzoB0DWw3HKIooCv+gchPIfKdKEW0maoT3
	 ok+k0+lB1etHFpdm6MUWSQWAoDLGH6sYX9qEAUlpo6UY2jFJ4jEnsmSEdli8ej/6ZxEX8
	 y0zuyueFti7EAanGDcCG+5JSAxRZC0jaeXeknNT9hcipbJxHz6i9x9e37xWIjN20GNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UAC0/P7uJLwbh8/pJIyvKOB8QBEyof6Z7m7K+NaeOVo=;
	b=pyZ7bH03pQRi5jOh1ZMjdbR+rZVbeGJhkLb1Qyt0Ratm83kcn1dFw9V25Wet25nPDVKU
	 jAxjZCHeN1F2bWfaBpd/K/QS31I9oatbTgVAAm0RPwYgOzOXscTS3LqsW5iQPXW0ktlQ5
	 cjcEYTRw2bpgZgEC4yoQdU5A5TSJIgD72YOXijofNVO3oveD1HwJ5SlSG9BLJhorz2tlK
	 vWJ3j8PalFF0E4o5hJxcs6kRjgLlJptqb0EUFA4+P7fgOA6e+PXVYywoILXNq/tK9p/yH
	 BUQ0YaeUS2iXt7SdcuOk+yY3h4KO7Icr8JjzmPJYCO5Ek4u3W5I2RSjiqZC3Q7cWNtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztbAeFGk;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC60606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 19:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC60606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztbAeFGk
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1063418f8f.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 11:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796411206; x=1797016006; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UAC0/P7uJLwbh8/pJIyvKOB8QBEyof6Z7m7K+NaeOVo=;
        b=ztbAeFGknF9gtY3DiQADsxsk1oigOoql0oSRhnkZkmQ4yPRGXc6dbj0EMakUG9NAt7
         qdAQoobDiNViF1petWn1MUCt3lL4vQDBYi+PuzxlMiMKXDmLPMaZXCy5B+CwgnAP2RWd
         bJfh56jzBQOHG9SIG4B6whg5akrW6f/u24rVe2+xZk9R+P38SSeR0HzYLk2PIvQGjRc0
         SGBmBRs1x68IlzNOsgrAXi5uZJR1yjGdAH26lPWJiLIXa46DJzDWfIldTOp4v/0bQUIQ
         5Fu21ORQOJENNDyiauss/nKCBT6h4oMnR5Mf7gJzxjscSh3hTh6wMAClezzGOGQjAFO1
         y3pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411206; x=1797016006;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UAC0/P7uJLwbh8/pJIyvKOB8QBEyof6Z7m7K+NaeOVo=;
        b=tF1kpas2C7BU5ttYr4Q/9KQW1E/3w4zx+wZzeWc2H2em2eMkXRb6Nt8Oz6vaWzT4VP
         c5ODmHwd7emXuF72nF39sIOf5cuPx6tkfQbadfcgPFDWCfHhyeac8zYexfOFqL48ppQ6
         RAueT5WA4gaJVHvlcRJG/n/pyt2sn88qjjE6TXqNVF7ehYSLlz5rA4QgYf7Z6m/9tXJs
         Ok5fK/bahYNpZtF/amvASz8yaWKpaStX93g/+qmlxgrU83Kell/ZVuQI9mmu8SniNsyJ
         Q5RUgQBhE7LRxSKGB67uu0jQk5U1F1Gcn7iBDSKxGAJctEgJemS1DLVhLpYU7MKX1p/k
         AjEw==
X-Forwarded-Encrypted: i=1; AL+hErHb/vgOHpWLbqc3YLHknfZms8R4Jg+/w1f+r+hIcpUfINpv8/m6JLIac/lwZzLie+Y0JIrcrQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIuymVSnK8JEaOnhQGuydk39ugzXneDGeL1LO7lx+WI/ZNSdeg
	pKG+tL4pXwc4Ai2ApffPsyE7d2uZhx1BmubNRZ9ZOi9f0AlcWRhW6Kyh
X-Gm-Gg: AZFdTZf4q0MlmIvDQ7/49IqDOxgjn9xT5AKeiSLa/9rOZ1DVJ5+Z5sXeclON3zR8j9+
	j34Y/VUDQ0N0nBvYcXGoTYbZXsJQaraEvXMdvwFC+dpO16RndaL4cdU4Kqd3ghbJw69tJf2r4C6
	iy2XS7RKKEChv+pPEp6PfGbmxueP3NYiSj0G7bcfye6Cu3YL3deNsM27SQUOfFYKizHeepUDlNu
	PSP6V/WUjnNmrOPzuEphnzS6LdJP7LsSRPt6VsmjIHUHT6d9j99V35I2haXOPd7JXqmw2mPbllD
	Rd7G9VMMTCNkX53lQqxSonYsxxhs70hFu/tOuisS3qU0j/Eo7BDWlkRxgzRzTBKYjucgWx5pHBb
	q+BeS2c3CDK4tTUjx7A6OCmNorxA++K3Mp+yTFLOnvAbl2IUNpiUkjFttigmEQaqiVO0ITD384Z
	c7EjTWR2kAKrwliNaF9dhSOYOUjBD5hxEdMazy0nbiWy3AAxgFfXW6EwmPqbQ2+6E4jwRDIAeQp
	zpAIGIXG637XZjdDTKDtwvRMIdxTqoMyY8QTEiGtaKNL8KLAY7vgTZC8Tb/Yui4H2xzpiXg0ERb
	gl3YH/Dp6bm7c/UN1aALRC6ndJ8sxmxA870nWZ7Micq5hV9iQBIy2lhZgpZimeoG7lKMow==
X-Received: by 2002:a05:6000:2085:b0:4ae:e824:1fa8 with SMTP id ffacd0b85a97d-4d1e8db7b23mr6180472f8f.9.1796411205637;
        Fri, 04 Dec 2026 11:06:45 -0800 (PST)
Received: from gmail.com (mob-194-230-144-43.cgn.sunrise.net. [194.230.144.43])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm6352196f8f.55.2026.12.04.11.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:06:45 -0800 (PST)
Date: Fri, 4 Dec 2026 20:06:43 +0100
From: Vaibhav Gupta <vaibhavgupta40@gmail.com>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Bjorn Helgaas <helgaas@kernel.org>, Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>, linux-ide@vger.kernel.org,
	Philipp Stanner <pstanner@redhat.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] ata: libata-core: Do not use pcim_enable_device() on PCI
 resume
Message-ID: <axMPQyzeo9g6LTfE@gmail.com>
References: <20261203161435.GA814283@bhelgaas>
 <20261203163655.312310-1-weidongw@illinois.edu>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203163655.312310-1-weidongw@illinois.edu>

On Thu, Dec 03, 2026 at 10:36:55AM -0600, Weidong Wang wrote:
> On Thu, Dec 03, 2026 at 10:14:35AM -0600, Bjorn Helgaas wrote:
> > I think a better fix would be to remove ata_pci_device_do_resume() and
> > a lot of the related PCI power management completely.  Most of that
> > should be done by the PCI core itself, without involving the drivers.
> 
> Thanks Bjorn, and thanks Niklas for the offer to help. Moving libata
> to generic power management sounds like the better fix. It touches
> most of the PCI ATA drivers, and without PATA hardware to test on I
> don't think I can do it justice, so I'll leave it to someone who can
> test it rather than send a v2 of this one.
> 
> Weidong

Hello Bjorn and Weidong!

Thanks for the cc Bjorn!

Weidong, thanks for the patch. As Bjorn mentioned above, I tried to move
ata drivers to generic PM but the blocker was testing. One good starting
point would be to test my patches on a VM via QEMU device. If you would
like to, you can do that testing.

Vaibhav
