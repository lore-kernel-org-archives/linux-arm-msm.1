Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502599;
	b=MR7PJLnQpvVLcR9qKyb9JjAx00B77A2JGZaPpaAx6QtcNUPL5eDRT5gePBPNJMpKbWw3
	 v706uGqEctdPUyC0iWt7Nu0WMt9kHPA7iqh4etByR5hd0yzVrCiKUx4s4zEL4QAua8Buw
	 8gppf5AHYRCwMmcfALGWT+QvSK711W084TFMsi2MK9dGVozpon11ARyCT4LCXMU4CPzHU
	 zUTUVrH9ywpdU7K1Kj0wgeT/Mg6fHCvQ7DspQrG1r5cl+TvRDEHYYan5vpF3DJY181oEJ
	 Cn7wwBQltG/MITDobvTMM2+ak+yjfM3MJIbV25inf6FbVnCMPfJ4fGGHE24JRbSQifw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502599;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
	b=rus+gu2InjxqlWF6rE2nwX1IVDxPUNxONoPL7Jm/nhVYkxbPnCrFESYTeiMHNq773G/g
	 8RXTLQctZyYHMhoMi6/DE8nQkIRpJVDwYat4itEDMd+ty/Xe7EbzvxhB0jVM0VZxQX9WI
	 x03VVFZ3VjtNFqL7ZOUfIFHao8yz8XRHkixwnMRT9+blla6ty+GWmthVhMeQXxzNL4ihS
	 VT/ewXF15jnGI906dq+N1cbCEeANMMotrC2GF9SZEXaYnAUA6otdn/tC74qZZNPoEso5r
	 2+mC9YDnLgjFK+BNwH+nvX9jNiQxA6sVEOVNNaoacaIbtU6yM1JlExeIoEV062KCicw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnHgEQxl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U7uuoZVw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF9F606A333
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF9F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnHgEQxl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U7uuoZVw
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cUxO508770
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:16:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=; b=bnHgEQxl7Vk2DiUz
	TO1Fo3FIjTCUAtTBS9BfeVcGR3mIWjXmvw5ranaViePXTrBtkh8fhfABMgyFrLU9
	dvulnOrOGXZKtMmbCyyJH2ZYMKgpsa44S6J8Oy4PdDRcZSOZykSEI2w+Ve9H9dm8
	nH/hNEQWaWWXcggMxcqWkA4NiTWSpR9sQZuqbyUWGvu/EpGDc+TfymQ7+foXqOYW
	EnXNaeC0C651GRO+rBNDeUj/jcQ1R47d0guWr9LYZO8ct9nRoZ61b/OuBHtcvPA8
	2Q6gaDTn95AaTvVnKO6O8fw+d9PAh1yruQoKw1f6ikHfY7LzEPJlrB1nJd1zqYeO
	4qPVmw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn342r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:16:37 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53657d237ddso1684241cf.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502597; x=1798107397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
        b=U7uuoZVwWnJHEkMElJO6lqW6UjMR6igFzJkA9JfOJjvbtsu0PNuqeMrVvxSgSPGwZ2
         uotJ0CMqI00qzpUz7IfpT1nPpHDQEGi1pvJS1rxjWfCfuYRd+mbF70M5QC8aLnmPP0/c
         pX7XNzqX5tCMZmYtuTpDNwXLiXxE/Ewh+Mjiq/NF8SsXtz0aXG5CGnW2ZUmqLo8NjD1l
         2/+SFRR0LDjrUBYHA+B2s3cjUqOpcSBHdks0lsWAX+DrfOva3Icl2Z00qrirky1qCdZB
         AbtuLoiTjY9IuXvmuuB+8B3s5pMc8uaMoYWLFtZ7aW5oMEkCG44RDcgKSnfHlAKRGbWg
         xEog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502597; x=1798107397;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
        b=xL9dKA8Gm4y6YR486rReDlhc5W+x7odWT49jdHGzh8t6n3NPiVOaBEdaZ8+MCI00RC
         R32WsNxW5ygUrhQ8VoLoVqkXNgO8cfv6IJptM4IxJsloeGXOAH1cAhcnDYuRBUtMMutT
         AtyfOBVNG0UVHQq8023e6X0vitE8uVlw1+5VdwpKPZyqCj/RePY5lVixX6le7vPvA0og
         NlYli5fCZ2YoP+KEZ5YAQZCTZQCsqxZy7QnQFi8sBCncl6G6jMtqqCqV41IJGghbCJkg
         pCAA04Wp95WZNvvnRSwSiui5x9YZmH1w3GP4JscMTgnGlcKjxy9o0IA9P3mCo7lDBeHS
         Yfaw==
X-Gm-Message-State: AB4q+uEpj6aNSZd4PbQb8LtM8+m1sCDHXIWqWY9JhX7XdfAcWExV0cb0
	26qslAW0NX8OnCfj2G1531EsgGWMgE94RPWoVU5228d5WlePgrxYo4gA4vJNuUK5k3P9mv8Dr4J
	hMKoxW40avUwXumQwrIawQ12aNdL8QcnRyTVQ6ianxWqQwJYlbnG0vG3ZYBvXJ9qi13Nf
X-Gm-Gg: AZFdTZfu5ONZa/Kyg2Jk0hgL6dAzhSICHXehGaA+XA5wReqJRZlLHipi5bD1XeI3B34
	FnNiUd/WZfFDUboDvvkeAgbjG7i5MquGWcBpeeDVFt3qn/2rzT3VvbN4/iz/IFtOstEoJMbte9p
	CzZ+LgwgzbM///f4xUoBkUL1+uhkd5CzuvocKDk9UtrCfsA+ZMw8gTsouMzJWF1HrofnwXoAGyY
	hLt43SKDvodBzD1oF63aehaLhIe7zo8eM003d5Ix5DRxan/Y2+2Nievx9A3osaCWSeyQBhG3QZJ
	z7cKL2TA5vtlnEORzvR0R20ldqJpv+gWFp86POLggEEGJ58q/p22Cz19O4cAsAWJDSXrzv0gwkQ
	5MZVul0/I8hGskT7Zjmn/yI8nNba+Ml4XX1y6HegiDueWZeOfP7VWFD8tcsQbCR1B8V+VPyKWBf
	4C2VGWtA==
X-Received: by 2002:a05:622a:a8cc:20b0:55f:df53:2577 with SMTP id d75a77b69052e-56050a29c82mr17951101cf.5.1797502596669;
        Thu, 17 Dec 2026 02:16:36 -0800 (PST)
X-Received: by 2002:a05:622a:a8cc:20b0:55f:df53:2577 with SMTP id d75a77b69052e-56050a29c82mr17950861cf.5.1797502596124;
        Thu, 17 Dec 2026 02:16:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm162039566b.12.2026.12.17.02.16.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:16:35 -0800 (PST)
Message-ID: <d377711c-5e7d-4dd8-91c2-fc28e2cc68ce@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:16:31 +0100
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
Subject: Re: [PATCH v3 1/7] backlight: qcom-wled: fix string detection
 brightness on WLED5
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: X6GnpoohcIsnZnH1JqTq4EdKGH_KC64T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX1VmeSBrE7h8j
 5K+GOf5uS+sSC8VjLmabiApiYkGhcYuPr/dgSU2EIz+/fA+TFfAGRKX80pujiSutBmlMIvSLWea
 C/Z0NKY0tB7hbh27ljj5FaK24fuAi0E5ZPEGZBxW2TGSMGUUJs7ZIzauQfYDYeKDc5FtOQhcmCM
 vCt1ZY2WZlMZHZFtQEWXw5Z7iT9lRlc7m5YEXCBs/ECV3cSy8quhRaPohCAlvCW84WayyTCNaZK
 pr1nF/voyvU6zQC3mlhc5Z7duHlS+cGnzyzUyfSl9sAyFfzf2riccHOwRj7W/1I3s7TWM4kVsAF
 pIC8NhajJ4Id9e7fWk3PQxED2dtEwnIVKM5JXMmBfEEtbcdHqLkcuRJGZynLeGruyyUnK1MMUqF
 bkDtlpsVFX8IrD4PkpvN1FcT5x6MFBnGik3eTRawr2X3mkmtL6OTtidZUO5JbBmArB7iOuhPFJ5
 9Dqb7oEDK/Z6PzQzaiQ==
X-Proofpoint-GUID: X6GnpoohcIsnZnH1JqTq4EdKGH_KC64T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX7p7ozvdJmcDP
 pEEIscicJo/ykozySKO4Yt+ozZXCmHna8hD544tHsNl5MMps5uj9zNp9The7b1jyq74CaeU7XvI
 YkzRsrXcXQyLZIqNfe7sGVduzIZFl7Q=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23b685 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=pR8HlTViKUemitO5yZcA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

On 12/17/26 11:08 AM, Dmitry Baryshkov wrote:
> The string detection sets the test brightness through
> wled4_set_brightness(). On WLED5 that writes to unrelated registers and
> the detection runs with whatever brightness has been programmed before.
> 
> Use the per-version callback. A WLED5 brightness write also only takes
> effect once the module sync bit is toggled, which so far was done by
> wled_update_status() alone. Toggle it in wled5_set_brightness() instead,
> so that every caller of the callback gets the new value.
> 
> The detection runs at probe, before the brightness is read back, and
> restores a brightness of 0. wled5_set_brightness() raised any value
> below 0.1% to that limit, so the module would be left lit and the
> backlight registered with that brightness instead of the default one.
> Clamp only non-zero values, as wled4_set_brightness() does.
> 
> Fixes: 62a1d3f623ac ("backlight: qcom-wled: Add support for WLED5 peripheral that is present on PM8150L PMICs")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
