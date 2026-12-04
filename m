Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363459;
	b=2nKunbqThu9qMw20vjeVveaZyeg3HGGc/J4XU6Tv6M7/iXARzOz8IPg+IUXLrHGAexlp
	 AJ2JeIsz4AnOfuyiM3GrdSsS7+VcvMJDWhbbHc8jOObzZajTI4Sgh95l8X3dPLdRiq0XV
	 YACbGH9DsmzJVRnNrnmh8vYiJEDp3BcJlDgmsBBa5Dw0KxqUlnC7VCbSHKUv0MNQCnjTd
	 Z2gxUNBQ3ze9cHsteavee0JqMKrCIzrEFhS1slfeRA5XCdOdijATw3fD2I0/eKpMveIL1
	 ABSOaA0huSTiiXUeMKZ0CiTl0f2aUK9hrsm06fLOrrLBwqZczYo1pVzTUH4K0Ch8p8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sfdtX+AMk0GV0DFugLCQwp2uj2b2EuXXPOZwDXZXvyA=;
	b=cyf23H1HPEaC2J6RqRStuIQnVXxw1TkKvcR45UdkfcNcxf1YP6w+yBghRv6yo3FVc12W
	 FiOXT7W//tsrKLkRdMnciFNzNC3MFZjRXGnK42yLqboTaofcGzhuReWN/pa9zaTyP7JAp
	 hzLC6KLoAmyaruw6bX+GbhiCF9iIf9rUZDOtelD4ktZQQzp3CidKgzsW0KA+UymVmRmJH
	 hWwvlQPtXBdUVu4yg7FMLBM/7G+4ZYORZFwurWRWbpleCmzGeZNLgHXJ1yQ1idjOfaVnj
	 YANTcfWlM+tHinUuZEk2MF+LUQcCX5XfDp2C+VFFTCwBObriSrJza8WQP7muKJnoOYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axCIDxql;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A325D606A690
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A325D606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axCIDxql
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso210740f8f.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 21:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363457; x=1796968257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfdtX+AMk0GV0DFugLCQwp2uj2b2EuXXPOZwDXZXvyA=;
        b=axCIDxqlwSRz8j7m7Xo4UmcKgi2/mKMNQpaG5yHvKWATtkL3tauFi2bdcoymioEZW0
         r02KTQikJuNyHygAxiM3rItPn+W57B++DODCoWYwvd0WGqTxmCzdQ9KLe6ygadJpsqhH
         fr9nSsgTlbRDpUstGGEtq1uJh4jKWYVfL2cr6KLOYE2axDZOyvQveGNWED4uMKD2aOLA
         vTCLBTdHw5zMdy+LOQzZS0T6jFoJ2Ri6ScIykG1baxFP75YP+klJJi33H+zPiFI/RKbg
         L2ubr/pXGdPPpHgPFpu468yDAgnXX9wAPqwW3EXvD+YqYOjXE+R6lXPiKxmr/eemIWsq
         IZKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363457; x=1796968257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sfdtX+AMk0GV0DFugLCQwp2uj2b2EuXXPOZwDXZXvyA=;
        b=gAoH4DAKhbVY/KSf5SiumG7EUZ1anovCrJgDMAqt7b50mC+MmRuD8IqFogGepWdOzd
         E0XJYrjIfNZwyNsyIUwt7e+AFYW+Y+nEcijWMtYJLeobdr3edcqzTRFn5LZnufvA9l0z
         cTGr6ouq/k0yGtqZUoddxftIKH4myQ4IM4MwlFh7xxoncNjQlONGb8Ca0MPqDuWcUFxF
         yCa7x282/Jy/RI3zSRUxBkEANPuhEvVO2b8RoWN8J2djlSqFMv39ENzTsnYW32xngWJx
         ySD9W1tvunbAMimbKkeb0SRrsWqteHhrmUH/AfFZ72rxBG9aCFRDathfy7v7ipGaaYFc
         juTg==
X-Forwarded-Encrypted: i=1; AL+hErGe5EhEIQtNuBaKOnhR+KoyztBxFiglxA37qafkKzCbrnGIZ2fg8+nAgTnNGj1eInJZyva7qKg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RGs2CxcaGP8lsh3gb4hLfnGxgpPvsIrGUl9pfP1mxMrMgov82
	hyxutQTp0VisNn1FPYloT51JNyu4i7Y4Up9Qo410dAwXWpZx3HiXM9Hh
X-Gm-Gg: AZFdTZdWFtGNzSdK92rgURF3GIOHRqFUPqBkw7xhcq8o7ZqjcmmxrRWzlb2LVlkl0zh
	9da7+QxowqVU6IV9eg9tq7Ath7nG5PIVFk45eI6+KaJbU9o8QLFxcP8c/pPo5sTgTCUUt0y3hSO
	Xoh/w4qGY7bIkBtwwHOjwJJj71SZWkBtrAV8hNS8lUQVVh4B72LFeNhorGRSMKJVEWHZkOeSnrb
	iXhtvv8AFLj5hWyXxSEp/Hb7efJYWD2iIO2GqGH6bldhBywl+gq0bfpUCxjDxZ2FZipbZC6wZgC
	8lSrkdTmlDVoD4TQIf+CFho/mxmV/ot+FfnFddY4JspVMc0wstsjMXH12xPVAML7o6HEVSuED4V
	dX4BV9Fs/4tesJeTIGGmo/AdWLGnfj8+6qdVkp3wwpUcuH240D9aI8er+0lUJYXMbhTWwHX2eEA
	9xnYjHAgZu8kKY5/T9KaXA5LUPz7Ywz3gL8Ku0SwY6qxMAPX+ZbxLDrsAsl3A1Vxs9AzY4zZKfS
	ZAbq4K12d8mw2iJKgT0g05MRFR4TSXzvN2hAg4ducvTmqlsy2rBCwuykpta2vZGMHAvZSZa18hu
	7raFJGTdsYJoFLadc9Xxh0wXTqUK26WNFhTaY7dVjG/bgU77GAbBDnfzuohF0TElCMY48NBPpaL
	yNoLplKbkzcMUpxhPgPVl7w==
X-Received: by 2002:a05:6000:4a08:b0:48e:bf0:30f with SMTP id ffacd0b85a97d-4d1ea1d6039mr1706371f8f.34.1796363456990;
        Thu, 03 Dec 2026 21:50:56 -0800 (PST)
Received: from Raghu007.. (sgyl-44-b2-v4wan-174108-cust110.vm6.cable.virginm.net. [80.1.81.111])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm3392911f8f.37.2026.12.03.21.50.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:56 -0800 (PST)
From: Palla Raghunath <raghunathpalla.0209@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Neill Kapron <nkapron@google.com>,
	=?UTF-8?q?Micha=C5=82=20Nazarewicz?= <mina86@mina86.com>,
	Shuangpeng Bai <shuangpeng.kernel@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Brigham Campbell <me@brighamcampbell.com>,
	linux-kernel-mentees@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com,
	raghunathpalla.0209@gmail.com
Subject: Re: [PATCH v2] usb: gadget: f_fs: fix use-after-free of ffs_dev in ffs_free_inst()
Date: Fri,  4 Dec 2026 05:50:55 +0000
Message-Id: <20261204055055.42724-1-raghunathpalla.0209@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026120350-conjuror-width-14d5@gregkh>
References: <20261120230711.14330-1-raghunathpalla.0209@gmail.com> <2026120350-conjuror-width-14d5@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 11:16:58PM +0100, Greg Kroah-Hartman wrote:
> Isn't this fixed cleaner by:
> 	https://lore.kernel.org/r/20261120210616.2293426-1-shuangpeng.kernel@gmail.com
>
> If not, please resend and explain why that commit does not fix this
> issue.

I don't think it does. They are two different bugs on two different
objects.

Shuangpeng's patch is about struct ffs_data. ffs_func_unbind() drops
its reference with functionfs_unbind() and then still takes
ffs->eps_lock, so the patch moves functionfs_unbind() to the end. It
only changes ffs_func_unbind().

This one is about struct ffs_dev. In the syzbot report the freed object
was allocated in ffs_alloc_inst() and freed from ffs_free_inst():

  Freed by task 17408:
   _ffs_free_dev drivers/usb/gadget/function/f_fs.c:4336 [inline]
   ffs_free_inst+0x233/0x2c0 drivers/usb/gadget/function/f_fs.c:4152

ffs_free_inst() drops ffs_dev_lock between ffs_release_dev() and
_ffs_free_dev(), and the dev is still on ffs_devices in that window. A
mount with the same name can pick it up through ffs_acquire_dev(), and
the umount later writes to the freed dev in ffs_closed().

No gadget bind or unbind is involved. ffs_func_unbind() isn't in the
syzbot report, and my reproducer only races configfs mkdir/rmdir of
the function against mount/umount of functionfs, without ever binding
a UDC. Shuangpeng's patch doesn't touch ffs_free_inst(), so that window
is still there with it applied.

I'll resend v2 with this explanation below the --- line.

thanks,
Raghunath
