Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581129;
	b=iWhSl4ISLEWHDpdnvv0YHyFRC1pUBLO5MqbChYkWTA5K7uJ1BoM7KhVWwzwU7ThGj8lQ
	 aX72uP8utJhtcqif90yp/cUNFzK/wmUH4eLeZHfpxt+vCNCqi3vcFsTZC3h7Jz0Au29L7
	 Pv5Q8d+HP92C+aeBFVBWoyfnf3QO2dnnOMB2u5gLh+vxiauHiZz8G8pZRzX91UmS/f1uU
	 9lqbbZ8+BnOQS5vQBPnOUWQw+NGGLd9KqGzQEOU5PO/2OgPBptXirNFaarMwX9lNzuHfK
	 GVqbPWkim+siRwUkkkO/Y/6kgcPI0LS/9xikLVlkzGdPTKLhPJQ1jMXgEkwIphhp3rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QhACowB+4q2BHMrI8nNIJIgBj/CLkjvClOxMHoGntYo=;
	b=Y3mYD9h2FzQfuAjFSMn0Et4E0+lRrE001CikL+JTrbxzfya0N+s2zltSZC8xQc4uE7dA
	 i0NDhWjBRErQ3pZK0PJMH+q8oGv83dc2ZBux3ryw2Tv852GqWaXTl4rv3BMCUW6T02RdF
	 kyNUGqR8ZaCqRIDs+C1lB6h9fBgYv6lTFdUl6rOBXDHBI+F/AHEkSJLCo6fMTMKycKOUo
	 kuJk5oSGlUZTffQZ/wPgTvTcxc5AdnBwXip4jCeQPg6RF6EFKqk1+zfcjLs3k/KCxJQUR
	 8MIZlMIQE4aO1KILHILNt4m3nQ8o/xNXtkcOb+IqFVdQUzolVU0dosO4QtQuaf+JRlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRLaDnoh;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EA8606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 21:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57EA8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRLaDnoh
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-6821b81b5fcso4448052d50.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 13:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798581127; x=1799185927; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QhACowB+4q2BHMrI8nNIJIgBj/CLkjvClOxMHoGntYo=;
        b=JRLaDnoh0eewP0XERxIetlzo+4SQUMpFapM2dF1NfY/03GeYcG1MXWfQLxsaN8F36H
         OttOUfh+Oglbi0aXRsHwoMHN67GYA7uZxE6x+tt0QM9hQV4a/Jv0LG7pDawBC6kQ6mZG
         l8TC4iVCikSDnCIVO/C9LVbXbXuW3ReBFadfHSxonwaL6bOaGdQzscQpUqHabkssGLwI
         Usa/nVwyiMG/dtxJhyqt4VUeew18bmlMiBmRQ/wrKiEB0DFCDlxXAM5vtG0cesdrYlWW
         Zo8hLrJpl5c84/WCcBwJRwafBok2SfAGLMZaBEaghQs5uWC2xKBN36wi9e4/kv4UqQOL
         SdJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581127; x=1799185927;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QhACowB+4q2BHMrI8nNIJIgBj/CLkjvClOxMHoGntYo=;
        b=1OYsjD0nQqVfMP9IFufJgQzwRcBfz+Bwv28VF2aXd3Yb3evx9SnGkEYtM43xLsv8kc
         5UPgpLOE9kvAFHTBB2NzFUQRMOtkDi8BAyDAbt915X0c8sfs+dNLeko2mXj6QqqhF9da
         lVC0zCamSpII3jfVw3mPtmZuxiDxABip5Ljl2nXGzVvsWZfJaJpm3RVoq3YnlDnzpoMn
         xkXZ0WLfomJqePDVzGlP0s9JLqFa+XgnxTp8LHO5cLolWvmA1Ef98O/CVkDSKpUrXbt/
         flhxgo+gWzF5JInLOUI6ikjQgwnLkEbblsHF7KZzBidmUOup0RPZudP1ax2LrqWXPdkh
         xoBA==
X-Forwarded-Encrypted: i=1; AL+hErGTUarbM+Hs5B5/w3ttkezcTpgCTrDxszi4ipLtZGuq+mSHNG56XhpyqWVnMHpxn96/W0UgC2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP5xLcyY1pyp2ZALPlaQJli4xPgrQB8A9JPs0l24TE0W9UIV4I
	xCMRLKZ/en4PoBjdriEUwl5pX8iA/wa9sZ0Ac4lWBWtXSd2frKknGi5U
X-Gm-Gg: AZFdTZczkmNWwpdoyJGw/GrXszZKE0WvCVr26kMKwwdj90PezvVksNn9nBWQLl40ZfS
	0zPyuz8rdmcB6P2Fczi/xqhVOKURSQVHrMALZoenCXI+FWdAahm9LgXSNP0ud/Dtba2j41Fte7C
	DyVtaYImKpMneN2Dpf7GV9Yvxcj/GqhbjKpwKVCS7men41pcivlkFx/jF9AQkuXT4gJ0CfAFgjS
	q5yw5wD5xZKIaWcggvZnqSGnxet5ENr5nA0mfthMNh1KM2GOVn2oghmK+NCus9yRgmDggIP4MIz
	HcuG3lVobROmWkhoYl2yep3sHPyIigzEK+RZ3vAyRs52nO5kyuUZaEsrAtEvOKDrl9FWDdYS8qP
	/+PIlNHZUVPCtjH8AHzGbCfQvtlYAgj/IE9q1t9sUFAoeebzKDojpmQ3T8fzDag8ESk6aecpRf4
	ifuU2qR8FP6czrlhrnFnI0F6X2tV1k0zj6jkrRbrJkQd85b0Fkz2EiTibnyRRDYg87WF2lUdhAm
	Zr2q9tKt1mLQjhu8HlzPygHLh3mXC9GrFP07b1GSrEGvSPvxbrxHHZmzKeyj6rNK4QQvU4iTt3r
	1v/DLnXJVsd+zk0L3vdZnJaL1dy/w7FtMix+Q3U41Dp83XADa/gOysIAspo8nFa0dxhrIpsWZ/C
	zrTNWV7GEFl3VK34tMDLGRtmo5fVMLW943bSg7u7HniU+JuljXydRTpcHwCZnc8wr
X-Received: by 2002:a05:690e:1919:b0:682:62bd:78ac with SMTP id 956f58d0204a3-68262bd79damr2173215d50.46.1798581127374;
        Tue, 29 Dec 2026 13:52:07 -0800 (PST)
Received: from ?IPV6:2600:1700:4301:34c0:4519:ea06:8959:a8eb? ([2600:1700:4301:34c0:4519:ea06:8959:a8eb])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bd9b0sm14197353d50.9.2026.12.29.13.52.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 13:52:06 -0800 (PST)
Message-ID: <a1340efd-5643-4f88-bf59-c2c29cc6417b@gmail.com>
Date: Tue, 29 Dec 2026 16:52:09 -0500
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
To: ericchancf@google.com
Cc: rafael@kernel.org, pavel@kernel.org, len.brown@intel.com,
 gregkh@linuxfoundation.org, treapking@chromium.org,
 jaemyung.lee@samsung.com, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, jimmie.lin@gmail.com
References: <20261211152825.652122-1-ericchancf@google.com>
Subject: Re: [PATCH] PM: sleep: core: Skip inactive links when clearing
 direct_complete
Content-Language: en-US
From: Matt Cabrices <mattcabrices@gmail.com>
In-Reply-To: <20261211152825.652122-1-ericchancf@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Eric,

I hit the same bug on a Lenovo/Motorola tablet (MediaTek MT6835, arm64)
running a 7.4-based kernel with out-of-tree support for this board.

The two affected devices are camera sensors on I2C with no driver bound.
Their fw_devlink links to the camera receiver are dormant and
SYNC_STATE_ONLY.

Without a fix, power.disable_depth of both sensors went up by one on
every suspend, from 1 to 6 after five cycles. A sensor driver loaded
after that could not power the sensor on.

With your patch, disable_depth was 1 after each of five full
suspend-to-idle cycles (rtcwake -m mem, s2idle, pm_test=none). Both
sensor drivers then loaded and both cameras captured correctly, and
there were no "Unbalanced pm_runtime_enable!" warnings.

Tested-by: Matt Cabrices <mattcabrices@gmail.com>

Thanks,
Matt
