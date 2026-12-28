Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455095;
	b=0yqfpyOMRiQai5L8zOXblgAq7SUzHxv1C9lOQfv/wCxRR7lqj1qiAegDIb57R3Yhd6Tf
	 ZXdWs35hyqiJFFmSCv+B5Ly/zrs5no+MuufL1sgAZBQAQDY0Yf/1JTSDYFvtnD4+p1RlW
	 9HmCsP5pcqCLRZalrbLU7jCRrpVm0Rv8vwDoGlP/ioeyPywdI5MfewocwGsEvrVOYBJPR
	 7k2vgbqc3IMN2oiER7AdNHooeB52IEGQ8N6pr2Ms7vzTMzJAkrb3GBC3cpokfMSxALRKp
	 B7PDQ36eEzdbh9mTm7Bq+uXFv7MWRdLBJrm6UMq9vny6zyGqvnX48VRCe/RplvKEq7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455095;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=;
	b=Wo5vwHWpIflsP5qfcOGVIQt2pfo+5psyhvBHHvVS6RyOv1UG+h0XWOeGFGZl/asNNaui
	 5VsetVsKNdhX6NUzwWxj4HI5KCFuDvXROyPFrJNpQTV1uaKyp45H7pQDHgRKn9l87pGA+
	 9psnimrENSvr3Qs1XLOY1Cphk9o1VKXuK/B9NPR7+XsYuNzXiwdxdkuyPo81s9d/lKy1X
	 RkvpBnpoyahu+TKDzvMFVIK55e39uxNuYZZ8vjTzG9TEkNAeAJwwhQBg+TWoYhcQBJSv1
	 cFOhJghipYdX6iNEIU1HxY/bKxlQr9SZA1hJaOM+MIOvgyK4WtCfmjT33Sc8JNRvsTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TjLadvqV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQpcsHVQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DBB606A683
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 10:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DBB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TjLadvqV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQpcsHVQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSAGm6j3820086
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 10:51:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=; b=TjLadvqVDkcSLy6I
	PL5IXSaW+em9RynHfBVnJFKQSGcwtsv+SPloxAqQ+CUb7hF0xomHGiC6Iq+2h2bd
	rL8tSMPgLWajeMS7sUcDiOiQYLBBmSFyu336YUoQSP2rVjVS68FLaWE1+4WiDLdW
	I8I4l3ZtGUhhKhpImX7ULLNEj8Ez0LqXvTg+kRmTFnwKyIrsqvhFKA5PKNAQYGY6
	t8E1CwMp4hrIWHDoS3h2kmfMpc9NeRO2OxqQ7vd019CeC1feXDBWDRAb5psWRuF1
	Y54AU84s8enxKozlsPGmM7aYzD3kJNUyuAleneUqFtJt1nQtcq2qhysHwcLKe+9o
	IzidSQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4junver2ms-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 10:51:34 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbd9ebc831so3761017a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 02:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455094; x=1799059894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=;
        b=GQpcsHVQ+rlKBxDW+SJPeABin3/nDcgoxDilmWl3Qjtr2KVmUjeKsl4VRZpJRfz0EF
         GO4EdMt82jBZL2jsZ+Mt9NHzGjkBKjI8RArsMsfz4mxxPPQLRRxcImAdd4mUe192S1HU
         tRd9pqxWRDaWHlHf14KG7UVJzcCWj8sfT79ruk3ZMdItJowodm1/4Ee7xbmX4QTR5Mty
         2kKU0G/Ce04lD/oTiCr7hn+yjwtJfaKSiNZSzOOWSF6aHDphBFfW8qo/tTk0GUqe0STy
         46/eYE/AisCRKmS3/KWWGTuo73Em6FuBXKdSFjiib8p1W+MqA/rRtS/L+56OmyvPefpp
         J1HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455094; x=1799059894;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=;
        b=amyMov3B3S/g5amozYdwvQ262x6FTMO1SVv2Rm+uoV23C1FqdbehI/T4SYN91nqXJl
         xdbi412AgmZ//z2P7Jzv7ucGSFX71vk5MGJ2Tqo6IOc4auVsTBU3fi1SsIt5ZagsJ43S
         dadUb6uQTRRrtrbAx9Dgj0mD5Nyz/SdSlSDWoVy3vpPSdAzEORfPRRCP57qMHALotUP/
         l6IPrW1KV5S6Fnj7DfJ7MWUjpLnDj4sLSSzWa2SbzwiC+y+yKSnJHAFthz170wqX5A8S
         NiJLE3NB5agqMrom57snLt9xx+j6Kjiq2WxzfAWrdAY3xupye72iBlHxTXM4RGAvSht1
         ykYg==
X-Gm-Message-State: AB4q+uHrA43MjbtokxoP5Iueu3qWafEwWv4BlFkfXYMVgXn52nkZ51+T
	+VGsZke+jZH8Myn3OafUV8RsIvmeFbiWj2wmO0pAIjjQK2OQtza5XthW/ZDU82lAXIBC4KsSV+7
	uWLOamSNPb3AjqwzNA9SRK79jgdF57r+o9ldx+vfvVR3JbSc1kUDyoYOw+0sZLtioEJQg
X-Gm-Gg: AZFdTZchQswu9WSCz9CpHOLBLM3TGAol/hFPthbyJceTSNXaFB8RwXwLObMCmZVML52
	rDamIp6sRUb1F5QGf9JcOsj/g/KbAeEy4sWavHd3K+6XVBl278BQ9tTtqALozK5UTnMpqlnKzcK
	XmErRWpgo58XcTHnF3BjvnPGbOW4cbvrjV09Z7vECR5GQHMMIOEhqop5HvpuVDxMOUpyPYHSToR
	EvJSQ6KWeyi1ZauFOtehuumbI6t3Xs2wO5ZVX/kuZcFVhUpAxEH0bKCK1IqpXKjh44ovJJNcfhN
	m9X8v0c6J1akwQfHzSOJPcYuB28Js9PTbAGrxLUCMJlesFweraMKFXSTLjFZCQrxYpbOktMvPXk
	qKOz5ScP4igg/yjYSYhZz6MqcgTMm7STNZrK5mXORROIIJ4F0Ix1CPCIo0w1wcaSeu0q1+Z4GrO
	N/qBAnTdw=
X-Received: by 2002:a17:90b:3d8a:b0:3bc:2e3c:b7e3 with SMTP id 98e67ed59e1d1-3bc2e3cb8a3mr7432152a91.56.1798455093799;
        Mon, 28 Dec 2026 02:51:33 -0800 (PST)
X-Received: by 2002:a17:90b:3d8a:b0:3bc:2e3c:b7e3 with SMTP id 98e67ed59e1d1-3bc2e3cb8a3mr7432125a91.56.1798455093293;
        Mon, 28 Dec 2026 02:51:33 -0800 (PST)
Received: from [10.219.2.72] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm18050980a91.1.2026.12.28.02.51.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:51:32 -0800 (PST)
Message-ID: <9a9cafdd-f24b-4748-990a-e0a858867741@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:21:28 +0530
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
Subject: Re: [PATCH v2 1/3] dt-bindings: pinctrl: qcom: Add QCS615 LPASS LPI
 pinctrl bindings
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261117075100.272535-1-karthik.s@oss.qualcomm.com>
 <20261117075100.272535-2-karthik.s@oss.qualcomm.com>
 <f290ccf7-1475-44c2-8152-b88db79d46fb@kernel.org>
Content-Language: en-US
From: Karthik S <karthik.s@oss.qualcomm.com>
In-Reply-To: <f290ccf7-1475-44c2-8152-b88db79d46fb@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=P42vFSAu c=1 sm=1 tr=0 ts=6b323f36 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=RNBaOA7U7YlJmn67oloA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: 93Gjzv4EIDJTQhNH6PEk7zn7fAz3w8Jb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX5dBn1UprSD1R
 qcBF4wB+du6yb2sFRt/QD4FJDxFjXLajBlo1kQLomuSSL7TO116Ddbj1b5q5zedV1yu4hIrXHQB
 bA2E2Jhyaju9eriXOp0x754PuOYC7D9v3nSdOdrkOuV9XATaaR1ZlDg1ceaJDo7O1KJY37vM/cu
 GzuSktT8VwYRKe4IVPAp5cRyhk3uQf5B/eQjjtZmt9AVpgisOGI2W7WN6kYRNiFz6j9rEM65wGM
 yoo0zO+BDHbgpLNVUOjcToaiuFLwy7RB8Ixw6dKeGtz7qWBvcXXtvox4oS7UmnV4yOVLkrmt5wR
 oHkekBi1Kwbz2r4h8bITT7X6NLaYQJkiSLOEpbg7PtwzEYD1zWSG4oZ9IP+LSXV9+a3aAGcsjMj
 IIn5HCrj7otaDsoJFi5/WXmqKWOXPVM3vUTU5m0Iy8rHPaLhTWQC8XJxSocXa8bApqW7pntC+XY
 qpou3XTHOb+eRQ/cJzA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX5KILhyK9BjPR
 Yy+UkScDbZFCOLeH+tGLomaX7tBtGAcqOsMXjCk1sNGuiJo7/HCrJvNPMfWll7fotkokq0fPjf7
 fJsHCeamopCEwkxfRQWgc7G+h8PnI3g=
X-Proofpoint-ORIG-GUID: 93Gjzv4EIDJTQhNH6PEk7zn7fAz3w8Jb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280042



On 11/17/2026 3:51 PM, Krzysztof Kozlowski wrote:
>> +      function:
>> +        enum: [ dmic1_clk, dmic1_data, dmic2_clk, dmic2_data, gpio, i2s1_clk,
>> +                i2s1_data, i2s1_ws, spkr_i2s_mclk_a ]
> It's the first time spkr_i2s_mclk_a name appears. Are you sure that is
> the name of the pin function in the datasheet? You won't be able to
> change it later.

yes, this is the name of the pin function in the talos LPASS HPG.

Thanks and regards,
Karthik S
