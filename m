Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798080821;
	b=bkSAvToCK95hLnuhoro9oFnxjYMR0oJjL7p+NyNotCuOAQrprVl6nLcC1Q++Sj2wTknE
	 5GwN/I8almXmtvw1gaJsaGNBQtLz5vWjQkV1Bw3JehmzAS7rzWFrIJEWABXrjyvS7sOpf
	 dCRbgCwMfVcAIPdJmQQI46KWqeQ7pWGywAm5/GDJ3VfemUQz5VUzYnJavtrs/0xv9sRlO
	 7HzqYwaXr93azZI/4Rs0XSqkaRw4KC4XKhvt8LOB5dyJFKQWojdDcY86MkgKT6rSaqSLJ
	 W+o/bgF4jENVWhQjGD0tBJAgNtdE+zKwWMnl9Gv02IeKC7CJk5sciku8r8Ygk/4U+iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
	b=3BTaKU8k1gb4SQluDrJBQPU4fAYRp6JQAAmiMYoo4e52Wx+Z0h5MzP5D6MsRG8R/Gy7p
	 4jKPEGJyNyXNUOOnJyDKETAszBQB2y0PjOfKatsBJwtsBnlnRjSrHx2eFa2Iz9w1D1YMg
	 XFQjgID3Gz+f6ahfLCg9RHW/xj8Wp6GdLRgAfTjdfIK4iWr63wpa5lewRG+Mn+/MsF/gt
	 yN4QVdWLfdUuH+MwlKxLjcenghyHU1VF2UWCDJ5N6BuWlqFeR66ul3T00pp3o8vecFIhh
	 z+g7PYpPb0Knsk+7h4giBJU1uS7WFZgr+Nybp7MVy3dQMwo1C21xpkH6WroU8JrDrug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dS+tsk4s;
	arc=fail smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0ECF606A333
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 02:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0ECF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dS+tsk4s
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9906870a9baso1091357241.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 18:53:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798080820; cv=none;
        d=google.com; s=arc-20260327;
        b=c7RDl9sLk/CMR8xk/EuUwJyGLkPU2Thxs+CpeFYXpUuwThks1AGxdrGXA1BRLn20EH
         pM9GA3HqMRgI9o6IjXXGcIFcMMRnJ7/zLmo89bupKIL7DEZ5UcJbB1hueAFLmS2dPXmV
         aHfsm4Cr5ploOE2BDcliBISoJxXuHmlW4m3QPj0eQaPT3eHIAi7cLIQ/nN/rtkAsTsWf
         K8bYbeVvsm9wBJ/8boTNDtuWEeM33eovMCauqI36Tnwd/jlIj5G/+pLIBSXRY/XO9L3L
         iAyngPf0r7CpIQxTXiAYrmgokBwfU/YwpjW05jUOqEg6U0/1UqSykqGuLmsoXoCHvi5X
         PDEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
        fh=iFyQ9gdf3PsFz1oWwbxNs419FsCA/DX4I8BxObFL/Jk=;
        b=AVpqYGz2KRZmbBlz23XpvLWKKwnpzngsaioYo7Kl97iEre7ahx+1lZQ363UiHDZE9w
         7Q8PLxLH5FoJGDTJJUrR2br32ST4LtPOIu3JLQXVRco+QrLL3g7+ZbxvrdB45D5laLwN
         kEp5B1vEm66RETJCPubxEiSkJflzMWjOvGMZWHjCqQJ4EX7D63QHYbvwMJHgwcbw/8Oi
         zS3uUT9ppLCHK15Qg5nqsa3PMPPdmRUuYYkA/ODK42xOIthGE64LSy68Ad0lbqy/UPYx
         jkae4u5+1LBvjFEAv8PTKYN1QoOVCnA5iR59DA93UEGC+pSaWy1ofPIQcx/nlNpyHSwK
         cwDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798080819; x=1798685619; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
        b=dS+tsk4syV2+q0OTcYyREwvuq8MaA2kcw8ubEP/42dBRwtHKOcg7fpV9xERgNTcJea
         kcFQs6wTPsd5q1tMN3PvKDDeAnhj/uyAJCoh8y4Es87NYE+j9eYe/u2nNWZKrVG5KTum
         WgpYn7cYc5yC2VKqzCg6w9DpvwT7O+59cgeJMlsZp9e3v64rSZPv15NCMqQ2dgaTtV7a
         gQ22AfKfC4y+2lCxxI6iw+yrCA9GUiw+BdIIDPt/wjpH04i4gnCSC6yr/UqFMNHeSL8g
         4sDyBXn9Wx6eKd+HJSv1YcsNdRJeVzvI6+i2jmhqFpJ8Z4rJc2WhO2mF8TTpBa8JCkFP
         dEwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080819; x=1798685619;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
        b=1x/GbIBIV7vHm5A/McW2EkMxze0bIbDMDu6TsWBfEDZxAIeP2P4htKGE1MRMBL6lrn
         OuMwQ5C9bRwA0XrZiOLPGAUNdj4vRDrex4QGuR3O/+9umPIXq/lhMtpacnc9DP1R/YdS
         MPxa4j/af6YANT4oEW7QP9rP3uMpWDpRcG22chvGlfqJe0Zv3PV5mPPaoFtHrWtoZ6p9
         8g0f8KGzw1d5ySnIzCq4LKkh3Y2WnUN01xn01oaV8e16hsAADBFDgshMscHodO10Y/HQ
         P4Vm49i5nMcrSAsUAr8tM8UnPyp2jZN/8EqXNtv0meT0fPHg4rLF1B5cKRhU5dV1I4rQ
         qiMg==
X-Forwarded-Encrypted: i=1; AL+hErGkPfU0q7CUg8uljN60neZ2oM3Tg8de60pB3c57+6MN9OxxKHWKH1zjqReZa69qWUwNQj8WRNN8gYCB6Ym8@vger.kernel.org
X-Gm-Message-State: AB4q+uGxJm79rCl967X1ck1dISLGOoT0utQvZ/MMzvPwe3gROxj/SqLM
	7YmvRGjx+7egtChwsIfb3mzHR2MF2ZQl28Nc2KF0SJgsVhtfydIbw2TzVguTT3X7Fe1lRyXa2bR
	DaoowQu+ECMhbWkBugKjudxur9xTyqWU=
X-Gm-Gg: AZFdTZf5fO+ykI8x/H/WQwJuRqwphREY7Xb/+LlEKK/XzvbMHqGMZVHmR/QCdYEn9Sj
	Zk2wLTxV06jcj2MkQ60dns+uq5knLMNRIX7ruh/rh5rfEETlpBp/v5GKfeZH0gfVWCV+O+uhHVi
	dOG68njyMdC+MeS8gNfB0R2OtiaqOIkgc9VbCchPwtC9hUZjpiPpD+P2S4viVgCaCC76hIZEDpu
	g7zd9lqC0/pRgCX8b/0P+57/uJozArUlxpJ1fNmid0BPo+NLmWqMfjfpKkwH+o7EF9Yng/b1OpA
	rfF4y+ZRCHHhlgVmGyR6y+R2Es3sq6KkjYhKI8k0SFsk3pZsTqoR2XTsdYYLBlLB1N7zJIVQurf
	gTqovYvPLQfEA+pTk3K4UKpA+o1/WvX6hswyt3/PRoQeBWeSdzVSmXaaDi7k5XW2/0z+lR/P13a
	mrLwHJagcVr2y61RD1KFiDQzZGosZ6SQbyQu657P0Y
X-Received: by 2002:a05:6102:e0d:b0:7db:320c:8f2e with SMTP id
 ada2fe7eead31-7ddc004128bmr2783449137.23.1798080819661; Wed, 23 Dec 2026
 18:53:39 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bbb aaa <sfsarfe@gmail.com>
Date: Thu, 24 Dec 2026 02:53:28 +0000
X-Gm-Features: Aa3M54qtdU7LBDzoIxomkctfLZJMWVjklDhxoZw4zDc1hlrIecUisj9lnAFSGTk
Message-ID: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com>
Subject: [REGRESSION] ASoC: qcom: q6asm-dai: playback stalls on MSM8974 after 222d04cf55bc
To: srini@kernel.org, broonie@kernel.org, linux-sound@vger.kernel.org
Cc: tvlad744@gmail.com, srinivas.kandagatla@oss.qualcomm.com, 
	linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I'm working on a linux port for the Samsung Galaxy S5 (G900F klte).
After updating the kernel from 7.3.3 to 7.3.11, I noticed a playback
regression in QDSP6.

The speaker initially produces a brief burst of audio and then becomes
silent, although the userspace PCM stream remains active. In some
tests the earpiece also stops working. The kernel repeatedly reports:
```
q6asm-dai fe200000.remoteproc:smd-edge:apr:service@7:dais: Error
queuing playback buffer -11
```

Starting from a kernel with all three PCM ring handling changes
reverted, separate q6asm and q6asm-dai modules were built with AI
assistance to reintroduce each change independently. I tested each
configuration on the device:
- New hardware pointer calculation only: playback stalls.
- Reset queue_ptr on prepare only: both outputs work.
- Reset dsp_buf and hw_ptr on map only: both outputs work
- Both reset changes together, with the old pointer calculation: both
outputs work.

The regression therefore appears to be triggered by commit
222d04cf55bc (ASoC: qcom: q6asm-dai: wrap the position of a full ring
to 0). Reverting only the pointer calculation restores playback while
retaining the two reset fixes.

This device uses a downstream MSM8974 machine driver and WCD9320 codec
driver. The QDSP6 source is otherwise unchanged from upstream. I
haven't been able to establish whether this also affects other Q6ASM
devices, so I'm reporting the behavior rather than proposing a generic
revert.

Does this occur on other hardware? I'd be happy to collect additional
traces or provide my kernel source.
Thanks.

(note: the kernel debugging, builds, etc was carried out with AI
assistance. Playback tests were carried out by me on the device)
