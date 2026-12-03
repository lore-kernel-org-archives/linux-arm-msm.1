Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304873;
	b=yNY3y4jG9Z4LwwrjHxzj4dwbbqv5lXlyXL1fJNtbThj+aA0ftYO8JIKvHGRXynWKxPiR
	 AxZC2E9NZaaVOn78C8u02tXvf2Z8WLC+a0vcicRIQSqA12RGJpaVSlhwFDzOL8ypprvQ5
	 Wfn/1Ak9YXME6DgQKy71fd9IhkBBXdNKDcMa6WNJY5yed/qxpNMfwY/y8F+iGKAD8u+Km
	 9yMwRDaevpYpu10gDyd2i+Sd+Na9zPXq0fMYpzek1EJoPbTajm5Y7LHBN7RTiK/HvVbws
	 6twD3UAjjHOqlK5643ROL4nCfPI9IDlDbBImQcYrDl3BkWxVrE5PjsezhjIEsgKlz2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304873;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=;
	b=TgWmfJdCAKln4yTbuwYS/2Xuddz9Z9cvrwn5hoMgJVs7cMewUDk7FFRyM1ImOmDwF5NM
	 1IrmqeaJ40PELOwpiq84niiVDS3/vYtH3BM4kj1ljOWNZqGNJuk/p1sPs2MPUQJbzpBjB
	 gHKcBMh3ZjUXKPJerBT4E+l1pNeEyqoDjykeYGFui29i0wGrzqgw+x/AXb+X1Q2sBWqnq
	 nAPuYlTBA8GE22vLIjKbtU82GbvB/MgXbSFrhUcQGGjplKcZLs2MOxlDeWc4t5zsNb70q
	 SvAVUUF1skJ3clQNUe2g3og+u4uf2EsXbAPFctm6oqpkrxw2KNq9DvrINOFGnhb61zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AH9SeKq/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TgrtGl2y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36BC9606A330
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36BC9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AH9SeKq/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TgrtGl2y
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGYCe757246
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:34:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=; b=AH9SeKq/e+QI/B09
	FP1Uae0ED5OYegxIIlp4Zxyqe4JBEWcSpKx1oe1Q25ZB/jfORKZupzPqTWWogjz6
	eD/GBW5xl2I9oRAcOAorTOBLLyek1fFCSaDKsEUqHUua8Jhc2tNuGbpMZ7sedz6B
	IFKul/O77/36WBMLoaS8D3RLkiCRSXWYn+X6MZQPimruvvLe1uEyBp32aX99PrPW
	9WDXWgPpTPN4i9tEux3aPE5c/pEx4WoKdQDvWkJRnvEr50eC8ZIdiM2r2SzjTII5
	2fTsn0F652aq0bHjgx7H655oFjTRG+2s+nE7YMbT1s39+lLW77Vpcl/KkM4ijjX5
	zV0b4w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhvdg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:34:31 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536540909e5so32338411cf.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304870; x=1796909670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=;
        b=TgrtGl2yAj6OfKqp/aMwyZJ4ToV3VKtRkmKpt6T8i56UOeYB70JcjdK6Kta2d4SQUI
         9u2i9mW0E6HZnip1d2raq9C6MkEnCbQkKSlhFkhHO+JEF0AjqAkqLDlL4qoV6lDKn82k
         abf74VHGlCCPFkLFCoQWdzywyyeSsXMcM8BNc1Hc8Sr4sfySz7UWuW6CNoAZmXXFM50E
         MDsUCTshfq3OE+VLvU3sa5+ujbfsDUYgWgw6zS1qEIl8p1ED0myH+MIVTtj+4BOlJfvT
         LjVIBYdezh6xGsGchBwMHDu+RgmIFKGJ/lgelE2Cav7iTJ7xneSJS/XwLmucH2JBH6Tf
         ENpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304870; x=1796909670;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=;
        b=n2/zheUJ+EvwGGxIVSLPqE67knYcqmOIjpQ0LhLlY8J4YmrC2k+sq2Yi+jnVNdMmxb
         T9kBs5qmJelQZCWheXsuKYNTHBRC3/cozO9F5Y2+dkF4jfEIDWOuuOc8O1LehhtmxFOh
         MOmMq0+UoR2/AtwzjEUOKxVoJUu6yOpaMb06/kQ0MRmZSFC+c+dxLHy0zPXqa7UE9uNo
         FdH0MMRajqdSJGiL404pxQV4h0wTLrhBkiMvX90qmx/jijSWRVhMeN51fzv3uMVi0tsi
         lDew7KVeZLbXbNtrub8hZkazJI3tyacoJZ3X58/ppicUN1hyVHs6J8D6OSsz4Yjpd5Zz
         t6Ng==
X-Forwarded-Encrypted: i=1; AL+hErHKtu0yBTwpYcqh2BFPJcqG+0QrKhcPfK6y8ZNp53pfP83xInu9ByAxVWWs03XpDi1GylrT2ZDTr/6YNtBF@vger.kernel.org
X-Gm-Message-State: APuU4Z9HHfVvdBVucJkfOvIuvalBYNdqBuUhmw5fD4mTAEzrtM5VQbKu
	2SSJ0HzpWd+jpfn1a4tYb8Zl3vJ0K5PoI6vP5Rf7SK7rUyiN1d6oleiQ+GZexbxpEx/E9DLn/c7
	ZSPkgat+7r+mixiIzpv7kO2i5RkkA/65na81AC/dboAWG3uaDLITCMiLg0Dh6+CZjzXQI
X-Gm-Gg: AZFdTZcXAP/UMR3nncFljEnAPepPsJGBXj4fPD5x6j8//Hg4tAKeineFsZP9OiQEAFN
	+TxYAQ+gYHqfTLZ0BKtlvAbOMwztEK68cZ5nJOh2oHxh3OMU2ME7zVrlt+AxTeW4h2hth+dItLh
	oX0qjRQgNUOfsBrjmHucWU4JFXPckFV9GfAQKKspSYbibKHPUT1SJJAe/pRt86lzgP7U3D4PoXs
	LNt3A8hx41LndrSBGgkesvzCLqh0vSoPLkLwXauAwpyZ1e13FQtd/FSCyYBbfNjCtQioR9jRp4H
	z0xUfxDsALigKk4+AMPqo7glQCbvphcxBuPPJq2itPGLW38NWZBmyWCH3iG8QNaVfQtVkFy6ThT
	VgxQnMIeavO8KVG5gieXViEDs4Hc3EqduxdhG4m7YDcgNZs22YaT2gXne+lZWxnGVKoWwig==
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr347706485a.5.1796304870387;
        Thu, 03 Dec 2026 05:34:30 -0800 (PST)
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr347700785a.5.1796304869929;
        Thu, 03 Dec 2026 05:34:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb34386705sm9701548a12.35.2026.12.03.05.34.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:34:29 -0800 (PST)
Message-ID: <8257f590-3e5e-4d74-8f4d-32e4895e4702@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:34:26 +0100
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
Subject: Re: [PATCH 2/4] arm64: dts: qcom: sdm632-fairphone-fp3: Wire up
 PMI632 LCDB
To: Luca Weiss <luca.weiss@fairphone.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261113-lcdb-enablement-v1-0-1dc40b49ed82@fairphone.com>
 <20261113-lcdb-enablement-v1-2-1dc40b49ed82@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-lcdb-enablement-v1-2-1dc40b49ed82@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX7ygOPJOqgiZx
 hkiAmkmbnOoeUNviNgO7SaetG37abjFqKLepC3D2iKpHPepxsMYLPPM8CNsnpMEBXUZr1XxwJKs
 W7pq5h88oG5/GEIshhGK8vL0FVEBKZhhj0Il69ynGDmUkQV6hIPuVZ2S9fJa5ZFeKMvCrq8Qg4B
 pepDSCvvOK5ooBgr3zwo0khrbTcTBP2RxYteXGLaNK/THY7x9ZwYXX5lFsFvxTDLakRmgzHf2GO
 9roTVvUS1BPDko8nL9C5s78xTPnYD5GhENWPmAPomJuqyHPm5+dzVTTZU5XZScl/KNkdsBFJHWd
 1TvYsPQfs04pc8A1jxetmau4jZMk6TN6K5pDRq9MwvCWzIWKHgRuLHIho3oxw3ZSzXkSIUCpGFg
 uBsP51KcgJEl/mYZSZfjChn2hSheQmc/CIg0Ni1mNArpfs86MXlblmzsC4M12pc3iFcZ9h4FM2D
 jEYIS2V4Y6orP1EnA9g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXx4urYeDu85zl
 LVht9NIKMjCl7robH6lNsJhP+ux6JiMo7inIpLR5JxGarCPt794kkrYTq/U+SY2qcVuXImVBtdF
 P4+MlNLHXmxOHfQEP0C39nKyzyeP0+g=
X-Proofpoint-GUID: LLkbN6viFAM5r6HlHNBSDpicjUJzxOOJ
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b116fe7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=G98G56w7gPAcIS-rPTIA:9 a=QEXdDO2ut3YA:10
 a=AYr37p2UDEkA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: LLkbN6viFAM5r6HlHNBSDpicjUJzxOOJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 11/13/26 9:16 AM, Luca Weiss wrote:
> Since Linux has gained LCDB support now, wire up the LCDB regulators so
> we can turn them off and on as desired.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
