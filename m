Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831555;
	b=36QAf2N5611SbQFAqnvlRc7X1VDT2Ffw57u/thZeorccoo0lCGXoyjc2egUsWgYYndc9
	 IeaExQIA5E5Xvb28XZW6LCQIFXxHTWmEdkWi44xAc+nAsWonDvIvdGwvFkLIBfOIfVWiZ
	 H+Tep1eDMY1TSI5Hful+iPJ2PlTxUHT4JC45qWLon6VxNQWAVrJ+8dKybCMB0eSojGdXN
	 3Pf6s397h25ISjVSIKQg642hPbfaxekJ7/Z+hiGEcj3w+d/7DLjHMYH9LNRuJ0FULZlMI
	 9Cx+j4qqvkPyVFE8OnQYBggeqWqkmw8SkrnjkYLcp2eA9mVAFWbcIj6oS9mquyYE/6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
	b=qickk1Zv44PXg8HTX2ol7eqS6/8rAO3i0vzOekKBkCcubk//lz4oMZRRw1OLUvztvR34
	 +p7aT6pd4AaW8ZQw7VwuT39Jn17IgoDuBem9JeTidIAaD2lPLZtFMwS/bsCa5sPErLgpD
	 I32Y3IKIqNflZzImhtURIL9mchmzZd8oE73EUklSfFnyGKJQ38FZo/ZmuAM6GPTZnzH7h
	 6JG96lHkt333/wf8BlpMYD68UafujJbc5ClyRyrDbEMtXnrrwAdjtKwB9AG319ug1+Tkt
	 yEIVHNGBPT51By8QFHhMXCAwvPflbjvvecYKj78awX/PwoOBAUzmYFyHXCMymoakCYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWlMcRwm;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760F8606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 05:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 760F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWlMcRwm
Received: by mail-oo2-f8.google.com with SMTP id 006d021491bc7-730cf8b59ecso18717eaf.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 21:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797831554; x=1798436354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
        b=JWlMcRwmQCMU2SP7zuzPXsY2ZcVR947RzXqXUONau6nrcuyLOG6BIrlhY+QYjTemRG
         +bZ0g7JHFudh6AwLjwhtv/5duWBzraZ3/S2wVvFaJmGf0r6iWtc00FVucBC/Mp1WM9id
         hx2cPw+Dan/XMSZebpD+m6oXhun0BkM6NL2fv+0Ngq7CgaGuoGTFZJGiwdLs5grA5mnd
         +VRugHKu1hI9WGrLa6/VyySg3XgKwKB02TWCEa+LJ8eJ8vbqJsVYylL53e5GrXPD7Skm
         vfZR21zWYPPZ4O+jmHa13z0ehFS/oU3NXTgINRqAOY439ztqYWUlsUaGACPTI2Hytyyo
         qoxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797831554; x=1798436354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
        b=03wmw5WlnXcKRTdMz4xn11SK+M47j5VIIdNkntddcG+lIxusffSS6IHoDwhn7YgRYy
         mfZaTikLeHHryEaqOl7Z6ESjyY5P57n6+CB3KRsUNwUd0oaze8Wp2Hf5fB0ZS6PgaphL
         BWwQFghyrNQvfaCN9IM6ND2r+UDjbWNIHnZSXsSG35iTQGeGebbSrD4xaurMjBMcyujr
         ZdDpAqcm/3b2ikHNMSp9ctIrsfLOn6wJH4zyPznAvbt80QNr1htNygPV3jmxFFq2cLN3
         ffOWHrw2tYQrmJWIOexEETQQzNZCaeiHmJrPjmK+qO5nxyDTkj2Vu8yKKu62JuwEIHWX
         pR0A==
X-Forwarded-Encrypted: i=1; AL+hErGO0FVpDfkN/MXzSxEo6CNyoth1+eJFmpfQ3HgX/sZEMUtUuxs0vpkqgbX4rY5G1XYLMUrKRrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7WLoR2yfGbaPsmAvefOhGBtVae/CyBMNql+nOC3z3PTUQNg0+
	HGPgEzjuHrEVPqZc7cq1Gh6t/PZKLl1OFNCCpF7CTYFIy6ab0sfRIC5H
X-Gm-Gg: AZFdTZe2BRnAdBk70PVBWDIi+0bOstiARg7K0mxLqQHzBtoI3BSJlM5Q3sivjIzLWzn
	Mk8zyjN99ShAG8wlZTfMSCN1H3tknUILnrGq+6NdiqGVIoS+1qhKyH6D0d16rQ1WUzJ9CI+hIKS
	DM4pCheRAeP3Tc3OGRkXB04emcKL4J1mezD5wncN2KwDEk6l/zA/xXV08Ri35RNa7s3ugbWWttI
	IMBDILgpLIhf2cmPb87i2hsY5DwTsLpC5sULuA4WHm7iPg0aNTaRikc0L7c10sVQY0KXBlUhxbs
	p1GC9QMGyJvZx3wAwSrP8yMMFNDyeVZGCUK3TqSR3zt9oz+8DcwvBmJhSxZA3Uzr33qGpQ594Ln
	JIP1xwslREmW5UbMeFudY0lejmxd86YIohfo/UVxcwQ5FZVjkkniETmx/Pc50nybypx5vVgNyO5
	VSh8YbuwcOm4oHHEI52C7bNMC4DoUFe3kO8V1aAO0Fh2X3nKB2o/tDVV76VoH/u2xvu9utuiMm6
	estdXm/AuGX3Ryh/20H/fxcXmlPmiLeYDpr7VG733OUmDRfXaxAVV9Gtvspb93TQTv8VUol/Zc7
	cdNX40mvBlyUacFH69L0KfVRTNK1FeGVmpPAM9F2ruvT5VR6HbzCJM0T3hxrgApCt0xWhzlBPOK
	G3Sc=
X-Received: by 2002:a05:6820:81ce:b0:715:21d1:b87 with SMTP id 006d021491bc7-72eb458058dmr3480930eaf.0.1797831554445;
        Sun, 20 Dec 2026 21:39:14 -0800 (PST)
Received: from [192.168.0.118] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm2263833eaf.8.2026.12.20.21.39.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:39:13 -0800 (PST)
Message-ID: <6e4fede9-c1a3-4159-83e7-9af130457e29@gmail.com>
Date: Sun, 20 Dec 2026 23:39:10 -0600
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
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
 Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Priyank Rathod <rathodpriyank@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
 <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
 <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Krishna,

On 12/20/26 9:29 PM, Krishna Chaitanya Chundru wrote:
> what is stopping us to clear root status with the help of quirk


Nothing -- that's what the quirk does. It clears Root Status from a 
DECLARE_PCI_FIXUP_RESUME for [1022:14ed]. pme_poll only came up because 
it was asked whether pme_poll would already clear it, and it doesn't. 
Since this only happens on this Root Port, I can send v3 as the quirk. 
Thanks for bearing with me :)

Best Regards,
Ryan Brue

