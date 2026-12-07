Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610606;
	b=Kz/10DiM8Oby09AqtgJmaPgRXHaY6P27Oh63u20oWibB9H4MdTxCgHUfTHGAHka583QK
	 GxjpQULLypqsQ4dqxtHggPEowZm7yUsXLa2UdDHls3SxQ/NuP17qFsYBhDCMJVzfZzDki
	 yCecvnU7MDxcEhPRLzRaTskfXD5nQm5EhqZUL+vum/v5MzrS1a02CCojrz50ZdcEvwOHE
	 U1FVaDidwTlfeHVXKOS37xvbkJ7ZxfprpFr7615l8+QL6zt+SQqhaResX3pnTEA6zhTfC
	 yp6PSf9TZRJau3h7ITQLQ1bayKF/r2wyrk6c+/hTYaV9U1P1S91XabepinnrKQEk4hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=RCMj8/q0242ifIoAZVFaakR157r+GRpesfbe779rJCk=;
	b=VQmpEGkXkENj/UfJnc3DaGnNO9QDtXICk4Ix2Jvw+ShFoMIDsnobneVtVNzX89F2UwSF
	 9sCExF6r4CVEkuNsrOwdL+3k+DApr+1+SLYFZEROIO072j8OwnuO54Z0GS+p/gRERWW9k
	 ppySVSKoBW8oM2xGg+Ry7fvyXqF/PJymb64EwuBOkrKJ0KLU4uqX6xGvD2kkwV5OZMjAI
	 Vg/cnVjM1+nKlyERkClUWyh2v1vHqUnPJNg6jt8k+hHkIsoro+uVZA4s/jdUDpyIwAExP
	 KkeVyfWNRwCUJ6FDObLvT3GAU2/wbvKxX4+NmU152PpJZ/HSrtfdWJ4ObCuoo6803hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b="IM/jAavS";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36937606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 02:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36937606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=IM/jAavS
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3075274c88.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 18:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796610605; x=1797215405; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RCMj8/q0242ifIoAZVFaakR157r+GRpesfbe779rJCk=;
        b=IM/jAavScJ9/QiES8+keAmM4EkfWivEdxoYgMOMWMYV/C5eQIV6mYBZZssVf8OjxmT
         AMCH5uu6IGp4eiRknCvwgiAD5uxmemkAcNSXBsaf8mbBR02SEuAeX3IIc4I3q/9bKu+X
         TzVzaonFn2XsRXmCAt7Gn0A46oRYoEh90PmIEijfe03YKpudaSkGndIfYP1mvMgGp5Pm
         VOYVL3tDrKr9kH223nK6hCLOlyzsjTYOpG/8AwoE6S9R6VSTiSzVS85MpYeZmWDhHdAm
         V2UU7YtW9NT+JL9lkouJYbA+Xg1ZFGaDSoCN752bKnxgE0F/NmuGAVXpB2za6t58j86K
         Q1JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610605; x=1797215405;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCMj8/q0242ifIoAZVFaakR157r+GRpesfbe779rJCk=;
        b=ckJRQEDfax2TpmoBs3UEMwM07S+2DrK9TWDHH8sB1b8xY6BHS0vJ1STJukKW2rlX9B
         N7eey7Dg1AViLlSHloq1sQhLtPXvSpotrxtd5WeZagTH1Tki5j7m4W/HXaRVqU7/iyT3
         gCh9OzVGY5+3UrZ7HPOhtRj8GTsgzca+q7CZQm6f7GPjZlr+ZZNfV1+SaAGJXPmWD9Om
         yCNfzpQlesIRuE637mZ9/QzrINwVnEUnZ4vWb16TuBBTDhKYAEExKqUm+gm3uUE+Vzz6
         7NyrC0xUMiQqNsYgBcAe1Yk4tzUn9xKLQ/Zhg23ZyV2GCsyehbsUzTJj+oL3wkQ9m9On
         R/zQ==
X-Gm-Message-State: AB4q+uFUN7xwzRhvD6daIfrhQmcGAgF8HCik4MEjM2dJXShImK4+LVS5
	i+iZ3m5wnQV6nfQJA5SJWUvC24AuiX6Hs16tGtmvdooxVC24k8f1GxvlgG4cDdaF5FPF10FcVdG
	bx6Fc
X-Gm-Gg: AZFdTZdDTRACD9enSKgzkfsVhNz2+ElehTXQwJn7ZP3eqbL2beNZ4HjPvaOb36f8VUR
	67mom4NUMaCrpIVi2DF+ukk4c8YdPsVMof9hetpsODXnuzX6fChSeFsDdIRH/nthuwLihL/O7kH
	ZJOESWbSvr6jp+cwIlDpANTcMSZwGV48Phgs45oSl3L5bn/KazGNeJpXhxC2/4hMMeN4X8hS5y7
	p1K0CsDzqSUwNJ0gc5SyazIBkxSQk3wkkRPSYiWVDY0jwBnnWWz6LGe2Q7dYIouUM00UFh4rHro
	+0c/bC9UNZhLNYbDuKBBolToQb70kF2L/FJwu/PScxvGTsI6on6vU+DwPpNhjZF5+Adkbb2lLAn
	sy1HllPE7W+AmnwE32ezmorkAQMFajEG3W/OqG4abZwVYZBB3rwYu3JfZpkk3ZEy5db9YyZUiB0
	iUP/Zx9bh8zt4th1hTjCndRk82K+l88qoScR0PNIt7yN5zSDI2s7LrBDGAVsfs8nDA7o26Mfu8u
	/HLk6gAcKIxF3nX3W/J3Y9nwoIZFvxAVp2MXWWPEYqVfG2EKDow0rqNeG8EDEBObWhViS5q2Jww
	WjCNCSQsmUL9Sx/qHfZHGg==
X-Received: by 2002:a05:693c:881b:10b0:381:6ac8:ef2e with SMTP id 5a478bee46e88-3875219ff2fmr9421333eec.25.1796610604768;
        Sun, 06 Dec 2026 18:30:04 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm42515724eec.21.2026.12.06.18.30.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:30:04 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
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
Subject: [STATUS] stable/linux-6.1.y -
 4560fa720c48d7341a248bbd0d722db71ba6b421
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Mon, 07 Dec 2026 02:30:03 -0000
Message-ID: <179661060350.720951.3360055196376166171@52d83ede7c60>



Hello,

Status summary for stable/linux-6.1.y

Dashboard:
https://d.kernelci.org/c/stable/linux-6.1.y/4560fa720c48d7341a248bbd0d722db71ba6b421/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
branch: linux-6.1.y
commit hash: 4560fa720c48d7341a248bbd0d722db71ba6b421
origin: maestro
test start time: 2026-12-06 00:53:35.713000+00:00

Builds:	   48 ✅    0 ❌    0 ⚠️
Boots: 	   60 ✅    0 ❌    0 ⚠️
Tests: 	 4785 ✅  286 ❌  701 ⚠️

### POSSIBLE REGRESSIONS

  No possible regressions observed.


### FIXED REGRESSIONS

  No fixed regressions observed.


### UNSTABLE TESTS
    
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b14ed641849c4b872b4c724
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            


Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
