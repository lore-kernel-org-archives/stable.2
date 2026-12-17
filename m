Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466437;
	b=qcrbSH3YCbszKsjzj3CTXw/Wb9wWcKWKr9d4T4aJSmCQeRPJCrZ2HkNj4JrtRrjLhohr
	 zm3SI1VN2GfvDoOUtmiZNkgrFNAdn40l926InCAix0WFXh/GuVRxPgsg8l3mE1AZ239jT
	 GFWwiSm2MYFdkzUFsVk1nNDcvjP3n02bm7qZQAHhsrNptFnJcr59rw5di5/eAmlfMnKH/
	 Js2OgzWbZMUjlFTrVCBV6HTvr/HAwxO0Y2vJ17kGhQO5mTt/WEH8IVXYxGQWY18pSHj01
	 lVXTHO3zGIg+Di4SNzX2zlUQT0ZMDldF8RUyAA2yxgBNwIjq3+8IW6mXzrD/Yc/LUtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GCGODWH+GF6xdfuKe7HVnL4Cgts4ADE2S7PeSjfxUD4=;
	b=1VoPmYw9IKcXdsuFKeWgphK3t4K3cets3UqpcUEB7+yHHDq1Un9y5ofDozVeYcxq7crP
	 zVYjk5hm6eArHA9XfRsmnhCj7V8TnF3mt/F8/btDwiNTjAFzP9qCTsAjYiE6qlBXlhPss
	 VLpqSVm01CY3w2JivMPDVZVc52bVSgV0sboodPF4+gJcd+bPjtk2pVB8YliPOT2uZyGue
	 fMNsGPUoQF1hZGX0r1jxFU+ooHO2ukKjYVtG1/j2tvGBivbP6vRkDzYtWlcyTpNm6S/58
	 Oz9H2T5kHJCgFgS/DWh3fi3no8X2aAHvFOh2zIAn7ClZyylKW9VxUwS6d6w7IDOIspA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=TW2HkxFW;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2BC606A321
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 00:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2BC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=TW2HkxFW
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so5271725e9.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797466435; x=1798071235; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCGODWH+GF6xdfuKe7HVnL4Cgts4ADE2S7PeSjfxUD4=;
        b=TW2HkxFW8SYQ//pIFziXojau8Y/9ZZPrWg5qD/r9qrvIIy+O4/auL5X591DgOTq3Nd
         Clo4jNAC0ovJGVzX6kbXFqN1V8BXB2nbhbcMy3lALA+gmg6c3ObbJaV5F4y1fHT78O6J
         i+MknuNBhJSpc/OjMd7eN2ulFNWKBQUelYRJu65+3vhKy47OmcRGqgzQrFBDtwyqVCCa
         cDI5K99st2/2B+061YeUCA4yLg4vbaRvRAqZrf7cC/YXE/eH5LoR64wHbZhJRMrfG0/R
         ReDq/GtFLAYqc1N6sjCm/wCSCiWUhp44wPc52EdXjuCYeKvycT31iVnT96TFnnOo4E5f
         YUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466435; x=1798071235;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCGODWH+GF6xdfuKe7HVnL4Cgts4ADE2S7PeSjfxUD4=;
        b=H7fFGo620DixzU7LLwKS2tyxcetNobwqSVe6kYq41pBtknk80flbb4ogoIzY9r3gjg
         CZ608bT9xq1ypTkkZeGkCVAq5kfij/B3ng/KKM5uJbdKuz90nfkrk2y66H88fIGN00kF
         GESn/eLq+lCqqciO4PZ6RB3WGtt8UyfdBgeugTedj9aGyTK35arGQ0BWqgYRTfMbBjm0
         T1Wsr4nPoh9hIrTUXdPxcDlSxtL/1wZDRVz9HPs01jpo25RLqa53j1AelkxYpuEo0kjA
         MHmqQHlu0tmkvljhceSl5wTi4BOHw5kn/EO80f7nnBXX7tnQ4VCnM3cA9Txtv9Fg9ME0
         f6Eg==
X-Forwarded-Encrypted: i=1; AL+hErHcymb0kHT/UveKYpxvDR5usdTwSNHdrVkzNklVs50bKwD6aSkapyAIZqZjs3kYRZ4BPdrMDE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdRjCTSh3cZgTNB0eCx0FQ/i4Z1/r7b5ARozdh1EtukPludl9h
	lk0jg1RyIHdX3vO9EdXDKq8gCxp80WJO8YvZaEXk5hKX+1uMwVqiW5yA8wliPoAvyE0/2jRuXl8
	0Sn4H/EM=
X-Gm-Gg: AZFdTZejM3Maqh5cO/N0dEIC7WiSvPNjGkVSLyE3O9+M6QKd7gs5/64tKM1I9s5Bhri
	uWOEY9Kit17usHxOqHldSwdhkGKLbALmNNcHCBYBJUweOj9vtxvaT2GkKwxirQPrWKRj9W5mH+Q
	iVPkJ+2MX/CgcBKvUYrV8/cGv1/d0AzZPVlyPfewuPqurcU7EEF5KahuAmtyAvfnv1khO6xbo5H
	gSNZ1AIpFWYkGmDEzf48ApIUQvFpEZtDnQLJ1EUm1AQhjB/5xInoT0IoX+YZa7OQZt/oSSth0B3
	Vl2QReNYD3vyVq77gtT6m8GkvYsucUeuqRB+cfXyl6Ncxcmycf6Lwr8ztjAoLIM8Qxmg5BqBmdA
	sgUaqEDekrh1IlrIg4A5HRhLqKPgycC/I8RIXX2AYr4VkERiQOH60HSJHvzKEWwQBvQmqaMQFjc
	kVBGDJCv+vX3S2GSSAEBa0qfORj8RDD+ecVxrvAWttTNRKfaFklS9LlsG4plHLoYu3I+d4yYoFq
	ikDKf/hibP9xqY9jF+iW7b+yMmSNbId2Oj9vPwjBIvZWpa6jdtdS8hb3PtVDHCBHyBTpD7DtBy1
	JWbDGwgnBeeJOf6dBqI3SCD3xo+V5j1Nhnp0x0KGJxem0tcqkjU3PTabjsmgfzS8ARpRSnUYemv
	iUCOFvaOc4rkWXl6w2V702OaMs67UQHu0J+MCJOvNpWRZv6HcKI6rwnKa+59qdYtbwT1CJeUMRC
	6EiMHKPzo=
X-Received: by 2002:a05:600d:84ca:20b0:4bd:97b4:bf3c with SMTP id 5b1f17b1804b1-4bd98faf29emr26792245e9.1.1797466434827;
        Wed, 16 Dec 2026 16:13:54 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm37007a91.16.2026.12.16.16.13.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 16:13:53 -0800 (PST)
Message-ID: <2cb89710-4977-42d2-9ed0-02b203dc62a2@clyso.com>
Date: Thu, 17 Dec 2026 01:13:45 +0100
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
Subject: Re: [PATCH v2 2/3] ceph: validate the split lists in
 ceph_handle_snap()
To: Max Kellermann <max.kellermann@ionos.com>, Xiubo Li <xiubli@kernel.org>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261214110600.3744103-1-max.kellermann@ionos.com>
 <20261214110600.3744103-2-max.kellermann@ionos.com>
 <CAOuZWzyYQ3rcOb5o1thg4XEhHUrFXmeJ+SoP6xQbiwnMCN=UOw@mail.gmail.com>
 <CAKPOu+-oi04y7SYUX8zxUsEy1fJ=KUt9P-AO_T4e5g7jWJsy=g@mail.gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <CAKPOu+-oi04y7SYUX8zxUsEy1fJ=KUt9P-AO_T4e5g7jWJsy=g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Max,

On 12/16/26 4:51 PM, Max Kellermann wrote:
> On Mon, Dec 14, 2026 at 2:22 PM Xiubo Li <xiubli@kernel.org> wrote:
>> Two things, though:
> 
> Both things here are older pre-existing bugs, and while fixing these,
> I found many more old Ceph bugs, turning my simple bug fix into a
> rather large project. My stgit stack is at 15 patches now. Sigh.
> 

I also found that many new issues found are not introduced by the 
patches themselves, in this case I suggest to sent a new series to fix 
them. Else we will need to update the series again and again without ending.

Thanks
-Xiubo

> Will post v3 soon.
> 

