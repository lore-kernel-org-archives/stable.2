Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315832;
	b=A4UDmpl8VsusKhbcR6qAYhI8VtzPfyXa0RyWqaDtpI8aDqB0rrtL61+KKOODWVYPANqE
	 NV89HT+0HYPmw24hZhHwDC5msccPAOl0VWzT60wDg1vSbkYgiblYDcxSgoiBXDdRrn2GE
	 S22enVbvo2KqgOsXdso9OotT2SROJwy1L/ROIUUjyx9xAUbsZvmn0/3Hha+UFtexNn4DK
	 3pAG6LzP9fWCjbV3hnGTRvCgwMup9tHFCe3CMhMBRGEcLFrjoVlDmvsTGE3tSWJTiEvXF
	 H/6Z73sCRvZKblkAU/Rq4xCmthUB23IwL52c4gTwdJlhr+uhHERaRzgBe+HeVah0Mpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315832;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=DoqKgoJeurZzZX76kJQlTkVhG3ubkRIUsdsUnLFjGUE=;
	b=tOHeWMexjEKit5bpuArjd662qhelKEHKQyJtLJaE/X2r9ysQx1N/fFlxqFxhW1ycucAJ
	 EgkR2zRjq1YTszcDa7E4gKrVSgLysuF3TTN1Lw3qHsAwjyHsStdUT7vlZ4dsreLPX6sSj
	 r1jQ5Rqe2INt0E/mNfsTNIXi6ZTsbuYqL3SA2WMpGGWW8uxAPvPOyfjFiqe86PqZQwK8e
	 KhR3oRdZFoFKikOhC0XE1LTqoEspmsaltTPKuzqpFGixNuv3PI+bMUDYv2qBla9ExD54c
	 02E2q2D4izvb/dDymFdJ0otQ9oDhTf03x72rCb26idIIb78DAQ4RE6iZ20ooqZjnxPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269EC606A338
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 16:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269EC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f7.google.com with SMTP id 46e09a7af769-861b66a5ac3so11318a34.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 08:37:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315831; x=1796920631;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DoqKgoJeurZzZX76kJQlTkVhG3ubkRIUsdsUnLFjGUE=;
        b=jD314nfZDuhB2NfiUdE2Xd7nsdeQ4rWyvHMAhPl1yPBwskbCR1509rZa9gZSfocI4H
         8+QO1YpqymmCqL0mzX5tyn8B+LVYD+Z9KO1Z9zbFNavo/nD7cA/LDY7EyqsV8rvsQTnJ
         7Wmb8bMAfyQ0Y/MGoPHsSslFfTrCwjXBVBNp5T6fxgTNQZcO91Lhl4DhCb7Xzhuj/Thr
         HiHpn49cNnGiSPN0GJcgoZmZVcdpgjaCIqVWpxLrzxUzJQbAGsh9ctq8YNDuVBmstp8P
         wUmNoAK8szeh2x1k9gQkifW1QD0q0dtgWtXFsF14fFOwR7m9bVDRbSP3g6Z3nENEbK2e
         Z3gw==
X-Forwarded-Encrypted: i=1; AL+hErHa3oqnGoRjv+g+7QYgJ4Bzzv3wdfR6iguglXWI+nNb0Uwxfa96XDEnJaMege2RDqd14WJ9p6Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nl3s7U/e2Ei8Hi/vcoJ0kRaNi4VJuZFofPo1Usg+ozZl25J9Q
	TRqdVqugL8N+7wfY59ESV+XtaUBzHQUTA/aVBxmKrC3MqjFyDmiOCFZS
X-Gm-Gg: AZFdTZcNP13W7CNtNxKqQDwRdNahBy7+Ta/0TBpEdbuqTrxwjpy7B/iXi57tQF1QInP
	zkI98/yQjGVrEaH6EAVOOerc0tEfJY2FBVoirHN1SwMAX9wxg2XEvIdjcbtSKPVGJpFjKyaaYad
	ocrz/PPci4Hk3EwRoOkARg3K5hgeLTDOA6EnQlVSmoieGGdN0MEusVATnY2bqoNHaftcM/QMoVM
	meFz51Z4rIL5GpD22RQ+lNcWVHm7EH1a3qjfTaW3em0NacJKj/UwJg8VyjdNSJQ95fZtODAHuf8
	g0pnHbpeXbcbwuCZC6BKMNXakSEQ9gYt6ZQ0v9hC5/ZGyVr27zoaltJ8Ly2mhD7uEi+V5vGo05z
	h4e8j0o1OQ15n60jvC2Ceaqjf0bL6llvl4mv914LvQ1BoucqWzi/pyhOl5vfsFbBpyV4LUVk8Ym
	Y4vDH7ZDGZtD8spXPsRMA/oWrY9c25EzUMvoK8DjC+lQIb9iTGY2RhfS7QO6DKvk61pPkRX8Xg2
	C16z2H7ddTfh1p0zne9zbZb+sHjyIEmsABjJ4MOnwsCqNPlGPL/+kBwMSAaqoDgSxA2lO206DyL
	7H+ObNDRYBttoS0lhOgjYmnI9A==
X-Received: by 2002:a05:6820:3394:10b0:71b:e3e7:82c8 with SMTP id 006d021491bc7-71be3e78bc4mr1278565eaf.46.1796315831017;
        Thu, 03 Dec 2026 08:37:11 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:28a1:c896:3ba3:13a1])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef14b2b4sm46974eaf.13.2026.12.03.08.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:37:10 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-ide@vger.kernel.org,
	Philipp Stanner <pstanner@redhat.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	=?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Vaibhav Gupta <vaibhavgupta40@gmail.com>
Subject: Re: [PATCH] ata: libata-core: Do not use pcim_enable_device() on PCI resume
Date: Thu,  3 Dec 2026 10:36:55 -0600
Message-ID: <20261203163655.312310-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203161435.GA814283@bhelgaas>
References: <20261203161435.GA814283@bhelgaas>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 10:14:35AM -0600, Bjorn Helgaas wrote:
> I think a better fix would be to remove ata_pci_device_do_resume() and
> a lot of the related PCI power management completely.  Most of that
> should be done by the PCI core itself, without involving the drivers.

Thanks Bjorn, and thanks Niklas for the offer to help. Moving libata
to generic power management sounds like the better fix. It touches
most of the PCI ATA drivers, and without PATA hardware to test on I
don't think I can do it justice, so I'll leave it to someone who can
test it rather than send a v2 of this one.

Weidong
