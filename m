Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203861;
	b=IpJuqPnVW0kQFuxROpE7//6wX9wJbzTaTEjCb+DjRxzckA44hD+hlE5ETahBZbW3eMfN
	 +y9UxV/fYlN/D8AXHEdVD4YZmztWDu0gx7h1f7mQNoS0gRePJ4qzDnP5d321CHwNlX9Gc
	 gdl4VsQPgQP2hflw8Bi5CSENIfuEZf8CvqGrwzY6pW+ujHhDGacYkYzKSYB3SADoEzN8+
	 ncYBNoOE68t0Cvhn0nPWscGdTxJPr5D0Bj9H9TlV7FsQE0eqkEvey/2BfCBl4PxAk6hjc
	 V/T4sokASwzg0SDV7f2h386tR5OUXR+xHWWxRIE4VRd5RdOE1jo2BGSHD9TJOilq34A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
	b=GSA82hjzEQI7vIE5eo/Ccy3RaGoFa6AS4x8C8W1/A3PAhAIqGA3On93/xXJIaWGDk0FX
	 9Yuu6wPIHSdXrl5iNd288xhxOeo2+rhQ1Hy6es/zOgDDrWiq7VxrAHQ2keAtITLTpLpYo
	 xciNvtzp5akl3eKcYoIFHGAMF6O39jA9xmLQ7RGmvbV4fGPGRqmfXET2rzCENoTrsPKJJ
	 W5sBnL/OjuU3ts32YJZLWi+ehCSJ8dz8NdciNXwPNU5JywxJYvCoSBUNGJnS80ITE1TS3
	 RM6VUNmpcwpOU9i1l0nc2aqCb0fvKDOi3gh1CB2RSaHpWrdiOtjgyG7Czdyg7/YSXgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K68jRlAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oxvkKK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA54606A322
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 09:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA54606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K68jRlAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oxvkKK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6ud854743
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 09:30:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=; b=K68jRlASPpMijqyJ
	rhA6RgB7UGyFCIGm15zhSaeCjnFGmLdJO3ed8phXWl7sQUuGMsXLu3T9N/xUt/SR
	5xm5bDNdiddQntOh8D0pmm07Kfd5TxeCuKksMP1oKKDtIA43KMMw9RpB66APrc/l
	77BVVo9xMQTIZou/l+mTKhx3+PEHKR8CL4Rba/bONPgjYB/Hkh4b++8UmVL7ZheI
	i7kW9rJMqBiHugyMUqo/3ouNI5kBwnFVl6yJ5M0N9dlPi8noBX2KOtOzG5+eIz4l
	0/H89hdbCdynarsOhm13nUuACGmcTKg9JUkHDrcZMn4RMUtLjcuIMXDMoPVrDb84
	LS5BPg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyawc5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 09:30:59 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94993a54a73so127643485a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 01:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796203859; x=1796808659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
        b=H9oxvkKKeSGHy2TJ4X0ZsbCgCZLpB6vXndPWoXrejH58kKXg+GF1bJSFgbNXQdZ1cW
         ozxaftFdaPUm/yT8ciZpl+LSybED1U0/CO55H94B1+QPKBGB8ylF6tMTQ7nwLiYjxuyJ
         Y6QRtFDT2Vdphtkmg8DJfqRwPNQ5KtI8qmlwDCnkhg4eR+H6ho6wzs9v80111ZTv3Xxa
         f3VcNAuDsG8SV7SpWhfJF9OO3o73SYMXrwrIHpe+MjZYsfJJ54w9MlVfQzYCZ6bJdCEA
         HYoIV/ZFqlbyS9Ep8rrk9/CXN7I4OEzzZNLuTXKywflLi5tDLXn3FMuxsEs0sGE8hN03
         4+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203859; x=1796808659;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
        b=AQuyTVwugFrRdXC9wD1PjLRWrYF3ZubL/m4PQdU0mCESxfUTI87i0GobBCfhD8IEBt
         /3Wj9AzCTIeseM97zl1J1B4W4qEgACtMLGpRruw37E/5R58Pi7sinMn4stlgyLjzf/Aw
         fplnAojaG3sa+o94Q8Hi6WVSMke/fxz7S25QHTD/XY8qYdaDqbDtKFSfQjkrKMlTd9xS
         TIt29qQ7nOnx3rgvY/NoYjzPLz2qgCLJ6BH/vNu4kvXaPBPeFR1vAch4qH7oHDTVAcn8
         nmgSPM2ienFPMZICn36kbz4N6hYXdT+GNMuFcU4aiIcPmuQkpaPdf4dstsx3no+WiI1c
         bxfg==
X-Forwarded-Encrypted: i=1; AL+hErHS+DqI1kUBZ8rKum9AGyssjQsKnDBmdZhK1VSP0L+iG/kdN1Cjxmr2g19IWCFP5hrK2lZeQTEnVB3o57U0@vger.kernel.org
X-Gm-Message-State: APuU4Z8jo2jYrfVxmxuer2nCITXfFcAwJW5LyFjTH/MRd9mLoXENlVyt
	/TsID13nN7xq7b7FKfaQsfBrD5qITtos82fE8ROXOoRws00lZ+lRpCxXC4f4jMI9wlhsiH3Agka
	63/kEHOKDL1bSguNrE4QEfcCsNDPp+fSJmTw5tSL+/XA5K/TVDVGtOZcBPPbv2Mx2xOJY
X-Gm-Gg: AZFdTZeqWryCeHHw3K7UzkmvLr5VfuOwxsF8zx89KzvFYEJESeVfAs/5yLyOCwkMfSK
	HWQKBojQuTVVWtG6osjRErC85O3sTbEOBCN6AC3i4hcpUgqWusNvUMIkrkQZPboj0rxRClsnABN
	ztO2vVm29h6PuAthjTV760iz9R+4GqqdbGaBinJmBMpTA8NhdriCqBCSedgq3O8twSpfEHGDC76
	454mTsHSwBYrB23PK6VgI3iwuNeEnWvpycrSPapDZQ3BGDwHPJdNJcx1TAul+EJvbkubOKj6f3z
	4inV5Ivk3LdX06yd6PNPMdmwJdZlJbPmO0BGmJq1cUpdQvfUFfDnxQw5cgBVdxIOnFciyZhgQH1
	/AyZnKGu5EzERb6cvh7IAuAOOUO5lry5hfzZlStuKGws4YYkBk2T7cJUbPzixKKiMG1z9GQ==
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7485695785a.4.1796203858678;
        Wed, 02 Dec 2026 01:30:58 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7485689585a.4.1796203857985;
        Wed, 02 Dec 2026 01:30:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8d0dbsm1336742566b.31.2026.12.02.01.30.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:30:57 -0800 (PST)
Message-ID: <6771c9ca-a0fa-4a90-94a2-5ddf7983f382@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:30:54 +0100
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
Subject: Re: [PATCH v4 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fe553 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=S_RkyD8Rk7zy_3mzJ0gA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX2NemHXZSe3/p
 no5TfpcKlJuinprT2apBuY7CzHEbbGgi52iXGpycZvLwPWbrUjSfF66xTenMVvxS53z/ExIMdJI
 iDFkNhSksYsXCquZxpfaH/BFObKlNBg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX74xmCbB9T2xH
 gQzsvbWoJYviofZ4Cao7MNmJvZu94MD/+88dmKdgKfOuDFmluWxMcWgbu/p+yuHFTBkrIqA53Ll
 LVskhJCAcwQ+kW1Y9GDNhgluH4LUMj5PB+kf9+Ducowejsh+HwRdzl2a9DntmtWGDoxxEJShFlZ
 FlQsZWYfTW1Bhk+796TtCoLSDI6CN8wapKLPaNIGqd1oih5UfG2HbIly0nKpDu7cdMCVXRjVXD3
 p3xIsOB/6wZ7/i3Hwjj3E45vznWlc8nrCESCg+v2LWaaTuWGDVnQJCUnecOjukuFSlNmfKesHqS
 R5iPPp4O+5hIY7XDzrH4i7GCVcA5k0/QwPp0DorPxKKTALeXzhnPrSONhSsKbQ08eTH0UhjYnBa
 e5mkFEDtxU6XXPF7QV5jEn8u1K4Z/iGN++YJDuIGmqG6eCft6gQz4e/0UGnQoDyYlyEuKoCvoz/
 mLH5/QHww2sjkRuayOg==
X-Proofpoint-ORIG-GUID: 3cy8mjNUNvXodSkHZsdAYErP8ofRRSgj
X-Proofpoint-GUID: 3cy8mjNUNvXodSkHZsdAYErP8ofRRSgj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020037

On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> 
> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
> speaker protection. The speakers now expose two DAIs, so give them a
> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
> 
> The playback-side WSA SPKR codec DAIs sit next to the speaker-
> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
> buses on the same WSA Playback link. One MM1 playback open brings up
> both chains via the machine driver's multi_direction_codecs flag; the
> SP<->SP_VI control link in the topology handles the DSP-side pairing.
> 
> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
>  1 file changed, 13 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> index 58158b51fe29..93bee2a97e54 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> @@ -257,10 +257,16 @@ cpu {
>  			};
>  
>  			codec {
> -				sound-dai = <&left_woofer>, <&left_tweeter>,
> +				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,

I think we could use some bindings for this, perhaps 0=AUDIO_DATA
and 1=VI_FEEDBACK? (the names are very tentative)

Konrad
