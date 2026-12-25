Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798167336;
	b=EEvuNWk/s6+lA6rXjV0lS+Y5lHUmfHIo0dwSQA+22zQMopSJXWa8+6B2LuHVf83lDCBv
	 maCSnAD9kq3HcFaT1DyW936onHRP5z/MAqhmjMfh84gQft2LvHn988mNtLd7BdFWDumZX
	 fKcp6oai8ckrt05IcREEEEZPd8rkSmbe+VlYQ39O8gVfH2gBo/Mhcxi2Qa5Fqq2pi7S99
	 uU8FB3K2BmuVPMEtkQBD4EwRigpwa61uSRXn1shKQbtZJatA+HNc++dJies4ZQzNVL8RJ
	 DTVP3SwqyvU3L8wJft91jhJGMYDvkz+0ztoqZL2OSJ3PWzmNl9iDH6jxzKVB8rundwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TOO6tv4r1cqnUdYyzVvYoBQk39aY2YH+HbAEu0m7D5k=;
	b=0PAmZJwBZ4MQTz5zCvbetOc1e30alffAfB5DGS9gE6JHHFr7rsY79P8Ve7am9lwdgk5g
	 PIUxQNMspVDzeVc9FYY0r2ERIr93qGP2+lAURMGyDU2ETzGCCyaL26Px9l/mKF2xyZ4pe
	 Om81Qyq1s9jDDF1C8JXH9T7lVw367/85VoriQLIiV1Zfs8GPrTWicgVaTJ9nVe7Hpp5c1
	 HfoCV0bP8QX7BeS1RAbmoUzcgKIFznqWYN47b9JGJaOwSJur+rZXKvbsVpw+xGceOEdyF
	 P4422Mfp/Y0NwRENaqiNgZgzOqHv34ynRMfT/9JUTVpuPJZD5lkNaqAs0QMRZKixUAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZnmyBVZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DCA606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68DCA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZnmyBVZ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4581479eec.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:55:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798167334; cv=none;
        d=google.com; s=arc-20260327;
        b=f5TR1aO1QuekYhZZnm/NyR/UHl+zGiV5gLKf+FSVwqmC/XYnI4LTFtH/2c4B/pMtQ8
         9wmqzRvHDYI2UhXzy1bFN9+1zMuEP3bwfTMk8UQ3H1/gWh4favlGkuW3kvndOS6LwcX+
         1USfG0u0IDPhwLAiAsqL3qmtZe7CjaiIdCJ7kdAJLUQn2vVdYtPrTikUtwMG1lfz+tG5
         HL1j+z1xviiTJsOcNv8PirXJ4QKZWG4V7Xb5cMbXaYbLTMhLJ+u3jyQ1JQf7ysB20lQ2
         jJm5kUxAfgyy/ZcXoR46/NKJm/DDiBllPQOacW/78lNm9+LWTgqx8UboZZQO11h27Xjo
         SATw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=TOO6tv4r1cqnUdYyzVvYoBQk39aY2YH+HbAEu0m7D5k=;
        fh=+vpRMy1dlow7BytNPM0HqC1Yg3FNkTaXyFKFurI+KiQ=;
        b=FwKQYo2pVGWtFC34QamlZNTSsTenxL9JVXkBoKYfFb2Na1oczkRb2K6FoFkedkUTpg
         7Ge7oZtblhSNTxm6+c4SnG2HMyY7mN6ag/ZVKmxRYo1fSA+T8dtGExJuUvr0BJO1l1pT
         UHmtudaixPThij9mRlX5RenNTo3qDg0JKIQUqRnRP3OrB3ML+lSvTRzLojo/Aw2NjiS9
         ny2lvS2p+GqJ9EBAERJTb3629TrDzwDCkMOXShI924X9KjKBPsSAEjBpyOzbqLaH0xDw
         3qcFMG3XRIVg7SdvBDlUxAgBrBlJJuxhuFbN0D3V+14w7Twn/CGcHoxa+3i3mgs06INP
         5dXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167334; x=1798772134; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TOO6tv4r1cqnUdYyzVvYoBQk39aY2YH+HbAEu0m7D5k=;
        b=vZnmyBVZCfuoSELXv21CB2TVmuRFUrhc7cogOTxXMo+JvDpCTIIYSr3Ujt7nVgQi1O
         SFr/0L/rnUVBDve9WW5bqPOg9hqpOmpjcefxTZ/8WtUZllG4Xn5kHXqOUd9dooJxArGs
         OohQCOFDZ8oZJR0J0hQvKsirvfvSElMc89/AQ19b2A8isjAX+9tTdD/A+t752/pfhqhY
         ruU6jyI0RyEzzN2FwAmVhOE99wByeEEQq6Eu5mWb8+D7N3gc5CTxXCT9opMlsMrMa78e
         wrkbJsc4MbFtWVw3BtsM3kIfkjJYqSmEJxebaiPApTEcKIscOxnxLqWDmTW0WbuknrIW
         Rzww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167334; x=1798772134;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TOO6tv4r1cqnUdYyzVvYoBQk39aY2YH+HbAEu0m7D5k=;
        b=Rjop7VMHJdnTJIlHCArxTJTiH0KaMguY0jJylFt+KoB0m8tU52GVxvDi/oPh6ji9IK
         fl3bZbTsAgSb1QqTCGLKkJoxeH8vKPivCiqoZ3wBIM2vy0p6uDjxxkkBHPAy8tLf9QvS
         zHoWo4yOiGQdvjbpdWzRusaGm+ELQdyj/1Yp8EFRASZgEMzQhaUbGx2cK8+MAERUAgFa
         BtrZchnUFeMgq8nKR7ky2p05thp5HOd4qReW92SFiRLRpeLZVaIub9745Cr+lwMn4wYp
         9fkYOHaLNK0dD4J6jqNjyWegzDBHp1iyTtSppNiXrOSfOmndfDYxA2TMzuEHa1Y4XgsT
         Kj6A==
X-Forwarded-Encrypted: i=1; AL+hErFN4apthGC4aoWe26rg1G74L6tfld0HZburvmCe8EpYmTEx+J9iOcKasp8KiduW0nY8eF1tIAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6+7xU0z2WPKBoBnFhcwwuIEF74217bactxvL5xT3JEdUv4gAC
	3PbIobWNplaam8FhRm5z8qiQlp1Zh85LqQhHSYNQf9DBBe335sg64E0qQVKIyVKHGRgf7vTmauQ
	xRVHiGT6p0dF15/cAY+Afo9PHKYtldGs=
X-Gm-Gg: AZFdTZeh10zoGLAy+BYGDXXFJ+wVAwg/aParhmAVBngxDzplIDHbEFu4pAFAaL8/ceJ
	fus2xkjYMXk6O+khtAMz3tFAmWCirOdva8xzVLaoMx20vdzTKfXD37brGbBv40DpVOFu3Dmt16m
	yAfOO8nEOPovXyuWK4I3UVmRzvwfkrSeUzo3x8tyZ2vNHIUlD/LKhnsRXWMETKriBqT7CgICyXY
	L1T6zYQ1Ims+41hP05m3i2RCn/EFQTkL3jqx8D7A2LqGkPR4NmryJALVuvh3puY5VKhW5/d8Kix
	ZFiW+1LVF4Bui0+Wg3nSBefYfY9jZ5CFhIOFu+6pfUA1TCYZ3tGywGAF/CzcYi6Pl6TQAXq5yKd
	ZvnGtc5rEc/y+vUNCmEXr9gkf2uCidiJZ4MsviDTsjEcWOj0EWQ/U+j0XLg==
X-Received: by 2002:a05:7301:1484:b0:389:e910:b742 with SMTP id
 5a478bee46e88-38b27960634mr15983687eec.32.1798167334404; Thu, 24 Dec 2026
 18:55:34 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 25 Dec 2026 02:55:33 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5qynT3dlbg==?= <bobodcf@gmail.com>
In-Reply-To: <20261225020056.40918-1-danishkhateeb03@gmail.com>
References: <20261225020056.40918-1-danishkhateeb03@gmail.com>
Date: Fri, 25 Dec 2026 02:55:33 +0000
X-Gm-Features: Aa3M54qTgsG5miTlUEn9DPZvn9xLVs-_nx5vvyYRFlVqJ-2HDvVDroY_Y9VT1Tg
Message-ID: <CAOvpnj8A9qzVnBtOZ9t0xsRSc_MWWH8ydgVtNFerjfARjB8BDQ@mail.gmail.com>
Subject: Re: [PATCH] ALSA: rawmidi: Don't send data before it is copied from
 user space
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Danish,

Thanks for looking into this and putting the patch together.

I applied it as-is to the Ubuntu 7.0.0-14.14 kernel sources, rebuilt
snd-rawmidi with and without the change, and re-ran the same SysEx
workload on the QEMU USB/IP loopback setup from my original report.

It fixes the corruption here. The results below are from six paired
runs.

                            Before          After
6-byte writes               94/3000 bad     0/3000 bad
Whole-message writes         0/3000 bad     0/3000 bad

Each batch was 16 SysEx messages (712 bytes), and every RawMIDI write
returned the full requested count. With the patch applied, both the
decoded usbmon data and the gadget input matched the original data
byte for byte.

I also checked the performance impact. Average batch submission time
went up by 0.6% for 6-byte writes and 12.1% for whole-message writes
(roughly 10 us extra per message for the latter), while round-trip
throughput for matching batches stayed within 1% either way.

For full disclosure, I used ChatGPT-6.3 Astra to help with the initial
investigation, code review, test implementation, and analysis of the
results.

Tested-by: Owen <bobodcf@gmail.com>

Thanks,
Owen


On Fri, 25 Dec 2026 07:30:56 +0530, Danish Khateeb
<danishkhateeb03@gmail.com> wrote:
> snd_rawmidi_kernel_write1() marks space in the output buffer as filled
> and drops the lock before it copies the data from user space. If the
> device is already sending, it can send the old contents of the buffer
> instead. This was reported as corrupted SysEx messages with USB MIDI
> when they are written in small pieces, but large writes are affected
> too.
>
> Copy the data to a temporary buffer first, and then to the output buffer
> with the lock held. A write() that fails with -EFAULT now sends nothing.
> Before, it also sent old data.
>
> Fixes: 81f577542af1 ("ALSA: rawmidi: Fix race at copying & updating the position")
> Reported-by: Owen <bobodcf@gmail.com>
> Closes: https://lore.kernel.org/linux-sound/CAOvpnj8nB7sYR_EFw2Oc_h3RVY6s2trNY5_UePqmM3yw2eCT7Q@mail.gmail.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> ---
>
> Notes:
>     Tested in a VM with KASAN and lockdep, with f_midi and snd-usb-audio
>     connected through dummy_hcd. Batches of 712 bytes of SysEx, as in the
>     report:
>
>                                   before          after
>       usb-audio, 6 byte writes    32/2000 bad     0/2000 bad
>       f_midi, 6 byte writes       26/2000 bad     0/2000 bad
>
>     If the copy from user space is made slow with userfaultfd, the data is
>     always wrong without the patch and always correct with it.
>
>     Blocking, non-blocking, O_DSYNC and O_APPEND writes, the sequencer and
>     amidi work as before.
>
>     snd_rawmidi_kernel_read1() has a similar window, but only when the input
>     buffer is full and data gets lost anyway, so I left it alone.
>
>     Owen, could you check that this fixes it for you?
>
>     An LLM was used to help with this patch.
>
>  sound/core/rawmidi.c | 45 +++++++++++++-------------------------------
>  1 file changed, 13 insertions(+), 32 deletions(-)
>
> diff --git a/sound/core/rawmidi.c b/sound/core/rawmidi.c
> index 630d9fc8e9da..88a4b80cc679 100644
> --- a/sound/core/rawmidi.c
> +++ b/sound/core/rawmidi.c
> @@ -1571,17 +1571,14 @@ int snd_rawmidi_proceed(struct snd_rawmidi_substream *substream)
>  }
>  EXPORT_SYMBOL(snd_rawmidi_proceed);
>
> -static long snd_rawmidi_kernel_write1(struct snd_rawmidi_substream *substream,
> -				      const unsigned char __user *userbuf,
> -				      const unsigned char *kernelbuf,
> -				      long count)
> +long snd_rawmidi_kernel_write(struct snd_rawmidi_substream *substream,
> +			      const unsigned char *buf, long count)
>  {
>  	unsigned long flags;
>  	long count1, result;
>  	struct snd_rawmidi_runtime *runtime = substream->runtime;
> -	unsigned long appl_ptr;
>
> -	if (!kernelbuf && !userbuf)
> +	if (!buf)
>  		return -EINVAL;
>  	if (snd_BUG_ON(!runtime->buffer))
>  		return -EINVAL;
> @@ -1594,7 +1591,6 @@ static long snd_rawmidi_kernel_write1(struct snd_rawmidi_substream *substream,
>  			return -EAGAIN;
>  		}
>  	}
> -	snd_rawmidi_buffer_ref(runtime);
>  	while (count > 0 && runtime->avail > 0) {
>  		count1 = runtime->buffer_size - runtime->appl_ptr;
>  		if (count1 > count)
> @@ -1602,42 +1598,19 @@ static long snd_rawmidi_kernel_write1(struct snd_rawmidi_substream *substream,
>  		if (count1 > (long)runtime->avail)
>  			count1 = runtime->avail;
>
> -		/* update runtime->appl_ptr before unlocking for userbuf */
> -		appl_ptr = runtime->appl_ptr;
> +		memcpy(runtime->buffer + runtime->appl_ptr, buf + result, count1);
>  		runtime->appl_ptr += count1;
>  		runtime->appl_ptr %= runtime->buffer_size;
>  		runtime->avail -= count1;
> -
> -		if (kernelbuf)
> -			memcpy(runtime->buffer + appl_ptr,
> -			       kernelbuf + result, count1);
> -		else if (userbuf) {
> -			spin_unlock_irqrestore(&substream->lock, flags);
> -			if (copy_from_user(runtime->buffer + appl_ptr,
> -					   userbuf + result, count1)) {
> -				spin_lock_irqsave(&substream->lock, flags);
> -				result = result > 0 ? result : -EFAULT;
> -				goto __end;
> -			}
> -			spin_lock_irqsave(&substream->lock, flags);
> -		}
>  		result += count1;
>  		count -= count1;
>  	}
> -      __end:
>  	count1 = runtime->avail < runtime->buffer_size;
> -	snd_rawmidi_buffer_unref(runtime);
>  	spin_unlock_irqrestore(&substream->lock, flags);
>  	if (count1)
>  		snd_rawmidi_output_trigger(substream, 1);
>  	return result;
>  }
> -
> -long snd_rawmidi_kernel_write(struct snd_rawmidi_substream *substream,
> -			      const unsigned char *buf, long count)
> -{
> -	return snd_rawmidi_kernel_write1(substream, NULL, buf, count);
> -}
>  EXPORT_SYMBOL(snd_rawmidi_kernel_write);
>
>  static ssize_t snd_rawmidi_write(struct file *file, const char __user *buf,
> @@ -1648,6 +1621,7 @@ static ssize_t snd_rawmidi_write(struct file *file, const char __user *buf,
>  	struct snd_rawmidi_file *rfile;
>  	struct snd_rawmidi_runtime *runtime;
>  	struct snd_rawmidi_substream *substream;
> +	unsigned char *kbuf;
>
>  	rfile = file->private_data;
>  	substream = rfile->output;
> @@ -1681,8 +1655,15 @@ static ssize_t snd_rawmidi_write(struct file *file, const char __user *buf,
>  				return result > 0 ? result : -EIO;
>  			}
>  		}
> +		count1 = min(count, runtime->avail);
>  		spin_unlock_irq(&substream->lock);
> -		count1 = snd_rawmidi_kernel_write1(substream, buf, NULL, count);
> +
> +		/* data in runtime->buffer can be sent at any time */
> +		kbuf = vmemdup_user(buf, count1);
> +		if (IS_ERR(kbuf))
> +			return result > 0 ? result : PTR_ERR(kbuf);
> +		count1 = snd_rawmidi_kernel_write(substream, kbuf, count1);
> +		kvfree(kbuf);
>  		if (count1 < 0)
>  			return result > 0 ? result : count1;
>  		result += count1;
>
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> --
> 2.98.0
