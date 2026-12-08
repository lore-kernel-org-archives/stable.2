Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763839;
	b=FqE1U7aD8TLtXVbBUlNDxCa1H/ljnMF0PmZLiv0rGuiOZeKS3s1DWC8o+hgvd7Xvacan
	 IW40NIx3DZ7hAGxMcb76yJUHjCJkb6yKc5pgwXjWHzRww2TSTAVutA48RU1B7CEsBkKVl
	 cMbGsybK47qlk2paXlJzi7MSnnvWyE7PLPzmIJat0e3btm8YHbjEYgCHwQMZczI/5MITE
	 56TmxygT/cIXr6A7qK8gUwbwhLxFppKYg/e4g9IS+H11AieM+BKmm6sMD3yTVcUaWxS2A
	 LhvJhEaSkQ+ejEsxL/LhA5eHxjiNdCj3RMCPwsVgmW4E6CSr3vbEICeiPrapoG1Bjvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CmrPZKhPA3bsXxW4/WuQH8rwTAzPRA5D9dK/K/6c7Bk=;
	b=q19776j/iYKoWp9XihoZ13W7OIopGb2c7AVQVQ5uzMmHo06B5sYX16rRje80qB/CFfTg
	 r3NCCHa9QEwoWGK0pKA/mA2K1fGLspC+Bf6tknyiruP7uCfnxker7y9IlEKg4bjI3lbST
	 MlNUL6/HfteigVRAlEbq6Gl4+/wudSBZNQiuTmj9cqYn789CKNfS+FR8v84f/HIrdWWLA
	 f+lXSW6I7eTIv/GMHdlFvwc1bX9dKRGT11P7ggb/fpJNcmS06tTLw+JsnyjkLwYvKQtN+
	 Z42To8zjq5wKb/lQhc24b2K6L+8C8dMMnzupoNAK8YYleDEq8Hl/GYZksY0J6F4Vduw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790CE606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 21:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790CE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86408192288so207066a34.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 13:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796763832; x=1797368632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CmrPZKhPA3bsXxW4/WuQH8rwTAzPRA5D9dK/K/6c7Bk=;
        b=H7esLkkzLa+ufmF8xSUHmXd8X/+S0zvjhEbs/RsflkDFJby6PVmNy1WKEl9rAL4G8q
         BATgzGfIk/6X5Bt6zh8ItNB5CP62GWDq4b/Fw5Mfx0J2q1oEAMDFiikJ+QdpU6AKqYuj
         mWT5SANuVzIxtm5uw/fRLT4QXufXS0fMuC0jA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763832; x=1797368632;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CmrPZKhPA3bsXxW4/WuQH8rwTAzPRA5D9dK/K/6c7Bk=;
        b=2PmUCF30lekcGAsDLB0GPTfexN7golOkno4Qy28fw6Wq+HQ8MTnH94qECVmlIR5KbL
         +19ZZweQWhr+DOJffd5NfXrKEHHCtHXm1cJ6WQQjkpE2lvvOwYGu4ja7pdGxIKlkbpk4
         AWgIcjNvWqds3DSGnSY6yANpvDF19NSFGOAkwUBvQZd2QYL3+S1Clp8FotZ6G5lGt70s
         3FZOYFGkke3GXJesc+eAM++88MZLZUGW3p3bHftH4zJjQg1e/sDn3E9PqI9LEkUsYfOK
         VollSGGMJbIktziZOoqkFIHjJIpLj95ro0oWSnRz7FwaQ/aOw04hrWPMloWTCDtFlyfG
         zLHg==
X-Forwarded-Encrypted: i=1; AL+hErEgUaS9zeOxa3De2+8GatVD4Me557N28WbLbrBeovG8vGEKUexTuEtXYW41cFhDj0u+C8aWhdM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TLF9U8sJaARxx/txp20eL3UfI9aWrsq9cOdc/LBw9bUReJE3v
	8/3cpMxxPl9Piwep4G3cktgBEp1hUFh0ELKRz4wogZSyG5MuzvHn76BaxWQe2eVko4w=
X-Gm-Gg: AZFdTZchs49JDdxPdAaFBe+GfsS6KP+mCdgjrBnm+i/CZQhjXK5CSB3toypjhHrZ8X9
	2hFjdgM4qxnX5cVJGzbSNBFbhrYSi9sB0wEBY65CAXq7Dcj6R58PqSOTXytBp/d/6viOmg8Xxi4
	2YRmETC7uLMIra9lsCMcIuMbrKH6KoYlFUZ8PFlcWbnFRjXvJBwZ7WGPvcgXNyJN2hF7IQcHCQL
	7OdpLUG+Vh1V/cry7KYwpjTboLcPbd2QeIafiWeFk8WAZtwKZ9FiYyqkhnztxEPi+7htndojxnm
	ZA8zyE+PZ9bIV11RQtIV+mQquv4oAmL9QperP1zoMX+ATUyb2dvexo5Spru6kVtdSsYj4y8N+bo
	ouk4dws9M5UcBrFKyb41UrbgGYQ8Pn5iEbEevRw+7hYpgNElNyS+54cNqew5Z6X7s3UuRTuBZtI
	5PijFAyJy/JpGH4WyArA4fhKYbXM9P60IFt8b0lGCcb55109xwe0l79LuAtzaF39BrLkdM+JMqN
	dAfpw+8jj5rE+XMe7mzw/07j/1KErMgej/nGrNMjo9yhwvAXSKFAJJ7JMnSdzrkudo+OHK3xmkK
	pEUL5Fq0vosc2XmLnu4iuQOGAxqjdhfuDkxDcw==
X-Received: by 2002:a05:6830:71a8:b0:863:43a6:244d with SMTP id 46e09a7af769-8643c40cff0mr254737a34.5.1796763832398;
        Tue, 08 Dec 2026 13:03:52 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d951cb3sm216811a34.11.2026.12.08.13.03.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:03:51 -0800 (PST)
Message-ID: <f64f4417-c930-46c0-b41b-54bd41971962@linuxfoundation.org>
Date: Tue, 8 Dec 2026 14:03:50 -0700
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
Subject: Re: [PATCH] usbip: vudc: check ep0->req_queue before
 list_last_entry() in get_gadget_descs()
To: Ziheng Wei <zihengw03@163.com>,
 Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan
 <shuah@kernel.org>, Hongren Zheng <i@zenithal.me>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>
References: <20261204031417.1758713-1-zihengw03@163.com>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204031417.1758713-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 20:14, Ziheng Wei wrote:
> get_gadget_descs() drops udc->lock to invoke udc->driver->setup(),
> reacquires the lock, and unconditionally calls list_last_entry() on
> &ep0->req_queue. If setup() did not queue a request or the queue was
> emptied while the lock was released, list_last_entry() computes an
> invalid struct vrequest pointer from the list head, leading to memory
> corruption in list_del() and usb_gadget_giveback_request().
> 
> Check list_empty(&ep0->req_queue) after reacquiring udc->lock and return
> -EPROTO if no request is queued.
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.

What happens without this fix? How did you reproduce this? Also
compile testing isn't testing. :(

Sorry - I won't take this patch.

thanks,
-- Shuah
