Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.200
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998384;
	b=C5I5f9LiCIS4Gs8F4aSfviB/rv9BdNSe2Qx353F/KPyNqzasA0XqjQneUFmTLCnOdIn2
	 SqHQK+7ypkv36I04u/WaalvUOBNx7D3yEsRdSj7x2cyPlluiwKkNbgKDQ4aJDKRtehtQH
	 idbn/vtR0yoWAQcjy4rVfrBS6emkAR7SLp0TThxEmvDuvhtjslGA4ULioL9NE6xJ1r3KG
	 0dBbWbtJdt52hTtbotDGKby/Oug7iF3Y3dp69MyAySXlRyM8kupSpWS1GDQLGFq1Z1ol8
	 wmVYjEM0t3oe0k1Y8Oge2O+Pps8udsqsiRchmZKHCAcc6i+kpW8mvKdinOf/uJlA87w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=dpnXkW75BpVZilMQs7IJhgu3zNAra/mmDbd+kulBpMY=;
	b=wjug/+Jd5r5nyatWKPqUW1xeXESdsgKlfF4MK4veITRWtluI87Gpiu7BdHNB+w92v3V/
	 iuvo7KaR1lW7VYWwtRIK19yWkpaqj7/DIELCO5UOuZw7CdUe4LlIuXmstZX3IK73SHkqG
	 Ks0ZiQget8PphoY0qSASqIWo34i+tW9KsdfY7zBDfChxYSotzj8EMAj6k1yFitIQNiN4d
	 Y3fD2wBGlLzJ1YZguxX1d+6bRa3XiVirESrbXT2Uyy3Gv+K/yNK1YOkLx0NaeXihn+jko
	 nAAmLBDlOtifhda46LxXcL7Nwp/lgBGoyTm8cw7LiyHUg6jYd31HGBtNLaDtv7JOGdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUx7lbsF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE5F606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CE5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUx7lbsF
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-51cddc2451aso282381b6e.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:13:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998383; cv=none;
        d=google.com; s=arc-20260327;
        b=c8vFSw5YmGQ5m55Uq2o8/0K26AGUeCuiEY8uMmpeiWIR9vcLvbOLVdXBMAC1XGiEZv
         I7QO65loBaz0v79PjrWXASyWlDL5wV1JlXDA9/2wr0eR3rcVKbG0E9a3Ge0elQaw9h5Y
         O/p4YxH1Dfz+BLmrkHhb2k1q0zWLdcib3GDSBGWv4LB1ghMiEso2JWfFJI1B7J0bb3cN
         KlM7UTi63jsZDcsq3+hDo+ALMqnmse01OH1L88I0tfoBG9EbAnGTdpOI9c+HlQpjgy6R
         sJKHzPAxwmKEmYFxBMpL2EphuTd3W7XJXCkYdMN0UgEW2aGj9imCf+PddiYu0WuyZNcf
         EY9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=dpnXkW75BpVZilMQs7IJhgu3zNAra/mmDbd+kulBpMY=;
        fh=aHm+nFZfc1J/M10e8K2tt1nGZN5mBwKFGNG61awOyeo=;
        b=HZcEvoYlp733uJMYN0eQER9QTg9C0C8RnqyWlnHzFQddBGBFtpb4OyS2dlI6zNZkee
         cSaZDjjjtND6/7X/FgoCOA0ZQTRPu9TZ8XcNM36GSLI3YjNuOp4EQMZxXIonF9VIsZ0w
         1U1QtOhbbNdbDIM95Vv4xJuHTczCr5ohNAiWXv2BVgTLoPAmjBwiGn7mxrubJ7zH5ewz
         iTxoEVh2G2f9MKmqmKTRqsKVFvfUyoc8G9mP5tFEz4FunDxrNVFT2wiEyN7AK8He3dmR
         X1qsniNXWzhMwewA47mE7IjllLlGZbPvMjEh+et/3QZmN2Y2IPmJ9kujx68YJ0II4jxA
         Aq7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998383; x=1797603183; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dpnXkW75BpVZilMQs7IJhgu3zNAra/mmDbd+kulBpMY=;
        b=yUx7lbsFCKy2J3pJ7ak9+p7R4+kxgsH0k3WQBOuU4uhDlRUFbJicZ9qYCM5kPEC1zN
         lh4pDBw9md9BgYX4b44601uP22YniFPbKTX9BcebvJpiiQjmytIS45jH3Rl4rd0SM0sf
         38AfzABt3M3miN7DYX4MFJuKJxZCwT9Eq5xR/zmFSbeBHoEmCk5h2FdB75WBipS4rotL
         sEgjqoLVE6LOrg38SP7bDQeQrY6b6OioO2R3/nY/cFT/TWtGwg01zKyRkM+H5TkHzMpR
         SgAxijKR8pGX5YWXB/OO1TED2cdROc4MrRuVIbd0LJptQUlNDq6nWuXNN13+01s7exsy
         VrZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998383; x=1797603183;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dpnXkW75BpVZilMQs7IJhgu3zNAra/mmDbd+kulBpMY=;
        b=QdiebbcV8NA/Of3da/AzDIlyJGi68JTg0lQSNMzZWG/iMoc/Z/B81u+Du/ApAkBhr3
         MjQH/qoAXn0zAi79deki1PtMRZoPz4DXXH/tlQuwZvuirTaycfHnrn6axhahyh+/q6Yb
         cpUiDKO36L/NKpG3xjPPVZ8u7n1li1ATMd9DfPCdX0vSk/UCCxOLLLfhioQR1f18JvDb
         oYtgoLW2L/ii1ql1vPcs/G5JKnF/cw3BkoViyDfLwYhph1xzquksLhe04UyVp8GnCxnD
         obbSh8EFXXjr5uKc2sD7S7gqLEGuk0JyHv/L133QvY/Rkd44bezW7uaLvh3LR312uLlE
         e/mw==
X-Forwarded-Encrypted: i=1; AL+hErHC15ibCyXgKM5hP0ACpcGHHUvSsUdbmsumH/RI2Cj0AxnMk99fSV3yKkneEVuiraEnnJhFwA8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TTz9IzvxcpfwNjxxs0F7DsuYQRoCf0GilyJLDYi+Fddr7aca/
	d0FP8fhX8HaihapEgI2PCI2fdHc+GK6VG2ZjnWv1DrvRMFY4kdoT4I/KL/pj+pt25D2/beD1ss4
	tnTQR5NoTUK9FI5UakwPSw8LZ6HdrEwQEszui8Q2wHw==
X-Gm-Gg: AZFdTZej0lP2svLzSEbPvNMiGS3Zvb/lLvAAN+fUMPsLCQsnk+IchaOeFI2HUoK41m7
	YcMTYhV6yhjE6XK74Hb1sS4qMhG88TVA4IMnlqXMJevWKLOWauVR8/q5BG9Sav0W7VfUfD1vQ/I
	3r8zIdFVUZOQ5OcCDmoPafA05WTT71zD/My/Vgzp8+nDYKaUfXMta4yE15msdZ64V8e1vQO+8ws
	QBD+U5m04PvxTb8cZVdMfArOzh2IvCoxjfLcpKNDnR50J79p6Bqtp7XMTTHKs2jkT0Qnl/sesCM
	fXJp7cLHaG3eyg5UbVB123YenaMq3oNRfzeXYJejchVMGeXvnNXiFD0g5sDFqsQgvk0BgMOoD7l
	8xyfqlzPIu19z0dgXIJiAM64jV8KFboNu+EXnVGD3mC/1Qftd6XccckBkpUn1QidwziYmD6frBk
	8Y6sxJG1YLeE+k/slOyWKlLbcK2QsCkdNozg40kXVYvt9vpCtn359O
X-Received: by 2002:a05:6808:c136:b0:572:f1d1:d6c3 with SMTP id
 5614622812f47-57fc62a015emr3019252b6e.41.1796998382730; Fri, 11 Dec 2026
 06:13:02 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 11 Dec 2026 06:12:48 -0800
X-Gm-Features: Aa3M54q6TI1RLmU6Nkvw9sP27wfRGVCuEQfhyGQ1xKRO5Xu-VJSjRfkMwwBg5eE
Message-ID: <CAGEkeHf4vACSvKFeMp5eS+Jj1hz_FxMfYqtvd94TcYQ=DphodA@mail.gmail.com>
Subject: Re: [PATCH v3 6/6] usb: gadget: f_uac1: fix feature unit and AC
 header descriptor leak
To: vineet789thakran@gmail.com
Cc: gregkh@linuxfoundation.org, nkapron@google.com, ruslan.bilovol@gmail.com, 
	pavel.hofman@ivitera.com, linux-usb@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 06 Dec 2026 11:32:55 +0000, Vineet Thakran
<vineet789thakran@gmail.com> wrote:
> [...]
>
> The static f_audio_desc and f_audio_ss_desc arrays used to take the
> address of the file-scope pointers. Their entries become NULL
> placeholders, and setup_descriptor() now fills in the AC header entry of
> f_audio_ss_desc the same way it already does for f_audio_desc.

Does this part also fix:
        https://syzkaller.appspot.com/bug?extid=debc5c305403f180c01c

Thanks,
Hungyu
