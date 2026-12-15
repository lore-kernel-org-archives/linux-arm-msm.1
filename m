Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345744;
	b=yIBGBLdAJd3uzlN8RnuUABLZeydTKAjQz6/sj5lLa7aPRIoXkRHyJPGLgpYxbL59zKCT
	 7+PYjp3VEHjuuZPdYCodj7J2wtldMdOeewZNPAnMJpgFMJu1NECPrXKoG9TkXlGAJlOyV
	 jz/m+F2QvTFLhz/rpzrnKjnDOXSZWyPF7l22Z+bq7Ktrsf9snJH/1gCt32ZJKYkQLkSRi
	 fcXdPG47kTTU5kuALIJt90YciN9H7KcOg465New6AAj+jh2uHr5nrNKq6i1zcOs8326Vn
	 JLR6BJZfEfeNWpX4/kfNL/FlQZV17q8JwiUKXsPCuOghl+bDjiX7Yv4TMvaJtdY1YwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=;
	b=yfAl8W/AhEoICJ/UOEa624y+6DKakHMQMyA/6wCFGGVAHdC7pXedl4Q8rS/noQ6fEf63
	 aJAqOx3K5SaABTjX2JIEe0O/yAgB+JCRpDu9NcYT9xLO+GRul1/sf8szb/2F2rzP1piue
	 ZglrFPBgCukSfUgZbP/gDS1LLtTo4Mb0Wdc9mnotLDQBMX95D/KgTzHlrnW6yeMY+ag89
	 hbwQQQu1xQHxcy5OUEmTYOG8hUw9fo02zHrQmFLgGDRO4eIGb82SAkC/6lDScb9i8LbCN
	 TGu16JQmefURTHL6lMm+xs27i6yTcmGu+bsP041Jx0lzyecVSOmxIv61I+4sI2Y9eIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7+H6g2Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jtlYPrUF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159C0606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 159C0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7+H6g2Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jtlYPrUF
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1W8I866883
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:42:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=; b=B7+H6g2YHiMfwNSn
	JK8j4T++Ms8UtKUq/WyVGdslGejB+P1rCXEF5NSd9xbKPZtgZmSmxpPGEUYH51yG
	H3GeEKwA2HJL+JCLrJY59zmsCmRp3k4DVKraNmUC7WhCglP6f26VEjchw6kruBvJ
	E52yhp4QYtvM3tlMZocDhdxUowT/dJ8U0cm24DvAsnZo1fOqiE5eIFQStgeS4UwZ
	0rcNX229IMf50mdGNxdOTYbN9gLo/9Kf8UpYcP67j0Pe+sQ9IQ3EPOGYx6K6paeA
	pPmf+fsKFcgAzLxg6NUd+R+kZ8Bm6Wulru/F0Vx3DTZgoQFvTYCPm8z4Dp+p+pm7
	lPuHAQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0abrn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:42:23 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a137c61bccso151342241.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345742; x=1797950542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=;
        b=jtlYPrUFKR0h6WFktcgMkGc/sW/xl0WlQLmGz7dVNLx2ihqXDtgxNnG8LEaq+8TFqH
         y8YZjEXCoTjzeyNggDMougukT51438h0Jb5qIyh3bzpOKaAqyfwIE5osR9ZOs7LX9Orh
         S5PV7S+A40gIC2k3aAppB2VIGZCN12rOy+LChz6RWNUuG2VMlVnjkn28iQAOCGZzt734
         7SRMygHBBtp4n/wpKCA5NA9F3Dg4yFEZiuk1Ch39R6YX9j9e3VMuo8GvI77rv+pWPUAk
         JJDhgDtpJLJwO4QZJHpCH8ueAJ2bgAfcidGalR6xyACdKbkty8w0MNtG7LraIGUkUDZz
         Wtrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345742; x=1797950542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=;
        b=QrFEHlifjM6SlLs3UHpeukqGh6JwJJjEcl2yU+TBUGvITlqG3gHmHksRzUOC+9ZtTL
         0LBJ+SAd67ZoNDqV8PMMYIUUzyoOTKSZRHahyZAnfcu9FmYxbvaZFKd73tYMr96VguYf
         sr9Zl7gXMcFK0kqoKof7v/mXJ/PqwgCU00H52Ir3FAe557nh6mx2El/guneAYUPEtYIm
         rfhnfnC3TNhWnPzA/NNIVkh8vmeYAesh+7hfdndPT6E8bTDcAlBhYP1GZogEcejaUVCn
         he/h2aoJjk5ZaI9vKaymP2NtV9o6Ay0oCfREefu6Sazumj53X4ZSdgbG4PfzMwaHmnat
         1+9Q==
X-Gm-Message-State: AB4q+uHpUu9FiZI5eNx/b1n1VBCmovNvQEFYEY92ItTs+5PvpVQCmIZ1
	P22+6vkki++3wFQSrGVn/z4PH8LIcWilpU4BIJJ99FqTISwtpUkASVWQKjOWKBpD4RtglbV6IxG
	hNDaX6XTOZdzo3uxqbBbK4iBGdQUH+aO+uKydhmv4oDGkeiyms1QUYPIq7XJcwZOCQoxX
X-Gm-Gg: AZFdTZd3gwuB8ZkKPMQAs6//NBXD0IZ79ud1hRc1phrFt9TeGuUBt6+1nVb14lzcobp
	27t7CtXbsVFuIISNDmRybwdSaB1UxI7wuLJSknnTp9AB+fLFpqX6LxIF/0WTJLY2RdpCyEBSokQ
	+N9+cv5a2ZGP+/+OU4Lx0oaKptlIzl45/+nB8ou1UnXWgTYVffnEFROjwILMEyaDSFrf4ffHLdP
	7SovISk/4IqfjkqX2KoZ+IbvY7EIsVQAzaf/RT3epe3LfPz34ExFMGuFfZWcdxldEvWtCzyQwyn
	mEAF3LHfGIuVwGI5elHTgVLKQRN/aKQAXsELoja5wjfWmLSsnz7Asce05zVZH6IyWklF56vYuLW
	NPc5We1kJ0muJ7B+H8xTk/JWJMo3BSTXOxx1g3pvhng0KJIQgEoZgR7+xWmG1GcoQ6/4RiUtpLQ
	K9eacsGI27+dTFdGImE2kW1K58hu7SogHdJxk=
X-Received: by 2002:a05:6102:390a:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7db8e1889f3mr4462499137.10.1797345742162;
        Tue, 15 Dec 2026 06:42:22 -0800 (PST)
X-Received: by 2002:a05:6102:390a:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7db8e1889f3mr4462484137.10.1797345741674;
        Tue, 15 Dec 2026 06:42:21 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f59f5sm3897593f8f.29.2026.12.15.06.42.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:42:21 -0800 (PST)
Message-ID: <152f0fb3-817a-4498-aff2-3a5594117d9e@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:42:20 +0100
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
Subject: Re: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX9gQK6MuC+fwv
 o8grxUJoftE9DHVXJy1GFrdMZjR7OE0wd0RTkao6hYN4GquiXmAYusqJo2qBoPm26l33GWle0RE
 TgB/a7DTRzIJ7CdaP0hVofQu5JzwHlBOhl3IxIUHj4xvtYDZ8X2QWOKgBHeBV8P+VnR/Fq/YSNa
 QZOhRjr8BArhuE9fJITj86a0kGuDfiEaYWOBn6Ii3vUQ8qPVbLx20I/EnZ9cPhwRsXLVmy2XZ5P
 kBBJPHWahkDSX5IZoeqnbblf0mEKG3P4+c0op79fIirbqHZ6ctHo30YdwN5PTCs6B2Wg3RmTYk9
 zl98XJV5lQydfDbD0vbkIR+fsQnvcMpzhnm4RT3mJrUGAYU6d7R0tmKQtjrIa74Mb/zq7aWJ/OJ
 uQKy/+GptlHGN1nXv8hF0e2zPFolTzTmhRGZVQF78SYHWkCifJcVDAMBhzyBathNc2jtg+RUKrE
 sezQwQvvFNZcsOtISIw==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2151cf cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=PRzqslDV_4ahnDttGUIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX+aQSoAiuN2YN
 QiO3aVZPzt3EX5aA9ukjTzA/FFmFJWqvgzLbMLPmBIJZz4OR7zjb6Cio/CkLU+j1ufCaiMClRcW
 cw4nXd1trsHMRIeZSC9PdkOELaWZy+A=
X-Proofpoint-ORIG-GUID: 7UCPXRp_ZXMRK2Leoaf2uvm1MjYcUZVK
X-Proofpoint-GUID: 7UCPXRp_ZXMRK2Leoaf2uvm1MjYcUZVK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150058



Le 11/12/2026 à 15:18, Manaf Meethalavalappu Pallikunhi a écrit :
> This patch series introduces support for Qualcomm's SPEL (SoC Power
> and Electrical Limits) hardware, which provides power monitoring and
> limiting capabilities for various power domains in Qualcomm SoCs.
> 
> The SPEL hardware enables:
> - Real-time energy consumption monitoring across multiple power domains
> - Hardware-enforced power limits with configurable time windows
> - Support for up to 4 power limits (PL1-PL4) per domain
> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
> 
> The driver integrates with the Linux powercap framework, exposing SPEL
> capabilities through standard sysfs interfaces. This allows userspace
> applications and thermal management daemons to monitor energy consumption
> and configure power limits for optimal power/performance balance.
> 
> This series is based on top of the powercap hierarchy patchset [1], which
> is already part of linux-next.
> 
> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> ---
Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
