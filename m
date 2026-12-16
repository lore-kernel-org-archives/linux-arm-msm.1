Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417539;
	b=L1OalxiLKBSmS7QSWm5QQOOXdAZ9rcPjqUb6CE8hBaViPgwchO3Qf/bCy4AHfcUFthx5
	 RCuwN+/r9i4WdsH98iNKpHXRUyXf0uTyB8vFQ8Dkpv1Sg0pXHv+L6QBlL9vHgbGvbwBGe
	 owoNaM7aKujUkOgI1fbRVB6afxVLXao5Flv/SzdlS23ZJu5eGUgQk6CTSxyuS53KhBZtC
	 zXGxkQA1DJBl/Mjm1vrsV3BMPbp9Ns4OJ9nUCg+5gjSUXbpqfL8L+F9zDdu0gvlcEvv5Z
	 1HAHdUWlO+5ml+UzB+WW6TlaG7PRwIRk2cu2G2emFR3AbaBASthmqbERO86dZDe88sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=716Y7Ue1MzTAej0t3kXohFpUNSCvUYwg54WncpAN9W4=;
	b=SNU10hhlk5v394g0f5tqSdQ2K2bEA8JuqkPxoBhGCTzcV8kmPGBAC31OMJdtZqa2B5Y3
	 ucTGOmgacGE8UOq87FW10Ov+HNg2kX9A/7yGKkhuGSpQe73YOt/OD2mruIYfNlnFRuMgY
	 u/siFt6iZ9RIb3sIgCihkpPEqGbF3CG+oCP3uNZcEscxk7lqY+kWdx9RxDjPEBq5A8aC+
	 Z52LqLocVK6AAAyTUN1f3OUoC8T3l3IoVSoqVnFylDDysQr1JhVX/7rzg/xGzt0GNYmpq
	 vfGEzq4un92tIQPvqn08TYCQrlio7kdLBEDSSIdYlEMVGYWwmYZpkix7t73xF3Gh+Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ImK6qEsP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UTFTXM/6";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78356606A68A
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78356606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ImK6qEsP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UTFTXM/6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BAhE972937
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:38:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	716Y7Ue1MzTAej0t3kXohFpUNSCvUYwg54WncpAN9W4=; b=ImK6qEsPOfkReB27
	LgqTS1BeD4hPUiDtu31SKf8v1nIFW40Jy7IT+3BZYR3pSIEw6Q6PeAsL4Dd6k2b2
	DUsDGtblvraxDj+72YnLw0SXYLnIlT4PXuKzM/HDbcNtOqRnM/7MEGXcGVpw7eN7
	SeoJL5bdMyLDiXZSeobFL8+K6BGNYoFEP++o4noDvpYiAyVOVPesv2C8SO16UBh8
	GNWXLId1dmqPe0t+63cDhor9lVN/VOFA0+eETVC2CBcg7BM3kVlGbiOQyR7icANv
	YMfB/MOJiG2CzQroVX7NreDQfeQfXjz1Fi3u7UfUU0i4hwaF+sxD2yvvC3vjY01w
	613O9A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvkck3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:38:57 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-530cd3dff25so2709641cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797417537; x=1798022337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=716Y7Ue1MzTAej0t3kXohFpUNSCvUYwg54WncpAN9W4=;
        b=UTFTXM/68TYZfy8M52rRsO1Yx8xWJFY0UF2W+TBbS1/USAquJgygdxccIaenOnsVoH
         3lltmy63NiXmaWTRmVtaQQvwfzrty/ECQDTMilkzSK+RN2aIIGgXlsTjsidV94/LUwRA
         zpsS6tDz4szrf0kvHrHSPg3nPcudLhNdQpUM5ICwONoD9HhLHbK3zl6Qgul27wdkdIHS
         9JugHC9Kzalmo8+2DgHkRZNZNX8vBti+yDaKNVFPIQOiXcR8/DT88TQ07H/EFZ9C3jvk
         dFNEebAhjn5TPMo0VV1Q8WPR6il3zWBkaS1GsqZxM4SYZAn99BfoDb56kQegwVqRDxRi
         JIjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417537; x=1798022337;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=716Y7Ue1MzTAej0t3kXohFpUNSCvUYwg54WncpAN9W4=;
        b=t6Ovs2XlArBIKC0ocSFPa15+Cr7bl6okyxaPt9YjzlIJSYZyLZ+SytQzQIyfIhCkah
         84rJgZqyYdloLursEsFnLnD7E2MDPSQh1NJcgxyXBQdXYtVxaPc9iPXnw/Y4VgSCDPq9
         ZIrRWjGYa43ViRh8sFnww/D/AYWTtsbDyUhCdDj/aH0veIjeN70cUkD5lFrWff3wQmSZ
         8jop4ccg77eOr0BwnwC04JO+cTA2H3koDmn2caiixSXGJTfwth3Iv7Rk79TqhsGM28Jg
         N9xo4c9haN2st76uKAhuv5iY/10/vN+4aY1rGWsEL3WrEQ2MKmEMeen2LzVh2U48qiLA
         n1aA==
X-Gm-Message-State: AB4q+uFubQMmgElEQibQD4cLNBwYj+fDtWTnze8L2rD2kKdu8osfA7Qu
	7VCJ5/KobETnRx+W0Uxo9n+e7eqVSHvD+Xhye45mOPegG+eyNhOp/o0E0mepiC4lPvseqREz0bY
	fxBJb1oQV1cS40d09D3XCxe3MTuvO2VW1s76HTjv0YUg0zCGC7tuD/NDCVWeVnJ0s7wSyVu8sJO
	MD
X-Gm-Gg: AZFdTZc/i4TRQu1d6R80EMxgcekdWEf72y6lnK77e8PmjmaLog65fMDIsOh8dfBQXiB
	ecK0tmaJFh3wajHYyTRiJW0dqh6nP8vmIdwGxYyT24uZAb7uN5bwRLSl8AE6xtPZoZxIYFt+JxY
	Vz9VlitCMvSUsMkYiWSPNqIiqpYy4K3xoSTiTUhYmjdoDTyH7vdWQQnw49q6JN3o5rvjwCLkLBO
	gyO+vmtBJjmVN7ulEYkDibEM/mL+GUi2DQOO7TDtaFn83+pG0MobCsA0WQG09IDAJxkJHB2F/SP
	zVxufb3PLH3+VjqZczLQs3gJVswAQoM0Nk8xKGxSXmtIUxK07u1I/VKE2ckPZODyC9f+ah4qABm
	64Y4LOuzvnD9b85Z3v3iEXX1P2GBxXvJOeOEYzNEi1hDjHKqYePfejs5L/Z/NryG4PSGIR3tOm4
	8pZTc4FQ==
X-Received: by 2002:a05:622a:8595:b0:560:25fb:d98a with SMTP id d75a77b69052e-5603dcf0b77mr43369541cf.2.1797417536558;
        Wed, 16 Dec 2026 02:38:56 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:560:25fb:d98a with SMTP id d75a77b69052e-5603dcf0b77mr43369271cf.2.1797417536127;
        Wed, 16 Dec 2026 02:38:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cad1e1sm67350466b.5.2026.12.16.02.38.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:38:55 -0800 (PST)
Message-ID: <77f7311b-3b88-445f-b682-db457c0ad088@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:38:53 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: msm8937: add interconnect nodes and
 wire consumers
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261215-msm8937-interconnect-v2-1-42faed6566be@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-msm8937-interconnect-v2-1-42faed6566be@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX61/25pSLAQig
 EaC1a3n3rXYPsxfmznuowBRvhuruaZpAYeJg8MyjL690DycSch3W7QAcxioFkqU54WKAymxOOe3
 +PMx8wlXuJzcG7NxSTy/Sht/6o8GuE0=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b226a41 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=tYIdm_N-uYlyOThF76cA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: nPaNV5F2Bct-ijRqgV6xqUgF8flxvGfY
X-Proofpoint-GUID: nPaNV5F2Bct-ijRqgV6xqUgF8flxvGfY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX8s7IzrQRPu9s
 zAuuSc41c1AQ92L3edcRMefBTWf2c8lDK3rnMWbPdhSlNp2AvsLXw/nUfGQF6WwGZMnomOGrqOz
 2pqMCFRIqzIvPo4rSn/t0H0Z92UeCKTYL4MmJnoNXe++JPuXroXbffxudvpmlbX6ZZwEBW54Pvv
 1DRkVsgg9G3mcGuoNw6gDoEGlbqwR3HSEehUCs7vD0Yly9RP3uUzuh7nm6IM3oWz/jh0iDecaNq
 r7Gf4LStsKHBiB73Msa8P8WiZnVHc+V1my+wAfDgL8plEX06O/LMbEQ9u4azPJyFhalGjaUvYr0
 JBJ2rmvxhitk6tWgkHNspQsa41Cf/U1O9rVAXC/U8bm0YdP84M1bHVNvNYNtj5cXkw6IYnvJg75
 TgiC25CGA7odm5Z/yCPTcDbNkYO4EpaxrCFlHI0PdDQD2qBNTx0/lVhw4AuBGSyyJgAB28jHXwE
 Q8+vgpmTPiUsgNHbPpw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160042

On 12/15/26 11:10 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add the MSM8937 BIMC, PCNOC, and SNOC (including snoc_mm) interconnect
> provider nodes with #interconnect-cells = <2> and RPM tag support, and
> wire the interconnect paths for CPU0-7, MDSS, GPU, SDHC1/2, and the
> BLSP1/2 UART, I2C, and SPI controllers.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

Good, let's also wire up cpu and gpu votes (opp-XXX-kBps) as
sashiko points out

Konrad
