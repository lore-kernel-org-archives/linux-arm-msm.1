Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796493850;
	b=aeNqPKxrxavOjrhz+367/pP74Vml0SCxM+YTXLCJxfR0CFqPpXpj3cYhOs+RrUCS92nQ
	 MkV+LpMwhjy8LEJOqkFGCfftK5L0zglNSv1rFpsy15ffe1TMMaQ2N4uU9gjmjW9TPnvk+
	 TKQKZAh71GLXWRqMnEYzBsH91C6ataxw6xUffhZoX4PHoeO5KObxhW3NihicJKS/pEXQ8
	 +BaLS+7es2zS7arlhze2bsTo+MExWj7Y50smggQXuJ79HcrLvk/Ae4j1cay/2Cuir8Y2I
	 wrvPA3tizJCk6eeknik433bfDvt1KulHI675bOc2vTFEtSsqxoMDgKPB3mBjD3z9F2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=PULJ6ylnP6HpxRy8V+Dcw6bm4fAHVCXF9u00rGwzEyc=;
	b=459yNsySbHbhhl9usvLaw+Zswt7GzUmoB68xAGga4QUnLXcDcQAvEQfeyJatrM7NfijB
	 JtCvMzL6YkmVb/qa16ZOFIXEMDSD3PGTgxVeAUiIib3KsOR/GKrRCun9XNfrtWsCWC2+Y
	 r4/YlXYkju+osQtbxel6obnnHqQchaB0UlRVb6FyCw1BUkUNLqxxAMSHc+zseZ2bvXOCz
	 CFKbdFqytB7sT7aqSJBiVxvcSIwdaZc1JaknnJ8mofSPERnBwSmA7tyMHhNtYMJIRQV0l
	 DM8td+YV/hkYJC7zfq+ZO1sAo41fq8wkyAKW3lDXEPHsMR85L5BceG9hshUKuT2gR7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0UOBbi2;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CAB606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 18:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04CAB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0UOBbi2
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3afeb9b1549so17395221fa.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 10:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796493848; x=1797098648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PULJ6ylnP6HpxRy8V+Dcw6bm4fAHVCXF9u00rGwzEyc=;
        b=A0UOBbi2hZEyI1w0tWnKCji1epVqdpmnFrvL/aX2gJhzf09FifzNTTqYs7KuzdUlom
         sb2yXZ8G6pQ0W/8mGx/u/z7P3A4V5RVsqcpybpw4C5ERSitu6nvUeqGBK5uXc7K9+77T
         +KD3/XBnk9NkVsaUq2Npqib8lF+IcBw1cdefNHfytjGpcXZsRhb5CxBVR4b34f2+Imo0
         /mI0uDxqqCUskhvKJgeRRSLpAk2ZEkOhCBXE/r3YQieaC/ja/wcTkE34shuI/xIhUl8O
         l1Kfq5o2/8mGTkJQH1eqNpcUwMu1XnPQAVqSC1GznaEZb/6i0N2sEJgVsCSSePi1jZyV
         no+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796493848; x=1797098648;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PULJ6ylnP6HpxRy8V+Dcw6bm4fAHVCXF9u00rGwzEyc=;
        b=KuS4e5EB2gNQEFHuJsoYJPjKnvbVrj9xTL3gVSKknBfMMsjd8hEBYikQEmJ7ssqJv5
         5E34DfC/M/PZaB14LBBBLvbRgLFPnPy8jTCMumivKtBUSy8QbI5VywHIcX76n2tybdk9
         HqTRmzRUah2tfnnbJtPD+OPh3CEksoGCFHMfIyshmKmk1P8SLjzkFuVZp/I3zb02ZAZO
         xa2DqXwUN3Bt5PmXzXJrRUlvzHBAzpsaPRSPMp+hvjFGf+fFxxIl6uO80UEQY0psn1UI
         saQ7eykCNU5vany7DZVvSmWcXLgI2CyWLhyoITKH0/i1kHl51DaX0ZFqILGelFLGmjUf
         hrtw==
X-Forwarded-Encrypted: i=1; AL+hErH8bSAeyQBboAFR7BXrfi1iJ8lDp4sTEEBli1QPb+BDlHkG7ltwxHAnXSAMlopa58PSFTUyuoatPsQqk5/o@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ83WqYttmi+0ixhFm8oRhGE3pOVpuUcDYxeJD+AS7e0Td6YVR
	L/FxKXxfsB10UrI6J5Z2ICbomGrScr0yq++QNN4a+YPSk6zv+JzLyNAy
X-Gm-Gg: AZFdTZe/RIRl2KRjwRgEq4O3CknRFw388IhLhbpt/+fAHHbA+wWAXrPQjWYjHCiKKxx
	C69UNhxMwbQJqtE2Xw70uViH6zVNr+XFIR//YNd7OO4wSoEm4rWYW3N++yCMhXH31S8RDyh+9+8
	BsS2JoOmIRt0GYgk9iIlyYwWIfdikxiFeKnwhzccA5dAzgdotHp6zEXzyKjk7FeANRDURgRvozn
	SkdArxgWEyjdZR5imFnVdLnPsNUnd9J3qYD4JOLq8Hs+6A2/zZzcQeT6AhuB9khrgjjNCaoh/Mz
	/FSNUgv0AoTM6qKfm0o3X+TybGv/7/kYoGjYFWw/mONDB9/GaBF2odjewTd2v+EasXQZpp3DHUa
	0yPV9Pn+pmqwcaxt2dlTJoML8yKcrTGj+Z4NfeM0GumcM0GgMkfBLqOj+a+eaYrRf9QbmGzl6G9
	2axVAvhlzoRkMP2GjLjkBcRej1JxnbAVSlULhT4ZD+LJ/lTMcPYHEQxyoAaW7mqKOxzxYjGA2Yh
	Yp0xipwcztFOfAZDrCb0qx4OdGWbrUmSqgyDV+sFWysTi7lzBApjRvlxaHghVotrYcElVxY3sCd
	tefHgA7DCyxIFlVxhkOC8HVpszbpSOGPfU+jtd02DoeFeK23a+nSAuIIGDjjarPkhlcbkSP6DIQ
	Dkz6d0yUi05enLWF0GJnjE3Y/iidshkumt+G78YhyOywZM3kbsF8B4ZGlBAD7IryXWveJw9e+aW
	vtkdffSoO49zvH+eV9iblzSqBhwk68pxwOz1P/otl2KLh2S2xc9MJo
X-Received: by 2002:a05:6512:1256:b0:5c1:b29a:1ba3 with SMTP id 2adb3069b0e04-5c3861d4c89mr1489287e87.29.1796493847951;
        Sat, 05 Dec 2026 10:04:07 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0036cb9f9sm20906591fa.5.2026.12.05.10.04.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:04:07 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Stanimir Varbanov <stanimir.varbanov@linaro.org>,
	Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] media: venus: vdec: signal EOS with a real buffer
Date: Sat,  5 Dec 2026 20:03:52 +0200
Message-ID: <20261205180353.1404720-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260928-venus-vdec-eos-v1-1-6e9eb3ce9849@ixit.cz>
References: <20260928-venus-vdec-eos-v1-0-6e9eb3ce9849@ixit.cz> <20260928-venus-vdec-eos-v1-1-6e9eb3ce9849@ixit.cz>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Sep 28, 2026 at 11:40:14PM +0200, David Heidelberg wrote:
> Allocate a small buffer the first time a decoder instance is drained and
> use its device address for the EOS command, so the firmware gets an
> address that is mapped and outside the protected regions. The firmware
> then drains normally: all frames are returned and the last capture
> buffer carries V4L2_BUF_FLAG_LAST.

Tested on a Xiaomi Mi 9 SE (SDM712, sdm845-venus-v2, firmware
VIDEO.VE.5.0-00084), on the sdm670-mainline 7.3.7 tree with the phone's
device tree, which is not upstream yet. That tree sends address 0 for
the decoder EOS on HFI 4xx; I reverted that first, so the patch was
tested against the upstream EOS path.

With ffmpeg's h264_v4l2m2m, hevc_v4l2m2m and vp9_v4l2m2m decoders, a
1080p30 clip of 900 frames decodes to the end in each format, and every
frame, the last one included, matches ffmpeg's software decoder. No
driver or firmware errors are logged. With address 0, the HEVC drain
never finished and the end of a VP9 session crashed the firmware.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712)

The encoder has the same problem on this firmware: V4L2_ENC_CMD_STOP
queues 0xdeadb000, the firmware rejects it with session error 1001, and
an SMMU fault and a firmware crash follow. Giving the encoder a buffer
the same way fixes it here: H.264, HEVC and VP8 encodes drain cleanly.
I can send that as a patch on top of this series.
