Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275569;
	b=lz1QBhG+ntwCOH9mmtKY7xuLMoyEA0NFTZqHC46HAGyxd7hvZ000ReAwMXzQFqICIO1j
	 aMkdKPEyByoWz1BMgvfDsZs/cLNNWnMAg2Vwbgt4Dx9cP9uQJE4eCniw7ehMcm5ZO+SaP
	 d/sM/rjod4z1ixgNACEVCZ+igZVt/3kDV6fH1Q1oEtajLDAgaEalPi7Q9DpGLTeqFNPA6
	 JIssUqwcGsn3WC/x6zwTOrMiek9n/21EQLtkrszmJBREPv28YX5vMiDTbEBXe3IR0O63+
	 9/7swDAXYNz1lEOU/RBqd5FIzVNmrBZq/UbMAEovRMP4yEukdmYQHmPzfcpgKa2zpBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
	b=2+eHEKb9DF+TIDty3c4Tyg0INp3Hcifv3+OabDzDMynTeLCdaBOccAGx5CUK2ncBhzvG
	 84tQLyjtpRc5Yx2FAllZ4Uq3XQZO5RRngmlmddX6QjI9XDIU5t+m7gEWOsn7kQ4gNMXQx
	 vC5nqXhVzMTEVcpC+/Ppsprpou1WW9G0SCoy94TxafLcOugKj1blIlVzdwxdv3svGV13S
	 HZUJsl75T//J/n8icu26xWIqXeJcoX3+areRTmqyZBe2WEt4RDhoM9pJWZh0n1+MiYJiy
	 EpzUjcrOxHqmvYJpMWVRA+Nr5I6OxJTpIDxTLzemoahNJ0pk37QSGVINne/MZq4An+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANysNNS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6EFF606A322
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 19:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6EFF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANysNNS
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55f19d45cf4so19933851cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:12:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275568; cv=none;
        d=google.com; s=arc-20260327;
        b=K8Tr5SL4gGVUI0Ws6yCiNxWEjEC1SKzpqhcz3s7KWG53cmg3w7DhkS2xGeTIMj3QQ6
         LEXo/I7NEEXSo/QshzjNiE8noNmLMuDPlMBkO6FuquuWgGGY6xbtA5qT19jQuKN8JhHH
         RCibyxdkHEz87Hwo9dFQPKdTu/seuzuJn8hoHBmKS47pO/QLtl+kTLnbarlnmSlRFBNm
         ISsKdvVbh7FqUGli1PnHNQzFEvMrXCy36QIFlmePMczEWrFNPkACB27M7p6f5zkCXbVU
         iOvns3+c/FNEIot1iaT/PFKW/nfcquL5HdNtvuWxTRxCmoXE6Fat/i0atSc9YzrSif84
         MVGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
        fh=P8pNbJvsNosqSslG8J3oeVhhrroVoHsw7qAyPVIEEr4=;
        b=FZM+cEvjRxDrOlnGzOhe2dgNoXksuPWROWT5nk5+80csC+bqUu30LTWBPlFmamm11J
         TPGqubCv2gEkhhsG6lp++xZ1ZIPDhlRgPHYMUMGoWYHum/Mravx5+ey/g72quMCoYta7
         J119/QxVlE8Bzt/dXHpS42mShrFiprY9Ps4F0/MvEsS5G9z1KWMKiAHA6pu15qol2VWZ
         io296gqEDFZMXLFSWisp/qqm4C4w/LqzUh9SFwIKl/SxXH8oZ1vlMbrATCxU2T4H/ZM/
         u1uBJncxHpOrBURff7SG0RnQC4s+mLLdBtpfHq1wMGgBkMWvW8Wq8e8IBqTjqWCXqT9J
         jVhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275568; x=1797880368; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
        b=hANysNNSkSOu6SHod7wWARC1X/XJUlC0uRphajW1KqC3Zy2O8EgLofHrdGClt/AZqQ
         6qPTaBJuAirEHvIjG7y250f6gTeaPIVyy1q85dE9PZVtSn2jpY8AA0hUfU3V3qFVN8FQ
         WnvAqKSK0OUcNE95yefX3L5J4OKJvcUEIge8rBkUUbRMt5RhTr50fNi49seykEAFSGhz
         rRTSr3Q1lV3o1dyMXgt0BhQW2BdhfTf/O05zH3iJ3E7XOpZGQRVbjPFRPYH2uFynPQT/
         kC/lb6F958S0qDWGsqdFF/JenTHty1Fc55qbVXiVcvXdRKuHfSmqhrmx3/wjJdzgr85b
         eheg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275568; x=1797880368;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
        b=PtE6y6ub7BWQn7Iaj35uMq4KggO+XfI6szezyV0/R6Fgdgn7oAOKCDnsHyEtUnFkC5
         9CDS5uAR7hC9ir14Lkv2U4Dp0s5mGXezRHhb1r7rRvtcRh6882dmcdTsdwBqt2Qa5Xet
         xOU8j9W5zWcP5nrQhc30NaU0/Mjd0/BnINcB2YrpEVMntuX08ZtQKaXsaI1HA2H5DRle
         C3uhxIMPptdbkU1dPe4qSX/qSiJo42cTj0SpRYhcGdDA4g+BJVroNOvIQfvH1pfrq0fn
         ydDT0/hK+6NEp9csNTuFUux1k9szB8YSS3SheMpblwhGDnuUpjEZHl0m3gvLKGyvp+sB
         Y6zQ==
X-Forwarded-Encrypted: i=1; AL+hErH321GI01IS92Z1nmDNyOPy0py1npRMtAR8ZCgSDvAcEB0zhjccc6O5mcf/4p1JYFCktWHEUsLzHcIP66OW@vger.kernel.org
X-Gm-Message-State: APuU4Z/DwEWoaAN8lctIePU9I2HZ2mRni/CQoznxKL6tl6O/74DUeNjl
	3v05K8wiF8bSZTZYBmYVC70c0u7+JgjrI8xZuzLaXlYX24LmmkdeCFihVx/H6clAfJ46UOObVEo
	0lHxjv/TwZ5AI4AuTKfz0vOKLDff2o6M=
X-Gm-Gg: AZFdTZcEquPbiQnmeJIo1j4fLZAGbrV0cFhipyIlf+68cFurol6B6E3YGxXlzgGAa8C
	Vn0cEw2Rwq5R55nKxBb2XgFlsI4YPTKkhhd7f0cC6XAkPQgwBMfksBxpfice2Sy3kPM/jMJZvNE
	h9YolI93ltoxzR/jkK6Kauk5QgOWu1lsfYIMr6Lheqg+BPhOTgpGtBfBZZ3YpFx5utF7jPFkKxp
	S8ydLEGsSm0ReliOnwA5CFqv68Io696AeoARwMrmoyeSh754Tsr2MBdfDFnFOr/HtM7QQ9Fl840
	1X7a3E61RPq7SJbL/l2zYW8ZSpPMTshxC16Z0TTxcfMQyIXKTdeB3uNyFAYXd8gTh2oI1xyqdKL
	zOVYkyAwU5U51t6Hl043++6Gy7iMcthFySFX8IYCErurghAGjEgIMHAOcR7roQE2OYaq9+wmN1g
	==
X-Received: by 2002:a05:620a:370b:b0:93f:57c5:3e38 with SMTP id
 af79cd13be357-94afdf073eemr1541821085a.65.1797275567700; Mon, 14 Dec 2026
 11:12:47 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
 <cqJ7WiBeRvWjRYLwGdIA0qDGq1RTPaWvYO1E9RRwErbk-FA2z7AoYIfG621GUiq4jAOQ8BOSRob_SREUGusL6g==@protonmail.internalid>
 <20261213-iris-pm-irq-fixes-v1-3-f056af12509f@gmail.com> <9b4c91fb-84b7-43ca-9fa8-8d33db306468@kernel.org>
In-Reply-To: <9b4c91fb-84b7-43ca-9fa8-8d33db306468@kernel.org>
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Date: Mon, 14 Dec 2026 20:12:36 +0100
X-Gm-Features: Aa3M54pGttlsdMrYSjP7iKj3L4ntAGBY9VxQ_4zcSDgobAoRvQikuxHtSQrrlpM
Message-ID: <CALemegFWE6V6vb9QS=iF2BS46eyZjSAAVTxS4xOwruH1x4cSbA@mail.gmail.com>
Subject: Re: [PATCH 3/4] media: qcom: iris: Fix IRQ deadlock and race with VPU power-off
To: "Bryan O'Donoghue" <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bryan,

Appreciate the pointer. I'll drop 3/4 and rework the locking separately.

Patches 1, 2 and 4 apply cleanly without 3. I'm happy to resend
them as a v2 with the collected Reviewed-by tags if preferred.

Thanks,
Lorenzo
