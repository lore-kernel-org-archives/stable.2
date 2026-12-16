Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437543;
	b=jOekoztZ6n2X9sx4bM8zet1znh1F21eelYOpITNeiLvdqVzi/PAYd9bsP52yI+gzSICo
	 NdjGxSRP4AE1nqzB4MiCPdls3JVji+hAtnBMV74xHm+hRmVaNXXGjynqQk6CGRzA3XI8a
	 PfXJ4lPtMF75PWDpdEPDnhqKWjtWXTk23yiCFtGpZvC/HDI1PdbulgJn291vMKbxhp3AA
	 xw8jWsJbgYjrVz8PvXx7s3iCwLc3yNb3RZdRljjkMbPzxq+kdp1btzRllGx8ZSFN3IUk+
	 7iSp+GU8eD40GBfaLbyHX9nCnt8M8tVrM+vMuSI4toueOoQHmdhHkUYHQXeoIvrxhmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=v5YkTvfAhPkkT4xpIzkpY8/b2kbA+h4HN/0DcJy05lU=;
	b=SWN4fLFZU2M7zEYtuJ6Ksyljxy76a4K58uy7v47uIgwX/rgyRRIu/BSNHA16/L+HmoqO
	 Y0THIYng87Tk0rgzpUzJpYc4JmNq+V4gA66Y9U5T4zMnrT9s4zW92DetbyzOT1R8DJYRK
	 WSwOIrVJp5LIE2Lu64ZeVSXlpUHBG7UMBnBgWM3qvmGRby6zutGmGcwtqzjs8L/y4ieZv
	 Z7CDfrHcW6qKTiDQTfQMiZuXh+apIv9SuW68Y6qnGVLtd59WRR2bqnBUaJd0eGKlyckSb
	 HySOERumkdLy2QMuLRpYtrpmUpxXj3K1MXYNrlEFfWFhXBqPwSFHVufMHslcZuP0s8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTUy2YAR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C6D606A331
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3C6D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTUy2YAR
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67990a45e02so2245946d50.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:12:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437542; cv=none;
        d=google.com; s=arc-20260327;
        b=WinSC/X5MqoW1lPILUiMN0JGpvSOfqG/W+MoL5Lb6CH63T8+RgRH77gwkQ5mPMK4Ua
         zARg7LwHgkJOtZssw4ytP9slIoiCLy8zognweQI5XZLAOBWGONrw5bAigP7qBinUtRUu
         8NTExGy6bI7je6ZcrAhWzWx7sWfyiL8CwQniMOipqbvP5oyvpYzgEFw1MID4/lMSkBMM
         8QdmIuiOc52f/ZC5EnJ5Nf4ikg7xJlErQCUrI9z49S039jqHVtr3D6o/1WqmeaNv612h
         oXWX5d5tQm8HZ1fzDVTrTwxyYz1hvMHpj9phh0EBaDJ3LoEikC7n2NvqZw/Kqii9O3uo
         1HCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=v5YkTvfAhPkkT4xpIzkpY8/b2kbA+h4HN/0DcJy05lU=;
        fh=5LVXitbRL67OUBrDGszE1nM2Yw2PApl6GgCEGi8VVQk=;
        b=m3xq3Ec22hDjFniRbsozNxVdf5M70KTZqpkcU1+6QaHJBa0DhxSA/rXpda5+BNFgU2
         Q+AdLvSJ1xK46D5CXLHXNYz9CfujgzBPwlvA3Wkq6GhCx+JZWzrGVY+4cdvS8aPfN2dv
         EfoEIWbFvyzb1maBF/aHBQ0bwEKPsgAeO2C9xAnYBtCCKDlTD+5dh4NSl8YaqaX2+0EG
         vwBrxdqprG52DehbIu1i/oAE3W0fPCxteNocbTcjJSNTYSowHjVL6lOrqtst9nwsbcIf
         4dtAoBzKFqR9jHOUqFctco1PpTUlqZurjCzE5hC2F6LK7NWBddQX49lrxYNvUY1Rp+Bc
         bslw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437542; x=1798042342; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5YkTvfAhPkkT4xpIzkpY8/b2kbA+h4HN/0DcJy05lU=;
        b=XTUy2YARXycKqLpgycf12GRwWORKoqcLRA6c9preUoCkAPhmzl+2iRVNXjZ2LpFQWp
         CMaPD47FLKgaLEOuhwBzAcNoJchmF7xMs1wipJatpFICX3gKAmudRTYPKHZEi9T0YRat
         1PjFZJqol7yYGYASk3KSu+/dor7gW5FpBzWkAViSWskSFZRdYgyQtIqsZ0UQZh0s+HQf
         gqnzL3BnrgOCPkmB6ItEwrxFB8Z7ziI92ocbyqrgHpMV3cMbcsN72qBZwDGFFQ0PpgqW
         SymDOxC6UfrQ0MzD2BxVTmolZu2eyDRWgm6gM3vIh4Nz8ArKRcg6TNtkTNxNDhZ1Vpdu
         Xu9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437542; x=1798042342;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v5YkTvfAhPkkT4xpIzkpY8/b2kbA+h4HN/0DcJy05lU=;
        b=btluldpdC767HHO+QuRmAIXcxi1T5/rCgyUP1nD2GpB+xKH+3AqIuuGSLu7iTXzEQ0
         3brvXbmb7qVQojacru0lZnwwUTewkCrK2HXKrF8xm5v46fNIDd3oHA7IusLOe8HCIwpE
         EAyozamJjjPNWdLJrERc4SOjd0qISVZzXEDjacMcahfcbaNrYLX6GljB4qmUS5AreOn/
         e1G3dgX7xgWSmpw5F3Ze5xCxckyDnlZLgxGORZpvxQwn7Mwc8coZXfL+WDOqZvhLBfX2
         Qbw/wePJIUuC9RalYgseeNx+HsfaWQUWdAJYC29xe1Vt5tfJR3sBb9pPm/rFUPZwxsAD
         wtWQ==
X-Gm-Message-State: AB4q+uFzv3stEsABvDT2tp6LQS4DF3vUkMR/+v88TTbZ7tHLlT8uvKHH
	VxbayTbl2zTTIQDF0x/F9/GZOO08sYqMoyEfR3McuK8uUj3OPwqa3y6RRQdhyvtAacfRmph2AdM
	nFl/CeXlmHq98ghJzj/xBxzoOy7U2UkE=
X-Gm-Gg: AZFdTZc6E9cLp2PtcHGLR8EeHDDwQlAcQa78LdvKHExPqQm9RZU/VLn2J3CpfcHDu/k
	mOUCx2iP9BbHGzEoezrlqX6y7C4zRpGUurGWFOdtfvzlCnql/ObPM9PvXe6ixFrW+SqaJu1ouMG
	lwvfCFdct9mDAS4ezQ7QGUvoUmAB3xib1j8s9yT2+whjYMpeps7YmKUfhyWJzVCW+9yx7du98h3
	HDcGkjoNwgNARCl5uyb9QUJoeFRs7lhQgSChyZRdix7nOuuy9QnM6t4fpEvjAQW1eUolPw3cpUa
	qTwJciVJIz8cxYJDnzP4P2ZC/zLf71Qi9JLktP5dj0H+3oeOrpYZFIf2S9mlPB5FYSBKQZZjEsh
	sPL2IHrhvBkg6OCdwK5Rjtb1333WUfI7umftpOgCShBpelSMpOs6etxtIbYqOku8oB4tPlxgKxX
	tvxawighcDE2fE
X-Received: by 2002:a53:d015:0:b0:680:4e58:eacf with SMTP id
 956f58d0204a3-680a3f4b922mr1196153d50.8.1797437541568; Wed, 16 Dec 2026
 08:12:21 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216145342.712504757@linuxfoundation.org> <20261216145410.906987165@linuxfoundation.org>
 <CAOusNrNAzdkhDSwbVib+4J5wQYr2dFoohpUADjkR0w3_bqHuzA@mail.gmail.com>
In-Reply-To: <CAOusNrNAzdkhDSwbVib+4J5wQYr2dFoohpUADjkR0w3_bqHuzA@mail.gmail.com>
From: Gabriel Almada <gabriel.lmd@gmail.com>
Date: Wed, 16 Dec 2026 13:12:10 -0300
X-Gm-Features: Aa3M54pXw_5iPBVrCZb0KsVmE1JkBHVPurzjyRmJwl0AxcZ-zdRnT_sTikxadzY
Message-ID: <CAOusNrPtH0gZNPSfxAMRqHdY5Xdr1fv2NKiHT=VNM_2_8Pw=9w@mail.gmail.com>
Subject: Re: [PATCH 7.3 1119/1124] irqchip/qcom-pdc: Add purwa compatible for
 PDC secondary mode
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	Maulik Shah <maulik.shah@oss.qualcomm.com>, Thomas Gleixner <tglx@kernel.org>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Abel Vesa <abel.vesa@oss.qualcomm.com>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

Sorry, my mail client dropped the angle brackets. The tag again:

  Tested-by: Gabriel Almada <gabriel.lmd@gmail.com>


On Wed, 16 Dec 2026 at 13:07, Gabriel Almada <gabriel.lmd@gmail.com> wrote:
>
> Hi Greg,
>
> I built 7.3.10-rc1 for arm64 and booted it on a Lenovo IdeaPad Slim 3
> 15Q8X10 (83N3, Snapdragon X X1-26-100).
>
> It boots fine, and the hid-over-i2c interrupt storm that 7.3.6 to
> 7.3.9 have on X1P42100 is gone with "irqchip/qcom-pdc: Add purwa
> compatible for PDC secondary mode". The three interrupt counters
> (touchpad, touchscreen and keyboard) only move when the devices are
> used, there are no "incomplete report" messages after an hour of
> uptime, and the touchpad and keyboard work normally.
>
> Tested-by: Gabriel Almada gabriel.lmd@gmail.com
>
> Thanks
