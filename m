Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245586;
	b=zpBsNP8P7RU50HVkcGF9+KccwEtb7X+1f5PuSUShMjNFU//6tg6GkRjwARpXEQGzAO06
	 eRGIynLyzF+CqxTZ2OccSs9s8m8gf0p7bEbiJ35/kJ8XHdrS4lIqFboOC/JoYYjiaZhlZ
	 zi8KoONSf5O7KH94tBkIO58Kx/qLSH5SNVLNNfsw+gvYUOWbtCX9ylJ2NsCOqtCgANzrK
	 35jq7KNPrc4b2XiBBoY4e5OrTk6iZ0kUk6dLANkT/QYRTwT9/ZFGw2WBdqK1mMNJSOzfs
	 85/1Q3lpj6wc5r8tcDlLXJo3QGEUtRpNcKCdTFhAcyq1EfnW3hr7N/TCjJZh4de3Rug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245586;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=2xu9RaDgLqibyyJAaFEVfMTeLUU11BWPpUnufl5a5xk=;
	b=eDFBP54dd0pigs3zQ9xxuzDOyT3RtRsmU+buB3dlRL75zC5WgprvvKcQPoYCncYTujQt
	 xS9lqYF0koopleMQiR5ueC4ou59/rGtsdm/TByMM7Dhs2U2GBJPOJSa4JH3Kb11J2GEgX
	 gMQgkX4v4yUuuAXpyYqU5cpOETMxM9cHQcnyEsdMjm50F9RDjOYWcVPT/qf6m4THPqkux
	 LP1u8paE3QplnzMLrzf0GjB20uzSRDl0cWlyhJ7d5gBSAHwL32vk38e9uc6IvYSNlOm1d
	 blcDsaGSbviL0zafiRXC2xE8U/DkP546jIr7j/KzzsRCBjSvdtb68wsAuZCzxSq9DJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RoxOdmFT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bZ1PjHga;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A78606A330
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 21:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A78606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RoxOdmFT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bZ1PjHga
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796245585;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2xu9RaDgLqibyyJAaFEVfMTeLUU11BWPpUnufl5a5xk=;
	b=RoxOdmFTveaSoAiIMmzRFkDGg3MVT0wdJvOblI6HyIZl8nG9SB+joRcySNpzjpmc7cKpIb
	rncbHgv+WC9vtZ/mqZyC3pE3zdknqKGQdflWWpLukAW7n/+/sAJV2Jdd9T1TJsbhQRWDlF
	neyQwXb7WHEkqOR/aJ39sOg+4uVKkPw=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-557-Q6qch8MMPceULhZP0itUhw-1; Wed, 2 Dec 2026 21:06:22 +0000
X-MC-Unique: Q6qch8MMPceULhZP0itUhw-1
X-Mimecast-MFC-AGG-ID: Q6qch8MMPceULhZP0itUhw_1796245582
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2c5f10ddso277115491cf.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 13:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796245582; x=1796850382; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2xu9RaDgLqibyyJAaFEVfMTeLUU11BWPpUnufl5a5xk=;
        b=bZ1PjHgaH6JtGX+phtR83pGVwl05tI2XeBw1iMDb1CfW7Y7yY5zrVe9Qd6eRq2ZKai
         IoGw7/2J8cuIxXDo0PNc/bnCtnf+O+R245AlquLFf6uxK59xlS35j4IDMh99QG2BePMO
         qR5lO6aLRTSMjEvhYiJ/fGx41Mg5txwP6AhPqy937jYdMsNzuSyR0TXlL5mqH2W3q/N0
         pdBjbh8q5TWu3Z2eQTB9RV/JFlIbl8KszSqcjr0NZrGQrJ/W8oCKGHNiQnz4eE8re3e3
         IsKMAKiHjZ72VIVWB7wMYZTy4WCdgoPuQQQ7FfUBgB1Qx7cwZ5ApWMxMPeCpjIBTU+qo
         TDRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245582; x=1796850382;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2xu9RaDgLqibyyJAaFEVfMTeLUU11BWPpUnufl5a5xk=;
        b=PmHiAqLKUUbKFO3t4kykiv9nhM84LGj2M/nGLY6Gqomq6QCYYV4mhPTvbUyJ5YVGDm
         f0AwhlrItyTeuGo4Ra6iD3bi5ydH+w4xrtaBuo0gWZ39JQ3YJQm+sA9oiCHJk2pczZKz
         2vSmOZ0txt7h/S0Mad2IhQjVnNaGu7ZWWL1L38hJqvNJvdlvLyFWyPouJDPI8AbHoDGY
         pGPV7wz6nez7WRMRNuqAXeeUsKctFJ6rhI3VsmW0F7sSs0fTjAWCTM6sZJ+p+sU+qvlk
         6JJca5kPiA4C0qwUHj6RiVlzE9VeRkEpvxr6C2pHIRej4JxbWff0O8ROwUVKJ+0EVoXM
         s4fA==
X-Forwarded-Encrypted: i=1; AL+hErFoxhd8lkqL7mGhOKhpTwa/Drp7+4V88IPX9ddgsXiXNix6MBecbzgiQw+ktuF5M3DLkBut7XA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FvM3DcVNF+yyzUcvQU3qOg7SyGUiublV/iSEO70pVTWUNgEvW
	WFsndRG+MwqDyYANtF2XDx1uNotpDc4LtVwnCQiphH0hzrDiXKYnpcw2wIvf4sr9vGiE8b5D6LT
	hf+Rw+iC40OQMVWo6InTG3EcHgz+wgyElzjoaeHCuNNS4eQO7Sil1E2ng2A==
X-Gm-Gg: AZFdTZd8qhNwgVy9mLSaQUNxRBX98ooUlwDDJNv9mH4HhIe/D67hyaxPxq9KukdP51j
	1/DpAKc6WJDZxZNyas6ylZu/gRtepQXXoWCyP4E7TU0Q5mJLjr42ntlZHz3vhI/l9CU85IdMU14
	o2vvosSBdI3bQ5lRKv8CjLrEt5uWEQwxgSfK0+/zJtMGwOkFpH1fgH6oTy+zu1bj+4EHhidcuuT
	TwYuAm/P1XJQLkx7IlbK3Y4+pmSaOczvnBWojEifg+UegPX9Z/JR+4pJlKr0/sYtmX+Yso9JGQH
	qM6fnXrCtBh2eg86BRwTTUy84mA8xUnrwtmrF2J8UpHqZA/KoOvfNsLqHD5W3NBVBjV7Lx8EuH/
	eqfi1Zb8LBVD+lpktSnU3YhDK5VxUMpgYy7kqpjpOOWOYgxRvGWBYT2MF6aFpSERXaDPIZGEN4+
	Pej97OVedyAOh/0mhC/0VXav8TtNmEqVTyPmt3DWvDkOuL3HE15TN/3g6YSAQqpV+q8DqpXa8=
X-Received: by 2002:ac8:5fcf:0:b0:54b:6814:ffd5 with SMTP id d75a77b69052e-55d76a7d8a2mr791072151cf.48.1796245581851;
        Wed, 02 Dec 2026 13:06:21 -0800 (PST)
X-Received: by 2002:ac8:5fcf:0:b0:54b:6814:ffd5 with SMTP id d75a77b69052e-55d76a7d8a2mr791071381cf.48.1796245581247;
        Wed, 02 Dec 2026 13:06:21 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55da87b3ba8sm246392021cf.1.2026.12.02.13.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:06:20 -0800 (PST)
Message-ID: <5eb3294725c5b0be0d397aa830baec13341320ca.camel@redhat.com>
Subject: Re: [PATCH v3] PCI: hv: Hardwire PCI_INTERRUPT_LINE and
 PCI_INTERRUPT_PIN to 0
From: Laurence Oberman <loberman@redhat.com>
To: Hamza Mahfooz <hamza@kernel.org>, linux-hyperv@vger.kernel.org
Cc: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, Lorenzo Pieralisi
 <lpieralisi@kernel.org>, Krzysztof =?UTF-8?Q?Wilczy=C5=84ski?=	
 <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob
 Herring	 <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Jake
 Oshins	 <jakeo@microsoft.com>, linux-pci@vger.kernel.org, Michael Kelley	
 <mhklinux@outlook.com>, stable@vger.kernel.org, Asher Kariv	
 <askariv@microsoft.com>, Mukesh R <mrathor@linux.microsoft.com>, 
	njavali@marvell.com, GR-QLogic-Storage-Upstream@marvell.com, 
	linux-scsi@vger.kernel.org
Date: Wed, 02 Dec 2026 16:06:19 -0500
In-Reply-To: <20261202144345.275647-1-hamza@kernel.org>
References: <20261202144345.275647-1-hamza@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-02 at 09:43 -0500, Hamza Mahfooz wrote:
> Hyper-V Discrete Device Assignment (DDA) does not support legacy
> (INTx)
> interrupts.
>=20
> The current code recognizes PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN
> reads and forces a zero value, but only for 8 bit reads. If a 16 or
> 32
> bit read overlaps these fields, they may be returned as a non-zero
> value. Fix this by recognizing such overlap, and forcing the
> PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN bytes to zero while
> retaining
> the adjacent bytes returned by the host/HW.
>=20
> Cc: stable@vger.kernel.org
> Fixes: 4daace0d8ce8 ("PCI: hv: Add paravirtual PCI front-end for
> Microsoft Hyper-V VMs")
> Co-developed-by: Asher Kariv <askariv@microsoft.com>
> Signed-off-by: Asher Kariv <askariv@microsoft.com>
> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
> Signed-off-by: Wei Liu <wei.liu@kernel.org>
> Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
> ---
> v2:
> - Fix a compilation error
> v3:
> - Capitalize "Hardwire" in the subject. (Michael)
> - Add description/comment clarifications. (Michael)
> - Also hardwire PCI_INTERRUPT_LINE to 0 for 16 and 32 bit reads.
> (Michael)
> - Emulate 16 bit reads of PCI_INTERRUPT_LINE/PCI_INTERRUPT_PIN, and
> clear
> =C2=A0 the low 16 bits of 32 bit reads instead of writing through a char
> =C2=A0 pointer.
> ---
> =C2=A0drivers/pci/controller/pci-hyperv.c | 11 +++++++++--
> =C2=A01 file changed, 9 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/pci/controller/pci-hyperv.c
> b/drivers/pci/controller/pci-hyperv.c
> index 824cf27e85e6..05a528df7a51 100644
> --- a/drivers/pci/controller/pci-hyperv.c
> +++ b/drivers/pci/controller/pci-hyperv.c
> @@ -1213,8 +1213,7 @@ static void _hv_pcifront_read_config(struct
> hv_pci_dev *hpdev, int where,
> =C2=A0		=C2=A0=C2=A0 PCI_CAPABILITY_LIST) {
> =C2=A0		/* ROM BARs are unimplemented */
> =C2=A0		*val =3D 0;
> -	} else if ((where >=3D PCI_INTERRUPT_LINE && where + size <=3D
> PCI_INTERRUPT_PIN) ||
> -		=C2=A0=C2=A0 (where >=3D PCI_INTERRUPT_PIN && where + size <=3D
> PCI_MIN_GNT)) {
> +	} else if (where >=3D PCI_INTERRUPT_LINE && where + size <=3D
> PCI_MIN_GNT) {
> =C2=A0		/*
> =C2=A0		 * Interrupt Line and Interrupt PIN are hard-wired
> to zero
> =C2=A0		 * because this front-end only supports message-
> signaled
> @@ -1256,6 +1255,14 @@ static void _hv_pcifront_read_config(struct
> hv_pci_dev *hpdev, int where,
> =C2=A0			mb();
> =C2=A0		}
> =C2=A0		spin_unlock_irqrestore(&hbus->config_lock, flags);
> +
> +		/*
> +		 * Make sure PCI_INTERRUPT_LINE and
> PCI_INTERRUPT_PIN are
> +		 * hard-wired to 0, since they may be included in a
> 32 bit
> +		 * read, which is skipped by the above emulation.
> +		 */
> +		if (where =3D=3D PCI_INTERRUPT_LINE)
> +			*val &=3D ~0xffff;
> =C2=A0	} else {
> =C2=A0		dev_err(dev, "Attempt to read beyond a function's
> config space.\n");
> =C2=A0	}
Hi Hamza,

No objection to this change.

For the record, it affects qla2xxx under DDA. The driver uses
PCI_INTERRUPT_PIN to identify the physical port of a multi-port HBA,
which selects that port's NVRAM and WWPN. With the pin reading 0 and
every function presented as function 0, all ports get port 0's WWPN.
I described this earlier in [1].

Nilesh (Marvell, Cc'd) has a qla2xxx fix that reads the physical port
from the ISP control/status register in the HBA's MMIO space instead of
from PCI config space, so it is not affected by this patch. I tested it
today on an ISP2281 with the DDA conditions simulated (pin and function
forced to 0): with the fix each port gets its own WWPN; without it both
ports report port 0's WWPN and the second port never comes up on the
fabric. Nilesh will post it to linux-scsi.

Since this patch is tagged for stable, the qla2xxx fix should go to
stable as well. Otherwise multi-port QLogic HBAs in DDA guests on
stable kernels will end up with duplicate WWPNs.

[1] https://lore.kernel.org/linux-hyperv/<your RFC message-id>/

Thanks,
Laurence
