Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798371208;
	b=w1a0F8gjam/FyQbeezJy4dcNEqhs9JlJq5iE8No5b8aIOJRBaB5bl1FT5Z8zdR1Jn/Wg
	 zcFfJKDq9eFLeintH9e0V7kjB7cl8lhhQCcJcjAywEHX9X3wfzOB1reRP2cGUPHgV7Rnv
	 rankyZXa+ziw8x+WKEi2hDlCIvAO+xPNHycoUZFbhJdBz/MuEX/nV5dHwAcOCB2uMsun0
	 OZhREF6NPsjnx+A7nVRNFXdSwK3xBPM1gZ15wxI72BgIDtfCetkVqR/xkLuQtTfVNZGMZ
	 Ur4N38ZiMDEzh6coqsrmoMLqAQ5q+BFFCAeOg4qw5sqWZXd1HxLQIjNNx7f1PAXBoJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798371208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Content-Type:Mime-Version:Subject:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=bQFo25PNaU1hJCi41np1C31OpXMf2WCp1IqPneVF9es=;
	b=LrjfL+WPwEBCpCBqpp5jx7FWoEhIcFAumCyPVCOxnxGeWi1zWv43CvmmFL7j6/hiCdDy
	 a2DuX3mvR7KEH7pVeR6wrUWMSbsY+OpAYXsW8K/zfucr+ePOg5Oyx+E7jzNySjERfjnr+
	 a3TiRCftYTDpiXakf4PlQpo+jTPTB/oIxb/izW800mn5ssZHRcpaPTlcLl1Iifi7i7Z4U
	 4c2omqbUfloc+4nYCKFdlegmkArVS2+3S62lRQGbwNgOCGomeSsUJ2006mxBbhfSRx2kS
	 3YxxcLXyPdJy/H/FZhyFGgfW/4Vy/wauiuaoGtMw16pFxFFM1/ziScy7oiyJtGRPXOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7CYYsqH;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC548606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 11:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC548606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7CYYsqH
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso3284172f8f.3
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 03:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798371206; x=1798976006; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bQFo25PNaU1hJCi41np1C31OpXMf2WCp1IqPneVF9es=;
        b=v7CYYsqH66IDfcMYXuepBXqAKoqPg3Mxvo6poRu4/LRWkIvxHNojVUZQVYHpHA5k+w
         CRFLg90cqQjrag8Z1l3VA058llOGxjp9a/mlCtMxY5MbWsEHtp2D5N4WsbsQmBhgb9/o
         rm8Qa96+WcbMfZqwXR1MupvjOMGeC4hegyRYEK2GmayYCihQ8dZ6Ebbrex0keBYNzyUJ
         3bnNpGa9mc6LykO1b2VVXA7QOKOqJYx4N2HfgdN5/hBfvEf9q2TSQKNcj4NV7MydghOK
         6WFy1lPngeg4TC7v94Be/sLaR1NDI+OW19X//YAkks8wY7O8H22j+xUyPariXLHsH/Cb
         CWSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798371206; x=1798976006;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQFo25PNaU1hJCi41np1C31OpXMf2WCp1IqPneVF9es=;
        b=Wbqlq7BJ6LRafeRlas8wYZ7g3wLGQ3N5g3hrvdQ+rNm3jfUby96s8kJ1DfByUb7sIu
         Vpn4UOCTq1IL8R1FFpf3wZfFzP5m1weqw8mcYQY1o1ue7zoiIl7Sn1+LwS30mfnNLCO1
         ve0VrEKVOB3x6lxww8NNvbc6IoErJV44gebmWpDkH3eokGSnPPmqPmmzRp8R8YW/a0DK
         jLOdFkwDdmexrwweijbHOzbfAYdFDk/npFwSn9zuFVJrQaeQmloLNCfc1WlYY/2BuSak
         48aRlrWmL3Zw68qG7pigdFgG1t1boPbaie5HmE71tnnljxXKQX4JlU0KBssO/bhkET3r
         zOBg==
X-Forwarded-Encrypted: i=1; AL+hErHtc6qbGV5BsN3mTEdGWzms67OLEjv3BDRyeHuurs9Pd7axsCqzyx6OVX2YRLgt624MZZi0PHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCcCzhKvz7pGVvyXTnaLAFutex9WBDgDh1m2G/po3hD/9DG+Uz
	IDXanMEKJeBWYZcUpCc9Xz3AITlEYiq/HWMiBvV9H2QfU4tm+JH0Rmuz
X-Gm-Gg: AZFdTZc2DFlLNGv2EKSGs5MQhgYdIRUP3o4c3AAUtQQzZmsXKjJdvXYIp984MkM+PRK
	P7rxTaAn3Mzh/ScO48pu8VqXxG7nAHG7tm5LVjW6qNUhKyzCqLLVN5F5D+kQcodcBS9VlLnPqxW
	DMpNYDM/YhUWecZtM0TRshU54H79jF8lg50DS9IFF1oE+rnmsGsJVyk1pwuOeTs5oh556urWY0m
	84nwjhLARM1WW6IY6hXOpEXeUYtA4PGFXh/rv+DOqWfF+f7cyqd6a05wmmSGIeGNJzBbCEKdbnc
	pHLNYf46wtXY77KTyEuJvkr9wbCXYEDXkgMEabcRiS8pD3dsApb8pgYqEwtumq1KyYc3BlnDVVl
	c0LbER51rcllJRq4WP3MY167Tjs8tktVt0+fb4kR2bZUzMD9QOcIEqEDDCjkgIHTHh3vl4C4reG
	PugJ8j4/CIUGpX2NDv8TXO/PIq4R7zPghR7mO8jCI2oLIiNacn6YaGDijidJXNDW2ugZKwKURP8
	/r7bFp6dXpK6fG5XTRYDLj0EgofrF7dyZ/g/EalBl2RlbSlSolHFf2wJetkOeUPxobrzssbUIPm
	cuTQg8wTLcGzOYFkqX33a02VCj0NtYTrXDMTXJI2AXv9z3pNq0yKYqgvfK4r4E5HGjs1yxao6v4
	tLvdJ/DjQcFsAv3BtUeAKrJRDAk7izTsn0uJ1
X-Received: by 2002:a05:6000:1862:b0:4f1:53ab:1c66 with SMTP id ffacd0b85a97d-4f1670aeed5mr3752424f8f.1.1798371205975;
        Sun, 27 Dec 2026 03:33:25 -0800 (PST)
Received: from smtpclient.apple ([2a02:587:9814:0:e5cc:6901:e77a:a1a7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm22051209f8f.3.2026.12.27.03.33.25
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 27 Dec 2026 03:33:25 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
X-Google-Original-From: Michail Andreas Michalopoulos <Mike.michalo@gmail.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: [PATCH v5 1/2] ksmbd: do not turn the ACL mask into group
 permissions
In-Reply-To: <20261227110742.78810-1-mike.michalo@gmail.com>
Date: Sun, 27 Dec 2026 13:33:14 +0200
Cc: senozhatsky@chromium.org,
 tom@talpey.com,
 chenxiaosong@chenxiaosong.com,
 linux-cifs@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <75D781B0-6A52-44DC-BC02-7988748F6725@gmail.com>
References: <20261227110742.78810-1-mike.michalo@gmail.com>
To: linkinjeon@kernel.org
X-Mailer: Apple Mail (2.3864.700.51.1.1)

Hi Namjae!

Sashiko has a point on 1/2 that my commit message does not cover. It says
which checks of vfs_remove_acl() are skipped for SELinux and Smack, but
not for EVM and IMA.

For EVM there is one difference. If a file has an immutable EVM signature,
vfs_remove_acl() refuses to remove its ACL. With this patch, the ACL can
be removed if the owner, group and mode stay the same. If any of them
changes, notify_change() still refuses it.

I think this is minor. The old code already set the new ACL with
set_posix_acl(), without these hooks, and nfsd does the same. The EVM
checksum does not go stale either, as it does not cover POSIX ACLs.

This is from reading the code, I have not tested it with EVM.

On 2/2, Sashiko is right that there is a small race. For a SID with only
deny ACEs, the current mode is read before set_info_sec() takes the inode
lock, so a chmod at the same time can be lost. I can fix that in a v6, or
in a patch on top.

For EVM, I would leave the code as it is and only mention it in the commit
message if there is a v6. Please tell me which you prefer.

Best,
Michalis
