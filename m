Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798059774;
	b=pAYqz8y9nmbSsZUYrPy5lNncYdmVaKAdQiQsdr1wuqwk+xBQ4U5voEk1LTLzpXnFNHAp
	 h6Qltr6AqM41vIl4M/8oOv41oPRDdHNDpqrKFSav5U6Ii+F82UWvFMG9/GnYWky9tru+5
	 XfcAQZVBMlDHMUAsKUwVIRmjLkIGRn9DhkVjQ2X9+VPjG7HBx2ynvSUMsrFDjatgfZzIH
	 ReHk6fYYVzyCgMG+3HZHTErVsOhHcLMnHzW6fH1R+rZJkWSR5NumPMFGRtLPl1gawY0+s
	 w1bz5wpNpWgCX9/hQ4xfFUY8jgazqpjB2aI9TVpY7U8aHOiDCoNaBAm6gIbOfwvhGXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
	b=bVj33DvcHx3b90kXTDLPfvhl4wNeuN8lTLYGmHkHyEiT8hqOQmUUQxJEIXe5m6g0j0+2
	 wOiBPSDXegGtJJbZWGS5IdoUJbBRqp10hCYXHCyV8xX5phbEzeWoOXfpnw+EJjCC3rWEl
	 7agMSmAEAl7OIjfQQ+kvGgktpsLtVCUtrET+1MUC2z5CZN4b6crprUeRkoxzKgPDUl6Up
	 IZtYUV7GOTKoGLeFqiClaGf4OE/FrEyBSuCrJtV8X/271Qq0ZU4SYrVxXac5dup4b1QPZ
	 WR1tcDjF4lKwhZTftA/S1D0KsTQBzEbjGumFlwT+25YkneDIZTTXEN00HSiAmganHCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrtIWJdF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19479606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 21:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19479606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrtIWJdF
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86288992de5so1666475a34.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 13:02:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798059772; cv=none;
        d=google.com; s=arc-20260327;
        b=XhObEOoBhLGeWi2At2+NqPNBqspVDk9taTAqNZMzkbdBlG0YIcCb+z5KRkl1KGjEEg
         pVaPUIe91d+oCUBInb8RCG0B8q0ThUD02VXLPbKrZG3Q0E6fWL/aUPjMaOvH1AVGM/El
         HEtt8SU9GiTPzyCzJJunkHguwNm5kQilFULBH+QYyO/dWsqFwB8cDTn132puXndnZetj
         lE4MUMlR03meFwY6HY07r7cdULDkLlN3FWO1kLxwMQAsdSfD+LiPL+p4hLrfExSM32SC
         A/C8GvHIPP/lcWE/N4MMlqwrgtTDXDBu71AHAypLOWoPK+S2Wkf1gId8HoJzEbLxYHVx
         n8Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
        fh=SteSG6BxiZLxdDw0QYuuMTzMXr6bXSnQKKYHOmT4Cxc=;
        b=WqROEk9Ikp7RkHX0fMvClcYpC0fHhtK4Vq9oRJT5eeKMcZUNzrTxrMXSjQehAfboH/
         iH695FcM+gpGH4aGtLLMSzrdsCqzxflRIOIbEd7RPJi6nmhwPSyehYSYY3PZTaAHpuln
         pUHZHjlbsTQMPNVLSGp5hpOpI2cE6to+xAyeO6yIGzGpBeOAXpAa8+3JDd4v9zPmb+N/
         kVLOEPwiUSQWcbjVG3RSpcKUG5RIIwstKaGsNgSJYZr9u/wPrC9UZzrl1jkm1dN6CYnH
         dYLPK/UKH17+uVhv9JV/2nDnvKxMezIU56d49woGd+BiYVP+z8DOuQZ0NTXW6KDjhzvf
         KGAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798059772; x=1798664572; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
        b=KrtIWJdFiN9DJIGjLNOIIR5DG5AMzIPszd7ajAm1J5uWmZgLCrv1YtFqPBMyLZT6IB
         yTrFZQlUdC296hng0PIucO6fTKOhXHhSvS1Vuk7wAzzg6/tm9Ql4iMylHtmVaOzVO8Cw
         LSIY5nA2V9Icr0mzpcWue0Gczi/S2cTIvUyMkqcxHqoy9QVzz0UT12Wy1l3+A7lUMpGq
         a8dhQmX2e8HFt9QWHVbJ65fLfFlYhTEWYPLOBRFTWzeFg2iZjVnMHoDYohvk8ce57vrH
         /JeENQRExVllarWHoF3xlA5qf9DFfldH6bzg80FcZakN83Og8ccGTESQyudUVXCMnUQh
         ASFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059772; x=1798664572;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
        b=Hq+751nKLBG0sCmveVQarLbWKDN3m8UaYRsfOnLeCnEBvvf9S3zL2ZFzYrAEgCH32K
         f1vT9rc3XUG2ALKF20Du8EeLytBukWVTJEKqElrCZY5k1t+uxTLIYiDnhVk5w72M75el
         HBYMsW9V3LmsIXjEzHk7GNWpkIi3WbrB2A0OnoUM1mZ5OPlhUAExIGo5qBs/PjqphOdB
         1gYe69Ukl2ipG6Esi47krmuB00FMCjw4ZPaUKO8yAj2b2VX/wh/J9KOt09USV47ZBFUg
         28znm0LF8OCxtBwKbqO2BA/rzNEdcSEF5FJlL+vheX+SBTenI+zjHiXeR50IXbxUF9HB
         bMjw==
X-Forwarded-Encrypted: i=1; AL+hErEgAlo3Gd3zYzNnWHi6lmmwJWDrU7+svrDX/Pr3BNBE8oXZWE14S3Szwuz1AWHzYdQZETp4kXf2uNGeG5Ys@vger.kernel.org
X-Gm-Message-State: AB4q+uEdDomXc3ayUWSQfiVX5GAl26N4FCWYCekmv1H+X3hUmEQlbAph
	u7aCNecv+6svF5vAkEnXNU7gxVmOf2xklrFZZOpc5U1O0BM+OHmFSMmDCkDfKcYcozjdtHjgeRC
	tt9Md1gZfEv3kNo6JTpyAefqu8w5zhfPU+Nod6yo=
X-Gm-Gg: AZFdTZeYP/JZAe96u134R2zQAnrwMq4Al+gNrtaST1lZQrQsQAcvuII1/DK6mjtm1at
	/5Aah4Ts1IF521TESoiE+dWaTiN1u2SbXnT307voSR6OpRlS5argfT+2Xnv568o23JgJQD95EHc
	rGh+mX2WNXrRsKQWDBQHcnSAh8/bKvXGEf6vLs9O8HX6iVUrPAOlCjKLDGOqMuZPOAwqDE6Y9PJ
	8Fgt3TFh65ud78dzV/GPWjQPW+nPlhvR0tXaW4BRZ/H6+tzNay72flpP/Q+1QFPvthoULiTNVI+
	D8iIHF9/mDbulV/SdVZmzXD+YCCCf6cMVGGE/0iZySGPmU0+xOfLYkfOI3Tslw2v1gEp6VYEIF+
	krYTcq4PbJaTivBRYpVG9WD0Ov8XbiJpV0MRLhZN1bnt8SN3G6nX3kAD9Hd95
X-Received: by 2002:a05:6830:2304:b0:866:6de4:e98b with SMTP id
 46e09a7af769-8667b641f7cmr5133573a34.31.1798059772017; Wed, 23 Dec 2026
 13:02:52 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-324f82bd41-slimbus-qcom-0@mail.sdu.edu.cn>
 <20261212105538.1061143-1-fabricioakio@gmail.com> <20261221133116.1013170-1-liguangshuo@mail.sdu.edu.cn>
In-Reply-To: <20261221133116.1013170-1-liguangshuo@mail.sdu.edu.cn>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Wed, 23 Dec 2026 18:02:15 -0300
X-Gm-Features: Aa3M54pAoPm9PwtsEuGJgRsn6ABzccertgNtVOonjfiHJH5iaMpVQtB5lUMJgDg
Message-ID: <CANxzQdGH1rj4zJcEDrD3p9wLvYyjO12bOE50g9CeAXxcbMa9BQ@mail.gmail.com>
Subject: Re: [PATCH] slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: srini@kernel.org, gregkh@linuxfoundation.org, 
	bjorn.andersson@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, dinghao.liu@sdu.edu.cn, guoshanqing@sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"

Hi Guangshuo,

Thanks for the quick fix! I tested the same path that crashed before on
my Moto X4, an ADSP crash during playback, and now it works: the ADSP
recovers and sound plays again.

Tested-by: Fabricio Akio <fabricioakio@gmail.com>

Fabricio
