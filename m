Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377115;
	b=vF7JohRjc74Qmh3H95+rXrdROOIMhq1Pg+PYWW/BRVlV0HazzTyokJjD4TXNi2ifNLHH
	 HozFsTEgtuK9w66pSt6Rn4ZMQWsF4RhsypUeUiEzZICVo620hg5eSupsH5LkaqyATLp0s
	 EJhlE7yczaUSrXsplyJZmta7o9i+tLRJvNXrvaOww9bvpjkPSVT1KixCjzD9lpteoMWPj
	 dDDzBEOU7892kqbEHM6ht5J/J1bvgkv5JFIts/QQsiueohucteJgYcSufVzQfHp2Zivxx
	 b5YTnvO5Es+0Sn0I6PGWYbnikkQUR5NRM21bgBfqKIBjsZwZbCGITMbys5kL+GzLlOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4dLoGLPpdMe3mE7WuKrf9OR0g2NBzwCrByNxxlpt1DA=;
	b=0DJkVknZjhCaDov/Yu57bXVnuLPHXA0E+N4Ji6xa4Z0YYQmjST7albgGgcsLHwzGW+dl
	 Nvd0+0ZmfKwoZ2ylW6Harg25EWIiFcL0WW9d/TQd8Ny6HUfdeMaKAB9cJgR/up2RlWkas
	 ZcHsIeHjG2+ax7hfjznraihQ4T0hSit3TPs17g20vmdgGygwPgLST/C7g0pIhwBC6tw3n
	 JiD4JW8s3sqsX/Tx0PF+ICsYzYBmfqm4O4dpE2foPKQ3hiRtWzAA8gXqDC1x0hDmodGU4
	 z97u+oRFxCA4v2e57C1Iavn0wUCoZyoiivbya8/GTbTFvNi+S0LoGy2Fp8zYU0/YMew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YAlM/8ug";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4594D606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 13:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4594D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAlM/8ug
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b589050416so2802064c88.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 05:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377114; x=1798981914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4dLoGLPpdMe3mE7WuKrf9OR0g2NBzwCrByNxxlpt1DA=;
        b=YAlM/8ugJOGkDo9cpyDBBRveDYSv/xUCxXjRzDAXVAR0SsWGKcZ/SmIMeoDYlnlTeY
         WcRO5qKPHuFoFRhjEgFEKo1Frr4hbqaW+33uPS8LtEODXbOXdhxzhusYyCv9HVsmTfzN
         fQnbKuJat/hGX3lFv3aUbBCPmEArWglpVrcrGc3RfHLymqF7AsHa8Q8I++ZRKQyhVN7A
         kEa1R5YW6vQgelb0v8pc26rr3gVLkwmMc8XFHDEkl73lVT8mBAY3TnolOKkANrnOvHTj
         iGuWXKfmseiTY+uz0LLftKuCkD+6mYRauxfHaGrEyEsEICebwBESnOnFoCaWdca1GXNb
         Qb0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377114; x=1798981914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4dLoGLPpdMe3mE7WuKrf9OR0g2NBzwCrByNxxlpt1DA=;
        b=FsrX8oPCsZdDiqZYaYurzmJBrkggDFxmYlJKnMR5eCG4DuPtdxBtaEgw1MPeO4ySiq
         pGqUk5qymwA4wqFakC4J4VyU2iGfKMZjYeulT70skuUmzjJ3Q1ckY4Ctgu0/YrTCfcri
         IjjPArMdCWzdZZIL5EisGPw2P9eyG5cPvIxCq9wDHOcv5nqYTlfqOd7nOyuCj+DCwb6g
         Ly7hNRV8hSZaA51eAzeUEEsX+8APpTd+6e0//yHMsgZOHa918dK5A7YxVL9op8VjkjEG
         ziuD0xEFsKSufnOtB0FSIQLtWniE8oaD+Uk1a581qcU6aBl+kR1upgN7zAYSiupY23ER
         HTQA==
X-Forwarded-Encrypted: i=1; AL+hErHyTEyewDj66vykEeCK1MGv8uXM524F6xu8McUUFVV2fQRTRSep8iqQp9iX+mkdqtiQcIIM34uUv5UuT0H4@vger.kernel.org
X-Gm-Message-State: AB4q+uGorspVJU/oGdeLLUnfg7TDvom7QF6Y8U7D9eXU1BPykl/LqAco
	hy/JwEuDeTr+oq9lpqzrGeS8rcZmMgTCCTMVvF/jywW8WrkkcQyqZds4
X-Gm-Gg: AZFdTZfad0HkwEhSWyX4ityJlprscicWheIW1ADgLq6cogtD0201CBwqpQx+CMxC5ka
	n/ICfsOXYf+DvRayqF77yGT/Prw7wEV+/DudG3RmfdcAjU5atPdCug1R/iuRXQZr62dugMcNx0n
	Kdv5vbOMVIin7O5h06q5w/SWdhbWYVQQpBR3SjkUiKzsFIje9PQCpVXBJv4t1gInkoViW5OLgJe
	CB1DjFVEy0w/59vwEFQz/2ON/EDHP2M+CSvy5JHlrvoMDmt8kVpEzX13hdPZRcK72UwXmLKrCbg
	VXIa96FwYGplPZOyyeYvXspk+rQBHBvBN31kawqf85mpmu+LIGDQoA+9T8q8VtmQGFGfnEOFmNe
	hXF+nOxQHVUFr6zyE4tm3Z3lBxlT2wp8FR2WDwaxipC2ZtyEEMf6WO86F2tDCKKcVivg7QBAmut
	24QGFLGx/4AJ5FtUjF4ftqgZYKdJ47BqC5a62i13RihXpHA0zKB8KX4R6KnvZ3Ny098Dra+xo4+
	8Jo+dFjqBJSAm35llIG7TSZ0qIiSFsRDtPwqT5mPT+9kHgDQy2ILgj29PaPYxNH2aGBptGdgYpR
	Y7IA0oEpfRhzrojr+UaZDEeV37f4aPe7Kycnst1T9ado7GohzJbVYYeexFzAAg+WWNzmAwiZG/E
	5xkzbj9lLFPJpgVshGp6+IsvC435q4jrTmc5Ss0jbEPX0nAXy7YzWzUB18Ye/TtCRJmJEErMH/z
	H3Pu6v9s29Lw==
X-Received: by 2002:a05:7300:6da4:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38b2783baf8mr22670265eec.6.1798377114192;
        Sun, 27 Dec 2026 05:11:54 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26402538eec.13.2026.12.27.05.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:11:53 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 2/3] media: iris: add mahua platform data and enable qcom,mahua-iris
Date: Sun, 27 Dec 2026 18:41:47 +0530
Message-ID: <20261227131147.320-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261224163612.294-1-theflyingrahul@gmail.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com> <20261216-mahua_iris_enable-v5-2-524f89fa4c91@oss.qualcomm.com> <20261224163612.294-1-theflyingrahul@gmail.com>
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

Hi Deepa,

Two more findings on the HP OmniBook 5 16 (Mahua, video-firmware.3.6 from
HP), both with local changes on top of qcom-next:

1. vcodec0 works from Linux if HFI_PROP_CORE_ID is 2 before
   HFI_CMD_START and 4 right after it, before any buffer is queued. The
   firmware checks the ID when the property arrives and again at START.
   H.264, HEVC, VP9 and AV1 then decode, with output identical to a
   software decoder. This only goes around the check, so a firmware fix
   would be better.

2. The encoder needs a larger ARP buffer. With HFI_BUFFER_ARP_ENC
   (204800) every encode fails with a session error when the second port
   starts. I tried sizes in between: up to 356352 bytes fail, 360448
   bytes work, for H.264 and HEVC up to 4K.

Does your board encode with 204800 bytes? If not, I can send the ARP
change as a patch on top of your series.

Thanks,
Rahul
