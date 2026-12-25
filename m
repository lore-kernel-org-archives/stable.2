Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798219937;
	b=UuVboA16mEuG/9u6SiDlrHVoLyr1KvWkMDTB6+q8/8L31baEQdsJGxdiMfn3TlBViVEa
	 TEj9taIT51K0t5JI88scNndxT7gtrMn5adn3kJCWpgpD2S7aSBCthxfwnQpBiSf0iy/6+
	 KkUADU6A70nqnruC2KWGbMoe/IhdTnPKr9JCMKyI3MwXFwH+co78AcMXo5Naw77/ClDuU
	 6Ts6wuGNdy7aQNSmy7PK/oHmxFYEacq/DICosf3LlmOLsqPL0f7ONDLsGWRwxwkwomHd/
	 glRLjJUBDDdei8ja48Hl+2pOnRHHV3AEIsDG8oFISoCUXuGiB6BW76uD6hexmMV8Ovw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=QAQsJI5cgUAo/FDbHjcJ8XV5Yt6zlCIGDiGrFD2Ezo0=;
	b=t0rbzAfgTiwCeZYO1mge9OnH/0LNAtiyrFkR//ti+mrjVim3O1S30x5YwsVNruznTFZR
	 3YgTZwsqQHFwEbeHVceRG9dyvNXoWtxBlCAgq1u659GV/RMNscGaDdjhKsSauDwY9QDjH
	 foe3bZBK7vK+FtWG2eROXUOI0qtMvXRXAJ8uOSv51QQ/OAINXYrhqvLXy05bngQITVM3H
	 AUbU9WSeGvFHXVkpuA3TRmCL3GPFyiDXTWm6KCBxIE3FY0bHslUJgjfBuEIF2rfZRVHOs
	 hsTD+W0WepgkumWTDrDp8aiC99uvaxb6nECAslMHCX1bOC97mJlL0FTIrYQBp18QYjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gDoAw7iS;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104DD606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 17:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 104DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gDoAw7iS
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso7591711eec.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 09:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798219936; x=1798824736; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QAQsJI5cgUAo/FDbHjcJ8XV5Yt6zlCIGDiGrFD2Ezo0=;
        b=gDoAw7iSvElifUtS0XNq05oWxATRc7zFpt+LfbdC3z3QckAGsSMBj2fAcZ2Qg5yv6r
         sqNtZTCB8a4Ar0M30xGGwmEbXd/p6h1I0Y1jTxq9JwYhF9sWiX63dkoZXJh4h4rzehmp
         OrQgiDT0rLnqT91tM97XQjz6Z2UtECUrXpfZb2nShHRH2jvfDjOlXpJyHE9cOcaK2Y57
         orT38MsrUAKgy7HQ5tCmQmZB8vr68ojs8l05CLqz5cTbwmi7jOcxg4/Jkctpl88Z/f2u
         a9LqEUqh9CUOyLU+sBzJuy+6fvsve62WjH3xrtu3dCgvPlp1+4xsyJUo+elPtMWbzguP
         dAjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798219936; x=1798824736;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QAQsJI5cgUAo/FDbHjcJ8XV5Yt6zlCIGDiGrFD2Ezo0=;
        b=OXDrMwIb2xJ4vw6xmcUpE2Axzfj/e+UjHqGRGXgagGZMnXK/FgVMXWfc5m5MIHCG5D
         6fRV8jaZgV6P+bfNfcthK1wLkjWwg93fayDFzxA6eALeJKIQlBmfEFMLc0CeLa0hSEZ2
         68CzWfh6MUCI+6FgzJgoZa09nnaDB8pMwI73+wieOfUewzdhqAL3Lwy/MyAXCANuin7i
         TJOYiOX1RmU2zm1YcqnOFuEjC1auXaoiwRe//v4dlNGzibLpoamcP6dEdQ25x0u+QF59
         ceUeyocivu/7U/vEw/4DENBuQckSiruvwW5vkfhX00GfkIN9fW9slYiC3ZunUcf2Ag8w
         /vQQ==
X-Forwarded-Encrypted: i=1; AL+hErEh/N9Z4hV0zsUCAnLEK/4Rrni9EaUqXfh/Crceh7V23W2LedQQZt10Rct+83MLoC0CvbC7nc4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwUKGhK0JY2KMs150Degg0Ngo3BX64aVt9+NeP4C9skobWI0Ot
	5ejx2PbIgPwFwfbsw21v/78ZEN4iMb/mshk6+iC9NBRMFK4gE1xk8CRmomRxGiy2hISLzk/LnDR
	8qB8HgEA=
X-Gm-Gg: AZFdTZeU+r+wsTyw9sLm9113R5vODBi0P7aRdarjsIDfudO/+3G0AxOs4m2H//gUF0L
	Z7amIqFTkmYTbgp0PPUhmLRFRtx19tp+vmUD1RyLKcGhMF1Vb35q56JR6rBVeoqWXb472MZnLIU
	Yol771TXQg9LFIBmvr6Hc73JOj/WaWTu2iIAZApFiCjZ/czIIlOI8Gg+2T16liKX38UdQURtuIy
	IvwJmpaJ/cOIVG1DumsliFNi7UvMtjnYcaZRRDrqpJowe5+dPjJX6On8FOYmfcji2D9dyBjgFVY
	/eOJoDgkOwitFAdiDnIhSW/eOu4pZQ08y1INhUmRDKMW7uZMYxRu62gk77ruvPgsn6LeJijSHuz
	/3i+nzHmQUTB6FSID27IIwOt5E944E2boWcoaIIeocLy7+1GtLJlidEDJz9vyK3PIfA/Q5LG2XM
	G2Akef3pPaRLyft4lmsnd1NwK4bIiJ2kFUW+/UUDVfbipJGXEWZFA60crHn1i45TNiWYMR421Lk
	SIs8ulvjTBPIicd9a6BF7E0vjkOxpcP8FbVvYi9a9CeXCNEWZ81cnBYUulQEB5YubWYiCarYiNi
	NZ1Cs4pf47eEUMtjDbqz+g91O0BLMXjCPiJzBz+mvrnHzWvTCx5/IWCET/NPyQhfUblDCLx8ToA
	9vPNi6uhWqxI/GXeZRrWg/HhO+IU6y0O/IH0ozs2bnXzevnr8ywaPzun6jubqa2h2D/NODgAzAQ
	==
X-Received: by 2002:a05:7022:299:10b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1c9b38321f4mr11040066c88.4.1798219936008;
        Fri, 25 Dec 2026 09:32:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm60289329c88.6.2026.12.25.09.32.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:32:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Hui Peng <benquike@gmail.com>, io-uring@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261225032131.1539912-1-sidong.yang@furiosa.ai>
References: <20261225032131.1539912-1-sidong.yang@furiosa.ai>
Subject: Re: [PATCH 1/2] io_uring: don't get stuck on a 32b CQE in a 2
 entry CQE_MIXED ring
Message-Id: <179821993524.52138.9495029729159071544.b4-ty@b4>
Date: Fri, 25 Dec 2026 10:32:15 -0700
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

On Fri, 25 Dec 2026 12:21:30 +0900, Sidong Yang wrote:
> A 32b CQE doesn't fit in the last entry of a CQE_MIXED ring, a dummy CQE
> is posted there first. Since commit 4f3c75125533 ("io_uring: check for
> room before posting the dummy skip CQE") that is only done if 3 entries
> are free, one for the dummy CQE and two for the 32b CQE.
> 
> A ring can have just 2 CQ entries, which is what setting up a CQE_MIXED
> ring with a single SQ entry gives. If a 32b CQE is posted when the tail is
> at the second entry, the check fails no matter how much the application
> reaps. The CQE goes to the overflow list and is never flushed. As pending
> overflows force later CQEs to overflow too, no completion is ever posted
> to that ring again.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/2] io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED ring
      commit: b8d0f9b9c426a4a647e4292f1ac5c79f8f5d0244
[2/2] io_uring/timeout: post the CQE before starting the next link
      commit: d59d080b706162750e685b1c94bbedec2396fed7

Best regards,
-- 
Jens Axboe



