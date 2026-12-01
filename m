Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138973;
	b=gUvAWZmIrE1QABWEsR7sV84OA4XieMekpx3ws45LDzzpllWWYOKKGo7zpgt0XjDIC87L
	 U4bybm1zqUv4Jl8Us79EisvZmO2/gB4KBTEfRlghH9duxMO4Ox5k8K1Gp7g81VFUkXsKI
	 nJy9kj+RLIEzA9lX9RKLfc9Fr9+Drsahlplp6OMXT9rkTY/845d8JqVXr6lVqaMT46NT+
	 4XcdQuGVEYubP/bLbv4lhR1rFEvu+JLui710XyaARoLhzN8uOQL6uVq6+k4mBV1SE1tG9
	 Bd3VcHA6Ad0it5Jmpw765F3VjPxui6LduFRw+aaZ4zD+6vk+RF3h+9PLnIexkaN5BmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138973;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=;
	b=TXiBwgCjxm3qxQuDNAz2oRgd7yeYeDfRuBhpnv18w+AAmSgQlvzDgdA+AaExAIK6O66e
	 Zpy3xLsA/bsBCoyH9ocCezi/CriXVQRpZIM7beghGcztVzTZqb+CAPM04PzcLVjlinSe5
	 mFPL/FZFPFuRNOaIe1pz+TwthTL6vZFYfQISqTUwunZdec1akJRz0Z8CTS2nD7D+B/La1
	 uaAXIf/gG8YGRoj+PMz7w7kZUqT8jRu+kECfjul9ZnjoS+8xseyPfSHNwI6FCEouLrUq7
	 KSVBMOys0dcVo+yvXb1N+t8j/T7fqMu2telLVXFcKFvtFPlnsPymYNqgw36n/U1oX8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lciMmx8i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFWo2FNP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6594C606A32C
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6594C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lciMmx8i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFWo2FNP
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F707W1451605
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:29:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=; b=lciMmx8iIe/lvSDu
	dmB1y+pelZ7FLb0epaO3ZBGsFyTeO2SghcuiqYXpZQ6D+H+YyQ/ozZX8w4y5yfaJ
	LGrr1NWPkL+3XtyIar/KpfKN4C/nEz+KDxSBVFXU1sD4H11s9NJjoOwaVabQ3vKb
	h8B+S650Elga1UrY+FvkINkRBjT4xIpnCTRJJTC+pir/VmKmVd8TcnIzbgirqDN7
	G1jwQzNMGZKZNgC+hSGWBJjmfYkTkzNdq3P8rPjE867cV+FpY07t2U5Ti8RcrI0w
	s/uKFXpomwKWvetels1uAJgtEYCYWOjssKFxCWWf5OkFP45DaxHvfNCXRUlolwbC
	dEn5MA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2pjd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:29:31 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30c58d35c0aso1635085eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796138971; x=1796743771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=;
        b=GFWo2FNPFb8evjJ0hZY1MzHCJPWkQq7v4cTVgQQvZk7Ud1+BODkIDGZkw7vtdl6qst
         40JqWTVS+pKOw69EulSt3/9SMjMJ0HR2tTtM9pVwnB5tdr2HEr+eAuFy7dtaNuwGiSUz
         q6LIpJK4peOVEIgePSHqdpgND4/nLKRbmeLkSBTgNp+Ex3Phf3zO/0YnLf3ts4s8kXwE
         mJ2nocusloSIDcvqf8yF2USGdYQDCz5VrtpPrljp+Jc/GUpYCbUhoxi6RaL/Ew1HgwWg
         WGK5xN4Wk1NFFctEUgFPyJHw0UsaTRuGKSBRNKv3oRNon32qhSQLK9CCrHxLBf6rkE6x
         QiIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138971; x=1796743771;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=;
        b=0qUdK21j6lzr2RI38mbSCR1R7dD4fIOeYTrWtq1s/mmBlbWqX4RpqtvN18VWtksuhW
         8Vrd5P72wy7dgtjO08smJWf+w+K6s2eyyCEBeEDBbxdTKMM2elwkztKaONu72jRRPoG7
         p/MDoUrNSV3YRIBB2OQH/an+VPoe/ZEUyzn/6lp2L+COrHlkUdwY9p1XHii7t7Co5cZB
         V6Ew4ljYq6LWnOwrzXbX1zcI9ZhqbIX7XS6ojdTBRlFJfqkdfWepPdI0tS4Dj4H25Qng
         oOQ1DAmflIODwJN01SenOHw2/8Vs/RtmMWvhyIUuPWr9Hwv12nZVUpuSvmPgD6+zrcfN
         QOvA==
X-Forwarded-Encrypted: i=1; AL+hErER154+BWh45jOWZxLNFQxlGSqIkvtohJfpKGOfh/70gYUEfHqJW+kwIRX9TCJ2tCkmR11JVBPvW4oW6Bxo@vger.kernel.org
X-Gm-Message-State: APuU4Z/nK9OHJh8vMGbJBRP09VRRnzMAGhDqOmTyuAg8KV85vsx9JkDb
	hxFFYmmSvnzE4QSMW127d+otk3UnTSbwBfeBIK6K2xCcYnD4MtzuGcfrxU3USufW9/y1CBaJVIj
	Lj7f/x7nsVlDd8raLFP54woyseSPjLe3HnTQD2DJVVTAMfhrXLFCIA/c7DdL1t70ejLVW
X-Gm-Gg: AZFdTZf3GCddbJfB3Z5Pk6nYwogqCcmMSRPb57VY78wKo7D1Bi+9G1Efkn2n4iD53yE
	q6UqwwpJx2YuC9j66H7dZ6hILduakB7fJKkwBfDe3dg4ChPtVGCfSsu2Rc8dd2/z769F0nEQUVz
	daiGFpdGWaUFrwi/ZEZqR9UDp3fadO3+vV4B6fQ3Y+vUjTcuHe3pQmNx3FC7vXDy+RwUXo9jDqp
	9rQViYtT/0iwVV3Tw3UKO6j59o3hPg54u4oJCLl+uxUGDqnTpaobahSX860zNS0m0M7o5qCKGi4
	gaZJpuQB39RaW3i+mIuLWhedDPGhrnKc7+nnEjJVA5Foam79qDnn3dc95Y/LR2rpgEmNqR/0xaG
	IK81fe88FkDjS78NjKqTwTh8/kwwddWdrpTY/EDcncHoYI3+lx9CKFRVyarH8Z6vbgR/AmP+6Us
	z92Y08zBA7i15JGQeTw/BZVgSMaQ5OcCPYkuU=
X-Received: by 2002:a05:7022:7f12:b0:1b4:fc41:3b2f with SMTP id a92af1059eb24-1b5568a1b89mr51902877c88.2.1796138970444;
        Tue, 01 Dec 2026 07:29:30 -0800 (PST)
X-Received: by 2002:a05:7022:7f12:b0:1b4:fc41:3b2f with SMTP id a92af1059eb24-1b5568a1b89mr51902795c88.2.1796138969551;
        Tue, 01 Dec 2026 07:29:29 -0800 (PST)
Received: from [10.110.62.177] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm86463837c88.8.2026.12.01.07.29.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:29:29 -0800 (PST)
Message-ID: <32426ce2-baf0-4b3e-be11-ca7fa382123c@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 07:29:26 -0800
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
Subject: Re: [PATCH v3 3/3] media: iris: Use firmware reported count for
 output buffers
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
 <20261125-fix_dec_seek-v3-3-66c9889def2a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261125-fix_dec_seek-v3-3-66c9889def2a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzkUXNusvXhYl
 Ny/hBdk4sdiG0sH3jMKX5cR1R3bhL2YM75DOboAeksdXEGjc5vqlHzlPDn5joHfXd2peem2Xwa+
 vvZPQQkWkRANRB69GzoKQqK4AU5CDiZEffDovLfwPDn/VTDG9wq94dNoDCcY491SooIeSJ3mJZD
 c6Vc1v5nLPTNfBCKVvNIsDmVWJpHTgce1eM04LlPWglabowZDsF3yOjkyINyEv3ZA6JgysRgnQp
 cLs8uYff3DBXrmr1Q5nhSQ8CtbQMQS7QPohPji7R6x5bbF+QbKqb8GM896YkVidAVi5AwPWu0vN
 TCh/rePradAlFL2gBfKna6Xv0LcGWRnBAgLTN8LAsgdUaMMhQFfonzy93/XhVbjU7AipT0Ov8GF
 IvK7BWmMXCT3pYZUeN30u4TZVA0i0tjLskcV+O7XapX5eT2ApXEHLJu7iX8H6NFyvAqdTUtHZSO
 b5xItQK0FuMktdoQcdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX2LK36DvKhIFG
 fjgfgQB63BIBfaIJS77c+GyOmBg92yW8cFv0QE4WGvpoddbtXNXnC7eWGCgimfZINRY5RFrsHmY
 h08dxB6+kD8m0pvAt96z+WSneYeaQ8E=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ee7db cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9EQrpMpjZpN_LU763MwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: atO9rmFSdxbOq265dX5ytV9S2mD6EXe1
X-Proofpoint-GUID: atO9rmFSdxbOq265dX5ytV9S2mD6EXe1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061


On 11/24/2026 9:40 PM, Vishnu Reddy wrote:
> Once the firmware reports its minimum output buffer count, the driver
> still caps it to 4 for VP9 and AV1. After a seek, the output buffer
> count can be lower than the minimum required by the firmware for VP9
> streams. This causes the firmware to report insufficient output buffers
> and the seek operation can fail. Use the firmware reported minimum count
> without capping it.

The commit message needs rewording: ".. the driver caps it at 4 for VP9 and AV1."
"The output buffer count can be greater than".
Current logic chooses min in case of split mode.

> Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 10 ++--------
>   1 file changed, 2 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> index a8170e5fa9e6..57467c952f42 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -2375,14 +2375,8 @@ static int output_min_count(struct iris_inst *inst)
>   	int output_min_count = 4;
>   
>   	/* fw_min_count > 0 indicates reconfig event has already arrived */
> -	if (inst->fw_min_count) {
> -		if (iris_split_mode_enabled(inst) &&
> -		    (inst->codec == V4L2_PIX_FMT_VP9 ||
> -		     inst->codec == V4L2_PIX_FMT_AV1))
> -			return min_t(u32, 4, inst->fw_min_count);
> -		else
> -			return inst->fw_min_count;
> -	}
> +	if (inst->fw_min_count)
> +		return inst->fw_min_count;
>   
>   	if (inst->codec == V4L2_PIX_FMT_VP9)
>   		output_min_count = 9;
>
