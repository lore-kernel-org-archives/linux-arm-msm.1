Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853222;
	b=m9vXtCKx/yrmEgrqbOixqwa8L7Hr0lXFOxOVXROIKqDDTcxh0sN3BSx3U0F28CvWSzaL
	 hK4hSdoLppvLxRiy7TTCzI8zvPXFxiKyXcUrwiHZnO49oLh+qW6Pe0nHMmMJGLUDVqbXG
	 +6RXrstD2aYUK2PnKKGW2n/OZRJwcktB8edLTf97Od1/e9zMEB95lQp4YPUh3u2tzWZeg
	 FEFxoO4fOZEWmWigPrVTzxnAxprEZsjXMvDtRVKOglNk9RPE5C0ls5gJN7yDqHZv6S3SQ
	 +vYUJP2kjJfkrvxaYK4Pgl+Vt0j7tYsWZxRdwmBGdc3GRqRPFtvBpFDow3VRnxV9fSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SsRWi4zwMgibAkjVNcBCbLBw7uSsiYwhwsqChMP7hng=;
	b=dQGXiRFUbto1QjeYOW4xfTKPmHF06odBHqe9A/+dssZoGoeaiSEQ10ah77B1ZbpXIbDB
	 8osaYvSAVtNf6RipiGWUlCLoIoTVrne0DwWK7cOTV0VKvsCzM8330gDd4wievU2xqV+BE
	 sRve9tu2MC7N7nnTsYIBa8CF6UCQde5E355D0fBYIcPBhSTDPY0JrGIdgipLs9bDR+psK
	 EywuqpDkxWG4yMwcDawL6L7lqtxm8TYj8WAexkiuPv1M4uAgdn2Rz2eZaptfpWl4cY1UG
	 DaYPQWJ4Kr9gq4heenWyqToyNO1m1wal2ZKfPkHdvtjDgFHdX7C2sEvqJFHcbf9IlvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6hR5zJA;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732E7606A690
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 732E7606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6hR5zJA
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b0399a8e99so33102391fa.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 03:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797853220; x=1798458020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SsRWi4zwMgibAkjVNcBCbLBw7uSsiYwhwsqChMP7hng=;
        b=Y6hR5zJAXOWqoyu2CQMsL1gV7ce1Wc9hMFwo1y8rjy69hX6WeHN+RYG3BzpfID22lk
         6D2H5MGlHboYKpdmMCH87QXdG7uO+jISlQQFaVNS80wgz65NaNgFLnVmuWmQUuCSUaZl
         kuVHdmQx2iUDFT8U4c1XNF4B0krihz1KITI+6ZzXhv/7Y4B1vfHrCmnlOdB5diVYUyGQ
         dDklOz+EF0jkVs3ZMkSy1xEtJv+Z+L/Ud8Axal3L+kgmjs1iIR1qwgwA3a/YVn9QT6+C
         n7HMuJSlcOPDUQj44wCJixMv/yy036E/4vxNDZIo3KTT97jlp8ftjsJgyQnKB7pPTZWM
         v9mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853220; x=1798458020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SsRWi4zwMgibAkjVNcBCbLBw7uSsiYwhwsqChMP7hng=;
        b=E57FhaNL2xK/fncexrXEudeuqcxPBq1JZZHA7tbzfuWwC63oXwiRMLkXfFOw1QT+Gm
         vDwjLHBcaTeGYnfBV9aqoXuRCMwsIaeTUJWCmtApvGDSABNMzUKU4eus18RegRGoNyxO
         NSZBoKszBi6jTEPSz0Qtq0K8Advu8cmvNXcPVoDOln1bhSGXQptLyecsUBadUqltSAfc
         y14Fu+/mNmdao82RqefhoZF3RAbJ2iBlYBeBdLv0zb70DTZ+x993QhYgSkfmAhMZEDww
         UkMv2Z70195dglafxOUBIpw+bMPNrXnQnOoiqHKU3qp6nxEtcqw5z167WzdnZFckFaU1
         I7Hg==
X-Forwarded-Encrypted: i=1; AL+hErF+mL1F9pJg0zGBqsOmnFAnwWvFm+GcmLicRqxsUXFBcy0hj1tQdecubN4x3Ro4VI6thHXVojsmL6ff6Gpu@vger.kernel.org
X-Gm-Message-State: AB4q+uHhJAt/hQ3koteoZ2/efqEMFbNLtfv1TgReHkFZkl8qB0ioP3mL
	iE8tpX6CqRq0ZBjXBqq2lskMm46oI2hbpHBPmFgi08fX8pVprM/wwAWg
X-Gm-Gg: AZFdTZcCvbqFHXG8GFYgZmXWtcY+lWD3Jm2fPFp/oIFo9rJidBiKOKfHomFzNu1u8/9
	VQVkWiK54KUbMYw168VPSVhZ2AGDrPlEMO5SXcgczeXeVyzzq8dWhr0BAi9BDCvMOs1afgjjxHa
	cklSJQT8ueWCottktf25AMGYSxHc4gKQ8R8W0+XgVU42Oll2x9OUjZxyOkuQLgfLxMM+e1H85n3
	r6a0A/6k+HwnOW9onxsgZJuKMs9lqHe8UIjzAqNh4gnXoHfaLStGcNdiQGqJgnbHjykn770KD7X
	VzSqhK8KBWTNn30jyio5aQonEoxCIKvWSRVGHwS2dEAzjj2JvsuyO7vKNdNhSarV+uROpku5Ix0
	H4yZRZw3uICccXOd3vvl+pypG4AENrSFVsWX95TRX0WqDHESIrxasHuQPLPF7TQmBYccx4f35yT
	/RX0cztaOAmpGtXGiFLSdLPJhsL3cCtot+fx2WlkgiWzCELomtyb4DPoH99eT3U5lKzjez1JAlQ
	yBQR/8UEpYeIfy+majnCQa5N1SEZGaZafHfoB+erviP2CI5c9ml1xSH94AsHw8ShPCJLT8lF6As
	NtCV9RTbfS2TgFt4NRXdZrozemnOm1shNpHoknn3r2/TItzi8fOCSwkvGQl5Zb5HZl9UVcRmIJ4
	uQplaYWlLc6vVvmXeA2Sj7dFETBrrFRDw4Cx8avugs7nxoZuxheDD8QuIaAC5tbin+3BKqCJdbf
	1sVhpI8BSwF4XggJcfZpKD1FSQOQsVC0/laQskrtLklSCDjWgvxvA2
X-Received: by 2002:a05:651c:1a08:b0:3c0:d19e:a130 with SMTP id 38308e7fff4ca-3c0d19ea4d0mr4474951fa.8.1797853220195;
        Mon, 21 Dec 2026 03:40:20 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3bc55sm18102001fa.32.2026.12.21.03.40.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:40:19 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2] rpmsg: glink: set up the endpoint before sending the open-ack
Date: Mon, 21 Dec 2026 13:40:15 +0200
Message-ID: <20261221114015.3366912-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayQT2j9nFUc50mJv@linaro.org>
References: <20261217144223.1402454-1-gabin278@gmail.com> <ayQT2j9nFUc50mJv@linaro.org>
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

Hi Stephan,

On Thu, Dec 17, 2026, Stephan Gerhold wrote:
> Do we need to move the ept->ops assignment at all? AFAICT
> qcom_glink_rx_data() doesn't use it, so keeping the assignment where it
> was should address Sashiko's first two concerns.

Right, it is not needed there. v3 sets ops where it was before, after
the open has succeeded, and on a failed open it clears only the
callback, its device and its private data:

https://lore.kernel.org/r/20261221113959.3366424-1-gabin278@gmail.com/

About the other two: the drivers that use drvdata without a check
could already get a callback before probe (the patch only makes that
time longer by the open-ack round trip), and rpmsg_wwan_ctrl gets its
own small fix in the wwan core.
