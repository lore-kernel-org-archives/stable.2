Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075839;
	b=FMfW4jNf1ezBDrrdydWfY5m+Uvzmec7v/Qqh+QL66P0PEuoRTN12ivw1+GTP2K09u48m
	 sVE3JwpilbRzSyGjKqkzR6bGxoH+pFfW+ByFN6hGYEoIamlN7m0mIq16+aExQahK5LmhP
	 lN625qHdK7XTz/mNlYofYWTXrRsHLHhOR9u7GW8yQ4uWzjWAlEVM56bisWFP8fneJ7ZpS
	 Tm/rp1sksGGzzjAA6Hdk4CXSG1LHi6Ws3JrvBwFjJDuXFkX10ArfP4rVuEIS2RU/zuIn6
	 hMKB5lwjTgWboIiA2CeVHPee85ODx5eSiI1Nwso6UV0l10s3KXNWbcbQNcTalfSyERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=i4RHIjQY7b1YlF3gQJMak6xfpBv+bby5dc7f/MGrgE0=;
	b=S57qeTX1e+CB4lfpXHUPIJlWjrRk/kdNIDoAJMWmTqOoAnxGJggt37QE56SicDy9Cbth
	 PDfap/PClTGFjt4LqJQgn3WbZ3wWyO4V6QsbneJ5PU9T58ggNtjy8JCys5DZFASixdCkc
	 23a/NeEXD9yO9NKTPNaMBHkrlPDIndwG9zMv6Uzi/UvMhRao03ntzv0AjFM0AcsPPN1TJ
	 wRP41VlNpFTuDPRNtYD5bdoi93Slc1dOuX0PNxshKSFOL1DgLeqyBFTQvGpTZbvVc1dYm
	 +Hea1b0HSgeKQJCC812sjqb3RD++sCSEeZcKdmj5psbkUAlGWfeyCHWq20OSSiXTyjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xFsSA6+2;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DAD606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 01:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7DAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xFsSA6+2
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so1236850f8f.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 17:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075837; x=1798680637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i4RHIjQY7b1YlF3gQJMak6xfpBv+bby5dc7f/MGrgE0=;
        b=xFsSA6+2fs/aN+bMFdXvTXGe9AZHBZ1YcLChxINsjO6NfiWYbFm1DxO2mKh+pzcpF5
         JcmFejP9GNNhRHacGf1mrux3+o6KzY9zW/Qb1CZc90/3fUwnk+q6WXlxp1Ca9sYF2Pf0
         x5YMGLmi4oUOm/cClERbfpt6T7/bZ1AlHtFrWJ4ZQTZdHV9GWQa6DSW+ta5XlHjWAUk3
         BFerIYXQHAJuwRxoBCGAesfdsQ3qKrCXjbXa9YnCWFYXfclgeLyoErLLAnLa8aIH/vwK
         tgXqv75hhhxcIB7xADF1Z+/UJHnNFGdhT4y33FdBkVi8HcVPf0rUPh4Iwk1aVjjudDuV
         ixpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075837; x=1798680637;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4RHIjQY7b1YlF3gQJMak6xfpBv+bby5dc7f/MGrgE0=;
        b=0GS/fv2sO2ZJaAQSrFZpbiBrNTmui5xYLlaUqcq75JQ/8NTdfCR0K7aIx+8WjIBrhl
         a6u+GAu2A/WzJYPSGIi8Tv2Chahulr6hMTnGCnr5+ikJZS7Pwa3N3/2+sJvPBtckghsE
         k7EMAL5wnHK1b+u4jeud+kx2XB+boeOuBe4DLru10gWDP1Mn0IeGje34vQRrJ0RWCWhX
         JbSYy358oYhw/5JUxbm2VxqmjQY2VZ6VlCIOQClzTnCiZinbmw6oLHaDNSuQoFIJ2yR9
         /j/1atb7lbZ+6OWKcZATpfe07VsVAB6I6axvBE+ESyQH5U+aMcahrCIFuagwmA0B6cc3
         XRAA==
X-Gm-Message-State: AB4q+uHPx4PqaKb9cNMw0jcpa7CH11hDS4TwComKCaPNINqF8j1WLKc+
	SH49ldl1cbqE3oLMQcmujeFTHdRKDvoOQXxqfX+pf1MfYyEHZdjmbEo=
X-Gm-Gg: AZFdTZdgIy5JJ202X7lzlupulV8wjVAiCwE8wlPY3vVhQS9QkkYXCFwU+F3zIV9eauK
	JJ72hnSXQ4kMRrBEWoIfE3YXip7cp+GC8T4/n+HyD6asWMbDalTupAh3izK0OMQBR4ggWOQTLLR
	Dyt9jHHl4XySjGAC0BWAcvCaRloIwd0rDwj6MeLf/CdvaZz3Bz+rolfaFKs3T8wTfClg+HolmnA
	i5GiRIL5iL4gn9DyVYWDhllPA3fR/jh8gg8Z4EdUK5gl4cVGVprEpNFmJjbAw5U/DW35H8pJ2cZ
	YdnIIqhdVvY7Jrfc1+Hb3J8drgZ4NBBu2o8agxskbk0G7oxWNOY8uhJte4oXL3pH70FNKa4v9Ly
	yfBGd16IQ4nvhrrYLK0JDiMOGAIM/fm9CTc3QBtKq6KeYiVkQBD/rxOcoxGXDaZOhjz0KORbEgb
	hEedO+jvksbvYAkT0KY8j++3bxE8JqPsUpAKMSzpSsJxmp/dQzvysvI6xkdZUL+Ndt1raJFYf7S
	qFBYLb7ttZ0y9lbELgM0rPvDRBt4zKe2YrxfD4pB2dzatMZR7mxoBW1HD8QoRszMXN4PpZFKtfK
	xM6SNi0oPKuQOJjLg9uwL9aUOFSKAyMdYoUk
X-Received: by 2002:a5d:59c2:0:b0:4ba:a47a:f21d with SMTP id ffacd0b85a97d-4effb797346mr13108989f8f.1.1798075837411;
        Wed, 23 Dec 2026 17:30:37 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm8835218f8f.39.2026.12.23.17.30.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:30:37 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH] Bluetooth: btintel: validate ACPI package element types in btintel_set_ppag()
Date: Thu, 24 Dec 2026 01:30:28 +0000
Message-ID: <20261224013028.2467182-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261024205942.4056250-1-tristmd@gmail.com>
References: <20261024205942.4056250-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

Hi,

Friendly ping on this patch from October.  Any feedback?

Thanks,
Tristan
