Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796490412;
	b=hRF9rSJyDex4LY1VXfZDjo/tY+YdOKYPQsNBPfyEYp+m7ipJWLog/JAjJ1f9nfUm/7Ie
	 OMSFWC9yofe4jqO99CG61f5Y1pISeBG+qmIkCafRbnaLJwZikvh55FfDDUx+Q4STR275j
	 ef9QLLKZL9JjaqhzOPdyoLrWwaCZiTjjPxdlbvXS6JWILntKqHcVhOkti3fi+PrpPRUB4
	 LCjb6fNFki+112AhxJpdtZuAaESeSDyviPXaXnTyjW12n6s0PGEa4jKQBeAXnWt/9AlKQ
	 xu5w7FHRSJRUz0rheAZbLHgED1z3+qh1Q3uHE2XnPm9sP3wFC4GcB7TAvyXV5BzdLxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JsT835/sQSQjxStupcKJgiQPNaGcBw/xTVu1hVPMlPg=;
	b=K0+fwuszmAaJoDD/LovK60xy2w530QknEORgewHbUiMZarMQoXYNGz3TPfdGx5CV+rXd
	 j3J9DRC8tLFNEjdoqi7iERDtqXv4nHLa0UDGcYDG4eyLsPLC78LfS/1h91CPjXkMpwTIE
	 pkHKBZo68WKNygs4ukpLIvyJxsCARh4WYnZxSgmpznXv7huiiO2KOTdWiJAP27ojHbVGD
	 Nx9Z47ih4wJmVUkPj5JoVRzvMCv3ymFdmp4U5jykvvuXNNfGbyFT0yLx19BpI8j4haUUt
	 OA4C/Eb3n9wa/m+Yz8rku/SEmZXPrlwiEahmgqEJitotmoWCIBB5HCiIvMLKHSmL0VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNaEqhPX;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E081E606A322
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 17:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E081E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNaEqhPX
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c148d4dbfbso1505506e87.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 09:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796490410; x=1797095210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JsT835/sQSQjxStupcKJgiQPNaGcBw/xTVu1hVPMlPg=;
        b=iNaEqhPX1B8L9QfUD850U2kCrM/iblai9q7RyHw4IxzUKopvyIiqc540ClSR8UVhxj
         AI2inFv2SGrK8aEqXQQru119JS6WD0Rb3WhNYj0/VonjEymWJaNIz71dRt1kUTqCxBXg
         OONE+1THBcghK37xkWmHx8H/iaYoR3SQtTzh7hW4VXsZ6tl68JzvZpFqkEIT2mUaEkuJ
         fudGluzXQfErC4aw6rf1bJIKLNxv5LspAteq44AQI3X1qtZ3toVh++RezaU7lL4+RrfI
         a9Nno221uI4+3v2utw7NBmoPviu/OBA2iMsqJvU+C0BLMGGIEnoEYKK+4yq1PjHlTVLH
         rKbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796490410; x=1797095210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JsT835/sQSQjxStupcKJgiQPNaGcBw/xTVu1hVPMlPg=;
        b=xmhYG/UnkNpW6DAo+35SS8NeL0AphHeUdLrmvIt94OIzchWTajN9Kv/5fr4cT5tbAN
         GLgUb3nHQQlaNnf+kIlrLuagc17UwuYTEU0jNojC+h4GwitfJ2skXT7Td6OPJCJ+ha4u
         tshE6TXePKS9WHEzzxwAMYK0rtLAO//jfDgFk6QxZ5g8Ewf3O/rwpKS4Y7T6l9a921bK
         3qzAOWpqLp9tp3COpKtRHcOjzDBam4KGSX0Jf9U1sAsZHBzivsbDXnJZqR7A18QM/IPv
         7BZiokXMh9pHx0ZAUgjbwJef3LaXW4oW04N9kQ1MOTKOWE72p+h0L5PhzCM95yu8/dHR
         YVKw==
X-Forwarded-Encrypted: i=1; AL+hErF8DHTw0m2C1fER48CEZfYWqAr5GuosHtxSHQ/mclPzLiRBM5jXcylx9ijBASmwAKbE4Sp/lkKIpNgxZ+2D@vger.kernel.org
X-Gm-Message-State: AB4q+uGM2PiwcRGQIZbcY1CSo+NZnKUF4WdGmjUsZTRTxPIkC1f9OKTV
	U7Y9+3vx4SAp8M8dFpcCXGLJXUJ4QbC4e4wRcj627zJZRUS7QZns42G1LrbiVDLn
X-Gm-Gg: AZFdTZdiynbiNylKYfQOWR3a7m4Yl3B+U2YjQh+N5Ecw6Y4CiOGuhXaRel5LF6wJzV9
	pD3RhIqMtDsK6v7DPTuU9JhbWfx8wy4428V7ILD/GXhGUJAsFw8fVywEQ7L4PVPBQEkbgXVzfny
	MaVgR0s9V7r1F1j6B2UF6LogFU4RKYVhAVh99hCYJ6+aMQwMGT00XF3/mpZPVBksLG2L//zfNTP
	cS6AJpQmJYIBCE/6SlPz8UclO9vo9bp+UA3n4YyuFC63d1ymjHbK8TEtCjth2uqg6ppULfaEhOL
	tUKeijDvSjy08+Mbje/OltsKrYTNQ2VHraswjNwXed8mRxZF8G5IPe224wk9apuZoyA/tKsEyGI
	kFmWr/iRVZI+HPIq/D57ghLVpzzxWImtiejb/dfLALGP36vzyI8G21NMzttnFhU7tBHTik2KTh6
	24oegJ8VInJ2wsL3fHCd8aCmboVqeCF0DzqcbDzx0tDNM32iI5t2hWaiD7R+Mhz9voy5fPMt/Gq
	5ngkiYjtM2PjQKXHqvLCSbOIT9ha8i9DSUCAjfQc1NdOwn3wNnvMRuJlP3fEUt7fFtDgXUuiScX
	/f++VyuMb/V0RCHYuapFLLscqA0ocv7WqBOmDyoIpvTIV1VkZ8lMvJ01CKXo8F7R9EIee6OBLt/
	ysSn/5/1rHuhpf1GoSpIG1QJeWwDbAzqGFI3BO3/9QbklUS2XtROn8RHpdW1RW0oLCwvTT+deRl
	cdCr+un+EKEjQFYbwdoAbXAK+hmDNgHjs=
X-Received: by 2002:a05:6512:118d:b0:5c1:5970:ae1f with SMTP id 2adb3069b0e04-5c38623f73emr1393066e87.63.1796490409753;
        Sat, 05 Dec 2026 09:06:49 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a768e4sm1652385e87.43.2026.12.05.09.06.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:06:49 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Richard Acayan <mailingradian@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm670: Mark the ADSP FastRPC node as non-secure
Date: Sat,  5 Dec 2026 19:06:34 +0200
Message-ID: <20261205170634.1355983-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axQ9n4L2KX6UYaKh@rdacayan>
References: <20261205123947.1063981-1-gabin278@gmail.com> <axQ9n4L2KX6UYaKh@rdacayan>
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

On Sat, Dec 05, 2026 at 11:36:47AM -0500, Richard Acayan wrote:
> ADSP is only intended for accessing the hardware, so it doesn't need to
> support unsigned PDs. With that in mind...
>
> > Mark the domain as non-secure, as SDM845 and most other Qualcomm SoCs do
> > for the ADSP, so that /dev/fastrpc-adsp is created.
>
> Is this the best solution?

Makes sense, thanks for the explanation. I'll drop this patch and look
into fixing the hexagonrpcd service scripts in Alpine instead.
