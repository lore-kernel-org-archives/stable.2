Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582381;
	b=uf7mYMjujGgtLK0moiPD0BEV5pjE+/RJAJ7mqkkdVoGqAbecK7ojPApZvOzGttQcwqVp
	 cYkJaLs9lhxFPG11+HwYe8NPhSp69VmwG/gBVuM6nGVZkJA5CcOPxvf2SSehZpd6hzYRh
	 4fS+ljTFagJdulqsXKA49eUHy63cQlXoIgOyz1IFoGHrk1GO1QcvCPCwQus9e2lJn4STt
	 1jQHsUUvt/C9h62li5r+qJ0bRedyGv+wkiNA7zQ9+V1z56YcwUR9rPsqfgH/v28ORFkAn
	 NyWUZ6TdvJl4+FE02xdSwvI3Ma8ylT8ME1GICSTwTPXLKxrT3KpaW8b/tHnFaw5tEeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=xj0ET1Mg750cvgzvbYIB68wtGS8qgDYHVEde8qdO588=;
	b=XusXtSdjM0cebn3YSEyV869iy/5rS2Rnxq0drW+JNf8LpycWivRVows5ECZMTc4+TleQ
	 dfInMDUfMGNKvaL6xfoTv2Ur8UpTvKVWEsq1+k5J+rn2ek19196XkO9qx9F1/F/czn4bb
	 Hl8fGGnN7fhbYrcJ9pYjsW3irX/U0Tfsc0FTR4OarOE45v3SiQMMeOLJznPQMWSmms0sO
	 ot+rZ5Yhhne7wEyluvvw4DPqfKVxdZ0CKb8fx/Q6KAbb8KWe/9juMI0TETJl314XOEUic
	 u8RojlwYmIOIAwTVN1vwq6qfPmdLdW02VIjwwR3lt2BHdlIJe7YWIlOASw1CqlVO9hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=biABYZxX;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE98606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE98606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=biABYZxX
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d60183f9so5231717c88.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798582379; x=1799187179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xj0ET1Mg750cvgzvbYIB68wtGS8qgDYHVEde8qdO588=;
        b=biABYZxXeyFeIA2kJuwnIUG/TipQtHXQ4Hdha4ELNIsK+xStFVaFOqNxgIv52HggbX
         6NBEmAsiS42MjRRrP6KPBFOWM5+pJ9tyBadyZzkVROuxwhBW3Ellr4B9/t/0r6dEGYAX
         GI1tydtt0GP41ao89td40g2ViwaBOZgj58isDN8HPLnNil1dtjYmeZA7gTvaKVMiQavN
         KOTML34hPDtS+Bbu/CBpLtp8+JUCzNUXwK+HN/VqDNPDyQODu76d6P/JHoIVsMBHVpyH
         fWIeGen4inNBdESYvVUedsYKPKVTL8M2KrjKBpmSdw5sxRBmVub1vv4XLDDLmZvpFPyF
         gLmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798582380; x=1799187180;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xj0ET1Mg750cvgzvbYIB68wtGS8qgDYHVEde8qdO588=;
        b=s/V7PKiibMPTjSNMykfVogFqU0m6JaW3yTpyaBkfGrlD9hNfZyKuVjBsB4bcm2cylZ
         k/2B3htcHQ76LbcIenxrUsCF0JrM0ypiYQRQ5ea1l1xHLU+RiXQXKYEsD/uN5eJlo5Uk
         /k6G0e8T+wpqifY1c+TIL8L/czPJ4blwOo/JFaAhsqUsJAbE6PIFHtolWdKQUqJi0FjH
         ZvqvJdDhITW/KhDL/4SHNkhY67vxrKRZK38wPsZBxdapati6UmtJlXsduBsl5cKPQwLM
         pLzywTw5HzZUyVQWKHlzKFkN3E65WKPK8ggMLh/Q9CNy8mgptP7xyJ+akA2yOQJNkVt4
         VUdg==
X-Forwarded-Encrypted: i=1; AL+hErE9LnNfrkP2XHGZUCwo930h9KLBRWWTkCOtQ+vZkJK6NnI4Z4aZ0sCt07ne0H5BxmlVMf2yPI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uExun9SR8dmilcmqcGROdwX0Ow7911rHrCPN+xfKZvApWRqTUR+
	mMXp1G8LQhclSVEqjWa8KEbik1ttnFjDRf/4rU1C8qVwG1E+9+biNuqLfNyhUzxw/QY=
X-Gm-Gg: AZFdTZdL7g+2Ep36pHxd8xKcUoQ5keHor8BNmWwJzVlapA6FL/ybB7X71GsNmNvpH0o
	jyoj6+VWyJrFPpHnsRZgjfnFVo34Zgek5t8b4lA/zJi/JiW4Jvqk6cqp0bsi7VRqJi1dnQ1q+NM
	xHmlXSQTqZnnr4n4eFZol9W8pGaBroJpHtYqTcS4ZpeWMFiONgY+4kMA7MnGMST09nXCinwNCaN
	qCQvbIcxmvMPLWSVePPQUblJevW3UsYYm0dfg0Cme1eyYkpDpQJLN7M4uMJuxrMEAefKJMwrHD5
	LrpzWt2veLVnSBqWwy/H6jjI/RK27b6K4MUkRc0r/+lXhImJysbbBbpWOGIEo8IR2htEuX2WMIl
	uiPuPwdEw1Njur78CxByo8sPSe5NuozowZ45jHighmdSsOujW85K341L4m7zJuAlyjSCabXdrAZ
	DsF6J8DD+3YyO+WR1xAAoGiuck5N7MY7uJgwkhAgsNx2cnRj5ryvIdQYTw+MxWkx2vl5vk8iCST
	D9CSQIy59ds6fhkBVJ8Xu9VBgk+iKAIYaUvFMLT2dPmvg0Dn/LT9aHH1ANTUY0RJmNPWZ9UK45E
	8FkAKPS0ksJPGeGKaf8YajwJ3UThH3V5mhsUgsV5oJ221o8GJ1Que52KJnj7czVC+LUfeshTNby
	3fvKd5fx6GWaIED0Jpe5HFoOc1kcWCPYoD/eKFqPtKWwGrEffi/liVcVaVaI1u0yVviPS0YGy
X-Received: by 2002:a05:7023:c9d7:20b0:1c2:7fa8:3186 with SMTP id a92af1059eb24-1c9b96cbd2bmr21378133c88.30.1798582379589;
        Tue, 29 Dec 2026 14:12:59 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm92088683c88.13.2026.12.29.14.12.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:12:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Dominik Frisch <dominik.a.frisch@icloud.com>
Cc: Yun Wang <arsenova@a7snv.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261229184643.98541-1-dominik.a.frisch@icloud.com>
References: <20261229184643.98541-1-dominik.a.frisch@icloud.com>
Subject: Re: [PATCH v2] io_uring: start a linked timeout before the first
 attempt in io-wq
Message-Id: <179858237875.82020.1662997058493320895.b4-ty@b4>
Date: Tue, 29 Dec 2026 15:12:58 -0700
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

On Tue, 29 Dec 2026 19:46:41 +0100, Dominik Frisch wrote:
> A linked timeout never fires if the first attempt of its request is made by
> an io-wq worker and that attempt blocks or only arms poll. Neither the
> request nor the timeout completes. Three kinds of requests are affected:
> 
> - opcodes that always run in io-wq, such as a splice from an empty pipe,
>   and an IOSQE_ASYNC open of a FIFO
> - a request that follows another one in a link, if the worker that finished
>   the first one goes on with it, such as a read from an empty pipe after an
>   fsync
> - an IOSQE_ASYNC multishot accept or recv, for which io_wq_submit_work()
>   arms poll without calling io_issue_sqe()
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring: start a linked timeout before the first attempt in io-wq
      commit: 2604d657a316a4966d12a531133a0dcf69cf87be

Best regards,
-- 
Jens Axboe



