Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209801;
	b=XpqkUFEdqcMwVn0/6JODQeWlXo4mC4A565Y4MovW1FR/RgqJXJC3yNPchJN6MyRt7BQr
	 yxpjARmukM1ALqX5dzWeW88PGQAgPBnkxKgULkRSstF1xCDtqO0OYHcaB6Cu1LXmyeT4u
	 6V0ZeItzxBuoVSv3Kv3l02WJE+4wAH8bKmgJwmwB3qBxiN7YZOfgX5eiiKhMM5yghw+Ek
	 OIR6yc6lwqzKGQUtjmrM1ixx87ofFkcnKmU+b/0NHufxut3Rh5ZqLxI74KfHcw77k2HdM
	 2Kspro33UYOEBd3B+G+JyBSP4XTPQp+b+XAWz5SdZH2tUlbMH83LE2Z8Y4oVfE4aC9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GLYrHA1uoQUtTJgM3/TYIUg4w9ePXfgLxgWylqwOZWk=;
	b=01Ax3aG32kZoGbV/mwwkvrQcRGN9R3U2C29zSgLOs/ysVX94WPk3Zz5somKI5uukPmMH
	 5rV7LptmSbio5/nCG7IrsIcGXW3HUQPJ5zUFF5VmgjLOwmIZNrplY0DfT4ZDfCxF3ME48
	 8cf+gmaXuy7ZAArzf/1Y2lAG0OGL+zECoF2qsiqbhKzpiCBcgRMsoXJsnKGm77C985IbU
	 EtJTVaQVxwIe0wvNJT+cIn6aEcoKJylyTYlAGGB/emDN9ROe+tV19TB1kCNiwlP/Ty0t8
	 joTH+ZoFI44/iJY+VJkB8dLmVUvQclHxpuzpa1PZmwXMXd190AC/A8Lksr+mwbD4DUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2ZCMtSB;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17BE606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 11:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E17BE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2ZCMtSB
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so2388342a12.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 03:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796209799; x=1796814599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GLYrHA1uoQUtTJgM3/TYIUg4w9ePXfgLxgWylqwOZWk=;
        b=d2ZCMtSBAS3vXZwy6gUadlaoxmLyq+g19BdvspooScSh1IAchYmNuvC38MSgqyUzim
         Il5q/FzER9cC/vcHVHdLT9NJ9nJfekuxCCNU6qq3nd7xfWffAhkNtaHutL9O+KxnvlLW
         ISaC1gdjh6nC9+Plfa6Qf0h7frhW36sl2OdR9/FpZhk2nasucppBBnq850pK4ip7dQSA
         zFoIjvCQ8KdpU/qeyUWyJPePASRYvz2mM1NVH3dYLfNBvV1UjsDZwDoqeDEhuwVESSMp
         hsWK7OUwA6EsyS/Sek/eWtV2WewTTj0opuMoTZ24ZcPHo8xohh6nfu21rFCWlOX3HnYd
         GgNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209799; x=1796814599;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLYrHA1uoQUtTJgM3/TYIUg4w9ePXfgLxgWylqwOZWk=;
        b=mYPr8sb5qzollodARp5XrHJP7Eeye5kA4DC5wCjOe+lT2zjVntbdv3+WjpdA67M4Bx
         6ZuYNTnvC9nenOmgCIeDnAN8dDRtdcf7O8c1t9L1itqV1C/sdIJD4HjgQCPk2GFRIVeA
         U8e8zLrGf5qV6ZvIHP5qicsAxVeSOCQkKUfxEaQbfct41fI6wZpnGsr+3RAC6D2NReCD
         hPwOgy3eydcQpXZTYh3GsEJwyqH2nu/YCUxoypTyofbZ/RQYsgSRhhHa4TxZcwkdAsx5
         9Ad5/PYIiaUbOmdrx/dW5OM4N02z+TXURZKqIgJ5qnxTtIuDGgSZ04uvAZZUim+qn6Ur
         N7qQ==
X-Forwarded-Encrypted: i=1; AL+hErFjMJVJBsVfyhDesuRPc2ce2VmK2qGlZDi1Blm01BkYEbZCxqod7KVsTDjthLX0TRFudiUBg4A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9N30H4Cp9osUT/80hD4WJFDUbNTKnIvrM3pQKeGYB+Qi37bm1j
	xEoorL8ACYd6Y/W1FeEgFOOdwbCPY9RUbfZdcLUCJit5DvWvxIg6QlM2
X-Gm-Gg: AZFdTZdli9zpcnpPgik/QfDAjvse6VEoqFjtALKJHQ+Xny3OlEaCcfxNaRmKLEvweY3
	85eZR0E9OtWnfwoEs3kPqdqTs9d4vQRpl5yuHtzeEH8AGr5m3gngChotKLuI5B5AMbBqTUfoQTM
	Karr+xIL01EOPXUPIclIYue5IBHWql4tCsR0MByMTIq7tbCKPm3LaE0k1vaNavgRbDLCOv4r35F
	WhfAAc8bluc/8OoWVSOEq6LEBJ1obtf40X+uGZ3PPDLknclX2MUo1jk6rZacd3Yt2+fvwymyTvk
	ewtFe2bLf0K3TXCp3s/gag9CUmrEMWEUsrMNY+0DEfeWGpJKYgDWeVZYKuWi20eOCaW6baZaoEe
	APzXvZKGD4EHb+NnNJtOn2O+q4PjqYv60mgU5W9RFEr7uM0tQCBaA/aM34C1EIzbDz0EaOs2E3v
	VIluGe1WArSSQ94hbfnwb7aju++WsXuhgbBuHmyNRduqAF2WS/r7B7kp4jzYkGWimOMRV7WFZ96
	SoVznmwWIxOKipaPYjPec7YmkNG+WZKK8fNXQukKUS3+HWiJX9z04+/kIcTaFHV1M7jPoEyckjC
	9B8TLNH7WYu4ow0LCCWu7OXWkVWaibZ/cDV0QxifZB5mCDR5Y1ZhXrgytb4RPlzxp1Lgp+piTAt
	ZCZ/IdF+tBS69g/HUthcyrhWYZ/8xDX6VZPrrY/KOQ2Ruch3TXwhFMMUvsbBUkdwHqK9RcSWH3i
	t43JxcNcKEjJya9hbN8QALhL8l2hx8ZkJ0BEJn0vV2OVlnN27t4+M2WeqLIt3H/fgKMTca0kkYd
	BRsCDfG0aI=
X-Received: by 2002:a17:906:99c9:b0:c48:a838:c17e with SMTP id a640c23a62f3a-c5131848f19mr3136196366b.14.1796209799112;
        Wed, 02 Dec 2026 03:09:59 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1314920966b.37.2026.12.02.03.09.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:09:58 -0800 (PST)
Message-ID: <58f4675d-7cb0-4517-8837-427c8ac78880@gmail.com>
Date: Wed, 2 Dec 2026 12:09:58 +0100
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
Subject: Re: [PATCH] media: dvb-core: avoid dropping device ref on frontend
 open failure
To: Yousef Alhouseen <alhouseenyousef@gmail.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, syzbot+40339ea82afa8184ad5d@syzkaller.appspotmail.com
References: <20260628091844.37577-1-alhouseenyousef@gmail.com>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <20260628091844.37577-1-alhouseenyousef@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 6/28/26 11:18, Yousef Alhouseen wrote:

Hi Yousef,

On Sun, Jun 28, 2026 at 11:18:44AM +0200, Yousef Alhouseen wrote:
> dvb_device_open() takes a device reference before calling the frontend
> open callback and drops that reference itself if the callback fails.
> However, the frontend error path calls dvb_generic_release(), which drops
> the same reference while merely trying to undo the user counters changed
> by dvb_generic_open().

The same double put is behind the older syzbot report "KASAN:
slab-use-after-free Read in dvb_device_open", open since December
2024. With vidtv it can be hit on demand: open the frontend read-write
while another thread keeps sending the opener a caught signal, so that
dvb_frontend_start() returns -EINTR after dvb_generic_open() has
succeeded. On v7.4-rc4 with the syzbot config, the second such failure
frees the frontend's dvb_device while dvb_minors[] still points to it,
and the next open gives exactly the syzbot report. Failing the
kthread_create_info allocation with fail-nth does the same through
-ENOMEM, and a single failure followed by an unbind of vidtv ends in a
use-after-free in dvb_media_device_free(). The syzbot program itself
gets -EINTR on every frontend open, which is why it hits the bug within
seconds. I can post the small test program if that helps.

With this patch on v7.4-rc4 (it still applies, with an offset after
the dvb_frontend_open() split), 200 interrupted opens and repeated
-ENOMEM failures leave the device usable, a second writer still gets
-EBUSY, unbinding vidtv after a failed open is clean, and the syzbot C
and syz reproducers of the older report run cleanly.

Two remarks on the tags. The double put on this path exists only since
a2dd235df435 ("media: dvbdev: drop refcount on error path in
dvb_device_open()"). With 0fc044b2b5e2 alone the dvb_generic_release()
call balanced the reference taken in dvb_device_open(), so I think the
Fixes tag should name a2dd235df435 instead. And the same patch can
close the older report:

  Reported-by: syzbot+1eb177ecc3943b883f0a@syzkaller.appspotmail.com
  Closes: https://syzkaller.appspot.com/bug?extid=1eb177ecc3943b883f0a

Tested-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>

Thanks,
-- 
Krystian Kaniewski
