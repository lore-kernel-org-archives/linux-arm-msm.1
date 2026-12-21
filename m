Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860081;
	b=vekD6Gsj1ls+7dsObA0U8H3OBWxtV6O2ZjVMfxIpkOK4UDHqRpzkfaiRxeZGUyAa/JnN
	 VbVKDQFnD4welcRnNw+zzyGNon60hRp06jL/d4yGWBv/MlHLTI6E9FFFBQcucFlJp1uhe
	 PNEtn/VZeuFAvv9IDpti+DuFa1M1SXCY/RJeEOSECDcGIgbBVL+8uX5JEU03WWaTrbndr
	 sfVVoKN3Xr3aFJkcEVaM3EFE8PRvahdNuo8KQayt2lAQM0SxChy9RuHf213ZTxkoIsEl1
	 eKzVV0mwhIVqX0z0qBXyP+zGkB4t9N/BI8atwQXPWAD0A8CQTWAAmcLqUdB48s0hUGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WNQJfIFeTOqUhXM5zDNhSu6ZcuDq8F1opmhg5uTq31g=;
	b=on7CL7lKsvsU27apOtRKQyuzeXO104RKSCFkHjUthYeqXsZ3q+DbkhNyI4h5kS9FHiO5
	 /rJGn19mq2h2xTLclYdOR+QegHPIl33+V1tPEG4mGSWFmBqqJaipLJt3FQpNeG2sXuYKX
	 dQkpXxfP5KHs5t0jW0+hlhaC+OnDOAizZZmdBNwYDxtAuCGElOdjlVo1htfIfhVapoCaT
	 6XyDMik9aIo5SDhGQiaGg2XfK5u/yM1wH6qXKNS7YDXkHR+2b3S8HE2ur8TL9asRhb7+C
	 WLy+wP9wsjr5rxhZTpsMx4H0Xez6A+OnBwtQY061CTiHmseyMsSM5DWh/EryHYrESVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GQEi/XC/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OgcZntSQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6035E606A339
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6035E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQEi/XC/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OgcZntSQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVFIg3295637
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:34:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WNQJfIFeTOqUhXM5zDNhSu6ZcuDq8F1opmhg5uTq31g=; b=GQEi/XC/P5wFelsl
	zHgqvUS6K1lNe0LqdaLZtqmtQoesPcQDDDS25b4/JKYLsJFEx22nbSmHrrnC4UOF
	BI3BzP6Y4BEn0MIrdL6P9+++tyu8yNPzJuoTM0pAdATyI/4qLQRYrHzEYm0aza29
	XhCZg44XGlsdVD5lCj4jj/mvtLIhQ5+qAIO4QE2m19R6hI3k795RpT8ldI5uoP/w
	otOdpXdkof/wgW3BqK2ikUpjgDOXSnis2hpV9pLyckfzhwpUDkWzOsB0FF2WqUs4
	dyl8221LqCwI3RazLWaAYvgJQ3Bsc09p+gsjPxBsh0XidB5CmiC+mk4pZLa7SBdS
	nJNWuw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qsd42-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:34:40 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9533f80dad2so13980185a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860079; x=1798464879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WNQJfIFeTOqUhXM5zDNhSu6ZcuDq8F1opmhg5uTq31g=;
        b=OgcZntSQQsvJpqV8gUzm8f8jMj5uvR3yUShRYrGWZodDSioJq0h9v61+hcPLAvuGGt
         wf0nOvFnu5IGu7nyorEJhQMa3ESzrz7OSPuqYlvGxD1YjSc8KzH8tWLeFZm6Y2/vV7J/
         bjYTddldnX3vQvJ+St0WRJt+vviPXPmEhvuXOLs6Vf2cEy56OhmMzCfT2jD/2mtS4mdB
         A+bIZbuaeiwpLJkmZtSOWhcfY/ccdIq7IQLAbpFTNd2EMbMYmSYrQAtzihp9VZI63WUs
         BY4wanmlrJ6BQrqJuNBrW8olYhi+BlnDLZhUU4vAHtIjQGV1HH8TMr73JJcX+vct8irn
         iSnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860079; x=1798464879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNQJfIFeTOqUhXM5zDNhSu6ZcuDq8F1opmhg5uTq31g=;
        b=xMrbBvi95YvtENFwoinQPnkfj+6L0J3Q/sSiaOhbdI1YuEWbMHGF1DKlyDxBSGEmnu
         U5E3Hjq7UEabKApTJuueeWLfq02BwHAajkXUp5ZHvW+WupEz4YlFrS9X9kBfsIktBB+N
         yZZUVeg1M3ytQUvt9JwaJ3+6h0TKDoMIF+oFVm6GqxBPALVTR3bHjwSHZ4mPPAckXTCp
         3z44jK68yMpPaFgf2Rmnc0HloQ0E2P9s402HdnIfZsZuClJj45bSkKKOCfZQD5dTp1ZT
         bUe7wJa6oLBUtMFhs3nX6K57/e0Lg17iRzdGXdiO/CHz4k8rFwTZ/XaDR/uXZ3fbSQ+M
         B1dA==
X-Forwarded-Encrypted: i=1; AL+hErHq/5LqP9kVJT6RV2pkUg6bV8Wd4uJxdqKXdC+xPpfLkJnRqkAX/J+IEZytCQz5N4dAAdmUZMsrxd3pUznD@vger.kernel.org
X-Gm-Message-State: AB4q+uEaTORD/hOEsHby/LZq8Ux2g6fSMzPo02P5lyMAQFeKIrShKtPj
	nD8LkPdVdtYllg3yTLw4W0sEYJM0y0O9HSW3miQqRo5/mP853eKqy0smxde+4z2QQH4Ze31J5SA
	YHKmWulICuxkD5CWQuN6VevKXUXE52up8t6jh10KfU5Y8RmOnH0Mie8GXwjuv2RCEkEq5
X-Gm-Gg: AZFdTZeMVyqZTGApvpaEpamfwX6Zzr+69nM4wC9j6uFrcc5H/eZIwPZlycF6jKGwQJJ
	xZUJN3jiiOgtbHhX55bnYiSnHfIaLn5HlWEgGVz+/XzTaioU675U5JM1icYp6a/1f0qhL7UpbbV
	pYKsLtH2Z4Z38Owsli0LhHuu6PfjxraS70v/pK/eRX/915mNP0CHybNfLuPen02oncODXjFs7nD
	ckTr1YZwSN/7kB255W4dorIh0jwof6m/RfXZJgZpOt5W6IM4x3JEBgs7m6XV3fkYbqnMRlBnY29
	QfcQYTT0iWzU4Lb0hh9Xw0nI5lQZax3PS7dfTprWLY0cLsCbn9/hWUhFSVv/Q2FU1kL50D6hZRj
	mj9SpuSE7KFeyGK3Yw4RcCsS8jdIjHR6LdKvcuIfN94XpjTQy3k1rJqomsJUGpvHx6+5HeIMTIX
	N8CsGyVA==
X-Received: by 2002:a05:620a:a20d:b0:955:9067:4552 with SMTP id af79cd13be357-955906748c7mr39639685a.5.1797860079542;
        Mon, 21 Dec 2026 05:34:39 -0800 (PST)
X-Received: by 2002:a05:620a:a20d:b0:955:9067:4552 with SMTP id af79cd13be357-955906748c7mr39633985a.5.1797860078972;
        Mon, 21 Dec 2026 05:34:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f618c5sm1949138a12.9.2026.12.21.05.34.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:34:38 -0800 (PST)
Message-ID: <989960fc-1493-424c-b2e5-4fc7d94b0e76@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:34:35 +0100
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
Subject: Re: [PATCH 0/8] clk: qcom: camcc: Add MMNoC voting for camera titan
 top GDSC
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: KHU64ky16H-3gIt8YYG3YCZFkHxTKL0n
X-Proofpoint-ORIG-GUID: KHU64ky16H-3gIt8YYG3YCZFkHxTKL0n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXx+Qh4RBQLB9j
 CrdLztgW6df5LzKLxwmePeJR6sl8D6RHBKhbpQekflwnuQAiaM/KcyW9fbxTK0olfxtgQouZ4/0
 RNSQ53CeLXXDl0MZXfy44xMg6A0DiLA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX0bhTuEM2v9Ce
 9Cgy1rAESvkQPJxv5FdmkatBc8ei+yZaVjHxQAILSZBmSQ2XerMm65qLjlUdRLlLqrM2aLGLq1Z
 unNqazvg1v3GZW2c2SwdNOLcYozgo1CZC/Meie/XUK0lo9pe93ag6amxQlh0uV8gH/2ldm648At
 tPSgXAryUM4hr6C3Jgkg/F+DqH56C/NrNyCjyWiBIkvl3Obu8dZlk24OpkohUp+1xJmf+J4udsw
 kuKoGPam9/3P1b+//+i8S8Jz9xfZm/8QQjsm4+KSwwV6+lk2kkveb7pfgvrKoYY0HYCnEg2ar+0
 b0ycaMT5ulIX+S6fkFHf1XiaNOLsQa9Fpassme9JdfOIBXqbknyrQxSSYgjy7Xm3CIoWOiA+oP7
 7PyernyUBWfIEuRtyUs9nQ8hXweKIuL3Awzi11A7GXE6iK0XI9sWChJf9jOryD0cnYtt95VoC6D
 DkX0Fgy9R0mKaDRsiFA==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b292af0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=etvG6ygxzaHog39WdZsA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/18/26 11:51 AM, Jagadeesh Kona wrote:
> If MMNoC collapses while the camera titan top GDSC is still enabled,
> MMNoC can get stuck, causing subsequent bandwidth requests also to
> fail. Fix this by explicitly voting for MMNoC bandwidth while the
> camera titan top GDSC is enabled on Qualcomm Kaanapali, SM8550, SM8650 
> and nord platforms.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
> Jagadeesh Kona (8):
>       clk: qcom: camcc-kaanapali: Add MMNoC voting for camera titan top GDSC
>       clk: qcom: camcc-sm8550: Add MMNoC voting for camera titan top GDSC
>       clk: qcom: camcc-sm8650: Add MMNoC voting for camera titan top GDSC
>       clk: qcom: camcc-nord: Add MMNoC voting for camera titan top GDSC
>       arm64: dts: qcom: kaanapali: Add MMNoC interconnects to camcc
>       arm64: dts: qcom: sm8550: Add MMNoC interconnects to camcc
>       arm64: dts: qcom: sm8650: Add MMNoC interconnects to camcc
>       arm64: dts: qcom: nord: Add MMNoC interconnects to camcc

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Please chase down all platforms where this applies, I'm sure
these aren't the only ones

Konrad
