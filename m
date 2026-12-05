Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479476;
	b=kcqVcgQjz+60GB1soIJ/x51I4CG5uYtKrIL3hFpivlwHRVBQ9YhNvCCL8P13LTMbS9ef
	 /VEIyZpXndoCmWr1I+MFMAmrRypz9OJNoTbuqaEdso7qUhT4txAD5jrjI4dr3BblOJPKA
	 Qt3WMrDWs6svwq2Q0mL11vZq+zRP+Tpfy+dWzXbMxivI8qA65r2d5aEv054Q+sg3yIo4U
	 26jnYEtP6jH+VcgKCpECiMN6J+esuOO76kSKMWt+IggtDcAC0iJn6iPFEJ8hTG3ubltYM
	 bg2lftu4wH8QCkG30WAg0wCi8jUXaenh9cV26Mwc6w1+3j2nInBLl4GVevfFiVOIcAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=eNdAcfNRvcyZC7C9PwZ2bbdnsFCl/OTSkudfiFpjRBE=;
	b=iBz5JwBp29W7sm76l5fESIT9C7Y2QBwuOY+yE6UzrKdVhrTZkOT6Qx8t0EqrOSaXT2vf
	 xj5tQhYBMef5OFMsz/epKK3NPUmEevNnAcpS9QmLbQQxqMbx1TM8jof/QpU7YU8vGWiZh
	 iMqcWAE7uShqFSNP1WpJCSQA0H62HQfj4mzhG1g75SZf1/SA5ydDlwAIWw+Q+wL+BtJWn
	 BRw00r6f7ugWotbeyZdmLLvOHl+AnmqC1xY9Rwf54HINhSNr93QZo5YJx1wVRRmGuawnL
	 EnC19cEd4KyLtSsrexbCY8tH6nSvK4HYY82VIoTt6bFdTjNjHoKPkLW3oIqtLNOeQ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jhL1GBWl;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41A9606A330
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 14:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B41A9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jhL1GBWl
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387504e1934so2023203eec.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 06:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796479475; x=1797084275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eNdAcfNRvcyZC7C9PwZ2bbdnsFCl/OTSkudfiFpjRBE=;
        b=jhL1GBWlG6x/SHPKgIrOZ61ALY7QuUVxqsA6mdRyvxyDNabjMAPJI7Q/Ofj9Aj9K+U
         OEZ/+k4CNSCP0J/zje1P72ke14r/EcBe6QBDj/w+TEImLyr1YlhqpFqZcuI5d7R61ng8
         OpiXXUV2r5T3FM+kYUWLargjGbvpGJP+TqqvxqaPpP/ypqoZ6AAgJbDpGEJWTIoYEAzx
         +yPzHkb6OUniw1ve5iZ4hrIva1X2lLDUPqpKPfptQR9pz1LhgJVsTkwa/QhL9eE8K4Uk
         KNADRevWG2jAIpwXjLkUarQMmvi8P3nxCifUS1tHxJ2xTbAAMg3AC+qhJNnnqBm6TM5U
         VRaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479475; x=1797084275;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eNdAcfNRvcyZC7C9PwZ2bbdnsFCl/OTSkudfiFpjRBE=;
        b=ONHUf9mvpulaHyShLDR4hiisoDzXDl1u1rld5TCweZrMnQNPTzjsPFuaSQx1xlDDLh
         +ZS5Mkctsw9GXz9A2cbwvcW7M9pJTFQMssCCHxO2fFLU2KBhtHIlHm+MjfHFQePpMQoU
         Lo/ClXGFso+nAZQdF7TiFvrLc4eQmivDIi0FFpPHkAdio65BONdikfvrFhHh7OnaBG8p
         nn+N/U327srZyw28aP8NscpAKIlcp6Z2+QG3J5QK0xrPdUjh4Q70J6thbcGcKbU9ZC3X
         q5zh5FWulwv5Q2zJ6oqqaVqnZsTyu34epWh7X6F4+Pv7buoIdKoFrBJZJzRDlqe/fShe
         kc0A==
X-Forwarded-Encrypted: i=1; AL+hErG4OZm0hSo6OczPLeNKgEJ4lUk2JQUd76qzfB8HExlxCuvYYLF5Yfor2AqUHg4Al7pokFukvKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxyHU4GsVItgz0k53VdDvJ3Lass2Wq5my3ABvPjhlFHYvMu9Mp
	y4J7txZqaUG3dRgrzYOblFfhAOH926lkmpSJxaIeijUWQzLKQDyEEDbNysyGgESlGAw=
X-Gm-Gg: AZFdTZcCDHRg05KOIaDUeSWmHDmNdmngmAxwqsmBngh9ttCFl/EjZD5H2pNbYG0XnyW
	inI2Ru3tf4m7YIEjzgbQmcppiC6jI86D3p5KAcCAMwhyLaPq7xfeYLxao54kUW6YJ9yZd/04fn8
	7l9XsI3Tueb0qm6Nf/8aTuxceHQRMhTDYuesx9P7oNAAFXBHZzp97WhXW5kU5gH30raBWtbdcG4
	lxav22IZCpwLXyQSTkRsPIUE0GERAQQbVcgiW6jc+UYBfgq2z/rZjbuKi4GuyDH6eTGcJ98j1gP
	eniqy99X2jem5Pmyp8b+GK3UoVXLGa/Cp5xh5PKxYSKi4IoP+DkymF90BSAev5V6Y+/m6w8QZ+5
	ETn9s4CJqy8toplHAq4OINAxXtq46R/z+05+FUfoizb7zIBPlaEYvkko2v1yYWGonfl1infu7Sh
	wRf1hirnHgn2vDzAdmTSysTJ0RHgljdY3GB5f5D3NATF8Ndi266pzH34as55VnkNG1SMGPoP3Q0
	+GdNCQmXnhH0rx3RjtnQWx70gS+Ey3vVsLUb8h0pghlQZXA/H0zLf1U2jh7grH6d4U9E3e/N2UC
	UpZmsPo04cHo6hznFaDIkO3fH4zsZSC37WSrPqApOFwfnKOhum4tglJMGnRgdCmmugnQ+qZvfyM
	sF832rNRz/1hbpkYdIPdfIHyryc8iMtXDeq/mxtlDJnhuewon
X-Received: by 2002:a05:693c:62dc:b0:386:c960:278 with SMTP id 5a478bee46e88-38752154359mr5232182eec.17.1796479474686;
        Sat, 05 Dec 2026 06:04:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm27548551eec.7.2026.12.05.06.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:04:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Mikhail Malyshev <mike.malyshev@gmail.com>, 
 Felix Moessbauer <felix.moessbauer@siemens.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261205104926.1213768-1-hang.zhengyang1010@gmail.com>
References: <20261205104926.1213768-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/io-wq: don't change the io-wq CPU mask on CPU
 hotplug
Message-Id: <179647947389.12625.12311286934873329999.b4-ty@b4>
Date: Sat, 05 Dec 2026 07:04:33 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Sat, 05 Dec 2026 10:49:26 +0000, Hang Zhengyang wrote:
> The io-wq CPU hotplug callbacks set a CPU in wq->cpu_mask when it comes
> online and clear it when it goes offline, if the io-wq has a worker at
> that time. Since commit 0659e44ce739 ("io_uring/io-wq: apply the current
> cpuset to new workers"), that mask is the affinity registered with
> IORING_REGISTER_IOWQ_AFF, or all possible CPUs. So CPU hotplug changes
> the affinity:
> 
> [...]

Applied, thanks!

[1/1] io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
      commit: 9eabb686b85ee4e59b988fa8a593e102e2cd2547

Best regards,
-- 
Jens Axboe



