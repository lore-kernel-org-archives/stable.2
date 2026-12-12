Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091288;
	b=lBkrzXY48jt0Em+iwtGQ8P3B1ozq0AoG6xyxWJBRWe9QKm6N1/AHY6Kh5UuzB/pxx/Ph
	 2nN0I5nbfDFPV0EecYTw01xQu5/xMrhO6ORgjTKVkdjAUHWvO9SQrBprmE3IBhseaktRT
	 JKqOsJCqMmtSwJmtiUx7U+4yqhqhKOZb1dik58uRPfSdGLnZVb4jEl8CEq/wOozrwEub6
	 dlAuLplhEUCikhe1xZduL4OIPVYSW2lfsGUJOfM4BaGjv0xX9+KpQAAO32e04SG6kqOU8
	 rSkCurv7XKQThDVAun1EJEWMTVYJOZC+lJ1mqhLA7WReHIkJRl9eWri5acGtIfOX8jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=ynnELAAzkDCTfvfcC9K8I2Pp46JMtaAO5AZkMdvmP6Q=;
	b=22E7BXOBbYgD1ADiA9LEZ1ln3yYbk9wYnPkCrMiGkP1iG8jq8MCzCWmD4km35O+eiy4S
	 HvVP0zHHFwlhlTz5eLHExCYDtS/20tJdF65g7WVi2mxbjbPCT4ULFrteUFvsq8C6lC/Sy
	 YodoQaJDl3sH1dNla/FClkwy/1IeqlRoT5tRIq/5O8cB7G5U6Eha6rBDvVmWj5O+4QpYg
	 a3ga1h8YTlBE5AnNHw/2fLc/jW+inxNfPTv6IB142ifhQYT1CmiMnjuLxf7rs6clcXnK3
	 kCpAVZ4EEQzLsgCpkCESbtdTsnm21B7NYLfG5ViZSlE2KtXfBS9tTknr8iRPfhz/4yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rwyvhyzm;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAC2606A32F
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 16:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBAC2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rwyvhyzm
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f0440f49f4so22563475ad.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 08:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091287; x=1797696087; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ynnELAAzkDCTfvfcC9K8I2Pp46JMtaAO5AZkMdvmP6Q=;
        b=RwyvhyzmXi6/d+urKCWhsTPg4ao06CIySbwAMCYNE8viiz4/4DYhoSMYAEnpCz6wrs
         sWw3Drp46IyllZiTk24EJ0yHrmAPDuJZDxIFdeugoHNRcrJOn/ll3cNrNx3ZMqpN2VCk
         gZ0ds2MQj5yJFOsUvx24Lb5NtztTe49cbPvhEDK7BpwD0WBsnWKMRop4VBijgsDLIgC1
         g1CYst2UyJD2SUfsO3pVftgV6uvwml/T8Fm6Zebc2NaXdRK1o50swliu4raVen6gZZmX
         TCzStRgNQU7gf8xZwyfGLgsIy8BVbYwCE2tt1NTf3L+TZDkbwPjFEta2reFolB0Jt0eL
         82lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091287; x=1797696087;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ynnELAAzkDCTfvfcC9K8I2Pp46JMtaAO5AZkMdvmP6Q=;
        b=J/vDlOV8XgN4A0mMMrG5XkQd7b2caOwfEYAPnTsuRJDZdse76ipbxIjiqu0ZZUELvx
         i52CtKEap5qud6TCzXcubSnXC55xLaq+JYv58MWxbfhfN6iO6/C1hjjsUzTa39rvSoou
         T1B5UALnGs99GxylbTZDTOCIBxsTJ31a5fvuEvSNF2Iinq+QNvsfX88zfybQF5KXVY18
         7g9+hUflWA3d9aoUStJhPo+gQmE/e61jcJt3rf/uQB8ezfdzWqU0a7Zeu+BlydAfAvAy
         MabGGZHoDsXvZsYvLyW7EN6kDv/3d4mcdjAL5p/RY3YUMEdU2JNqjOJF1kL4X3DxXU0i
         EP0g==
X-Forwarded-Encrypted: i=1; AL+hErGDnOz9+Az1Xwp3d3ClOu60W9aqrEHDkwsp1Cnw37sNTXHpWaFUJHmAhzXu3IUPtS2ZXft7dRY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DJiP0u2Xo1cGhhL18ufzxxr4LqI6Ts85pN0oEm8JNw6U/fxbe
	S0SJQb2oxEWAu7F57hGOBSd7QjTH96NJWSeFUgniamxURy1Rs4lE8SjV
X-Gm-Gg: AZFdTZdlbtox3tGGzl4DY+kd6wQXtTx89i+E5K4U8/atm32YnY1qqxXLXS0Xmt3FGOn
	dWLYpHzcl+v/U/3tXxdq8aRJG0DuphADhIMgN/Yi/V7KMrd/AekN7hReWbSJa6fcJYlRN/o6cMI
	LWqh3XzcWUdRsrtnyc5lAcKl0s+007x4xXLDxeXrgDoHZJ2EC0DVcqYgICVuyeQs6R7mq+VMUOd
	YoOYmF3gvTzVVwlUUSa/45Ft2pf4AHYu+qdSPbY4Fn7VBXjZFavh8Jmf4nDmPfRI/B6moM3vlJx
	tSWZDxCQvfM+T+f9Izn/hqIRua0pDOd/r9aZMmZ+9GbFuadNlJzOpHzrQ393d41A1gy4sN/IqL7
	WSPXq5++ZU1AwqCA4JTtfG1PmPDaOfj8xFczeVV0e14eR+wKmr6MxXirveKpFGBeWv3m+sxao+j
	w5Rij7zzmzGv7OF34PDK+UU5eS8H0HTz4gDzz+svWUwic5U8g+7kYVy0BQPa2g7tPdfJoPzUMU+
	lvnTu+WaqO7gURGBZMIGjidU6PIIz83J4R8/03ANaSAyucb1Btqj2v+/nUC/xK/43ieHY7GZU93
	w2p3OejPqc9ZAKjDoxACcqRmyWJwSwyDVTQ6NdD2dEU2woozO53BiQTI0gLedwP/SUlig2B+SKd
	tb/g/4PYTafH/lGKCX6n4lxSu39lN0KbF6g/59Y8tF/VZeXIThNsUoq0EHPM5yg==
X-Received: by 2002:a17:902:d50b:b0:2e9:3dd0:c8d with SMTP id d9443c01a7336-2f4a93e8745mr11312985ad.14.1797091286949;
        Sat, 12 Dec 2026 08:01:26 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f6esm5119075ad.24.2026.12.12.08.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:01:26 -0800 (PST)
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
Subject: Re: [PATCH mm-hotfixes-unstable 2/2] mm/damon/paddr: return pfns
 covered address from damon_pa_phys_addr()
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 13 Dec 2026 02:59:08 +1100
Message-Id: <179709114890.5.10327300832805629412.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, 
 Ravi Jonnalagadda <ravis.opensrc@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261209142639.87202-3-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
 <20261209142639.87202-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Wed, 09 Dec 2026 06:26:38 -0800 SJ Park wrote:

> Fix the issue by setting an upper limit of the physical addresses.  The
> limit is set to the highest address that pfn-based conversion can be
> done without the information loss.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
