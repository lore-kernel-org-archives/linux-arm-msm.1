Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306075;
	b=z2ZCGulXp0Pb802gVlOcVLKpqqf+p1OGnTTBQlzr2Ye3gIKhngdj7WtzGnuV66t5ZxGF
	 XjeQShN2IclpB8HOsSazw4iQbRsANjT/9Fci4oeYuSh17Gif1RIU5Wn2bDpsLmnw8FSrC
	 SnjyJlXvr/qwuBk+3w4K/z7Gfk58r0sLqUDWRFfJi5r9ZlVa90bgQRgHAk3P3Urwy6gjX
	 0x/ALHOvV3uw87hlW42FGcer/dQ3HMor2ipCG01bydBFFiu2pTxvjcrMnww94Z8vmtaMm
	 t0IpZ/zwcFjGE8loZoB8+a4QfEr7SGs6jrrvEKOcSTfXGVq5Y2SN59bITVegfF9C/vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306075;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VDOI161nIaRdohctDJ1sgbH4wcSfghu4EInOe4diYpA=;
	b=o337HxG1G8B1yhzf4lJDhm7tjIqiBSyfaNShGlrttc8TFf+GLorl8pwQlNRvdT0yYqHV
	 Qy4N1xNxE7kzZfmK2lrBnMOUxV5haMLVBwtjZME+5/59mKCi2y1ylgrcNve2NZkujtWjU
	 kb/w3p40X5LISrPU9Px13OkACrjdIKU3yZ42z25P2zbmBWhZ63GwUDWVsFWoIXTNTlyvo
	 08rfSosWfqdIInARMIBXT+FHh8/Cb2GOjb4iywq1k1TqZdAZov9uJijHsMq3e8quN9hXk
	 H6Wk+4RfL/xdrLCcEJ8vYsNp+a9b0EpcRtXJ7ndYRrMLq9fGXSPUtjmr1MdGCA7PEHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VX3XEPKG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+quktXQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40884606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40884606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VX3XEPKG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+quktXQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmR6v2162087
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:54:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VDOI161nIaRdohctDJ1sgbH4wcSfghu4EInOe4diYpA=; b=VX3XEPKGywi+lCbc
	Gd8aw/JToB0c7tRWZ+cvd/tbG9oVN7y5AXg4mMowwn9CrCTdTh250Qnhirz3GB04
	ZlgXH7PE3wJl894Fi/JoE+UDK7XTxBAOQYSaOHhraAh85h31097TUL5CL+WYYhJF
	DqZAa1shj7sRdx5YlJSXjIK1KHvlvBYwXlCyoeLJY8OI8WFuBLnNA/2cQhGaV7Ul
	mEiuori4Nd5IlMiQx6xKBUQxad4cIOzXdRjbS9fOEoOHJDW0A3TV2pnpH+Z4A0Zl
	JLLtSZQiDMlllIqZjH/a6U0Q3NgdzA+csBKkxvj641e4B61RWBjslxaRRBTVfb7Z
	p0harw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durvmy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:54:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9496156f74fso188408085a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306073; x=1796910873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VDOI161nIaRdohctDJ1sgbH4wcSfghu4EInOe4diYpA=;
        b=Z+quktXQiyn2Obo19/NLWUcRs8CXjIh6O2usgX6puuCbBUghPFyssS6kLoQauzrbEn
         SsHjQaFXED7Jm+yeUqX73dPlap+HXUX5J7FCBEbqZ64ZZCRDWkbLMGl5o8GhiUhaNjyK
         amLjyPm7w5MlXnM9cS2FflwEgj28ykDHgmmA9Wp97melnOasoN2qiHoWdcJ+u/urNsXc
         zGLT+cZ/veuPG9GLh+blk/ep3Q+HndlPFWS2XwBGQCDkd3J40EaQhK9RsG+qnYxGj2Ei
         qutqqpda/U88W1q4UgwUZHP+DolfOQNd+ZTmhZfux8Yzp9AxAfqg+qHLK8d6fqEard8y
         F1yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306073; x=1796910873;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDOI161nIaRdohctDJ1sgbH4wcSfghu4EInOe4diYpA=;
        b=YBIGAa/G/6Er0gPAReT2sUElq2dZNGg0nJasL7GWXOQtBlEp4igKXWAXqXZiar432e
         Op5S0t8PXGyVyMkzga884ISp4Rn2BHbwC2zhvwLjSqd29XKFgYDAVarNHPGdVs/ThRyZ
         EGW5sH7zdnEcfoklzFM5jeei/D5ObiWElhrzic8T2VnFHf/tDDia5NEfC27QvNTRSh5S
         u694N75mMJL0AjRikAaCvmeonPFh2HIWAV/WrklcS447dtQSgTPdPyUI6xn4NUjbyll1
         0kOE9U3g6aOg/aNI34Gzem9OYulJOelCMNmBhC0umy/PPf1+N1Kq/tnddgAKzs6xY0WX
         1NNw==
X-Gm-Message-State: APuU4Z/YB9BPr5WiTSKvcHCXLxHaHN59QN0HtcpdWvmiI3b6lD9oCmgt
	hSTECgzRmnbS9d80DbYraKLBd4tKDbbh+D+hDzIoyfIbJlMNTKLJX0nIHc4J8uFt2IgluAFc0rx
	Fd/J/UXzGTvn5zilygZ/lPUI1q6TY8LkLm0V7aFsshAPAUja9131/2Bk4fibLBnps3gtOUVq+0+
	vc
X-Gm-Gg: AZFdTZfzscZd6BNeozhJmG3ht9iqsaBKOjSTq2u4PnhnXDMyi1sd170XWiPWX/8+ull
	EXA5lkC6nUOmp8KpTQn4q7ramkcnTcjcMivV211sAxaEiDkOatLwDDluUOt0IpVaibLPzmQkNhV
	D8pR5MQsgqWRl2wubr/sV0rU9OAGe6zLDxKsCesaFkJwEQqKQhII7ehOoWefxwx4108v/Lf+GeJ
	k6O6j87Fa9QUoo1qKj09ddjJvXB8EMQjodjh104Ri/2MattnqhN3uJ46pJLh4oESkhkA/wfhZMW
	yyYHOSoo/toka9p/qw5RZ+sPeNmWnsiHAGuyMkCZJGB6BgNhIKzr7IjivUUp5so//nVqO7NRMrz
	ODhDQziGpf1HNPiEoe0FR7hDNNlvTmzku5o9kGJmJce66VWsTQM+kfLcJXf1RDBuljBOYlg==
X-Received: by 2002:a05:620a:7118:b0:93f:740f:5a62 with SMTP id af79cd13be357-94a74816b00mr352628985a.6.1796306073441;
        Thu, 03 Dec 2026 05:54:33 -0800 (PST)
X-Received: by 2002:a05:620a:7118:b0:93f:740f:5a62 with SMTP id af79cd13be357-94a74816b00mr352623185a.6.1796306072759;
        Thu, 03 Dec 2026 05:54:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b01e242sm1417940766b.82.2026.12.03.05.54.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:54:32 -0800 (PST)
Message-ID: <f0cf878c-1b58-4a6e-a819-7a33aa8e9859@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:54:30 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: shikra: Add OPP-table for ICE SDHC node
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261113-shikra_ice_opp-v1-1-14c222a83d6a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-shikra_ice_opp-v1-1-14c222a83d6a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: GeT_08pZ_cSELpWz_FV039KhE620KqPP
X-Proofpoint-ORIG-GUID: GeT_08pZ_cSELpWz_FV039KhE620KqPP
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b11749a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=7d6TC2lB0yxs8zXa9TYA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX/DxBt47O2TzG
 C8m4uxV29WxsmWSvH3SFQUTWahzXwwPSF6NpSqj+Sf5oyDZ2bBiwbKCwIR+hEWMW97vsvtwniVw
 sgAZxEl0THTOAsbqNRfxn23UPvo4rEPPadWm3PeH9CrjfP13H5cJD4YMgaymLoTciI7DF3tzzTs
 S/VP3wHLry/xgwdQiTslZyhuK7um5s5hKlm/HkgBysXcNSFMVaBOqsUnbS6lAHumqawhbVB4bXI
 e1lO2R2ybRFbL4OPIVMMv0FzlmUM7q4kkkPrpBf0ZRtzVHY7JWtKYGY3mCXmv3KasbvwZoM5HB+
 UvHYjBjil5chEc9VWxrSWMyYI8BfAA3F3xd0vwLFC0zd/k6K5lfeP246PQKRa1c+rPn2LwmqtkF
 DOGsFU7FKWe3Ot7yhB7G3GByOadSQXq1uEuw2fNOmCZCQ9H//pNxulLYSGw8mjqzCOhlqmm96Al
 dGN3Bttk/0k9S3zUAag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX4TDafbi+BRjz
 8XlNCbpHym6sAdK0OTNKJLQ2aWCcKYDxReZlK2ylgXtuJnIOESA4s5oaelumm6yC8LupBR7XwA7
 bfo1UQSnZY3a5EOkMUXxwQpKaYtJBzw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/13/26 10:01 AM, Kuldeep Singh wrote:
> ICE run on default 19.2Mhz(minimum) on Shikra whereas MMC controller can
> run at higher frequency(example 384Mhz) too. With no clock scaling in
> ICE, it will continue to run at lower frequency and thus degrading
> overall MMC storage read/write performance.
> 
> Add opp-table for ice sdhc node to support higher frequencies and
> eventually enhancing the performance.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
