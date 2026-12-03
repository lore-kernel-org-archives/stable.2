Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320177;
	b=eIfG4bBorpfD3UDjMiFzLyEPa9la6c/N3bfLugyQFabNMn5NVuVeYUWQAdmL3hfi6srF
	 bEIWniO5RREntdKe40k31mwR9qnX2oEhxRP0qDdtTd3Vp/tT9om+5uvPvKNlzMT+K2tKB
	 XctlxrsiIWdwDVAWb5b8bIDnkffOZD0i8S6kBUA/U1Ku+8eWYjDxEiWKZMzGlogTGNqYU
	 kMH5x2RDfSt6h/XFvCMtYDwOwUAa8/+Z0hp2zmrNpW/e5gRoROfj9YjpuXI9dfgSAcMsk
	 O6rgtpr+MDeePC7Qm60zP5jIf/Nu1YHlCeW+e7HWBHMEjAR6atO+b9Qk2T2atUFu+UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320177;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UiAY1AsW16kxfe0HB/NNPItmFNt8ZKPS/MIOq0kxkfA=;
	b=uiQx1tT7hC29IkdmIfFTyFgwC9Ht7fFJKLgL0UtUu8M3q0b+rlQHLkILHaJCQtNdOM3G
	 u5Ia4m9s0bn+l3x/8QUPHpncz3WtVdVFohkVzij9oOuLp2basXEfVggx1EBLh7KDOl3pa
	 eJt/N6KJihVLsCJil2KonTsfjmGoqX4gFZzS8VOiBtJKdUfroSO7ZA4Otw6nCFGNZrmjP
	 FegEJhrX+IWS1xPxvdd+BZ8xZT66+5ThxVSWRwVaefcHotD8YghiNG5PEEaCTMkeXY9OL
	 m8cH/fTQn/zBzWGRimvBu6qyaftJBJWQsptfud1MfObonJXJIzkuixzmH6RxZctLCKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=idkmanager.com;
	spf=pass smtp.mailfrom=idkmanager.com;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D647606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 17:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D647606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=idkmanager.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=idkmanager.com
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-99071945aa7so7593152241.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 09:49:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320176; x=1796924976;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UiAY1AsW16kxfe0HB/NNPItmFNt8ZKPS/MIOq0kxkfA=;
        b=WIviRCE6TQ/iJ5wuz2+WSnGDzES2grXoBfm0Ou/rEjoTQEyRCvU3uJMDhTAbWhIS3g
         evqXWB4boxrrQFMZJLa28sGpH5nmwvOcJV30LRonVotCdYTko9EHLhOy4IuUCow92GM6
         S3HBLuAdIMoDZ1RQMz8AO3AVUjj4psZaDaq1mrZDZNwK/bC6QR0TmUG9sgNPsWOLEEDX
         ERz/lm1aLalnKKw91k2I0jdE0WnjUSKKwcLuLOeGdabctH5ziVcQai2FAE5BBhhbLKRJ
         NXK3bUKGgH8A/8vbUzl1jQEtIpBWmRl1CWzgaDzQpLLAE3PD3kiQJ+kYRWzGCTXzuPC3
         /VTg==
X-Forwarded-Encrypted: i=1; AL+hErGmuGzgsAPWMIP8gGmjg+UVVkXEahwjfn0I2PDBKEMzpNx7Yb9rAYrDck07BRMrfklbHMg81n0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9H9w5ioqFtfbsnzILyKgxVPCCn/sWTDcoKuB0BbW/6BfLghIcY
	VyGkW9veWG4sKJXw/D5a24NF1r7FB4hMr6K9OwSAs7QdFhvhraqBm0Ys/b3TzTtLWJE=
X-Gm-Gg: AZFdTZdbQxOHZK+IuvmEilXs+KnV1dq5XIyxMVXPM/v4qaX7zsuQs9DRldRD3PeEATf
	/6Jyqk+BUBt56NFriSG2YpFeHAvuVMIJjLp1stoTShCdXj2+Z54MVSizQG0qtbyfDTWIvutWtxZ
	t3o1N/0P6oomXNYIcPBMmyl+55je2YOS6iYj8FFUv1Hfe9rlGNCe0QtfM0pFYToAeNLA/aZ9Drx
	iFzM2QpbYcMH5loqYtlfB5YOEXeteQCbyB//VRiD9oGm/xhW8mCrCBFvIG1asG76i8Jb8L/Xheg
	8D+hX98ZE7johorlp8dZ8a7XJt/GmVdRsTQF7VD59DjSGOqxinY0i3qhkMoMgqbAAiaRRaz9lUL
	AXXOiEjtbbyMyCqSQ4BisWyWlDI8T5ZmiTiB7xmlDTLF63SQ62OG89zVgFpn9F3fMWZ3nbTLyYY
	Arhyh8apdZkpdWGtO8krZcj8MkT+fvGYBSsQTUMzodnTWHrMkho38rgM8hmMqnrva8BsZNwqKGN
	WXofqGP7Iw30dwdAPN8nxGmNURnfBycgvnVpGe3froi0mGlEQOdOlcwbYaRjkz64Qf9aZO45Idh
	J7kWz2xgImyR9uKJOCdVQiArOBl0/qhoNpYNNeCQ6hmbdbOQsHWFM4fTIqVMOc5ZI1/bl2a6wo8
	3BzrQSCLO
X-Received: by 2002:a05:6102:448b:b0:7c1:7ca9:94bf with SMTP id ada2fe7eead31-7d739462bc5mr33336583137.19.1796320175923;
        Thu, 03 Dec 2026 09:49:35 -0800 (PST)
Received: from [190.160.10.70] (ip-59-153-47-212.alfanet.net.ec. [59.153.47.212])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e033aafsm43828106241.7.2026.12.03.09.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:49:35 -0800 (PST)
From: Ing. Alfonso Kuen Arroyo <gerencia@idkmanager.com>
To: Kenta Akagi <kenta.akagi@linecorp.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Ibrahim Hashimov <security@auditcode.ai>,
 Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org, mlombard@arkamax.eu,
 Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
Date: Thu, 03 Dec 2026 12:49:34 -0500
Message-ID: <179632017423.66064.3687495030163187024@idkmanager.com>
In-Reply-To:
 <CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com>
References: CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com
 <CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026, Kenta Akagi wrote:
> Provide an nvmet-tcp get_mdts callback returning NVMET_TCP_MAX_MDTS,
> set to 10. With the current CAP.MPSMIN of zero, this advertises 4 MiB.

Thanks for sending this.

One thing for the stable backport: 2/2 is Cc stable but 1/2 is not,
and the hunk here uses the comment line changed by 1/2 as context
("4 MiB arbitrary limit"). Applied alone to a stable tree it will not
apply cleanly. Either Cc stable on 1/2 as well, or swap the order so
the fix comes first and the comment cleanup follows.

With that sorted:

Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
