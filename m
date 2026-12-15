Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379015;
	b=P+D3jPHorEWnJsx35YAfBEOed+xy45I5rn9VYHY+pbjLsR9T/9MiS1ozGFLz6sw6zKfA
	 Q4oWyjt/mcWh6lWDtuSRpGKWL9hoDEYgi5wLpEx03J6EFM9peZ6dPy6cVKbuxPFYkflpt
	 X9Mbi+A7NIUx2uzDrT56dl4mHvSVaHGDx7RkMzZ7JYmiHxNJ/Fgm1amoKCzl7nJcEl/1T
	 dDTo25nZ95hJ6mpMMN7VBk8Ga1XYQgoCzrHLaNIe1UEopD6NQYl9AwDCd9rW/9elVwAIH
	 paYoTdMOsBAuRQQ9ThqhO4eaohAOy4bJ+Pj5b3YMn495lbDelvFtkZADyiAj4swin7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 In-Reply-To:References:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=O64jBJqwitg3nix6Q/IaqoukQ4ieajCSPhcwyENJ9N8=;
	b=485v0eBE9G2pNOUTVdodUy/tt+r1f742F+DGLZWdYl/XRQNpo8bWQaiBA4fjq1ynKNOf
	 +MLqdJbOypdZ0r8Aznc/L3wR7ZDu+dR/dtVKjVS7CskIf45cdTs5AxYSbE/TWZmY34sIX
	 pn08F094pyCQ5/j+X17/Dbkmu+vLLbhntpC5S6rINtSXrgOJKO79WFdc8K9zuM7ohE39p
	 Nesm45r4xYFj3NPiYv0qlcDqZ502rkyHli9ZyYXNpnyb3cdzqTrC2k+D7gdS7NB4OrvOF
	 0LZqsG1+4nlwKo3IqIvdoIbeHUwiVpp4VwvUHSAn5rjqhbCO7u1KGvFy6JF2DSl4DPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NGPVu1EY;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E945606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E945606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NGPVu1EY
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so2569766eec.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379014; x=1797983814; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O64jBJqwitg3nix6Q/IaqoukQ4ieajCSPhcwyENJ9N8=;
        b=NGPVu1EYnFK6pEcXj+YkqI175OKDxpwEuK0OFIVNgmexs7V7cb5yJCf1Q5IikHMlb3
         tWhRSYbS7/39w103hyWJk0mxWQR+esb/dthoM7HwQg8fSBGHUoLWN2868b79COi3OPBT
         9/zAgJIbPLOM6YaFkEppJbaYDIF/BkzjXYlWSCOdDYOedJky5A5fedcrw/Zf6h49lA2Q
         Xg4e+yEJcAaUr/INs0GwhJIG2bKfBKsupm7iAqmtvLcrkgRyrEIjVVOaUoOC/f9UvXFR
         N8D3TXGgYiXW/MeO6b3ox31xLHwJflsSTyYy6P9NqeeZe2E9HqCmuTG53Bqw9gzhOL5s
         9pdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379014; x=1797983814;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O64jBJqwitg3nix6Q/IaqoukQ4ieajCSPhcwyENJ9N8=;
        b=lkFUHoSsCINFJ3NaPz6aY8jDdcoIeDlL69C1+3v22LDeOIMkI5w630guZ5BhCxiG5N
         SB86NHcmMG22MRg4EcKOqp0aN0GiIwG4nulVkLlyMRpYOOHQKW9AmNPnCk/MOth5xFFx
         N60AcLylIWMg7eIK1DlKBQPG6lFWgIKDfESn9JYDEWPjaSqFyTVbBa4B3ROhT0iVHu46
         MY85OO27UKeKQWK3VEtd7v8DxyIN9hFOVVvOP7qKr05XoNL2AHiSSkI3A0BrTd3ev6mw
         mZM0zqyc2Rf1K9zY5o6f4FW6doLasVPIws3s5q+IYlEUqgSOmE3kTUtRrSr6HvqfdNP2
         R4hw==
X-Gm-Message-State: AB4q+uHble7/iogIHvrsY+HlPxthNK+lptef1f+PBUvaPXMLPoCYQ3FT
	nGTIWdg3Om0JDTt8q0uIgdXgn/lqTwsNS43GrMs7zOBvPQjZrOb9cIadav3w/agG69g=
X-Gm-Gg: AZFdTZdeu3t9ffyEw4A0qF60cBtWR3j2x5vf9f8bdG412MjQd7kpTgd70PZnWwfMOZX
	EljNPyHWw/q5JLu+FiowTDgW7gYJsXKskvw8dD4MEufLbjYIHuRpD/WrcSxE/Im8IQpG9yQdGRz
	2VzzGANSOuMfQVDGkMW9MCox3z3v4FAcCbWye9UXEDnATtQRv54AOwUt0RzTTKwgccTDTMx74Bo
	yUQpP51FMZooo3jIytwHdcIho3HWx+/V2Gdk8LHuhSBt9GYZKQo+AEUDQCdBRnSQQiJUrRKVoyO
	U9R6+uGfL1FE2ukv+jJCyI+b3pqmdZQKFTWZ8C2FPwOuVYuaalexsyjgETF2C452r80/xePt+rw
	9QuCAo6txqdM4ntjkprIpjLFAyP66SbpNUp1olVUgscD0dQj9/FYWuWp8X9JmfrGLm4JZn0Rwh/
	vXqLQr+ISZwZmYnL+kldx4Wj3ewmcK/2Z+mzFFkpMMq7fYANqsh2KI8JVv4D6Bi87JlizlkHuZS
	Ql0JB3qEjEehWtjzjw5EFLBsF3iTA1oWzd/hxFtbqaI8ZArZwDghNI+U5oBKnN89mV/ws75u/mR
	F3v0/PiOZdjcoxPte830V1HUPsmPYeL6XyrMgaI5bLEQtHyRjF+T7wfESxu65e4YcsnAUpiIQGZ
	TLTMGd+p/0+Wr3OpkG5o=
X-Received: by 2002:a05:7300:7fab:b0:389:e2ab:16e2 with SMTP id 5a478bee46e88-38a545dce79mr1338707eec.11.1797379013751;
        Tue, 15 Dec 2026 15:56:53 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm8726275eec.8.2026.12.15.15.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:56:53 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>
In-Reply-To: <53a37079-22b4-4b81-a3a2-c79b35193c4f@gmail.com>
References: <2026121557-treading-starting-3642@gregkh> <53a37079-22b4-4b81-a3a2-c79b35193c4f@gmail.com>
Subject: Re: [PATCH 6.12.y] scsi: target: core: Compare all six ISID bytes when identifying a nexus
Date: Tue, 15 Dec 2026 20:56:40 -0300
Message-ID: <f2591d42-6840-4556-845e-717b75d58ddd@gmail.com>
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

Please drop this one in favour of Sasha's backport, sent earlier:
https://lore.kernel.org/stable/20261215204009.2130526-1-sashal@kernel.org/

The code is identical to mine, which I tested on 6.12.113 with two
open-iscsi sessions of one initiator: RESERVE(6) and each persistent
reservation type gave the same results as the mainline commit.

Thanks,
Ciro
