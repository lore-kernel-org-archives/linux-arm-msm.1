Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848777;
	b=m2fi2sOAZJKrRjQukPfmh9UEBzgPII5V4Ha6MHrXa2gFiK6Saa8bFMSRIeMgN4+YS1n/
	 EcNOepCVST2x+aTRvbn64oqgIDUsoJRoWViw84gRMCUwySbOZvNoCjuX0ekfGLoJaSVR2
	 kYE1UVTHDdOSLONiiWEOy9Eh7D6IgKh4QCZpx6gVKDWXnGrwoMs+sBhui+a1n/UYSQElg
	 Td/tMXcT905DzgNUb1N2ZqW2ECjLJnBJGcjbi3L1nPrqbZaCN4nJ69vZhdy9fVTQPiYX+
	 Y96B/nOAp7SQwdo28n1Hgl0djG8znK11kL0P2CRjh+KoR5sLyeQQi7EbDDvjdwcgfTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/B4GnwWZ6TNOo5GuGFTlCXWqZpUEi2Wk2suomQLgQo0=;
	b=da75oiZ7i6ku1pbi1RnQEhAPw1ZjFmbk2sMF0FsU4GuQdqgbZQfhemEMVcm6iKRQsCrQ
	 bUYgimfOCH/SnNe2N8CCxRJXm6Quqm2bgK1HPdNTsLpPYKNIknR7HJX7LpsT064hXeu5w
	 mLRJ7Nu4voPcDEZFWfB2O8AHNMLd+5sgRh+vYf0jD21JNGN879yDIl+jrcLdBFmq3hboH
	 EceLXgfLaEpmQaffbkV+ULDU1FgF35HCl2lkKs3bmKwa1lMdcoM5ZDJN7/VHKg4k3O7rZ
	 AyHZbl3ZI/pTfRJwg+zeyIk5VJ1TlN9LkLn+PlH/95GoaHqqSFyzRUgLA4vfWrmrR1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VsIWX7MF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cfo0EFxD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD982606A336
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD982606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VsIWX7MF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cfo0EFxD
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9naqL3015843
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:26:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/B4GnwWZ6TNOo5GuGFTlCXWqZpUEi2Wk2suomQLgQo0=; b=VsIWX7MFlmFKJEbw
	lXuQ1hCs9fbWZUjOrcpLaZYI7tkD5RkORsFuaoRTeOsD3brdoHQVkrlHWzQKteyN
	ZConK56n+O4qpon0/Pi40Z7hZ72LRCYaFwtDKjbbQlpaH6MRlnSfRCHXziugggke
	L58WvvG+ersIabJItLjPPgkq7CFQDsNz0yhrvGIR/hgDZwsWMGWHw8YnNMOPDdP6
	BBIT+AYWUqO+Yes7sVBGe3f3uq78aHMzDgnlAV0t7Mo6hPqu/8KPaMGr6i9FFVXV
	JDrpO801NjSSNdPN6nqhtxDiqtcYvr895Ju2J8zCId2WptIeaEkmVJ022EsIc1Yq
	DTL0jw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188tcc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:26:15 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602cdecf95so6344551cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848775; x=1798453575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/B4GnwWZ6TNOo5GuGFTlCXWqZpUEi2Wk2suomQLgQo0=;
        b=Cfo0EFxDbSK22OMCr1iTV+7LgEA4exRbMHWCfdEWJC6B0sCjPJMp1Dpa3VapiR+ko4
         AfAJOrZ+Belao3CgJBSePnFtJ+Nycdl1TnhQeVAkVu3+nXy61I5egH/QUaP1pDe/AJ2M
         zji2BEhIniAROeAOQGJVbyvIV72XpBKz8CcIrg7cA92IJDWPHiA2RVNLJMq+bpqvzBUI
         GG3e2f9I4L24eUvTakRF9ogLRD6nRkIzQEzEWhVQv4hgBxi5gumzbcgubW6ghCkDNbAM
         zoqNg79AUF6fM+u5lR+M9WqXHc7+qNK88YcXlndFrkb0+lbqreL2dnlmsctflSYSIB8w
         t90Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848775; x=1798453575;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/B4GnwWZ6TNOo5GuGFTlCXWqZpUEi2Wk2suomQLgQo0=;
        b=Dk3xXDQapbE+i5RTQqoUGFxzHqo0CeDaQ1NO9a5yg0RYg+EOewbxX97nFuhQJFkom4
         RMzyr622drjnKhEoIEyltZ2FLjpdLA+SX/6MzcoAcdkFtNKRJ4KnHzRLJLSlcx9kSdZx
         4XvsYWT9BHwPxNiCDQb/CDnj+YffvRXROQPb8feLCvAfNk5UQVpHI3YdoEuc4LSLVpF3
         nk7Zv8tjRTJ/YEBuNu3uPt5aIWc7u58OueiiicgMcw9exR9nb+9rD5sbXCb50ovyyfTP
         swUkSSvDmVwD1O+bK/czb2ZbBHrD0qYtbyFomAsD17g0xXlsdPCvDKz6kDv9Qd3QhbWB
         Yk9Q==
X-Gm-Message-State: AB4q+uE7EqeT/RFDKNf0N5/yf4VUWfA3RXNn1GAcqhuY6Wy0RzUSHXXF
	PqUWySP4MvfOV2pjYIOQ99SKJuPNG/AB/QllH5N3Epmd629ISP19/69pFsZ5z+t2uaHabEk56sz
	XlkqFGMMHFCHb4SwQvoFDTY3KxEneor7qVK9ybOe6kgPIWQ02VZVWf2AOWfWQVO/Lvc78
X-Gm-Gg: AZFdTZfSHzobvMUZ09eI3rcEb3TFd7Lq1j5pYx9LNjKfNluS76u8qzdB5Qa6OVprB8z
	+I9AI4H8WiETPAxGeWZdPnlqHNwVEs1b0qOYP1vrAzTNuPKJM/4geTk7KPiVZiX7MgfeZtzrU1+
	RQTlcsMJXbXl21ya/KmKXUregeMhMdk9S/uOjepX5YAn3b++boG+KlEKXBHlqoXTsfMPYzQb6iS
	JZurMPFUoSOALqQeiwLYJDG41wuaFcEEyJsfLm/1zMDtEnz0VFBMhiEBvJV05jwbQBUaNq3AuAi
	S9AObTzPeOsidkbBH5oa9msQVS1a45YYGlZkoPRyp+xzfTJcTc1DPCS+VEB97HQOt6+NBUxHrgQ
	f5vkPARsV07dcUHyE/4j7d/FmTfecHdLo0EQAzXPhsPqClcGURCRHKkTzQM/esNbjn20SiLtqsc
	B7eQHAVg==
X-Received: by 2002:a05:622a:a290:b0:560:370d:1426 with SMTP id d75a77b69052e-56072e3d0d0mr109625711cf.3.1797848774866;
        Mon, 21 Dec 2026 02:26:14 -0800 (PST)
X-Received: by 2002:a05:622a:a290:b0:560:370d:1426 with SMTP id d75a77b69052e-56072e3d0d0mr109625371cf.3.1797848774350;
        Mon, 21 Dec 2026 02:26:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm162770066b.25.2026.12.21.02.26.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:26:13 -0800 (PST)
Message-ID: <0077a5a2-c539-4468-b834-f646b7fb6d4b@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:26:10 +0100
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
Subject: Re: [PATCH v2 6/9] clk: qcom: mmcc-msm8996: configure the PLLs at
 probe
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-6-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-6-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 8KxG6Jsto-uTjMAaEqGJTP5FWjYEMHrY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX4Pjwo/2y25iD
 +8X/lfs3WL33lqCSDLYsyHBtul0VQZoxtSfDKFb9MlZJ5J6rXad1w6RTS+xGTcZiJjkjzsH7CDL
 wwLIz/lA9wmGKZPaVeFnXAZsTLrfG5o=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28fec7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=fzPj0LnuiPSSRbFblxYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 8KxG6Jsto-uTjMAaEqGJTP5FWjYEMHrY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfXxppUZ1TwPui5
 S4kQHGHaZCjbUKQgV1QYYXdKbpRpLRTPkCQ8kJf8b84SVqpKwCxqJ+Dv6p+WHMW++eblVs4ryUW
 ll6cWIZEthefNQ6CdLu6u1Pzx63rKCg/1DELSY2k4/NK6HtT/VLoOLcWCrwaaK7eMKIMsYqnFgm
 B6RK4ezepS8I5h3G0nNzUPYC40N8Orve8LEzYf2J3djtwnAWGNDI9h1KRAmfWm83nxzsBdFNMHU
 6J2WGurYlgGzKQWtWn+w672lC0RWpfq8kKZ8aOCxX/hzwqm3uwEmbCpa138nVNXNxxdf7VQs002
 LAMxDYDTmIdBKIBncyneWsj5qHjx4liZ97cABoI8/OWWqeQDJXLMluDKhPFy7yE2dsH9Qzf3f3/
 giGXQokzKbskyA79k4ApyPg7pnTDx3+EOmDRR60KsHSh5HbqJ+i0ljL/kCGiqUhW/ImWVmgPdr8
 kKrLwsX6srkewh+ecaQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210027

On 12/19/26 12:14 PM, Dmitry Baryshkov wrote:
> The driver never programs its PLLs. Their rates come from the
> assigned-clock-rates of the mmcc node and their remaining settings from
> whatever the bootloader leaves behind. On the DB820c the bootloader
> configures only MMPLL0 and MMPLL1; every other PLL is left at its reset
> state with a zero L value. Without the assigned rates the first clock
> switched to such a PLL kills the board: when the display driver moves
> the MDP clock to MMPLL5 the kernel reports "mmpll5_early failed to
> enable!" and the SoC resets.
> 
> Program the PLLs at probe with the configuration used by the vendor
> driver, which also sets MMPLL3 to the 1040 MHz that the video clock
> frequency table expects on v3 and MSM8996 Pro silicon. MMPLL9 is
> programmed to the 624 MHz the device tree assigns to it today. MMPLL0
> and MMPLL1 are left alone: they are voted PLLs that the bootloader sets
> up and may keep running, as on SDM660. A PLL that is already locked at
> probe is not reprogrammed either, so that a bootloader display using it
> is not disturbed. Device trees that assign PLL rates still override
> these after probe.
> 
> Fixes: c252659770db ("clk: qcom: Add MSM8996 Multimedia Clock Controller (MMCC) driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
