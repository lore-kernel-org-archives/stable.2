Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702298;
	b=NizKZXzUP0kJOGGit9AshKcIfZxxA5zdkg2f4uGOixaZiIfC/Bl/zRqO1xXA2mwYLTjt
	 Qus2RANhqAwdMqwN1YSji45P42pjJgardirxGhQ6O4wi2/K7UYb/l7Tr85suVWdAHOGwC
	 CchE3vUtBZqu6GWyvJg9zR2ZQAJwzC7UdNPopzeeit1X98nlFlGxYQzOOg6dKn9IZbqgt
	 pSlCEw0gNoCibIEB1BMDhXlTzpgyUgLIoJntucJMofMiBd8ahVXmHbSOmgArFtDlc+2ob
	 Lo7qMAjPLXzxYG0LRQzAsbcfskCZXP4QomUf++2prCZGm/1Mfjvnna+ClfUJRS291ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AdqV5oObsIj8v878yeurIl9wCCLCyTUKOPHJmZqgaRU=;
	b=2nbqI53Y4vEdVE3uHPrQMOnQ4tEdwxrIr+S2wmx9ANFyhpzQQrV2TYMD7Ts/EF4obpxu
	 1boXIuNmhPTUjCgeSUpvFl/tP6T2Gq+nwKvMdIYT6s+xvuLGWl+a2php/rW65Kx4Z8+h7
	 Ex/VlDafbh89ZAsyx/Gmf/vpNLyVSp9/MudZdqA/4LExwiwG1Ji0+GAq1HCovyT9kCrsX
	 5XIKR4LM1lLJHRwYiQjvsdQUycMOi9Fnbdw0+kzbxIEWRVuMRKFObElls/9uIlPixT5f4
	 8brxngsKB2kNBIikSA2lDmQqu3Yqou7znXJoF0GfeHZnDmAlQ7XKOMVGedL/I/fjEKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLUaHEhy;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019F7606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 17:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 019F7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLUaHEhy
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3be8dc1fb10so3311131fa.2
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 09:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702296; x=1798307096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdqV5oObsIj8v878yeurIl9wCCLCyTUKOPHJmZqgaRU=;
        b=xLUaHEhyjXbNRvRNp7bbsPszHsLwqmXpLCfqHG3gh+/NIHfJQQVF/VDILXZAY3utQa
         /fQHgGOWK5JRXPHET/13fpLYidJZ8fYijTn6QjoVV8D83LgeuBtAIVUYuyY/iPQVfVKA
         jRv3fJbkYpnUjJ45Fqpq0tjdPGQOGmCtmCbVMMYX0guA+YSKZKg2aNZeDN0xOTMh1+I3
         detuKF7IMaDIGEglh34bVSK9yVh5OsJzXvJuKlK6ONAiMmjpUFu6DwCj4vR1veivy5zL
         YvHVmGnArETjLoeBNw/4RESZzErEquDwUB0rWzsK8LmHuo0ImMzMBpkf5CZwku3vhg/P
         ps4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702296; x=1798307096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdqV5oObsIj8v878yeurIl9wCCLCyTUKOPHJmZqgaRU=;
        b=oCTxiKoGGfCtHIKPO7W2XubMs1stI/ur52l9ZdEDw0oEK1MNC1ty8+1nO4Kct/y64o
         VdbHcLJkhxd2R9ial82am2IBZ1dqgHuwnmHN4jaYFn8eKDvMR/Lq++F3IFrngg6K8Pep
         4WwcAgc27ik7iY1SV4Z4KgjWePoBt3l7eUbc/QCQsZ10n9P5cBroCqWmdmAfHjmNEmVY
         QDk5oHF6yFYLMt7dhVy8IhAp67hUlgvdGr+t+l67SAOvDzplfBMQzfhaaxIsIIs0DC/K
         wxQ5TBxOsVsPx7sl6/lZc43onJHXnWrraJE3/1idZt9/44dPIyDET3t5RjBxUkaBE4FE
         x4lA==
X-Forwarded-Encrypted: i=1; AL+hErER6Lz3a6EQTWop9/z5RCy+gUlyJcn3yVzUhZY3IjZtiZ5cIYDVWoGFc59W2DtiLUjJATegRVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHixMukg77EMeMOfIPFY5jgKqs3O5eeRT9yfxdSDTQsCZGGLyl6
	cxv8SXN7M0DZlaOVPhAUg3iQ9eFvPXG25XkgV+WbL9pgGeprQmv/T1g8
X-Gm-Gg: AZFdTZeROTjmZeAWjk4qHl60xW0TYBJFPvH1pPxGbPrUkVZjuUghz9Lxz8V8JjU0i5i
	Huh71OgCBc856wOM6zXqMiwjjcxW0U09UL9Y7GybVstcYzeC8MLzu7rWVhtxg9CgFdQyg6qIp2c
	4NMJgyfD1BRCGp+zatq+vc/1gS/cH0wiMWREmRtuayveS0D3tIRQQ+iHXbbh5NjHppQNvU4H9BG
	EkDQuUuYaPWGqsmR0CBAjL8ilExWYJ3mdWVEvxPgQjeYlnwHI9zwl4Wd4FO06fF/GfCFTsNKjTv
	3OCyA2Q45tbrzDgbqTdIXzshIPR0avUo3qJzPdLxcqXJEnEU50N63seSkTu7PY1RTdzJUjS+4fR
	ZfFEi7S8fauyr044qGWzNcdgE8l6d4Tkj5rCgrYpxYeEvSuBU10lXAHscf/w/A/NpZYtZsdwuNM
	N8JpwFjwSbpd5AonerkR6OlrTkGNCTIDRJZsJaD1Zdga9BdbABzb9fHtHODQ8osC1FADKcqiil2
	ozxjPQW59oHjs3ysuy6m3efLxFDunV50h2seFFW6HnJ8rGUBgURwLhO+JpPIWw3l0TYo0aYtTEC
	Kyu5w2TzRYLRXVUC3b3JbSrHm2gYgURgl2dHSwBF7w565dc=
X-Received: by 2002:a2e:be0e:0:b0:3b0:2ea:3cf4 with SMTP id 38308e7fff4ca-3be7cbaab94mr5188041fa.8.1797702295870;
        Sat, 19 Dec 2026 09:44:55 -0800 (PST)
Received: from linux.. ([37.152.182.117])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b753c28sm6340071fa.28.2026.12.19.09.44.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:44:54 -0800 (PST)
From: Ali Doosti <01alidoosti@gmail.com>
To: idryomov@gmail.com,
	dongsheng.yang@linux.dev
Cc: ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	Ali Doosti <01alidoosti@gmail.com>
Subject: [PATCH 2/2] rbd: validate ResponseMessage before decoding its result
Date: Sat, 19 Dec 2026 17:40:32 +0000
Message-Id: <20261219174032.61962-3-01alidoosti@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219174032.61962-1-01alidoosti@gmail.com>
References: <20261219174032.61962-1-01alidoosti@gmail.com>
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

rbd_request_lock() decodes each notify ack response with
ceph_start_decoding() and then reads the 4-byte result with
ceph_decode_32() without consulting struct_len.

ceph_start_decoding() guarantees only that struct_len bytes are
available, so a truncated ResponseMessage -- say 6 bytes with
struct_len set to 0 -- makes rbd_request_lock() read the result
code from whatever follows the response in the page.  The value is
then returned to rbd_acquire_lock() and used to decide whether to
keep retrying, treat the peer as dead or give up on acquiring the
exclusive lock.

Check struct_len before decoding.

Fixes: ed95b21a4b0a ("rbd: support for exclusive-lock feature")
Cc: stable@vger.kernel.org
Signed-off-by: Ali Doosti <01alidoosti@gmail.com>
---
 drivers/block/rbd.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/block/rbd.c b/drivers/block/rbd.c
index 5c0be4eb9e78..35d780a065f7 100644
--- a/drivers/block/rbd.c
+++ b/drivers/block/rbd.c
@@ -3815,6 +3815,13 @@ static int rbd_request_lock(struct rbd_device *rbd_dev)
 				goto e_inval;
 			}
 
+			if (len < sizeof(u32)) {
+				rbd_warn(rbd_dev,
+					 "malformed ResponseMessage: v%u len %u",
+					 struct_v, len);
+				goto e_inval;
+			}
+
 			ret = ceph_decode_32(&p);
 		}
 	}
-- 
2.34.1

