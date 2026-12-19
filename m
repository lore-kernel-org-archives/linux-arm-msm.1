Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679069;
	b=y35jmow98qqKfCH6y1PDymvoHWZJd4n2O8y45fpelndFWqmSaRF0LkTOnsNus9B9Gxnk
	 rt3hu8Oa+5cYhdJC9EbFRSC3sUskzW97JzJiAICFfhaIPxpbMdeF8YQTGjgbChBOkOxCH
	 Xpq5oaQOGVkyaWe7ZkDNLYtUcydNBBaASPfn5EQPV+JbcKcb6gZc6jPCXvQbtaUvSm3qr
	 Cro4L7dUs/IaTqHvcbMoRZ3g72dKiiyXFtVh5oP7InGHCwEKT8Cy3bb9GRMFFgQ10CmJm
	 wY2T5YVKNUqNWNKInEvGxcY9npaJmKms3/l69GWV2LYjjOBS0OeiK+/TlCh5d7wbunA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
	b=tbs47IYDo4EB5Tw1D92q6dkrwFsxCjTa+tvUXkrWeC+KZhEZhEzf0U4Bku4y2iN51e9F
	 5QZ0nEsfX5afYCDrE1jy5hs5c7/zBhclVAZ/7Trt4XDf67xJeIHEHB2oP1SIMKvhNBJ+T
	 CU7KeQ+3wPbzdBt8wLkyWoopqXtv7h/bq5MWmDfFM1yrWVgSMvs5eCxzG9NP2YyPpmN3G
	 g5LDXuOxzYMESTg70Gc9S8F8QFdBfA6lqdoYRq29PTbbqLjhFkS6e7aS//HTunUaWwgNz
	 LNABJoOSDNscHTWr16o2Nh1hJxP4IozD3HUnQ3b2fmzE3HzDU+mIQLeZYB8ihr7Cy7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohcA7jIn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlV+jpB0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF00606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF00606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohcA7jIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlV+jpB0
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uXi9805972
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:17:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=; b=ohcA7jIngBc72mAx
	qmG0Y9GpZrPy5hOKkuO7J2Vxz+Ek9h7xSaaDjSe5zk8pd33csT/4WgFyfSJT5npl
	6Cze6fHB55j1fDI4hS1foTQacyED/rR/bU/lk0qn0g4zeQkR8bfav2E+NP4U2G8r
	BF486a4Xc7gzDBlEOJUu8NLZpNef0zUHQqSovOsa2bgkinbrc/mF/0tnFmaBVYkJ
	c3rvmavugUBcBtqsmg0soHtgdai9emAEqiujX15z6lEY5w7ozcZYRTXBeyyj1rv9
	T9ksIuVochMaDiFZJ141xhdJsTDqkdiAr00xW5ucoc5+nCXJguQ9aoepWxLdLheh
	yPIGtQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6gxt0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:17:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e8dbc494bso70590285a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679067; x=1798283867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
        b=PlV+jpB08DSIxbAc4yq+4WA1m6ft8Cf86jHO7/IBazBoO/biTslnw9QThfmmAxceTn
         UfscnY8wSjtd2O9bQg5AfhIEzakHQgzcIQJxCHe/5OE4dAZe/QrUGU9qkIIxpWiSN0JI
         MDMXFqRJ3bjKNqEaKlU6M0ftcgeIwazRR8/+qu0iJSTEe68GyLS5tamHOpYP6qjYOtcu
         FCeLloA36t27OGfQuafZ8lTs1mfYW8ZQV1gWqQ54vDnv+eihiOKe6HAHqaKKs5OdL0ON
         dsJUADOWfGU4EogLwPIiPs0RLcl/nnt46NErDSHYOjGZRne0LLY/ngWZRweZ5b+6Vyjl
         qEpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679067; x=1798283867;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
        b=C/2C8uDPNK7R9eYuTb3ajvWMEZQOagqrho5cjATeZcK5GC/IzfOUl6dwffzsoQvSaM
         uuwc8Ob7Q4QqtV6u3ULXTZW7fm+uXoAHLXJYAfbaEOa0HwEPXUwQ82w0w8TH4RdqdZQx
         jEiYuoZiLpuEP4GRZ2mpDDcFipkQMhS8mfsvamOGpSnlgi/5tIMyGBwVZabtfvAit9Cp
         RJmGDFLjZoCAIxQUKVVSvr7aUoEdanSjpeQMwym85s8RIQAxlvxaVx7Nz0LD7z1f11rM
         eNFXi1ijcLmzvCRGnazIBshgoNpoWnAXtheE/a+Aj8V3g4ZbAC4Xp/B5U4xJqEkJtaev
         L82A==
X-Gm-Message-State: AB4q+uEeTw7BQ7jhNYvTjCjgTJUWQKAHGNpsApeBH1RhtL037fYcFnGb
	FFZolm0FzynTRFQftJA5ofAuWUZOHM5G3CtvewPjjyYI/v4fwLgQBl7UOYa853we2xsYcZnzyX6
	ddPv0KJORKymgZWERceKASG8JpyYedzoDIZSVgWnWHckhv8WOqQFo4bK1pqnTwhtjQzM4
X-Gm-Gg: AZFdTZeZyyZeUtyqBTDsbiHn2/9zPkldx2AiDtw7f9IU3r/wSVACdf9NYK/qxFHEtdb
	jirNMcR6GM5wzw4j/9ZM6S5WNcY2wE9oJgzxKSipL+WxK4+XxJrwHvvhFQQ/0eFrvEaVSBk9vWW
	TUv7H6Loe0JxPxHlwnRst7eK1j5tZdPNWLUHXrnZAcrN9Km+MzyHJtq4ezARl/N5D0jK0ByT1Zl
	gJu2y27zk7e4V7er3pJQ9pBmQqB4mFnKVG3XCYhXWbCz7BOiR5hj9hACgrof+n8me5YyBQMFVce
	WXgceVA/rz6KkN+dxcj+wtjli40Kb2zRChfh2jL2WGqmafGc2AzJ/N9L6D0o+Whym5ZdCQ29ySv
	SVUt5pD8HZOa8MRrc2m8dZX/qFPXQ9DDxvyoX7sXuNe8XVm8MwdOe+tzOPbq8oPtFMGyijQgjXg
	9HwCzL4g==
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr222035685a.6.1797679066992;
        Sat, 19 Dec 2026 03:17:46 -0800 (PST)
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr222029685a.6.1797679066406;
        Sat, 19 Dec 2026 03:17:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm34087666b.5.2026.12.19.03.17.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:17:45 -0800 (PST)
Message-ID: <a53f0283-526b-4add-9309-b6a86f236a9d@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:17:40 +0100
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
Subject: Re: [PATCH v16 01/70] drm/msm/a5xx: power the GPU down again when its
 resume fails
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXzUD90Q6W1Yer
 bDakv7T1OuFqH9kEcu1mz2hVhdaoXHA2r5dfVm7drX0RbrMhsKE99IQY/VRZ3DqeIrS0W/T6dY0
 CHOvX+TwbUSeFg+j5cm3IZ5OmdFZdxgu9nv6jW9PchNgT7NnaypCIarIb5lF8Sr0/QulOaOUUdG
 5NlWoYS93W3GMohPzXwHnqRpWzOSxkJF2IawWVXuSlHVRMnX9ziojB5rzRMcf/+YwIY1+qO2dB6
 2XB4EPwfCCDdUQGeSYOTG15Ty5iIdwaC8On8ae4puqUZQ33W2b/1+bolR3jF0QhLY8Sa+KM2Jjg
 IByDIVl4egLUoJfDz8d2uCGFutUcspmLJ00Zpqsv8qrZPo1NgCwutLsO2cMvMKjs18pnGIvEcpo
 8nN6tYms1dEqc721r/aEZG8agbo5XG9X0AD3CLA42sIRJMCPWO8vj/+/J10Nw+FDA6puR8TdmDw
 KvwBNK5FW2ua7HG7TNw==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b2667db cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=dWMOtqYE5K2LGFHnKUcA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: tTLRi84s2dgRTFbhWOZy6EtadR2uTa7K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX3ncBj4mBMcPj
 zDC6DfxFJx1GEOCA1EJoc1wvzJk9VE3E6eif2tR9i3VgAp5Wxypo8i74YLhPeXw32oGGqKa/R8e
 kB/PzeO66wCLaSnYq5NLV3820N9snuk=
X-Proofpoint-ORIG-GUID: tTLRi84s2dgRTFbhWOZy6EtadR2uTa7K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> When the RBCCU or SP power domain does not come up, a5xx_pm_resume()
> returns an error with the core clocks and regulators still on. The
> runtime PM core then considers the GPU suspended and never calls the
> suspend callback, so they stay on for good.
> 
> Undo msm_gpu_pm_resume() on these errors.
> 
> Fixes: 2401a0084614 ("drm/msm: gpu: Add support for the GPMU")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko suggests we need to fix this harder

Konrad
