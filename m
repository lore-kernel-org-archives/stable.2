Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418575;
	b=SXbo2uf+H52usemN+7i8piAwvPmBHmCXx8JICZXx5VsbsyITNtBDaup6Zv9aGO6TWnCI
	 aZxYtY2QudTbpn2WH+T3Qqr1/8ATIOFGaneoiVNn7Mm6yUqKXsEZQOkrMfCf4DlN6SUG9
	 hNlvJhg7Ts5ORdTE5CER5fObmEhJgp/j3sfcaqqOyoyAM+eIeX7b+B22eSdAESVi2bs7X
	 Z+cdU6l5yPvs7yWhVH597mdjb6p29wbYW1q0G4s2ChgLmCEIwmPEUVxxMrnyrTABNzFyM
	 VgElYXYx26EsNkm7D/6PNipgJTgCrHDjSl/Otjb2tY4J3zJ3WQyyQQDVswzCljhV+/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418575;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=K/SOvWw7vvmx9sMGOYtQBiU2fIzA1El9vB1zh831JvY=;
	b=nxjEeYp4vpgmlaRiy3DvPGkrbjdb5LNeMb8NwgakxbMKU3LL3AJpBUckWNR2VXCwEBMd
	 000D83uN22bOpxhq9nQKft62AWjr4FgejPCCl+1mni+4z96v2xngjeMt4xcVuw3RLclQi
	 fIbBBZfF39Yh3NfgzVxiog8HkP0kKsmMI4TVmS82qopm6SaQ1mIomWKT/hMMWHD1Aez6h
	 P+6S0H3UWFE6OxJO7WOA2auX5cP9MhXKN3HizTnnFXfYzeIjOZjbS16wgzzNvSNVqFQ1k
	 jfcb3iBITJ9YisoMea7a7VLGiWe4nQwLi83Q/vl9HyFGd94mz/7mmxUoCpYH7wyFYcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07217606A335
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 21:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07217606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f3.google.com with SMTP id 46e09a7af769-8459f7bc7c0so611533a34.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 13:09:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418574; x=1797023374;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/SOvWw7vvmx9sMGOYtQBiU2fIzA1El9vB1zh831JvY=;
        b=MmsP8IOZk1h8iMzX0r3x5tu6Dgb5Evj4NSkQfJYgpY0JYr2uS4RkBfoSEFoli4dilP
         e6hdrlI3/CZm/06i8SGcBmhHzA+lM9esetENROpObyZg9yDVAtHo0T6TZry8d+jvorGC
         L9COwS7KdmKAOjMDI2GElKMFgVC0iz0c9IpuZzhBJCa4RnXhifiQUxyqbRGg+p8hoFOV
         5HCpmy2eTVujexrOJIDmtiW5s/MKeIDfVdQl3BKznPprhmRkiaMz1psCtee41kwSyTx1
         EcQma/gMvfsLqeL2PaSfbkv3EAolLhyuk9adOzx82jCN+Z3jYMJ8yISTTdkRCFyssC7M
         FOwA==
X-Forwarded-Encrypted: i=1; AL+hErESOQmu2sK5M7ebLku2B0n0rkK+WpJPFuJnXnAhmVfN2ZJkmtlsUMEoWXACdRsiKdkeip/WyyA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vxOiSTNwKimz94RC4Xi4mWTvMs8WGW3+GJbGUQE31BEPkH+P4
	X7ItxT5oTaTGbrnbxchOK26CVG7vkDmK1RCsUH2Q1QhAr/eKgrdCjy4H
X-Gm-Gg: AZFdTZcXS28LSx9erdsgS0ERWfhBhVxBnHyyRlMBSNSoEUz9/jb6z/PQkxrQ2D9tPHH
	28fcVv6b8ZnYckQ9Qwn+IkKNj7ybGcDPJWRo2q6pIrDNMiImu+UhY3A7HptQjonIn4DtDsjSzTS
	Nvqf1ZWMjCVN58cJreEyTmHZM+bJXzmKSZTi76ZKjwmFjwA5tj2vlhxgxHq/nIM4CnNEhMC79ez
	/MFvRtTKX1b/ymZkXE/pVc5pDfgqXFC3VHamtNe7y3zsQPzH0EroI1yLDvBxAJe6yQ+2yGv31/t
	A426m2e4KsUSNBWrO4rJIbtDjeTTy/TL96Cn4LD0ZMYO0KnSH8ZR54p7DQzHfkaihT73MUfYOYJ
	NEY8JnOXctF09ESbJoNH3Gc/jbBV3WrPRx8GFJ79S9xauuDWBK68EiknEQ/VkCwwScL5Db2dtf4
	3m1LMnjtRMjd/0ElkyX5KxHRQAr7MZMaO248oKWCYQWoz7HtLw4YdL+wizxX1gZujPJ0ZWFfYDB
	9K6RYw0SoAGcdDwm7lUGh9HOy5oTVIsheUj8tLewzmrtOn7CibDkHGpNDjIh4wA1l461JQGBPIs
	BJAm2EdWCqH2TXHXtdGqAH8j
X-Received: by 2002:a05:6820:1c87:b0:71a:ff0f:27d3 with SMTP id 006d021491bc7-71bf20938a5mr2701730eaf.68.1796418573958;
        Fri, 04 Dec 2026 13:09:33 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:b777:13a9:cdaf:56a])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm2940475a34.21.2026.12.04.13.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:09:33 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Vaibhav Gupta <vaibhavgupta40@gmail.com>
Cc: Bjorn Helgaas <helgaas@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-ide@vger.kernel.org,
	Philipp Stanner <pstanner@redhat.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	=?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ata: libata-core: Do not use pcim_enable_device() on PCI resume
Date: Fri,  4 Dec 2026 15:09:29 -0600
Message-ID: <20261204210929.1556916-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axMPQyzeo9g6LTfE@gmail.com>
References: <axMPQyzeo9g6LTfE@gmail.com>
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

On Fri, Dec 04, 2026 at 08:06:43PM +0100, Vaibhav Gupta wrote:
> One good starting
> point would be to test my patches on a VM via QEMU device. If you would
> like to, you can do that testing.

Thanks for the offer, Vaibhav. My setup can only emulate the PIIX
controller, and I'm afraid I won't have time to take on the testing
either, so I'll have to pass on this one.

Weidong
