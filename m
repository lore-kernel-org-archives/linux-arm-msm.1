Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603116;
	b=x6GR6r2VW88E7h0dg3o/C5I7wugPsNZ3oDqvgpfe/6kii+xKA2zlEv9LXedIP9yFQkOF
	 X1ye7ZHS3Gi2N79J/CVCEaWqmeI81arfOSn359ZVE9H7NSD4MaHb1bI6D0QnflyhE1GH+
	 xIQhsLGhEzH6706OuG00ZulEt48swEb6mH3uwDmXt89BIo0hQnuYjXNRzxVnRY6DN4M6a
	 r9FB/UydWZyGKSORBiLgTjNe2Uo/nVg8V0duSQfouz6wPsg96wPlImbE6icgqYV/S3xdN
	 9vP0DjA5oMGjZ76KGc5M/Rm8YfEQ6F9e8SUHE/b6dVZ01De/xJUdAgQl9DgP5RHFuBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xq32HAf9T0wIK7pi8QjEltRKVweUf4Bq7mAMOO5TgrQ=;
	b=RwAMOG4aMRzzJWhZcGHJMt/5Jz0RaANxQnZTcHv9KOmEZcQSzbDYsGb9mZEftus9B2uy
	 2ummi1yopVFA4nvbGK693mpi6VEnMhztAwKWKOvY/4ORXBjpKMzH7go0ZTLzYTZotAKTD
	 9Y3mY8j8mSQSzG7h/6Wcd0E6BaF009E2QA2FyNlPkTa6rjRuDUJjlpvD834rDZ1Va/F/6
	 KmjxSdRvQXRoXd5vKgYCOsSWZJ+I9+uh/+bm4+X1cWWQSKcLKQnGIbeosZJB/VqPjEA87
	 Aq311bfC7e3JKzqsA6+i9A1ecfc8lHEFImZ7I178Cb7FDWNS0Zanx3i+XBa9bh+gEFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXLGyLwB;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8535A606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 00:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8535A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXLGyLwB
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921df7e7f36so39187586d6.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 16:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796603115; x=1797207915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xq32HAf9T0wIK7pi8QjEltRKVweUf4Bq7mAMOO5TgrQ=;
        b=wXLGyLwBZeuX/9MoAKEekmJ3r33cPUWYLgzUZ70P3x7yejgRD87kIEa3mNp5SLOJH0
         EUG5CkR+9es/qpOK6HE35SJhaKfhDiRgFNwZApvF3p3saEUNYuLzyezEvbJaMuzX3Xn/
         sb5t8azNWYHbQELIYMViNFhva0LfjaR4rEvvnWyha6MBKdmhP+ChoO+xcj2ua/dmGYr3
         6SLcLmKYSWdMk0qk3I+kYd6DRGa1jVU/8vu1ljb2KnBUTDG7S54wjzkW8V0Ks+X/57u+
         Toany3H7OXuZCGJPsbZI1gbXP84hjUzZf/YFOh26Jwdjtl9qNEAsJ7k1/fr4Y5+5l30Y
         kQKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603115; x=1797207915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xq32HAf9T0wIK7pi8QjEltRKVweUf4Bq7mAMOO5TgrQ=;
        b=eO5Hcyb2VwS97x/svfwsIpR8P8+NdjPo2DJ81GLQULsnIWGJT5JngG80N9NoXq5rmD
         URKYSD40q8Lh+BMiBg5sfIVhNygsjibNi/fagakNy59xY3/KEXzN+lmT//Rp9dlrgmO5
         BszJl3QxUU7+u0mEpii/FNtxOuHNCc0Im7fo+YGbvXFLI4vzXZAwgqbFUN8jQRMI1Zek
         SN6DMVAsbLb3XBoobmbMYSI5i40OFxuc4dMuzsrd6k/3FHwfZIOg48PI954niY8wHu74
         e2oDGvMBgcF72vAxrDnAUby1sv19LTPMDlCg4LaqNcmWXHt/gOKA2TZSCQmcEKitSHne
         3eOg==
X-Forwarded-Encrypted: i=1; AL+hErH19qN0Lw8zXV6n6gyYS8WEoN+uMxSQkqtO587VhxppCgtMyBYdVKIUvt4nl4Z/okl1CknDERuJAiJ/RS7P@vger.kernel.org
X-Gm-Message-State: APuU4Z/W0+/GXT1pdoYDvL5M4X+kKL8dzHPwvQaYE0YRSd3Usn22US8l
	ytXyuUOn2v9raexLHCkQHJ8diifqvUeZxJrbKQeoLlFv23KRoYBCp+xp
X-Gm-Gg: AZFdTZdsmcobLi57Ie447YcS5JA+cCYa0So055h1amJhqA1ZmFwzVXCTIxr4xY3tKIv
	rp3dXzzX1XBzgz1/luUnmPGmCXFUBhSyYeVNKuOmfAAs0zRn5J/yS5LQFWacdP7VbD7C1hJF517
	y3DgNApNy+Pm2TJoFUEz6hX93RXCuk2Te1DQM42oaThI8fWYu6vb3H/Ballu/bjSakQUf/1WAPD
	TPJks25CBeZYbz0ZWUq1mormx/Zyvij9HDIb9ijP8LxwumgtFT1TURkohdzTtt3RFmH+R1eVPAM
	nTI4fOHDtJy+TfG+1naXz7Nh5N5RAEM6H7C9/W2ewkU26G7fukDI69nYkQhExQjWZJ5qt7OfKlq
	7TRtcq0o9RsbCpYTflL2VNlAcKyH2lw/RAHn5LhR+TLXq4YAD9TK3DxS9ydSdM4voH8nCCnYBhK
	hwwRcDSH0iCA8jUOlF2gfiVX0frERZHzFZadApTtuzcR9R8sU4YSfzj9+W1A84wh1NAVSKvjRUd
	UWniExvbaqXzlKKCim7LxTG0bojx2L1faIzVYx56jIiW0cKEWHlgvmWtQEG9hcCvdBDoHeKrJzp
	HwjGV8FaBYU0PAsmMIcly0UgbhE=
X-Received: by 2002:a05:620a:6844:b0:940:ed45:c8ea with SMTP id af79cd13be357-94a82e18340mr1326480585a.70.1796603115548;
        Sun, 06 Dec 2026 16:25:15 -0800 (PST)
Received: from markcachyos ([2601:5c2:8680:112f::ba08])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f49daa4sm790438385a.16.2026.12.06.16.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:25:15 -0800 (PST)
From: Ari Avallone <ari.avallone.kernel@gmail.com>
To: luke@phorex.org
Cc: gopi.kanala@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	okerixx@gmail.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	vkoul@kernel.org,
	yung-chuan.liao@linux.intel.com
Subject: Re: [PATCH v3] soundwire: qcom: wait for the link to stop before gating the clock
Date: Sun,  6 Dec 2026 19:25:14 -0500
Message-ID: <20261207002514.31979-1-ari.avallone.kernel@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204195210.3952887-1-luke@phorex.org>
References: <20261204195210.3952887-1-luke@phorex.org>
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

On Fri, 4 Dec 2026 12:52:10 -0700, Luke Macken <luke@phorex.org> wrote:

> Before this change playback was silent in 34 out of 120 tries, each
> after a runtime suspend. With it, playback was never silent and neither
> message appeared.

I am going to test out this patch and return back if it works for my Zenbook A16 (when I can. Might be a bit)

I have also been receiving this dmesg log, along with getting with no audio playback:

>   qcom-soundwire 6c80000.soundwire: qcom_swrm_irq_handler: SWR bus clsh > detected

Thanks,
Ari Avallone
