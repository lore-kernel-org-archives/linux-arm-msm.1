Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584727;
	b=p39XEw8ct6eBZI1QanT3FSu1cRvH0w3z3rLGgN4JCsp5U6rKMhbSwF7iLBGPUnORbieP
	 +6zifZnTTM/hzcDIyagGsXQ2sfwg4mvSOFhHJRx+uc+byiZXYe0Qf4G4td0fawqzd3vii
	 L3obys2GCtU1/LDfBhaPO0fAz1bjMR2S2wisoiilrEijvRcqsN6N1ZfscN+mCLR4uQGrY
	 rFCw1edp/S2KR4IjC8E39CN1yP4cNOyAGzuhl1vNTQadTU2CT2oV0qMN1G9Rij7uuclQW
	 RIS2WAonaNpurFklg5DH5HKeHX++BmUqq+hLkVu5Ho5PyK9Nbt7GI2I5BQAtJ2KsBRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AKqeSaYHlC42c2uyE6nC6XgnDXa5WWY2WGOhIpdIEEc=;
	b=ykcZJBhFWsqQJb5na6gsOJoHohve/J9w86GvEFm0wNnr5n+mnG0wee4SXzNkWvxLV7zG
	 qHOiR/jM8pATgtMHlaj30WFqoNrZoydx+LMtiRCuKdtoH19eE8Bwj6BHxhtAs8g51HnE+
	 uuFdvJRuCa+DBxuUFsEW/rA21JMTAn2OIkBEtrs7LdAodJXwuHEFE6AGtdrvuy5jiSjW4
	 okLTV6oEyM3pLPi9MVKHRpMrSdiCYy+NwXgAOHo+MRZQMxC5KgGHwdkdMDROGKgLYR5cO
	 g1zVFrXPXd8rIqaZ959tiLBxp8DARK7YEnevSPa/b1UnUWYm/6v5h10+KIC7Magoq2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OhG7kRu1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GON9g7ec;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D6F606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D6F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OhG7kRu1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GON9g7ec
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QTYB2638240
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:05:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AKqeSaYHlC42c2uyE6nC6XgnDXa5WWY2WGOhIpdIEEc=; b=OhG7kRu1w+rAY+zD
	bROpZCdXGmWARcZR2VurRyn6gRP8fJ3QQ7+PtrKbPLYZrLO9uKUNKWhzXHcatW2X
	6HMU5ontu2MX44JmHPKYL5MU+vxJ7mtvaQch8Q1DwfbBwNd/pqCG5TRijQIdVIjs
	MIAkeGFLMuHF5HAMZsPJtmyjBrctrmnN4BWtOmRziRysuPFg0DcFGUONq/A/1PE8
	p4cqYeV3CxwqGEMXnUix7ARU7q0tI367RwEHSIlQhP3xKat6DZ+sNtJJMgRGAL+W
	oublM1XI2csBvhU6nV2O4ampj6+FCZJnB11h0REL7XAdlQtTnMGQPuOXUTTefS7g
	RhVvjg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882tc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:05:26 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94f7c41163fso18460685a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:05:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797584725; x=1798189525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKqeSaYHlC42c2uyE6nC6XgnDXa5WWY2WGOhIpdIEEc=;
        b=GON9g7ecwsVUJ1N7hZGfrdVRp4G4P+LP3PiYKoQcwIdAUVPneG+XpjIuOGadJ82KTL
         xVwx/ThLIG+bfRXQLwtTdUm7YjhhsJk9wM1jnzlTz/BiJdXxRQBjd4Z8OuBWGhMuzQBc
         CMqZd/md7T9rYZBjLgdmTDPl8Yw6xR/jmYJtCAuvixC66RpzSY4M1dNZdkAqI5e9/hIW
         SYvCEIe5wR0btOPH5Juj3uJf7c0JvpMcLQ3KDqiv7s8klPUc/CbpVRQR4+EYGM2jFthA
         VQ7/jFvdx/J8H2pKvPBzGcO8gFd5LCTrugdWJwAdgRnpmGQMftlYYePY5cxKeCnNGHXB
         lH6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584725; x=1798189525;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AKqeSaYHlC42c2uyE6nC6XgnDXa5WWY2WGOhIpdIEEc=;
        b=XZ6OrqpymOdyvP4qFtFSHKOzogFkQG98y7KQlfFZGImUnJIVvzGrN4qd/KU5a0yD2u
         5sP/Rz2H27GcXxeJv8wELENFK1TbkOg47q8rzuCuEZwpQufUS+XDmeLj+7NXup/KG9QR
         Ai89gFKKLKHQSQ13UT87bkPgNnaeYRJ40fMEEg4Mvkii0a+usRH2Np/uBM6SFq2s4LiR
         JS6LN5BnYXmw1TePokH7Lkbfvl7N9HFii2m1QIwczItnnJxzvaIDll3E9WxVhbpyy8iM
         GwjJxe99kEfUfpD+9xMADecWe5pNIwM8BceKEVgBp1cg/HHCTSIc0BfMlJTrVLY91LdK
         SsUQ==
X-Gm-Message-State: AB4q+uHdxKFQZG/BkwST483sh/CP5DF5B5JWDTOjiT3U+s4xMLz8w4UK
	loZ9qYKCatZooPqBExoBMJ4UWGigNIcxEl+U9TRJ7oFouI2joJIj7xdYOrQgxRHlG3MoRU1UM6t
	lo+Mt9GkkvB+6udQ8tYv3rr6Fq7LkiVlpiZyZzzw4hvyoTf9eb2OGOS4dlG2e2s5sREFN
X-Gm-Gg: AZFdTZcz/TFN7AN7sD03pCmJBV/Yq2UXMvYcZ4hD2qA20kRuHTIArVpDCGqr/zyCiET
	FdBMxlzKJyqZRCZUVW0grUeu/lSUPXRsTsfIwP5Ler7UiGRprVqNGdjh4RGWgZkbTkICV9C6IFd
	p3Boti1kdIK5sNUivTt8TLOgYva2mEi+f/5k6vBCIuSuUodJ9irxO3NjX9UggCk8AepHSN5MMwk
	VM983hVxZVYW8CW+RnjcucYKU9rzsaKe2GOLKsJC2vxNAkinODDUUnnbfzB3kz6mj1wj4NeBAys
	FlsgGDQ1b3ZlpYvrOm6hOcIVwADj3Or+9iUROcoH0dqn6Kc9v7y2Syd3iT1mHAMOZY4IYJgPCGB
	GiLEZtU20tGp+UBYS59u6gW2xruZGdh2BqWsm6HDwMUEoy7gLYXCc1+7p1DxqyaEZEJLMrKsFL9
	XmU8FsZw==
X-Received: by 2002:a05:620a:a811:b0:94e:49e3:9e0d with SMTP id af79cd13be357-94f13655570mr930547185a.5.1797584725435;
        Fri, 18 Dec 2026 01:05:25 -0800 (PST)
X-Received: by 2002:a05:620a:a811:b0:94e:49e3:9e0d with SMTP id af79cd13be357-94f13655570mr930541785a.5.1797584724891;
        Fri, 18 Dec 2026 01:05:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2512275a12.23.2026.12.18.01.05.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:05:23 -0800 (PST)
Message-ID: <64f92e6e-7ae7-4b86-a861-2cdb501d93d0@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:05:20 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iio: adc: qcom-pm8xxx-xoadc: use
 devm_regulator_get_enable()
To: Paul Louvel <paul.louvel@bootlin.com>,
        Jonathan Cameron
 <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-iio@vger.kernel.org,
        Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261218-iio-qcom-pm8xxx-xoadc-regulator-v1-1-d8f4822662db@bootlin.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-iio-qcom-pm8xxx-xoadc-regulator-v1-1-d8f4822662db@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: jOEWReav_9ys-SYn4YpaZExcEn7yyCUD
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24f756 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=qYEeAvJ-i0mowTDxDswA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfXzhAvVqgyI1Ni
 q6jHN8G/JdXWluW2+eupYqR80x2+mS8vzUe9JCt1YKq4a9aiqhGNAos84rpjZu63tDwQltObfP9
 FLn+0KujgRrZ76ScbhQlGk1v4eVvTE80WYlPCTqn+2s9wFwhZXzhHw2MEZfXuJgzWTv8b620UBo
 1ZsrO/jYfpYIxRGV9CxdbteMRIfFe7NYDORim/8mlvIx4PG82F/PvjbOTYtg2PWl6YK5OBSnVJI
 jEt+beXqybhMDWGTelrzvCVwKb9AL2bIvwTz5+vsSll5iRjDE9o6/eVsqNvR+UOFfYFsvUo103C
 2sAgPAnJTktKuFq0dYoX4RLenCNW8AiZavyOXTts8uod3PcUb1fUiHn7g3C577HVez41XPC1CXS
 R+KsF/kISpqHFkqCHH3TMtVufZktO4vArIwZ1g5RhhRqRn4fxECRxYPKmaDELXULgeAtFZodGeY
 Bz52iq1gE4iAYZ8yxuQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX9t4/nI3KLSG7
 mmWpwH599f29EKCmOgLw5tdXeng4RbI6kS9TBE1oTiCn9qacrr+Tc/cQ6F9xAnwytGTpCBzHLgd
 eoku4u9/r23FLbRINJhhr9SiWzXtIKc=
X-Proofpoint-GUID: jOEWReav_9ys-SYn4YpaZExcEn7yyCUD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180035

On 12/18/26 10:02 AM, Paul Louvel wrote:
> The XOADC reference regulator stays enabled for the device lifetime and
> the driver never uses its handle after probe. Use the devm helper to get
> and enable the supply, which also removes the manual disable from the
> probe error path and remove callback.
> 
> Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
> ---

Thanks!

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
