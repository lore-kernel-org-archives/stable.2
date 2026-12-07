Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614522;
	b=tVl/JksERfdJniH1hvL73T6HOjj2HLGVp3EV8b0ZlL/sDJyPt5YQpC1DWWNW3Nnu1hwA
	 33you6Gi3HD3fB5ut5DSJHCYMBXyGRCQ40c1qPS90r/B+VPQ3qV9Ah9chHPQkfGzsW1t9
	 phAZPOlVfpgxU2+M7fU2qggThUAo79BPd83yX/LKRHFR5G+dvKyqHyKZitr6u+UHLc/pI
	 serFRc+/pbKYwv8tA03b32jQrYxq1arj6+FSOVhNoFXr9cAHOezGV2HfmD2SrHJO9eP+R
	 LOqKXCUAIHFDtZwpkIILNSsPAXlbMGJBaBG4J/QeFH8fQOLR1nK+hb4WgoEw5AwEVSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Dsn+RiqffIYqVsjBLNSOcMoAJ+njZsn8QmXErqgosW8=;
	b=tqOthVSmpLp15jFPq88dHbfBelU0O35CoECb/rkz2yVRkjCd+tq/exAfk8WCAN0Xrzji
	 MswoAkvEol1lZjmIstWv8kZOGd3xxYgSA0dwpoMfkUqWpiMiaR02NZSiRdPkWwYdOVmgR
	 n6c+W5Bk4fUqOfN1vDvVmx2nhzNVjNZARnFLn1lkiDiEd6/0GgSVXSFn+BZ1EQPJu1PhK
	 ChcPRsWhDU/YvkfntwXVvPbK0CGGnC8t0t9IUxGu21vf6iIEMqdrsRt4uz7A2y1+cKJcB
	 vvxRxw8/TkEJMNhOuFskCkO+xtANmfMFXFad31NeuN90RSjmcucEl3j0XgdwKOO8NrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="b9/qldos";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F199C606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 03:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F199C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=b9/qldos
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3874cf36e63so4388517eec.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 19:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796614521; x=1797219321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dsn+RiqffIYqVsjBLNSOcMoAJ+njZsn8QmXErqgosW8=;
        b=b9/qldoshFgeXn5hS7lGQfhF617knbTAXgiKM0yKoWnlrAzREF1xpSUNkwTg6vdLya
         L4CVnt7rQmQehxroh+NiKJUkkRfJnsSiIY6od5Gn1pzvpLnl7j8zT18wBgVaI5qQMUzc
         eR8L6DOqX38abUKql6OcQ4QgGZX9DLM4gPD0LzLGBgMuE14/J3O906y+/J9nhvGimOU8
         7dBgu81njeA8fD1/wqoQ5oJ9dlDzz1J25nqLIlKzBS5u6kf+kA0sodT0ZMuQqokr1kIP
         kXv3SUp4u8JwoxZ5FNFASWXXoLSQOgB1NYLNAeitYq22r7silFkwyEgoEg2gL/C2gZN8
         7wgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614521; x=1797219321;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dsn+RiqffIYqVsjBLNSOcMoAJ+njZsn8QmXErqgosW8=;
        b=AqwEAvghL37uwG5tmFHS+IwxIWdWtXjV12RK12lHkVj48250K8Fti9HEyVpgJgtYoS
         66zbCC8mzh2mTiMwPghDJ8TbsiETSURDLA3asQcAGPh2V2Fsyyk9WOFmTOogIokxOMzm
         EiO30I5VL1ZC1p8kv3KMSduVD4VG5YG52DoQ506c8tA9O1oPr2LqYxcNuZLiiG7FF/FS
         b5Jqg0eUyzxnCmkk/YuCcAAD4ZBwNiEYyyNVoUfjhllAK3hG4jDPWKWi9nheBTcAPtW5
         TpVFoz/DLpgh7EN9M/sujowYRAOWHzvFeSP2ij/Ix56R5Yl1jK6ufmmpRNHo5+0zsjT+
         K3gA==
X-Forwarded-Encrypted: i=1; AL+hErEIrHJSQihUQTznuWHyFHaSlWHK9sGSnvSAbu+fNx/5VdSkguvTp0nG+STFs2pxX+tKNfsPFKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQCX2nwU3OFgKN5gb7LBpV6AVmjdNSdUWaNkOsWgJ/vMKxf5fo
	bgRS+sI/LT05xB6pvtEeTW9/fEJMz8RiwtT3t0HAbLATPlHfeMCP29N7aEf5V6XF9bs=
X-Gm-Gg: AZFdTZdRTIpPrWLOBiELUEVyCADH99JCfz1SNFQ5oMGEfoTQW0IsvgQQhHNxvVYl0GU
	frL5LBnDyxyh4xjyYo1+8d9JpvivJLOfM7/KieCBQa935/0GYxudQg+evce1/WQC0SSp6yQQR2k
	fXMIr2xUGW4Fn469yS163BiJbUA67r3nxc3HNAQ5sHQp0H/tFgbW5iUzLvca39iLxAQwfjSuNS/
	G0KmSEHacGwLjpdlnM3Ea9/iRgzFLYsIUlBkQ3Ur9waf3ugv8hOfhenIbK/ix0ScXtN2qGjZu+2
	Qxm7jhl/Qd0iU7aWazLDpi5B8It5yYL2VNWJglcFRgQBWLg2CBapjtjkRcC8YDhvE1qslxkES3v
	xKr9gOmtFPpj/L7PrPVkmN7ADfmpInb3sG+6kqw7D6SjTTOLws20iQAxm64WSJ6eTURR94rVUcT
	oUr2WSQ/txgHsHvAKlv0zBEHGJr1YaT4HVN/vKuilRQLvehGUgeAcnsPkCfNFYkDAGAdaSbSWMW
	PEPlHzBvI5Y+WcpTWtm09GzW/+4A1zo1ELisE2WONubwLt4kSSb/CXYmneaQXVKS9lDnW1XPfk2
	fbVIGqWCBWm6fSolPf83uz/7fBk9lyEu11ca1WDHqozDKHeBMLXdWcQRHg/VDnFRTOBgLkCkzjj
	r92pTUphaBjJCGOUBc7CAwuND5/wvzXJcfjoo6VUWjTZd7T7r
X-Received: by 2002:a05:7300:828c:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3875216e324mr8925462eec.28.1796614520961;
        Sun, 06 Dec 2026 19:35:20 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm38829966eec.28.2026.12.06.19.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:35:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Yang Xiuwei <yangxiuwei@kylinos.cn>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261206042101.2023015-1-hang.zhengyang1010@gmail.com>
References: <20261206042101.2023015-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/futex: don't fail a cancelled futexv wait
 that got woken
Message-Id: <179661452026.271878.10279056134271378687.b4-ty@b4>
Date: Sun, 06 Dec 2026 20:35:20 -0700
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


On Sun, 06 Dec 2026 04:21:01 +0000, Hang Zhengyang wrote:
> Commit 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a
> wait") marks the request failed in __io_futex_cancel(). Since
> commit 7faaa6812aba ("io_uring/futex: ensure partial wakes are
> appropriately dequeued"), a wakeup of a FUTEX_WAITV can still mark one
> of its futexes woken after the cancel has claimed the request, and
> io_futexv_complete() then replaces -ECANCELED with the index of that
> futex. The request completes with that index but is still marked
> failed: its links are cancelled, and with IOSQE_CQE_SKIP_SUCCESS the
> success CQE is posted while the CQEs of the links are not.
> 
> [...]

Applied, thanks!

[1/1] io_uring/futex: don't fail a cancelled futexv wait that got woken
      commit: e0a4ecdc750f4bbe70018a6637237c3f97c2f2a8

Best regards,
-- 
Jens Axboe



