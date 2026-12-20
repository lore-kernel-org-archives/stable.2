Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751443;
	b=Gt91GX5fs0sFp+PaogzYBSrizIGaJmn9ixmrkUuasY+4CS3/iFF853GC+POb/HqiU66k
	 Qlduq4wSc4l3x7t50NtzHNIrHa3vpd3wtYbaTv6tEcg8k3FpS7EoF74uVBKKULii0Sadt
	 LTQ8zw+NbG2wKM5od9u5IiKkmAyDZQk7pKNQ+0Thd4sE9BOdTsWjjMM+4oa2df1ZsyYM1
	 B+Bn0wbcT9Tk30gfvurmTBRPo7vvU1zqIRwWe3DhmMeBfg7ZkSgBCXkbHlqR6/TpPiand
	 6K/27AxyjePEExGm5qd8KU+q2MyboVmqrhXGnTRk6NAfPDRHS28tkHXc3JAv/qmb7qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3uNFIvTLPfFmkr1XPuyNvbs6uUn6O840unvExb0z/xo=;
	b=ib17VOYf3PPF9eRBhRPCmIBKRkkm5AHyn+XsKrqmks7QAllSmquEGARGs/iLasq+C0D+
	 RJva38Jvo2AccvSGb093ArSg46T6fFkqO5o1W0E20WickR65Am1pAxlu4+mrldIuzzbQP
	 g95Rq5woCgRzon6Qn5SE7bjdxfDZ52silQE54WosIrFUiCiYBFct//tcV7zHfJLvCCetz
	 x6NmZDI6Au2tBZ4vuE+T3dQApDCiQwK0NUdP3JHGFDPcnUx+jr4xORGqPDhdWMJYjsZCA
	 CX0BTy6JkttdpLduvGbX/gNVUH890BBJNmXpZh0f9JNECQE3XBG1526qr3YdRX67aZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EU30YYqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8130F606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 07:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8130F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EU30YYqW
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b8e373b9e4so2184497b3.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:24:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751442; cv=none;
        d=google.com; s=arc-20260327;
        b=jJvoeI98c3fTWC6N5OeMq5UL9Gfx+l6eGrP9JEbB6vHHMBtqiaOgEMZbUgpelC5rMa
         qpYKcOAlWIzGnxnaKE1V4w5hKQjlSoSjCnO0vsxzj9kxssgm0Caoz/lVeHsl7klbXzXE
         bxlJKtTFnqj6te6LkHn5xpjyq24nDWuQNLQLVuhuXv/j5vO121dyZqH3m494atrIB8eL
         dNoPWtqy1hHBPyrceC3V8vYqd7u0D87F2laUPcMoNplJYpLtIZk13t+FN3bp4tZ5soBU
         yD6n+eDJLvUCRSLgUJx7HLC6XIWBmMF3aSqdJBqbWV7ArDbKNHAkzCgI8D5BW0Avu2sU
         ftYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3uNFIvTLPfFmkr1XPuyNvbs6uUn6O840unvExb0z/xo=;
        fh=jvyfa7eXKi53fVuGjymnmhfiuZC0Ysq6t59hnPAsEwM=;
        b=JOfWK6IU9KGchNM9TUmHmijnGKl8IQZ0WlpMX/efGG0Xv73OnO0P4oY4OHr0wekZYw
         1S+KgQ+SXGhzImS5IuDVQ2RuFEv1A9yorXs5Pw9LiTrgJZ1RSyOuFoiDyPTAGLExMBCv
         5WS7+ux46J2TcihLuGIqx73vPC3U4LkYQ7olUpOfhMgduVZCkkH6hQAIUoVvlUq0wAt2
         b97I4mUYYd98q1GyAP3PfyFnq2qnmpWrkk7xzjlN4RsHtOtZAmY8QG/ehAdyEpgaGg16
         74gH6R6u15ywlcBi2NGNnnVDczdfOd6WDcc8aMJPNYaiw9DWkoxqFCu6On0eT7Mk+07S
         jcYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751442; x=1798356242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3uNFIvTLPfFmkr1XPuyNvbs6uUn6O840unvExb0z/xo=;
        b=EU30YYqWMe/aNrc+lOQo4JYHMlnSBBF7+gnE/7/MpfwzaVTK4+2dwy2oJ2U4ozQS7T
         t//U+LQ3kefVozNE84ZxWpfcj2UIdBwVAXCLFX3K0Mg01lGShXAYFaEszTbGSqGhD/f3
         ZoLh2gqxC3yhOgY6qyDziJAkCC2gDMdWdg9GydzuMX5MazA5T8ELmV5G4gkOAghFOa9u
         wLIgGl6ag+zIZW4j7S3BsA7O56pWDc4sHOhZgE5i9Mg87eRLHU3u+dMqhtNS/Le+UmkI
         u35fPlGtWUVWDrTe9n8lnWIYKsj17QgoKb63H6NQoQMCpZk4jjC9pVWCQ0ODKz2SDKTb
         4noQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751442; x=1798356242;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uNFIvTLPfFmkr1XPuyNvbs6uUn6O840unvExb0z/xo=;
        b=eRNXmP5P/q3Kkgux39SOawd1/QWT7r2uhtiPp/LeT+sTVCRPu1PLpp2WQuBtMMppy0
         /SZSBQTH+t3afa4QMaLajP5xGEugkCaKUsp1TN12YSRsZ1TI/L6jPm0SerjWDpCv9SxR
         KQcWJLMphFfQ7bWVq3eJSpPgvfyl90t1cI9P9BffNlakV0uv0+mttzIek1DPfwkO3SOR
         8kLJ66Trzx7OGac/Eux6WIOSPFlmKHabddhq8jG4GOjcsMFDrSbzpwln5lHoptOmHSWm
         3gyKfYcQ1/xJN9v3d4TAddIoyXUJlNB5yroHYb7vj15c8TcLRaV5AUvT3nSd8nfJWY+t
         sx9Q==
X-Forwarded-Encrypted: i=1; AL+hErGFC4wiRMcduqwR3v2VFc/7HGGzzPjiPp5JEYkxFxvv+yRyp+lC27275fwEdApVHB04BADsmBs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRHaHjmZQ7J+T3LSZzwM+J7a3pecz3FSppiUOwPl/TQjGCv04l
	BIXZjm5RVdBiIo360JVZD5aidSNawfAk1eBpKgvk6PbRycw7KEHS1ykS3ts2FQZTGeT6L08a8iK
	JB/spQhaaZedyVOA5aUHS3iiLF4Eo+fA=
X-Gm-Gg: AZFdTZcZax/ZJn0nkWLCGFbdcOOH2DQqOPSwYnBb57c8H67vzpyltF7XOhhhkUzfxno
	n9ViKX2y1Aew4Dap+rbTc6WHkZAGRtB4awOl4QS/zooJ0ae7t03WWHBvCzIi0HH3Owi7fFJp1CS
	L32mwnqssYS6oERKRmyR7osduWGRI/1oGINcJGRsc+Vmyoaorr/pZ2wz8rroWFReDa5IFW8wWzr
	9u4qATW7fKJpDIPNab7FYOU+nxWvF5g9DIH69+bMZFe9Gjc1H6MOFdAGKoawgJn0KjiiFQ6Vx1T
	qbAAJJaY5wLty7soabmXzyMyj9Pn1hxqjKmFanQ3wbtlbkq8ktnMDIIRVyuQ4nSfALSWAm2c7Xz
	nY8SidSoOZcDUTkU95cTg38pVbuhojPiZw2tzI6eHU1TirwAkjCRDC2ZYUQRBzX1/YWPWga+64c
	zJw7W+
X-Received: by 2002:a05:690c:680c:b0:8b4:dca4:56e7 with SMTP id
 00721157ae682-8b8e4e3a5c7mr11969597b3.45.1797751442626; Sat, 19 Dec 2026
 23:24:02 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219030547.3439736-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219030547.3439736-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:23:50 +0800
X-Gm-Features: Aa3M54oYIJn_SR8bAWSJCGpUwPURWvZYGyHcO7FxAQxqWEIXkC5ViqBqJAABBvU
Message-ID: <CAAwbnpdxWHVxXYfGya7QXrAV2ZU1BJgyiBE47YvnjO0B7umZxA@mail.gmail.com>
Subject: Re: [PATCH] nvme: hold transport module during sysfs controller deletion
To: kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me
Cc: hare@suse.de, dwagner@suse.de, linux-nvme@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 11:06=E2=80=AFAM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> The sysfs delete_controller operation deletes a controller synchronously
> outside nvme_delete_wq. A transport module exit that flushes the deletion
> workqueue can therefore finish while the sysfs thread is still executing
> transport teardown callbacks.
>
> Pin the controller transport before removing the sysfs attribute and
> release it after synchronous deletion completes. If the transport is
> already going away, leave the attribute in place and return an error.
> Save the module pointer before deleting the controller, which may release
> the controller object.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 70fbfc47a392 ("nvme-fc: do not wait in vain when unloading module"=
)
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>
> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 77469214829d..c0b957d1c30b 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -496,12 +496,16 @@
>                                 size_t count)
>  {
>         struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
> +       struct module *module =3D ctrl->ops->module;
>
>         if (!test_bit(NVME_CTRL_STARTED_ONCE, &ctrl->flags))
>                 return -EBUSY;
> +       if (!try_module_get(module))
> +               return -EBUSY;
>
>         if (device_remove_file_self(dev, attr))
>                 nvme_delete_ctrl_sync(ctrl);
> +       module_put(module);
>         return count;
>  }
>  static DEVICE_ATTR(delete_controller, S_IWUSR, NULL, nvme_sysfs_delete);
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
