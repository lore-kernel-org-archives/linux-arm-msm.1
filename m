Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999898;
	b=GN2q/f5t1mt2jRBSt/hNyygRYhyl6Ync8jjjl3ZRKez6VzYekaBIS9V2OkBan4ETbkww
	 PmRCExJQIsOjeC0aZ0qXdna7vaunhMr6YqEMEeqQApvihKHMRjeTpB/+UFcgBSW+eId88
	 SBNF0VwI4glcQXoBNn4YCCNd1NNcxWf/pvxNdNz7c9t3QRtsP0oj4GvpgzZ6Zpnt4xnVj
	 +H/eo8lqNFfvY3GrlB6B998ncnBUdzgt5WrCXt9abCakufvMmpbonH58SumV4Mfbpc3N5
	 AlmUZItbPH3x3ituCFvuIUXzsclkUaltmYoNuqiWP78LGiTreogiuDeTOimvs7NworQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TeMKGj7gbpRWPpVQuE8/HcPzgPirj833EK8yM7zZXeY=;
	b=IPE/SmNx2ry4LPe6cLu3mQM6Q+HfMFCEhTIy+/nU5FTpzAV1aANuQACDtjoDJmMUIDFC
	 t4XsraXtLwZZr5P/594hock+1NIulmz/8mJsipV6mFf2g5GwjwOiC3ROcC3uLb2394i5L
	 Uew5t3ydWsFU5lryD3Z81pdTxAhE8VlKAdEtR9cf8c2Wk5EyyoIfNmFsCBldaEEGJSGOA
	 zca+ONCWE/sWLzOoR0kc2lTquSwIzbOs4a02FNVP6v9eoZ2+f8AcXgfuHwhr4bXrkQyF1
	 i1Rvu7HoII/VM7pFU/g8TXiMJY3/fOFZXwqF+msDZ9L/TA0H2/MDA9tsfHDSs+OQadw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+Jh1ZwU;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58442606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58442606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+Jh1ZwU
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so482509a91.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999898; x=1797604698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TeMKGj7gbpRWPpVQuE8/HcPzgPirj833EK8yM7zZXeY=;
        b=B+Jh1ZwUNIZBaM4QINAlAFYByID9a7CcdNEBUOSefLjtwS9ukIiNOHtbe2a3HDbejt
         jp/uBcltOX2hVdwXeCQTX+YdgODiLCedVxrpaGTfgdkjoOSJvh7sJMfvavIzpnXTqRfl
         3EtleZNtCkUj9WQpPjy0VF/HNkPG5uduaVviPAtQ2Ja8cpPvdUfZ++fQHOFKUsgaBhWd
         tplrgXzDTQd6VjxsAk/EX1pHHYi1gkdtByUJvUDKfGRvxEdeBZN3e7WtVdfXQcy875J9
         I0przdHAeHBe2WbzhmSw6zlL5isp8e5f6F1wPXzxjXqwTFHTKIPwPmNGDg+QdK0R4EH+
         eyOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999898; x=1797604698;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TeMKGj7gbpRWPpVQuE8/HcPzgPirj833EK8yM7zZXeY=;
        b=Ccioz3yp+5jCCRuVSouG/pRYk7kChQyPA0nGuYimK/fHZQyFSl3fq4kaNOcJTKGjpp
         Wu/y3Vm8oDuC4R0iFItyro6L0nUpBrfblpvADVuPGqKL4P49XZYLno/2t2/UnetcGWj+
         pMfb0+Hd2sy007vkrAplD9GEYFSAgGrQ64AtdmAIRc9FboitHtLjBRTtn/SAj+WyK87J
         VblIEdkeBjJ7ylhws3S0XCLWYzTUmJlAayPIu+it5Jm5oHOk1gNtppLuIbjEb1+ykcxv
         KK8i7retpGgBlFycat+OaTYhrhwHU4kF+sK7YJjnbncV1MelSyuGjEA7J+hd+14BX7lh
         ssdQ==
X-Forwarded-Encrypted: i=1; AL+hErE6jZCLL5/sCezkS46NM8A2QGjkp+tGOGe6tstQxPHIsR7nZJedbsBGakqzxsoqYorp5QOo7CYNrwIY3lGI@vger.kernel.org
X-Gm-Message-State: AB4q+uFbsH8nOSngSc5rBrUxE9wKKNdBNvyNMEdOFqSBKP+WyVGt+snk
	h/cAPz6XtkbZLBFq6YRNW/v5tMLpsl4m1UQqfHCniH3hxLEeXTAYnwW+
X-Gm-Gg: AZFdTZc6WBoQAkP8QgNXMPCrbe6x4ItZmEKI5oH+/zCmiZJ1Vt/aHiStWLgghMOIR/2
	bpKcik76JxGG0g1MSi9ANa1htzftn62uKfa0eGw/CGTQT0geCGS6ja/PpUkoCVZDAXETg8giw5+
	rRZBvOCoLRHzp/UsESqNOqPl8T367sX7y48dMfpgz5C5gjWHfXIKIsyyw8plfgh+jRK0Nx/DuiN
	4PDu37zBq2QGkZEXWHxi8mRp/P+NtCjX7YFvt9KDa5E+/tNFxND0yjAjPUdobt1MiWdXiZYMZPp
	jCDFuEV5XJ5JGtCaimK2la1LSbGzAoE/OMNtThIVVXScagH6NN0VcnC4zXoyipvOWTzGum0nR4z
	iLMB0Zzc5OQ56UccD0s8PnBQdkrXUUHifR+2l3cvjXuyQoKlBULwab5eJ3VIeC4wUuRVj0JTJj9
	G8HfQgitQ16DpkohQ4oHi8j+3Cx+OKygRh27J7HRDj3V7KtDigxrJa7HG26wLAd6szYoOPBdYiR
	4yycjv53Z3dPBzHaTAqJVh2bCqK0ESi+0yEXnHPckNT+SBiJ3IZKkGkQJ0bJwzmeGgBKQHqE2fZ
	E7nS/7Qnp7BTbCsNIxC6Oj+X62fTxn2CQbI=
X-Received: by 2002:a17:90b:588d:b0:3b7:e56e:49b4 with SMTP id 98e67ed59e1d1-3b8ba7e6719mr2283751a91.51.1796999897489;
        Fri, 11 Dec 2026 06:38:17 -0800 (PST)
Received: from [127.0.0.1] ([81.88.147.213])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm2045170a91.2.2026.12.11.06.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:38:17 -0800 (PST)
Message-ID: <6b1c0ad9.05085ab2.56b0e.a841@mx.google.com>
Date: Fri, 11 Dec 2026 06:38:17 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Stanimir Varbanov <stanimir.varbanov@linaro.org>, linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] media: venus: vdec: fix drain and restart on SDM845
In-Reply-To: <20260928-venus-vdec-eos-v1-0-6e9eb3ce9849@ixit.cz>
References: <20260928-venus-vdec-eos-v1-0-6e9eb3ce9849@ixit.cz>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi David,

Bryan asked for sm8250, so here it is: Xiaomi Pad 6 (SM8250), Venus
HFI 6xx, 7.3.8 based kernel, both patches applied to venus-core/dec/enc.

1080p30 test clips, 600 frames each:
- ffmpeg h264_v4l2m2m, hevc_v4l2m2m and vp9_v4l2m2m decode to the end,
  and every frame matches ffmpeg's software decoder. The same is true
  without the series, so the drain path does not regress here.
- GStreamer v4l2{h264,h265,vp9}dec with a flushing seek in PAUSED
  before playing (start at 8 s), then seeks to 14 s, 3 s and 11 s while
  playing, then play to EOS. Without the series no frame comes out after
  any of these, and EOS never arrives. With it, the first frame after
  each seek arrives in 13-28 ms, and EOS arrives.

Real playback: a 720p H.264 HLS episode through playbin3 and
v4l2h264dec, started at 13:00, seeks to 2:00 and 20:00, pause and
resume. Without the series nothing decodes, and the decoder hung hard
enough that the tablet needed a forced power-off. With it, all four
steps work, with the first frame after 0.53-0.80 s.

There were no venus errors in dmesg. vp9_v4l2m2m logs "capture: driver
decode error" about 30 times per clip, both with and without the
series, and the frames are still bit-exact, so that is unrelated.

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # Xiaomi Pad 6 (SM8250)
